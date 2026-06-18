#!/usr/bin/env node
const fs = require("fs");
const path = require("path");

const root = path.resolve(__dirname, "..");
const requiredFiles = [
  "README.md",
  "SUBMISSION.md",
  "SECURITY.md",
  "LICENSE",
  "CLAUDE.md",
  "install.sh",
  "install-custom.sh",
  "skill/SKILL.md",
  "skill/launch-readiness.md",
  "skill/transaction-ops.md",
  "skill/key-governance.md",
  "skill/observability.md",
  "skill/incident-response.md",
  "skill/post-launch.md",
  "skill/templates.md",
  "skill/resources.md",
  "agents/launch-ops-lead.md",
  "agents/incident-commander.md",
  "commands/launch-readiness.md",
  "commands/incident-triage.md",
  "rules/production-safety.md"
];

const failures = [];

function read(rel) {
  return fs.readFileSync(path.join(root, rel), "utf8");
}

for (const rel of requiredFiles) {
  if (!fs.existsSync(path.join(root, rel))) {
    failures.push(`missing required file: ${rel}`);
  }
}

if (fs.existsSync(path.join(root, "skill/SKILL.md"))) {
  const skill = read("skill/SKILL.md");
  for (const needle of [
    "name: solana-launchops",
    "description:",
    "user-invocable: true",
    "Progressive Disclosure",
    "launch-readiness.md",
    "transaction-ops.md",
    "key-governance.md",
    "observability.md",
    "incident-response.md"
  ]) {
    if (!skill.includes(needle)) {
      failures.push(`skill/SKILL.md missing "${needle}"`);
    }
  }
}

for (const rel of requiredFiles.filter((file) => file.endsWith(".md"))) {
  if (!fs.existsSync(path.join(root, rel))) continue;
  const content = read(rel);
  const dir = path.dirname(path.join(root, rel));
  const links = [...content.matchAll(/\[[^\]]+\]\(([^)]+\.md)\)/g)].map((match) => match[1]);
  for (const link of links) {
    if (/^https?:\/\//.test(link)) continue;
    const target = path.resolve(dir, link);
    if (!fs.existsSync(target)) {
      failures.push(`${rel} has broken link: ${link}`);
    }
  }
}

for (const script of ["install.sh", "install-custom.sh"]) {
  if (!fs.existsSync(path.join(root, script))) continue;
  const content = read(script);
  if (!content.startsWith("#!/usr/bin/env bash")) {
    failures.push(`${script} must start with bash shebang`);
  }
  if (!content.includes("set -euo pipefail")) {
    failures.push(`${script} must use set -euo pipefail`);
  }
  if (!content.includes("agents") || !content.includes("commands") || !content.includes("rules")) {
    failures.push(`${script} must install or offer optional agents, commands, and rules`);
  }
}

if (failures.length > 0) {
  console.error("Skill validation failed:");
  for (const failure of failures) {
    console.error(`- ${failure}`);
  }
  process.exit(1);
}

console.log("Skill validation passed.");
console.log(`Checked ${requiredFiles.length} required files.`);
