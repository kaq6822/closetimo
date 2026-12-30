// promo.html을 60fps로 한 장씩 그려 소개 영상을 만든다(외부 패키지 없음).
// 사용법: node tool/store/promo/render.mjs            전체 영상
//         node tool/store/promo/render.mjs 2 7.5 9     지정한 초만 이미지로 확인
//         node tool/store/promo/render.mjs audio       이미 만든 영상의 소리만 교체
import { execFileSync, spawn } from 'node:child_process';
import { existsSync, mkdirSync, mkdtempSync, readFileSync, readdirSync, renameSync, rmSync, statSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, resolve } from 'node:path';
import { pathToFileURL } from 'node:url';
import { renderAudio } from './audio.mjs';

const ROOT = resolve(import.meta.dirname, '../../..');
const RAW = join(ROOT, 'build/store/raw/android');
const WORK = join(ROOT, 'build/store/promo');
const OUT = join(ROOT, 'build/store/out/play/promo-1920x1080.mp4');
const CHROME = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome';
const FPS = 60, LENGTH = 31, WORKERS = 6;
const audioOnly = process.argv[2] === 'audio';
const stills = audioOnly ? [] : process.argv.slice(2).map(Number);
const ff = (...a) => execFileSync('ffmpeg', ['-v', 'error', '-y', ...a], { stdio: 'inherit' });

const AUDIO = ['-af', 'loudnorm=I=-14:TP=-1.5:LRA=11,aresample=48000', '-c:a', 'aac', '-b:a', '320k', '-t', `${LENGTH}`, '-movflags', '+faststart'];
const wav = join(WORK, 'music.wav');

mkdirSync(WORK, { recursive: true });
if (audioOnly) {
  renderAudio(wav, LENGTH);
  const next = join(WORK, 'audio-swap.mp4');
  ff('-i', OUT, '-i', wav, '-map', '0:v', '-map', '1:a', '-c:v', 'copy', ...AUDIO, next);
  renameSync(next, OUT);
  process.exit(0);
}

/** 녹화에서 앱을 쓰는 구간만 30fps 이미지로 뽑는다(상태 표시줄 제외). */
function extractFrames() {
  const dir = join(WORK, 'frames');
  rmSync(dir, { recursive: true, force: true });
  mkdirSync(dir, { recursive: true });
  const log = readFileSync(join(RAW, 'video.log'), 'utf8');
  const at = Object.fromEntries([...log.matchAll(/STORE_MARK (\w+) (\d+)/g)].map((m) => [m[1], m[2] / 1000]));
  const raw = join(RAW, 'raw.mp4');
  const length = +execFileSync('ffprobe', ['-v', 'error', '-show_entries', 'format=duration', '-of', 'csv=p=0', raw]);
  const start = at.home - (at.end - length) - 0.6;
  ff('-ss', start.toFixed(3), '-i', raw, '-vf',
    'fps=30,crop=1080:2322:0:78,scale=896:-2:flags=lanczos,lutrgb=r=min(val*1.012\\,255):b=min(val*1.02\\,255)',
    '-q:v', '2', join(dir, '%04d.jpg'));
  return dir;
}

async function connect(url) {
  const ws = new WebSocket(url);
  await new Promise((ok) => ws.addEventListener('open', ok, { once: true }));
  let id = 0;
  const waiting = new Map();
  ws.addEventListener('message', (e) => {
    const m = JSON.parse(e.data);
    const w = waiting.get(m.id);
    if (!w) return;
    waiting.delete(m.id);
    m.error ? w.reject(new Error(m.error.message)) : w.resolve(m.result);
  });
  ws.addEventListener('close', () => {
    for (const w of waiting.values()) w.reject(new Error('Chrome connection closed'));
    waiting.clear();
  });
  const send = (method, params = {}) => new Promise((ok, no) => {
    waiting.set(++id, { resolve: ok, reject: no });
    ws.send(JSON.stringify({ id, method, params }));
  });
  return send;
}

