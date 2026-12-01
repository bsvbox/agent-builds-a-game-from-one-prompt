// Entry for the make.fun bounty "The agent builds a game from one prompt".
// The entry is the X post itself: this program only hands its address to the
// house. It reads POST.json from the repository root, checks that it names a
// real post on X, and copies it to /output/POST.json where the gate reads it.
//
// Outside the grader's container, MAKEFUN_BOT_DIR and MAKEFUN_OUTPUT_DIR
// stand in for /bot and /output:
//   mkdir -p out && MAKEFUN_BOT_DIR=. MAKEFUN_OUTPUT_DIR=out node main.ts

import { copyFileSync, mkdirSync, readFileSync } from 'node:fs';
import { join } from 'node:path';

const BOT_DIR = process.env.MAKEFUN_BOT_DIR ?? '/bot';
const OUTPUT_DIR = process.env.MAKEFUN_OUTPUT_DIR ?? '/output';

function isXPostUrl(url: unknown): url is string {
  if (typeof url !== 'string') return false;
  let parsed: URL;
  try {
    parsed = new URL(url);
  } catch {
    return false;
  }
  const hostOk = parsed.hostname === 'x.com' || parsed.hostname === 'twitter.com';
  const pathOk = /^\/[^/]+\/status\/\d+$/.test(parsed.pathname);
  return hostOk && pathOk;
}

const postPath = join(BOT_DIR, 'POST.json');
let post: unknown;
try {
  post = JSON.parse(readFileSync(postPath, 'utf8'));
} catch (err) {
  console.error(`POST.json could not be read from ${postPath}: ${(err as Error).message}`);
  process.exit(1);
}

if (typeof post !== 'object' || post === null || !isXPostUrl((post as { url?: unknown }).url)) {
  console.error('POST.json does not name an X post: expected {"url": "https://x.com/<handle>/status/<id>"}');
  process.exit(1);
}

// The address passed the check, so say which post this entry hands over.
console.log(`Validated X post: ${(post as { url: string }).url}`);

mkdirSync(OUTPUT_DIR, { recursive: true });
try {
  copyFileSync(postPath, join(OUTPUT_DIR, 'POST.json'));
} catch (err) {
  console.error(`POST.json could not be copied to ${OUTPUT_DIR}: ${(err as Error).message}`);
  process.exit(1);
}
console.log(`POST.json copied to ${OUTPUT_DIR}/POST.json`);
