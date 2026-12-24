export async function collectEntryPages(fetchPage) {
  const entries = [];
  const pageSize = 1000;
  while (true) {
    const data = await fetchPage(entries.length, pageSize);
    entries.push(...data);
    if (data.length < pageSize) return entries;
  }
}
