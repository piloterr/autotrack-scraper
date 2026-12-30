// AutoTrack Ad API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node ad.mjs

const params = new URLSearchParams({
  "query": "https://www.autotrack.nl/a/volkswagen-polo-1-2-easyline-benzine-blauw-cat_ma74gr100099ge175va3919mt271tr480900-d041bdc1-f5e9-4c14-8c28-a6d96278f9de",
});

const response = await fetch(`https://api.piloterr.com/v2/autotrack/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
