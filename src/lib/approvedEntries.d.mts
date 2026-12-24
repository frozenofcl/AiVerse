import type { Entry } from '../types';

export declare function collectEntryPages(
  fetchPage: (offset: number, limit: number) => Promise<Entry[]>
): Promise<Entry[]>;
