// Quoka Ad API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node ad.mjs

const params = new URLSearchParams({
  "query": "https://www.quoka.de/anzeigen/sport-wellness/sport-fitness/wassersport/boote/motorboote/anzeige/motorboot-sloep-schaluppe-konsolenboot-mit-15-ps-motor/74e9d4633d127374ee10f5dd5e63g630.html",
});

const response = await fetch(`https://api.piloterr.com/v2/quoka/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
