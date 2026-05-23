// Validate every skills/*/SKILL.md and prompts/*.md has required frontmatter.
import fs from "node:fs";
import path from "node:path";
import { execFileSync } from "node:child_process";
let fail = 0;
const skillsDir = "skills";
if (fs.existsSync(skillsDir)) {
  for (const d of fs.readdirSync(skillsDir)) {
    const sp = path.join(skillsDir, d, "SKILL.md");
    if (fs.existsSync(sp)) {
      try { execFileSync("node", ["scripts/validate-skill.mjs", sp], { stdio: "inherit" }); }
      catch { fail++; }
    }
  }
}
const promptsDir = "prompts";
if (fs.existsSync(promptsDir)) {
  for (const f of fs.readdirSync(promptsDir).filter(f => f.endsWith(".md"))) {
    const t = fs.readFileSync(path.join(promptsDir, f), "utf8");
    if (!/^---\n[\s\S]*?description:\s*\S/m.test(t)) { console.error(`PROMPT MISSING description: ${f}`); fail++; }
    else console.log(`OK prompt ${f}`);
  }
}
process.exit(fail ? 1 : 0);