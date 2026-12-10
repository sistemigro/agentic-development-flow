#!/usr/bin/env node
// Validates the Claude Code plugin manifests in .claude-plugin/ against this
// repository's layout. `claude plugin validate` is the authoritative schema
// check; this script adds the drift checks it cannot know about, above all that
// every bundled agent is registered in plugin.json.
// No dependencies: run with `node scripts/validate-plugin.mjs`.

import { readdirSync, readFileSync, statSync } from "node:fs";
import { join, dirname } from "node:path";
import { fileURLToPath } from "node:url";

const root = join(dirname(fileURLToPath(import.meta.url)), "..");
const pluginPath = join(root, ".claude-plugin/plugin.json");
const marketplacePath = join(root, ".claude-plugin/marketplace.json");
const agentsDir = "skills/setup/agents";

const errors = [];
const warnings = [];

function readJson(path, where) {
  try {
    return JSON.parse(readFileSync(path, "utf8"));
  } catch (error) {
    errors.push(`${where}: ${error.message}`);
    return null;
  }
}

const plugin = readJson(pluginPath, ".claude-plugin/plugin.json");
const marketplace = readJson(marketplacePath, ".claude-plugin/marketplace.json");

if (plugin) {
  if (!plugin.name) errors.push("plugin.json: missing required field \"name\"");
  if (!plugin.version) warnings.push("plugin.json: no \"version\", so users are never pinned to a release");
  if (!plugin.description) warnings.push("plugin.json: no \"description\"");

  const declared = Array.isArray(plugin.agents) ? plugin.agents : [];
  if (declared.length === 0) {
    errors.push("plugin.json: \"agents\" is empty, so the plugin ships no agents");
  }

  for (const entry of declared) {
    if (typeof entry !== "string") {
      errors.push(`plugin.json: agents entry ${JSON.stringify(entry)} is not a path string`);
      continue;
    }
    if (!entry.startsWith("./")) errors.push(`plugin.json: agents path "${entry}" must start with "./"`);
    if (entry.includes("..")) errors.push(`plugin.json: agents path "${entry}" escapes the plugin root`);
    if (!entry.endsWith(".md")) errors.push(`plugin.json: agents path "${entry}" must be a .md file`);
    try {
      statSync(join(root, entry));
    } catch {
      errors.push(`plugin.json: agents path "${entry}" does not exist`);
    }
  }

  let bundled = [];
  try {
    bundled = readdirSync(join(root, agentsDir))
      .filter((file) => file.endsWith(".md"))
      .map((file) => `./${agentsDir}/${file}`)
      .sort();
  } catch {
    errors.push(`${agentsDir}: directory not found, so the bundled agents cannot be checked`);
  }

  const declaredSet = new Set(declared);
  for (const path of bundled) {
    if (!declaredSet.has(path)) {
      errors.push(`plugin.json: ${path} exists but is not listed under "agents", so plugin users never get it`);
    }
  }
}

if (marketplace) {
  if (!marketplace.name) errors.push("marketplace.json: missing required field \"name\"");
  if (!marketplace.owner?.name) errors.push("marketplace.json: missing required field \"owner.name\"");

  const entries = Array.isArray(marketplace.plugins) ? marketplace.plugins : [];
  if (entries.length === 0) errors.push("marketplace.json: \"plugins\" is empty");

  for (const [index, entry] of entries.entries()) {
    const where = `marketplace.json: plugins[${index}]`;
    if (!entry.name) errors.push(`${where}: missing "name"`);
    if (!entry.source) errors.push(`${where}: missing "source"`);
    if (typeof entry.source === "string" && entry.source !== "." && !entry.source.startsWith("./")) {
      errors.push(`${where}: relative source "${entry.source}" must start with "./"`);
    }
    if (entry.version) {
      warnings.push(`${where}: sets "version", which plugin.json overrides at install time`);
    }
  }

  if (plugin?.name && entries.length && !entries.some((entry) => entry.name === plugin.name)) {
    errors.push(`marketplace.json: no entry named "${plugin.name}", so the plugin cannot be installed from this marketplace`);
  }
}

for (const w of warnings) console.warn(`warn  ${w}`);
for (const e of errors) console.error(`error ${e}`);

if (errors.length > 0) {
  console.error(`\n${errors.length} plugin manifest error(s).`);
  process.exit(1);
}
console.log(`plugin manifests valid: ${plugin?.name} in marketplace ${marketplace?.name}, ${plugin?.agents?.length ?? 0} agent(s) registered.`);
