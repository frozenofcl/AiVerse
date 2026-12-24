import fs from 'node:fs';
import path from 'node:path';
import { canonicalEntryKey, sanitizeAndDeduplicateCatalog } from '../src/lib/catalogCleanupCore.mjs';

export function syncApprovedCatalog(root, existing, remote) {
  const keys = new Set(existing.map(entry => canonicalEntryKey(entry.name)));
  const types = new Set(['Model', 'AI', 'Framework', 'Platform', 'Dataset']);
  const candidates = remote.filter(entry => entry.approved === true &&
    types.has(entry.type) && entry.task && !keys.has(canonicalEntryKey(entry.name)));
  const additions = sanitizeAndDeduplicateCatalog(candidates)
    .filter(entry => !keys.has(canonicalEntryKey(entry.name)))
    .map(entry => {
      // Publish only catalog fields, never account or submission metadata.
      const { name, org, type, task, license, year, size, summary, description,
        architecture, usage, benchmarks, limitations, url, citations, popular } = entry;
      return {
        name, org, type, task, license, year, size, summary, description, architecture,
        usage: usage || undefined, benchmarks, limitations, url: url || undefined,
        citations: Array.isArray(citations) ? citations : [], popular: Boolean(popular), approved: true,
      };
    });
  if (!additions.length) return 0;

  const tsPath = path.join(root, 'src/data.ts');
  const jsonPath = path.join(root, 'public/data.json');
  const source = fs.readFileSync(tsPath, 'utf8');
  const catalog = JSON.parse(fs.readFileSync(jsonPath, 'utf8'));
  const entries = [...existing, ...additions];
  const pattern = /export const entries: Entry\[\] = \[[\s\S]*?\r?\n\];/;
  if (!pattern.test(source)) throw new Error('Cannot locate entries in src/data.ts');
  const updated = source.replace(pattern, () =>
    `export const entries: Entry[] = ${JSON.stringify(entries, null, 2)};`);
  fs.writeFileSync(tsPath, updated);
  fs.writeFileSync(jsonPath, JSON.stringify({ ...catalog, entries }, null, 2));
  return additions.length;
}
