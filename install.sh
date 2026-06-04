#!/usr/bin/env bash
set -euo pipefail

AGENT="${1:-claude-code}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACK_PATH="$SCRIPT_DIR/skills-pack.json"

node - "$PACK_PATH" "$AGENT" <<'NODE'
const fs = require("fs");
const { spawnSync } = require("child_process");

const packPath = process.argv[2];
const agent = process.argv[3];
const pack = JSON.parse(fs.readFileSync(packPath, "utf8"));

for (const item of pack.skills) {
  const args = ["skills", "add", item.repo];
  if (item.skill) args.push("--skill", item.skill);
  args.push("--agent", agent, "-g", "-y");

  console.log(`\nInstalling ${item.name} for ${agent}...`);
  const result = spawnSync("npx", args, { stdio: "inherit", shell: process.platform === "win32" });
  if (result.status !== 0) process.exit(result.status ?? 1);
}

console.log(`\nDone. Installed ${pack.skills.length} skills for ${agent}.`);
NODE
