import { expect, it } from 'vitest';
import { mkdtempSync, mkdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { collectEntryPages } from '../src/lib/approvedEntries.mjs';
import { syncApprovedCatalog } from '../scripts/syncApprovedCatalog.js';
import { entries } from '../src/data';

it('loads approved entries beyond the first 1,000 records', async () => {
  const rows = Array.from({ length: 1047 }, (_, i) => ({ ...entries[0], name: String(i) }));
  const all = await collectEntryPages(async (offset, limit) => rows.slice(offset, offset + limit));
  expect(all).toEqual(rows);
});

it('publishes approved additions once in both formats and preserves filters', () => {
  const root = mkdtempSync(join(tmpdir(), 'catalog-'));
  try {
    mkdirSync(join(root, 'src'));
    mkdirSync(join(root, 'public'));
    const ts = join(root, 'src/data.ts');
    const json = join(root, 'public/data.json');
    const initial = [entries[0]];
    const filters = 'export const typeFilters = ["All"];';
    writeFileSync(ts, 'export const entries: Entry[] = ' + JSON.stringify(initial, null, 2) + ';\n' + filters);
    writeFileSync(json, JSON.stringify({ entries: initial, typeFilters: ['All'] }));
    const model = { ...entries[0], name: 'Example Model', type: 'Model', approved: true, submitted_by: 'private' };
    const remote = [...initial, model, model, { ...model, name: 'Pending', approved: false }];
    expect(syncApprovedCatalog(root, initial, remote)).toBe(1);
    const result = JSON.parse(readFileSync(json, 'utf8'));
    expect(result.entries).toHaveLength(2);
    expect(result.entries[1].name).toBe(model.name);
    expect(result.entries[1]).not.toHaveProperty('submitted_by');
    expect(result.typeFilters).toEqual(['All']);
    expect(readFileSync(ts, 'utf8')).toBe('export const entries: Entry[] = ' + JSON.stringify(result.entries, null, 2) + ';\n' + filters);
    expect(syncApprovedCatalog(root, result.entries, remote)).toBe(0);
  } finally {
    rmSync(root, { recursive: true, force: true });
  }
});
