#!/usr/bin/env node
const fs = require("fs");
const path = require("path");
const { spawnSync } = require("child_process");

function parseArgs(argv) {
  const result = {
    agent: "claude-code",
    global: true
  };

  for (let i = 0; i < argv.length; i += 1) {
    const arg = argv[i];
    if (arg === "--agent" && argv[i + 1]) {
      result.agent = argv[i + 1];
      i += 1;
    } else if (arg === "--local") {
      result.global = false;
    } else if (arg === "--help" || arg === "-h") {
      result.help = true;
    }
  }

  return result;
}

function printHelp() {
  console.log(`AI Productivity Skills Pack

Usage:
  npx ai-productivity-skills-pack --agent claude-code
  npx ai-productivity-skills-pack --agent codex
  npx ai-productivity-skills-pack --agent openclaw

Options:
  --agent <name>  Target agent name. Default: claude-code
  --local         Install into the current project instead of global agent scope
  --help          Show this help message
`);
}

const options = parseArgs(process.argv.slice(2));
if (options.help) {
  printHelp();
  process.exit(0);
}

const root = path.resolve(__dirname, "..");
const packPath = path.join(root, "skills-pack.json");
const pack = JSON.parse(fs.readFileSync(packPath, "utf8"));

for (const item of pack.skills) {
  const args = ["skills", "add", item.repo];

  if (item.skill) {
    args.push("--skill", item.skill);
  }

  args.push("--agent", options.agent);

  if (options.global) {
    args.push("-g");
  }

  args.push("-y");

  console.log(`\nInstalling ${item.name} for ${options.agent}...`);
  const result = spawnSync("npx", args, {
    stdio: "inherit",
    shell: process.platform === "win32"
  });

  if (result.status !== 0) {
    process.exit(result.status || 1);
  }
}

console.log(`\nDone. Installed ${pack.skills.length} skills for ${options.agent}.`);
