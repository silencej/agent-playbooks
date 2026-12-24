import { existsSync, lstatSync, readFileSync, statSync, writeFileSync } from 'node:fs';
import { join, resolve } from 'node:path';

const projectPath = process.argv[2];
if (!projectPath) throw new Error('Provide the project directory as PROJECT_DIR.');

const projectDir = resolve(projectPath);
if (!existsSync(projectDir) || !statSync(projectDir).isDirectory()) {
  throw new Error(`Project directory does not exist: ${projectDir}`);
}

const makefilePath = join(projectDir, 'Makefile');
const startMarker = '# BEGIN ODOO SKILL';
const endMarker = '# END ODOO SKILL';
const block = [
  startMarker,
  'ODOO_SKILL_DIR ?= $(HOME)/.agents/skills/ap-odoo',
  'include $(ODOO_SKILL_DIR)/Makefile',
  endMarker,
].join('\n');

let makefileEntry;
try {
  makefileEntry = lstatSync(makefilePath);
} catch (error) {
  if (error.code !== 'ENOENT') throw error;
}

if (makefileEntry?.isSymbolicLink()) {
  throw new Error(`Refusing to modify symlinked Makefile: ${makefilePath}`);
}

if (!makefileEntry) {
  writeFileSync(makefilePath, `${block}\n`, { mode: 0o644 });
  console.log(`Created ${makefilePath} with Odoo skill targets.`);
} else {
  const current = readFileSync(makefilePath, 'utf8');
  const hasStart = current.includes(startMarker);
  const hasEnd = current.includes(endMarker);

  if (hasStart && hasEnd) {
    const start = current.indexOf(startMarker);
    const end = current.indexOf(endMarker, start + startMarker.length);
    const section = current.slice(start, end);
    if (end < 0 || !/^\s*include\s+\$\(ODOO_SKILL_DIR\)\/Makefile\s*$/m.test(section)) {
      throw new Error(`The Odoo skill block in ${makefilePath} is incomplete; inspect it manually.`);
    }
    console.log(`Odoo skill Makefile block already exists in ${makefilePath}.`);
  } else if (hasStart || hasEnd) {
    throw new Error(`Found an incomplete Odoo skill block in ${makefilePath}; inspect and repair it manually.`);
  } else if (/^\s*include\s+\$\(ODOO_SKILL_DIR\)\/Makefile\s*$/m.test(current)) {
    console.log(`Odoo skill Makefile is already included in ${makefilePath}.`);
  } else {
    const separator = current.length === 0 || current.endsWith('\n') ? '' : '\n';
    writeFileSync(makefilePath, `${current}${separator}\n${block}\n`);
    console.log(`Added Odoo skill targets to ${makefilePath}.`);
  }
}
