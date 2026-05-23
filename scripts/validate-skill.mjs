// Validate one SKILL.md: name == parent dir, description present and <=1024 chars.
import fs from "node:fs";
import path from "node:path";

const p = process.argv[2];
if (!p) { console.error("Usage: node validate-skill.mjs <path-to-SKILL.md>"); process.exit(1); }
const t = fs.readFileSync(p, "utf8");
const m = t.match(/^---\n([\s\S]*?)\n---/);
if (!m) { console.error(`NO FRONTMATTER: ${p}`); process.exit(1); }

const fm = m[1];
const name = (fm.match(/^name:\s*(.+)$/m) || [])[1]?.trim();

// Parse YAML multi-line description values:
//   >- : folded block (newlines → spaces, strip trailing newline)
//   |- : literal block (preserve newlines)
//   single-line: description: Some text here
let desc = "";
if (/^description:\s*>-/m.test(fm)) {
  // YAML >- folded scalar: collect all indented lines after >-, stop at next unindented key or end
  const afterDesc = fm.slice(fm.indexOf("description:"));
  // Skip the "description: >-" line itself
  const blockStart = afterDesc.indexOf("\n") + 1;
  let blockEnd = blockStart;
  const lines = afterDesc.slice(blockStart);
  for (const line of lines.split("\n")) {
    if (line.length > 0 && !line.startsWith(" ")) break;
    blockEnd += line.length + 1;
  }
  desc = afterDesc.slice(blockStart, blockEnd).replace(/\n\s+/g, " ").trim();
} else if (/^description:\s*\|/m.test(fm)) {
  const afterDesc = fm.slice(fm.indexOf("description:"));
  const blockStart = afterDesc.indexOf("\n") + 1;
  let blockEnd = blockStart;
  const lines = afterDesc.slice(blockStart);
  for (const line of lines.split("\n")) {
    if (line.length > 0 && !line.startsWith(" ")) break;
    blockEnd += line.length + 1;
  }
  desc = afterDesc.slice(blockStart, blockEnd).trim();
} else {
  const inline = fm.match(/^description:\s*(.+)$/m);
  if (inline) desc = inline[1].trim();
}

const dir = path.basename(path.dirname(p));
if (name !== dir) { console.error(`NAME != DIR: name=${name} dir=${dir}`); process.exit(1); }
if (!desc) { console.error(`NO DESCRIPTION: ${p}`); process.exit(1); }
if (desc.length > 1024) { console.error(`DESCRIPTION TOO LONG (${desc.length}): ${p}`); process.exit(1); }
console.log(`OK ${name} (description ${desc.length} chars)`);