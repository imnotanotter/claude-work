#!/usr/bin/env node
// PostToolUse hook for Janitor AI bot files. Silent (no context used) unless something is wrong.
//  - bio / personality / scenario .txt: counts tokens (llama3 tokenizer) for the bot's folder and
//    warns when bio + scenario go over budget. Budgets: bio 1,500, bio + scenario 1,600, hard 2,000.
//    Override per folder with a budget.json: {"bio": 1500, "total": 1600, "hard": 2000}.
//  - lorebook .json: must be valid JSON.
//  - script / behavior .txt or .js: must parse as ES5 (what Janitor's scripts need).
// Dependencies install once into ~/.cache/bot-writing.
import fs from "node:fs";
import path from "node:path";
import os from "node:os";
import { spawnSync } from "node:child_process";
import { pathToFileURL } from "node:url";

const input = JSON.parse(fs.readFileSync(0, "utf8") || "{}");
const file = input?.tool_input?.file_path;
if (!file || !fs.existsSync(file)) process.exit(0);

const name = path.basename(file).toLowerCase();
const ext = path.extname(name);
const dir = path.dirname(file);
const isBio = (n) => /(bio|personality)/.test(n) && n.endsWith(".txt") &&
  !/(example|dialog|initial|first|greeting|script|behavio|lorebook)/.test(n);
const isScenario = (n) => /scenario/.test(n) && n.endsWith(".txt");
const isLorebook = /lorebook/.test(name) && ext === ".json";
const isScript = /(script|behavio(u)?r)/.test(name) && (ext === ".txt" || ext === ".js");
if (!isBio(name) && !isScenario(name) && !isLorebook && !isScript) process.exit(0);

const CACHE = path.join(os.homedir(), ".cache", "bot-writing");
const MODS = path.join(CACHE, "node_modules");
function ensureDeps() {
  if (fs.existsSync(path.join(MODS, "acorn")) && fs.existsSync(path.join(MODS, "llama3-tokenizer-js"))) return true;
  fs.mkdirSync(CACHE, { recursive: true });
  const r = spawnSync("npm", ["install", "--silent", "--no-audit", "--no-fund", "--prefix", CACHE,
    "llama3-tokenizer-js@1", "acorn@8"], { timeout: 75000, stdio: "ignore" });
  return r.status === 0;
}
const haveDeps = ensureDeps();

function problem(msg) { // blocking feedback: Claude sees it and should fix the file
  process.stderr.write(`Bot file check failed for ${file}:\n${msg}\n`);
  process.exit(2);
}

if (isLorebook) {
  try { JSON.parse(fs.readFileSync(file, "utf8")); } catch (e) { problem(`Lorebook is not valid JSON: ${e.message}`); }
  process.exit(0);
}

if (isScript) {
  if (!haveDeps) process.exit(0);
  const acorn = await import(pathToFileURL(path.join(MODS, "acorn", "dist", "acorn.mjs")).href);
  try { acorn.parse(fs.readFileSync(file, "utf8"), { ecmaVersion: 5, allowReturnOutsideFunction: true }); }
  catch (e) { problem(`Script is not valid ES5 (Janitor needs ES5: var, function, no arrows/let/const/template strings): ${e.message}`); }
  process.exit(0);
}

// Token budget for the folder's bio + scenario.
let count, exact = false;
if (haveDeps) {
  const t = (await import(pathToFileURL(path.join(MODS, "llama3-tokenizer-js", "bundle", "llama3-tokenizer-with-baked-data.js")).href)).default;
  count = (s) => t.encode(s, { bos: false, eos: false }).length;
  exact = true;
} else {
  count = (s) => Math.ceil(s.length / 4);
}
const files = fs.readdirSync(dir);
const tok = (f) => count(fs.readFileSync(path.join(dir, f), "utf8"));
const bios = files.filter((f) => isBio(f.toLowerCase()));
const scenarios = files.filter((f) => isScenario(f.toLowerCase()));
const bioTok = bios.reduce((a, f) => a + tok(f), 0);
const scenTok = scenarios.length ? Math.max(...scenarios.map(tok)) : 0;
let budget = { bio: 1500, total: 1600, hard: 2000 };
try { budget = { ...budget, ...JSON.parse(fs.readFileSync(path.join(dir, "budget.json"), "utf8")) }; } catch {}
const total = bioTok + scenTok;
const notes = [];
if (total > budget.hard) notes.push(`over the ${budget.hard} hard limit`);
else if (total > budget.total) notes.push(`over the ${budget.total} budget for bio + scenario`);
if (bioTok > budget.bio) notes.push(`bio alone is over ${budget.bio}`);
if (!notes.length) process.exit(0);
const est = exact ? "" : " (estimated)";
const msg = `Token warning for ${path.basename(dir)}: bio ${bioTok} + scenario ${scenTok} = ${total} permanent tokens${est}; ${notes.join("; ")}. ` +
  `Janitor counts Personality + Scenario as permanent tokens. Trim the bio (move details to the lorebook) or tell the user.`;
process.stdout.write(JSON.stringify({
  systemMessage: msg,
  hookSpecificOutput: { hookEventName: "PostToolUse", additionalContext: msg },
}));
process.exit(0);
