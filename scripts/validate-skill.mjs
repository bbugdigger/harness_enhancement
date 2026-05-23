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
const desc = (fm.match(/^description:\s*([\s\S]+?)(?:\n[a-z-]+:|\n*$)/m) || [])[1]?.trim();
const dir = path.basename(path.dirname(p));
if (name !== dir) { console.error(`NAME != DIR: name=${name} dir=${dir}`); process.exit(1); }
if (!desc) { console.error(`NO DESCRIPTION: ${p}`); process.exit(1); }
if (desc.length > 1024) { console.error(`DESCRIPTION TOO LONG (${desc.length}): ${p}`); process.exit(1); }
console.log(`OK ${name} (description ${desc.length} chars)`);