#!/usr/bin/env node

// variable-search-quality.js - measure how well "Find a variable" ranks.
//
// Runs every query in tools/variable-queries.csv through the page's own
// script and prints where the expected column or register came out, then a
// summary. Run it with: just check-search
//
// The same approach as tools/search-quality.js: the ranking is JavaScript
// inside find-a-variable.qmd, so this file takes that script out of the page
// and runs it unchanged against assets/variables.json. The test can then
// never disagree with what a reader gets on the site. Only what comes with
// node, no packages.
//
// It is a measuring tool, not a gate: it always exits 0, and it is not part of
// check-guide or of any workflow.

const fs = require("fs");
const path = require("path");
const vm = require("vm");

const ROOT = path.join(__dirname, "..");
const read = (file) => fs.readFileSync(path.join(ROOT, file), "utf8");

// The search script is the <script> block that fetches variables.json. Picked
// by that, not by position, so another script on the page cannot be taken
// by mistake.
const pageScript = [...read("find-a-variable.qmd").matchAll(/<script>([\s\S]*?)<\/script>/g)]
  .map((m) => m[1]).find((s) => s.includes("variables.json"));
const index = JSON.parse(read("assets/variables.json"));

// The script expects a browser. These are the browser parts it touches,
// replaced by plain objects: the page elements it looks up by id, a fetch()
// that hands over the index from disk, and the address.
const elements = {};
function getElementById(id) {
  if (!elements[id]) {
    elements[id] = {
      value: "", checked: false, hidden: false, innerHTML: "", textContent: "",
      options: [{}], listeners: {},
      focus() {}, insertAdjacentHTML() {},
      addEventListener(event, fn) { this.listeners[event] = fn; },
    };
  }
  return elements[id];
}
const browser = {
  document: { getElementById },
  fetch: () => Promise.resolve({ json: () => Promise.resolve(index) }),
  window: { location: { search: "" } },
  location: { search: "", pathname: "/find-a-variable.html" },
  history: { replaceState() {} },
  console,
  URLSearchParams,
};

// What the page shows, in order: register cards and column names (both carry
// class="vf-name"), and the suggested registers (a button per register in
// the "Registers with these words" list). Lower case, so "KOEN" and "koen"
// compare equal; the test is about finding the column, not its spelling.
function search(query) {
  const box = elements["vf-q"];
  box.value = query;
  box.listeners.input();
  const html = elements["vf-results"].innerHTML;
  const shown = /class="vf-name"[^>]*>([^<]*)<|<li><button type="button" class="vf-show" data-register="([^"]*)"/g;
  return [...html.matchAll(shown)].map((m) => (m[1] || m[2]).toLowerCase());
}

function main() {
  // Every column name and register code, to catch a typing error in the test
  // set: a place that does not exist can never be found, and that is not a
  // miss of the search.
  const known = new Set(index.columns.map((v) => v.name.toLowerCase())
    .concat(Object.keys(index.registers)));

  const rows = read("tools/variable-queries.csv").split("\n")
    .filter((line) => line.trim() && !line.startsWith("#"))
    .slice(1)  // the header line
    .map((line) => {
      const comma = line.indexOf(",");
      return {
        query: line.slice(0, comma),
        places: line.slice(comma + 1).split("|").map((p) => p.trim().toLowerCase()),
      };
    });

  let first = 0, top3 = 0;
  const misses = [], unknown = [];
  console.log("rank  query  (expected)");
  rows.forEach((row) => {
    row.places.filter((p) => !known.has(p)).forEach((p) => unknown.push(row.query + ": " + p));
    const shown = search(row.query);
    const rank = shown.findIndex((s) => row.places.includes(s)) + 1;
    if (rank === 1) first++;
    if (rank >= 1 && rank <= 3) top3++; else misses.push(row);
    row.got = shown.slice(0, 3);
    console.log(String(rank || "-").padStart(4) + "  " + row.query +
      "  (" + row.places.join(" | ") + ")");
  });

  const n = rows.length;
  console.log("\nRight place first (hit@1):    " + first + " of " + n);
  console.log("Right place in top 3 (hit@3): " + top3 + " of " + n);
  console.log("\nMisses (right place not in the top 3): " + misses.length);
  misses.forEach((row) => {
    console.log("  " + row.query + "\n    wanted: " + row.places.join(" | ") +
      "\n    got:    " + (row.got.join(", ") || "nothing"));
  });
  if (unknown.length) {
    console.log("\nNot in the schema, so check the test set: " + unknown.join("; "));
  }
}

// Start the page's script. It fetches the index and only then starts
// listening for typing, so wait one turn before sending the queries.
vm.runInNewContext(pageScript, browser);
setTimeout(main, 0);