async function openPage(port) {
  // 가려진 탭은 그리기가 멈추므로 페이지마다 창을 따로 연다.
  const { webSocketDebuggerUrl } = await (await fetch(`http://127.0.0.1:${port}/json/version`)).json();
  const { targetId } = await (await connect(webSocketDebuggerUrl))('Target.createTarget', { url: 'about:blank', newWindow: true });
  const send = await connect(`ws://127.0.0.1:${port}/devtools/page/${targetId}`);
  const run = async (expression) => {
    const r = await send('Runtime.evaluate', { expression, awaitPromise: true, returnByValue: true });
    if (r.exceptionDetails) throw new Error(r.exceptionDetails.exception?.description ?? r.exceptionDetails.text);
    return r.result.value;
  };
  await send('Page.enable');
  await send('Emulation.setDeviceMetricsOverride', { width: 1920, height: 1080, deviceScaleFactor: 1, mobile: false });
  await send('Page.navigate', { url: pathToFileURL(join(import.meta.dirname, 'promo.html')).href });
  // about:blank의 load 이벤트와 헷갈리지 않도록 페이지가 준비됐는지 직접 묻는다.
  const until = Date.now() + 20000;
  while (!(await run("location.protocol === 'file:' && document.readyState === 'complete' && typeof seek === 'function'").catch(() => false))) {
    if (Date.now() > until) throw new Error('Promo page did not load');
    await new Promise((ok) => setTimeout(ok, 50));
  }
  return { send, run };
}

// 장면 확인은 뽑아 둔 프레임을 다시 쓰되, 녹화가 더 새것이면 다시 뽑는다.
const cached = join(WORK, 'frames/0600.jpg');
const fresh = existsSync(cached) && ['raw.mp4', 'video.log'].every((f) => statSync(join(RAW, f)).mtimeMs < statSync(cached).mtimeMs);
const frames = stills.length && fresh ? join(WORK, 'frames') : extractFrames();
const count = readdirSync(frames).length;
const profile = mkdtempSync(join(tmpdir(), 'closetimo-promo-'));
const chrome = spawn(CHROME, ['--headless=new', '--remote-debugging-port=0', `--user-data-dir=${profile}`,
  '--allow-file-access-from-files', '--hide-scrollbars', '--force-color-profile=srgb', '--no-first-run',
  '--disable-background-timer-throttling', '--disable-renderer-backgrounding', '--disable-backgrounding-occluded-windows',
  'about:blank'], { stdio: ['ignore', 'ignore', 'pipe'] });
try {
  const port = await new Promise((ok, no) => {
    let text = '';
    chrome.stderr.on('data', (d) => { text += d; const m = text.match(/127\.0\.0\.1:(\d+)/); if (m) ok(m[1]); });
    chrome.on('exit', () => no(new Error('Chrome exited early')));
  });
  const times = stills.length ? stills : Array.from({ length: FPS * LENGTH }, (_, i) => i / FPS);
  const shots = join(WORK, stills.length ? 'stills' : 'shots');
  rmSync(shots, { recursive: true, force: true });
  mkdirSync(shots, { recursive: true });
  let next = 0;
  await Promise.all(Array.from({ length: Math.min(WORKERS, times.length) }, async () => {
    const page = await openPage(port);
    await page.run(`load(${count}, ${JSON.stringify(pathToFileURL(frames).href)})`);
    while (next < times.length) {
      const i = next++;
      await page.run(`seek(${times[i]})`);
      const { data } = await page.send('Page.captureScreenshot', { format: 'jpeg', quality: 96 });
      writeFileSync(join(shots, stills.length ? `${times[i].toFixed(2).padStart(5, '0')}.jpg` : `${String(i).padStart(5, '0')}.jpg`), Buffer.from(data, 'base64'));
    }
  }));
  if (!stills.length) {
    renderAudio(wav, LENGTH);
    mkdirSync(join(OUT, '..'), { recursive: true });
    ff('-framerate', `${FPS}`, '-i', join(shots, '%05d.jpg'), '-i', wav,
      '-vf', 'scale=out_color_matrix=bt709:out_range=tv,format=yuv420p',
      '-c:v', 'libx264', '-profile:v', 'high', '-preset', 'slow', '-crf', '15',
      '-color_primaries', 'bt709', '-color_trc', 'bt709', '-colorspace', 'bt709',
      ...AUDIO, OUT);
    rmSync(shots, { recursive: true, force: true });
  }
  console.log(stills.length ? shots : OUT);
} finally {
  const running = chrome.exitCode === null && chrome.signalCode === null;
  const gone = running ? new Promise((ok) => chrome.once('exit', ok)) : null;
  chrome.kill('SIGKILL'); // 헤드리스 Chrome은 SIGTERM으로 끝나지 않을 때가 있다.
  await gone;
  rmSync(profile, { recursive: true, force: true, maxRetries: 5, retryDelay: 200 });
}
process.exit(0); // 열린 WebSocket이 종료를 막지 않게 한다.
