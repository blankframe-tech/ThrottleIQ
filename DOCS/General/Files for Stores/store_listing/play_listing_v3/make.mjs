// Play Store phone screenshots: real app screens in a phone frame on a biker-styled
// background (asphalt grain, lane lines, tyre tread, the owner's own ride photos).
// Run: node make.mjs   -> screenshots_en/*.jpg, 1080x1920 (9:16), JPEG so no alpha channel.
// Needs: Playwright from systems/0_tools/playwright (or PW_DIR), network for Google Fonts.
// Source screens are iPhone captures (1179x2556); the iOS status bar is cropped off and an
// Android one drawn instead. Photo backgrounds (bg_*.png) are crops of those screens.
import { createRequire } from 'node:module';
import { writeFileSync, mkdirSync, existsSync, mkdtempSync, readdirSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';
import { tmpdir } from 'node:os';

const HERE = dirname(fileURLToPath(import.meta.url));
const PW = process.env.PW_DIR || `${process.env.HOME}/Everything/dev/systems/0_tools/playwright`;
const { chromium } = createRequire(`${PW}/package.json`)('playwright');
const SRC = process.env.SRC || join(HERE, 'source');
const OUT = process.env.OUT || join(HERE, 'screenshots_en');
const W = 1080, H = 1920;
const LIME = '#C8FF3D', MAGENTA = '#D633FF';

// Every claim below is visible on the screen it sits over.
const SLIDES = [
  { file: '01_record', tag: 'RECORD', h1: 'Hold.', h2: 'Ride.', sub: 'Every ride logged: distance, speed and how smooth you rode.',
    screen: 'record.png', time: '7:22', bg: 'bg_xpulse_shutter.png', tilt: -3 },
  { file: '02_feed', tag: 'SHARE', h1: 'Ride it.', h2: 'Post it.', sub: 'Your route, your photos and your numbers in one post.',
    screen: 'feed_brahmanbaria.png', time: '7:20', bg: 'bg_roadside.png', tilt: 3 },
  { file: '03_analytics', tag: 'ANALYTICS', h1: 'Know how', h2: 'you ride.', sub: 'Speed, distance, ride time and your rider level.',
    screen: 'analytics_charts.png', time: '7:22', back: { screen: 'journey.png', time: '7:22' }, accent: MAGENTA },
  { file: '04_garage', tag: 'GARAGE', h1: 'Every bike.', h2: 'Every service.', sub: 'Kilometres, rides and the next job due, per bike.',
    screen: 'garage.png', time: '7:23', bg: 'bg_yamaha.png', tilt: -3 },
  { file: '05_places', tag: 'PLACES', h1: 'Fuel. Garages.', h2: 'Nearby.', sub: 'Verified pumps and garages, with directions and a call button.',
    screen: 'places.png', time: '7:22', tilt: 3 },
  { file: '06_crew', tag: 'CREW', h1: 'Ride with', h2: 'your people.', sub: 'Follow riders and see where your friends rode.',
    screen: 'feed_dawat.png', time: '7:20', bg: 'bg_rain.png', back: { screen: 'people.png', time: '7:21' } },
  { file: '07_forums', tag: 'FORUMS', h1: 'Ask riders', h2: 'who know.', sub: 'Bike help and riding tips, in English and বাংলা.',
    screen: 'forums.png', time: '7:22', tilt: -3, accent: MAGENTA },
];

const url = (f) => pathToFileURL(join(SRC, f)).href;
const grain = `url("data:image/svg+xml;utf8,${encodeURIComponent(
  '<svg xmlns="http://www.w3.org/2000/svg" width="300" height="300"><filter id="n"><feTurbulence type="fractalNoise" baseFrequency="0.9" numOctaves="3" stitchTiles="stitch"/><feColorMatrix values="0 0 0 0 1  0 0 0 0 1  0 0 0 0 1  0 0 0 0.55 0"/></filter><rect width="300" height="300" filter="url(#n)"/></svg>')}")`;

const statusBar = (time) => `<div class="sb"><span>${time}</span><i class="hole"></i>
  <svg width="74" height="22" viewBox="0 0 74 22"><g fill="#F4F4F4"><rect x="0" y="14" width="4" height="7" rx="1"/><rect x="7" y="10" width="4" height="11" rx="1"/><rect x="14" y="6" width="4" height="15" rx="1"/><rect x="21" y="2" width="4" height="19" rx="1"/>
  <rect x="38" y="4" width="30" height="15" rx="3" fill="none" stroke="#F4F4F4" stroke-width="2"/><rect x="41" y="7" width="22" height="9" rx="1.5"/><rect x="69.5" y="9" width="2.5" height="5" rx="1"/></g></svg></div>`;

const phone = (p, cls) => `<div class="phone ${cls}"><div class="screen">${statusBar(p.time)}
  <div class="shot" style="background-image:url('${url(p.screen)}')"></div></div></div>`;

function html(s) {
  const acc = s.accent || LIME;
  const bg = s.bg && existsSync(join(SRC, s.bg)) ? `<div class="photo" style="background-image:url('${url(s.bg)}')"></div>` : '';
  const phones = s.back
    ? phone(s.back, 'back') + phone(s, 'front')
    : phone(s, 'solo" style="--tilt:' + (s.tilt || 0) + 'deg');
  return `<!doctype html><html><head><meta charset="utf-8">
<link rel="preconnect" href="https://fonts.gstatic.com">
<link href="https://fonts.googleapis.com/css2?family=Barlow+Condensed:ital,wght@1,800&family=Barlow:wght@500;600&family=IBM+Plex+Mono:wght@600&family=Noto+Sans+Bengali:wght@500&display=block" rel="stylesheet">
<style>
*{margin:0;box-sizing:border-box}
body{width:${W}px;height:${H}px;overflow:hidden;background:#0D0D0D;position:relative;font-family:Barlow,'Noto Sans Bengali',sans-serif;--acc:${acc}}
.photo{position:absolute;inset:-40px;background-size:cover;background-position:center;filter:grayscale(1) contrast(1.25) brightness(.5) blur(5px)}
.fade{position:absolute;inset:0;background:linear-gradient(#0D0D0D 0%,rgba(13,13,13,.92) 24%,rgba(13,13,13,.45) 52%,rgba(13,13,13,.75) 100%)}
.road{position:absolute;left:50%;top:-300px;width:560px;height:2600px;margin-left:-280px;transform:rotate(-14deg);
  background:linear-gradient(90deg,transparent 0 6px,rgba(244,244,244,.16) 6px 12px,transparent 12px calc(100% - 12px),rgba(244,244,244,.16) calc(100% - 12px) calc(100% - 6px),transparent 0),
  rgba(255,255,255,.025)}
.road::after{content:'';position:absolute;left:50%;top:0;bottom:0;width:10px;margin-left:-5px;
  background:repeating-linear-gradient(var(--acc) 0 90px,transparent 90px 170px);opacity:.55}
.tread{position:absolute;width:130px;height:2700px;top:-400px;opacity:.045;
  background:repeating-linear-gradient(45deg,#fff 0 10px,transparent 10px 30px),repeating-linear-gradient(-45deg,#fff 0 10px,transparent 10px 30px)}
.t1{left:40px;transform:rotate(18deg)} .t2{right:-10px;transform:rotate(-24deg)}
.grain{position:absolute;inset:0;background:${grain};opacity:.13;mix-blend-mode:overlay}
.glow{position:absolute;left:50%;top:1180px;width:900px;height:700px;margin-left:-450px;
  background:radial-gradient(closest-side,color-mix(in srgb,var(--acc) 32%,transparent),transparent);filter:blur(30px)}
.streak{position:absolute;height:4px;border-radius:2px;background:linear-gradient(90deg,transparent,var(--acc))}
.copy{position:absolute;left:84px;right:84px;top:92px}
.tag{display:inline-flex;align-items:center;gap:14px;border:3px solid var(--acc);border-radius:12px;padding:8px 18px 7px;
  font:600 25px 'IBM Plex Mono',monospace;letter-spacing:5px;color:var(--acc)}
.tag b{width:12px;height:12px;border-radius:50%;background:var(--acc)}
h1{margin-top:30px;font:italic 800 136px/0.86 'Barlow Condensed',sans-serif;text-transform:uppercase;letter-spacing:-1px;color:#F4F4F4}
h1 em{display:block;font-style:inherit;color:var(--acc)}
p{margin-top:28px;font-size:37px;line-height:1.28;font-weight:500;color:#B8B8B8;max-width:880px}
.phone{position:absolute;width:600px;padding:12px;border-radius:72px;background:#050505;
  box-shadow:0 0 0 2px #3a3a3a,0 0 0 5px #121212,0 50px 120px rgba(0,0,0,.85)}
.screen{border-radius:60px;overflow:hidden;background:#0D0D0D}
.sb{height:46px;display:flex;align-items:center;justify-content:space-between;padding:0 40px 0 46px;position:relative;
  font:600 23px Barlow,sans-serif;color:#F4F4F4}
.hole{position:absolute;left:50%;top:11px;width:24px;height:24px;margin-left:-12px;border-radius:50%;background:#000;box-shadow:0 0 0 3px #1b1b1b}
.shot{width:100%;aspect-ratio:1179/2406;background-size:cover;background-position:50% 100%}
.solo{left:240px;top:600px;transform:rotate(var(--tilt))}
.front{left:150px;top:640px;transform:rotate(-4deg);z-index:2}
.back{left:430px;top:520px;transform:rotate(7deg) scale(.86);filter:brightness(.6)}
</style></head><body>
${bg}<div class="fade"></div><div class="road"></div><div class="tread t1"></div><div class="tread t2"></div>
<div class="glow"></div><div class="grain"></div>
<i class="streak" style="left:0;top:1010px;width:230px"></i><i class="streak" style="left:0;top:1046px;width:150px;opacity:.6"></i>
<i class="streak" style="right:0;top:1500px;width:200px;transform:scaleX(-1)"></i>
<div class="copy"><div class="tag"><b></b>${s.tag}</div><h1>${s.h1}<em>${s.h2}</em></h1><p>${s.sub}</p></div>
${phones}
</body></html>`;
}

mkdirSync(OUT, { recursive: true });
const tmp = mkdtempSync(join(tmpdir(), 'tiq-shots-'));
// Playwright's own build if installed, else the newest cached chromium-NNNN (same rule as 0_tools/playwright/launch.js).
const CACHE = `${process.env.HOME}/Library/Caches/ms-playwright`;
const cached = existsSync(CACHE) && readdirSync(CACHE).filter((d) => /^chromium-\d+$/.test(d)).sort((a, b) => b.split('-')[1] - a.split('-')[1])[0];
const executablePath = process.env.PW_CHROME || (existsSync(chromium.executablePath()) || !cached ? undefined
  : `${CACHE}/${cached}/chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing`);
const browser = await chromium.launch({ executablePath });
const page = await browser.newPage({ viewport: { width: W, height: H } });
for (const s of SLIDES) {
  for (const f of [s.screen, s.back?.screen].filter(Boolean))
    if (!existsSync(join(SRC, f))) throw new Error(`missing source screen: ${join(SRC, f)}`);
  const file = join(tmp, `${s.file}.html`);
  writeFileSync(file, html(s));
  await page.goto(pathToFileURL(file).href, { waitUntil: 'networkidle' });
  await page.evaluate(() => document.fonts.ready);
  await page.screenshot({ path: join(OUT, `${s.file}.jpg`), type: 'jpeg', quality: 92 });
  console.log(s.file);
}
await browser.close();
