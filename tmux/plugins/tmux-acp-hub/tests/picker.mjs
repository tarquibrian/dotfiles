#!/usr/bin/env node
// Unit tests for the interactive picker's pure logic: fzf-style filtering and
// header-skipping selection movement, plus the menu item builder.
import assert from "node:assert/strict";
import {
  PopupUi,
  pickerFilterEntries,
  pickerNextIndex,
  formatRelativeAge,
} from "../bin/acp-hub.mjs";

const strip = (value) => String(value).replace(/\x1B\[[0-?]*[ -/]*[@-~]/g, "");

const entries = [
  { label: "Project A", disabled: true },
  { label: "codex idle Fix auth flow", searchText: "codex myproj Fix auth flow idle" },
  { label: "claude responding Refactor", searchText: "claude myproj Refactor tables responding" },
  { label: "New chat", disabled: true },
  { label: "+ New Codex chat", searchText: "new codex Codex ACP" },
  { label: "+ New Claude chat", searchText: "new claude Claude ACP" },
];

// --- pickerFilterEntries ------------------------------------------------------
assert.equal(pickerFilterEntries(entries, ""), entries, "empty query keeps everything");
{
  const filtered = pickerFilterEntries(entries, "codex");
  assert.ok(filtered.every((entry) => !entry.disabled), "headers dropped while filtering");
  assert.equal(filtered.length, 2);
}
{
  const filtered = pickerFilterEntries(entries, "new claude");
  assert.equal(filtered.length, 1, "all words must match");
  assert.equal(strip(filtered[0].label), "+ New Claude chat");
}
{
  const filtered = pickerFilterEntries(entries, "REFACTOR");
  assert.equal(filtered.length, 1, "matching is case-insensitive");
}
{
  const noSearchText = [{ label: "\x1b[1mBold label\x1b[0m" }];
  assert.equal(
    pickerFilterEntries(noSearchText, "bold label").length,
    1,
    "falls back to the ANSI-stripped label",
  );
}
assert.equal(pickerFilterEntries(entries, "nomatch").length, 0);

// --- pickerNextIndex ----------------------------------------------------------
assert.equal(pickerNextIndex([], 0, 1), -1, "empty list has no selection");
assert.equal(
  pickerNextIndex([{ label: "x", disabled: true }], 0, 1),
  -1,
  "all-disabled list has no selection",
);
assert.equal(pickerNextIndex(entries, -1, 0), 1, "invalid index resolves to first selectable");
assert.equal(pickerNextIndex(entries, 0, 0), 1, "header index resolves to first selectable");
assert.equal(pickerNextIndex(entries, 1, 1), 2, "moves down");
assert.equal(pickerNextIndex(entries, 2, 1), 4, "skips headers going down");
assert.equal(pickerNextIndex(entries, 4, -1), 2, "skips headers going up");
assert.equal(pickerNextIndex(entries, 1, -1), 1, "clamps at the top");
assert.equal(pickerNextIndex(entries, 5, 1), 5, "clamps at the bottom");
assert.equal(pickerNextIndex(entries, 1, 10), 5, "large jumps clamp at the last selectable");

// --- buildMenuPickerItems -----------------------------------------------------
{
  const ui = Object.create(PopupUi.prototype);
  ui.config = { defaultAgent: "codex" };
  ui.cwd = "/repo/current";
  ui.menuFilters = { provider: "all", scope: "all", query: "", limit: 80 };

  const menu = {
    agents: [
      { id: "codex", label: "Codex ACP" },
      { id: "claude", label: "Claude ACP" },
    ],
    visibleChats: [
      {
        id: "c1",
        provider: "codex",
        projectName: "current",
        title: "Fix auth",
        status: "idle",
        active: true,
        cwd: "/repo/current",
      },
      {
        id: "c2",
        provider: "claude",
        projectName: "other",
        title: "Refactor",
        status: "responding",
        active: true,
        cwd: "/repo/other",
      },
    ],
  };

  const items = ui.buildMenuPickerItems(menu);
  const labels = items.map((item) => strip(item.label));

  assert.ok(labels.some((label) => label.includes("current project")), "local project header");
  assert.ok(labels.some((label) => label.includes("New Codex ACP chat")), "new-chat entries");
  assert.ok(
    labels.some((label) => label.includes("New Codex ACP chat") && label.includes("default")),
    "default agent marked",
  );
  assert.ok(labels.some((label) => label === "other"), "remote project grouped by name");

  const chatItem = items.find((item) => item.value?.type === "chat" && item.value.chatId === "c1");
  assert.ok(chatItem, "chat entry present");
  assert.match(chatItem.searchText, /codex/, "search text includes provider");
  assert.match(chatItem.searchText, /Fix auth/, "search text includes title");

  const newItem = items.find((item) => item.value?.type === "new" && item.value.provider === "claude");
  assert.ok(newItem, "new-chat entry carries provider value");
}

// --- formatRelativeAge ----------------------------------------------------------
{
  const ago = (ms) => new Date(Date.now() - ms).toISOString();
  assert.equal(formatRelativeAge(ago(10 * 1000)), "now");
  assert.equal(formatRelativeAge(ago(37 * 60 * 1000)), "37m");
  assert.equal(formatRelativeAge(ago(8 * 3600 * 1000)), "8h");
  assert.equal(formatRelativeAge(ago(2 * 86400 * 1000)), "2d");
  assert.equal(formatRelativeAge(ago(21 * 86400 * 1000)), "3w");
  assert.equal(formatRelativeAge(ago(90 * 86400 * 1000)), "3mo");
  assert.equal(formatRelativeAge(ago(800 * 86400 * 1000)), "2y");
  assert.equal(formatRelativeAge(""), "", "missing timestamp renders nothing");
  assert.equal(formatRelativeAge("garbage"), "");
}

console.log("picker test passed");
