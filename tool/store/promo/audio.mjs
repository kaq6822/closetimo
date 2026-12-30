// 소개 영상의 음악과 효과음을 코드로 합성한다(음원·샘플을 쓰지 않아 저작권 문제가 없다).
// 120BPM: 한 박 0.5초, 한 마디 2초. 효과음 시각은 promo.html의 장면 시각과 맞춘다.
import { writeFileSync } from 'node:fs';

const SR = 48000, TAU = Math.PI * 2;
const hz = (m) => 440 * 2 ** ((m - 69) / 12);

export function renderAudio(path, length) {
  const N = Math.ceil(SR * length);
  const bus = () => [new Float32Array(N), new Float32Array(N)];
  const music = bus(), drums = bus(), fx = bus(), wet = bus();
  let seed = 7;
  const noise = () => ((seed = (seed * 1664525 + 1013904223) >>> 0) / 2 ** 31) - 1;

  // 휴대폰 스피커에서도 멜로디가 들리도록 저음보다 중고음을 키운 배합.
  const MIX = { mallet: 1.8, keys: 1.6, pad: 1.2, bass: 0.62, kick: 0.72, clap: 1.4, hat: 1.7 };

  /** 시각 at부터 dur초 동안 f(초)를 더한다. pan -1~1, send는 잔향 양. */
  function add(to, at, dur, f, { gain = 1, pan = 0, send = 0 } = {}) {
    const s = Math.round(at * SR), n = Math.min(N - s, Math.round(dur * SR));
    const l = gain * Math.cos(((pan + 1) * Math.PI) / 4), r = gain * Math.sin(((pan + 1) * Math.PI) / 4);
    for (let i = 0; i < n; i++) {
      const edge = Math.min(1, (n - i) / 240), v = f(i / SR) * edge;
      to[0][s + i] += v * l; to[1][s + i] += v * r;
      if (send) { wet[0][s + i] += v * l * send; wet[1][s + i] += v * r * send; }
    }
  }
  const mallet = (at, m, gain = 0.2, pan = 0) => { const f = hz(m); add(music, at, 1.1, (t) => Math.min(1, t * 500) * (Math.sin(TAU * f * t) * Math.exp(-5 * t) + 0.35 * Math.sin(TAU * f * 3.93 * t) * Math.exp(-18 * t) + 0.12 * Math.sin(TAU * f * 9.2 * t) * Math.exp(-45 * t)), { gain: gain * MIX.mallet, pan, send: 0.35 }); };
  const keys = (at, m, dur, gain, pan) => { const f = hz(m); add(music, at, dur + 0.5, (t) => Math.min(1, t * 200) * Math.exp(-1.6 * t) * Math.min(1, Math.max(0, (dur + 0.5 - t) * 3)) * Math.sin(TAU * f * t + 1.3 * Math.exp(-4 * t) * Math.sin(TAU * f * t) + 0.25 * Math.exp(-12 * t) * Math.sin(TAU * f * 7 * t)), { gain: gain * MIX.keys, pan, send: 0.25 }); };
  const pad = (at, m, dur, gain, pan) => { const f = hz(m); add(music, at, dur + 0.6, (t) => Math.min(1, t * 2.5) * Math.min(1, Math.max(0, (dur + 0.6 - t) / 0.6)) * (Math.sin(TAU * f * 1.002 * t) + Math.sin(TAU * f * 0.998 * t + 1) + 0.3 * Math.sin(TAU * f * 2 * t)) * 0.4, { gain: gain * MIX.pad, pan, send: 0.4 }); };
  const bass = (at, m, dur, gain = 0.34) => { const f = hz(m); add(music, at, dur, (t) => Math.min(1, t * 150) * Math.exp(-1.5 * t) * Math.tanh(1.6 * (Math.sin(TAU * f * t) + 0.3 * Math.sin(TAU * f * 2 * t))), { gain: gain * MIX.bass }); };
  const kicks = [];
  const kick = (at, gain = 0.75) => { kicks.push(at); add(drums, at, 0.32, (t) => Math.sin(TAU * (48 * t + 5.2 * (1 - Math.exp(-26 * t)))) * Math.exp(-11 * t), { gain: gain * MIX.kick }); };
  const clap = (at, gain = 0.3) => { let a = 0, b = 0; add(drums, at, 0.25, (t) => { const x = noise(); a += 0.42 * (x - a); b += 0.1 * (a - b); const e = t < 0.022 ? Math.exp(-160 * (t % 0.011)) : Math.exp(-22 * (t - 0.022)); return (a - b) * e; }, { gain: gain * MIX.clap, send: 0.3 }); };
  const hat = (at, gain = 0.07, pan = 0.25) => { let p = 0; add(drums, at, 0.07, (t) => { const x = noise(), y = x - p; p = x; return y * Math.exp(-70 * t); }, { gain: gain * MIX.hat, pan }); };
  const crash = (at, gain = 0.12) => { let p = 0; add(drums, at, 1.8, (t) => { const x = noise(), y = x - p; p = x; return y * Math.exp(-2.8 * t); }, { gain, send: 0.3 }); };

  // 효과음
  const pop = (at, m = 76, pan = 0, gain = 0.2) => { let ph = 0; add(fx, at, 0.14, (t) => { ph += (hz(m) * (1 + 0.9 * Math.exp(-45 * t))) / SR; return Math.sin(TAU * ph) * Math.exp(-28 * t) * Math.min(1, t * 900); }, { gain, pan, send: 0.2 }); };
  const tap = (at) => { let a = 0; add(fx, at, 0.06, (t) => { a += 0.5 * (noise() - a); return (a * Math.exp(-130 * t) + 0.7 * Math.sin(TAU * 1150 * t) * Math.exp(-85 * t)) * Math.min(1, t * 2000); }, { gain: 0.34, send: 0.12 }); };
  /** 대역이 오르내리는 바람 소리. mid 시점에 가장 크다. */
  const whoosh = (at, dur, lo, hi, gain = 0.3, from = -0.6, to = 0.6) => {
    let low = 0, band = 0;
    const s = Math.round(at * SR), n = Math.min(N - s, Math.round(dur * SR));
    for (let i = 0; i < n; i++) {
      const p = i / n, e = Math.sin(Math.PI * p) ** 2, w = 2 * Math.sin((Math.PI * (lo + (hi - lo) * e)) / SR);
      low += w * band; band += w * (noise() - low - 0.7 * band);
      const v = band * e * gain, pan = from + (to - from) * p;
      fx[0][s + i] += v * Math.cos(((pan + 1) * Math.PI) / 4); fx[1][s + i] += v * Math.sin(((pan + 1) * Math.PI) / 4);
      wet[0][s + i] += v * 0.12; wet[1][s + i] += v * 0.12;
    }
  };
  const bell = (at, m, gain = 0.12, pan = 0) => { const f = hz(m); add(fx, at, 1.6, (t) => Math.min(1, t * 900) * (Math.sin(TAU * f * t) * Math.exp(-3.5 * t) + 0.4 * Math.sin(TAU * f * 2.76 * t) * Math.exp(-8 * t)), { gain, pan, send: 0.5 }); };

  // 화성: Fmaj7 – Am7 – Dm7 – Bbmaj7(add9)
  const chords = [[53, 57, 60, 64], [52, 57, 60, 67], [53, 57, 62, 65], [53, 58, 62, 69]], roots = [41, 45, 38, 46];
  // 도입: 옷이 하나씩 나올 때 마림바가 한 음씩 오른다.
  [65, 69, 72, 76, 77, 81, 84, 88].forEach((m, i) => { mallet(i * 0.25, m, 0.2, (i % 2 ? 1 : -1) * 0.45); pop(i * 0.25, 69 + i, (i % 2 ? 1 : -1) * 0.5, 0.11); });
  [72, 76, 79, 81].forEach((m, i) => mallet(2 + i * 0.25, m, 0.15, 0.2));
  pad(0, 53, 3.4, 0.05, -0.4); pad(0, 60, 3.4, 0.05, 0.4); pad(0, 64, 3.4, 0.04, 0);
  for (let i = 0; i < 6; i++) hat(0.5 + i * 0.5, 0.05);
  whoosh(3.0, 1.0, 250, 5200, 0.55, 0, 0);
  for (let i = 0; i < 8; i++) clap(3 + i * 0.125, 0.03 + i * 0.014);
  // 로고
  kick(4, 0.95); crash(4, 0.13); bass(4, 41, 1.6, 0.4);
  [53, 57, 60, 64, 67].forEach((m, i) => { keys(4, m, 1.6, 0.13, (i - 2) * 0.25); bell(4 + i * 0.09, m + 24, 0.07, (i - 2) * 0.3); });
  [77, 81, 84, 89].forEach((m, i) => mallet(4.6 + i * 0.125, m, 0.17, (i - 1.5) * 0.3));
  // 본편 6~26초: 드럼·베이스·건반·마림바
  const lead = [[84, 0], [81, 0.75], [79, 1.25], [76, 1.5]], lead2 = [[76, 0], [79, 0.5], [81, 0.75], [84, 1.25], [88, 1.5]];
  for (let bar = 0; bar < 10; bar++) {
    const t = 6 + bar * 2, c = chords[bar % 4], r = roots[bar % 4], full = bar >= 2, last = bar === 9;
    for (let b = 0; b < 4; b++) {
      if (!(last && b > 1)) kick(t + b * 0.5, b % 2 ? 0.6 : 0.75);
      if (b % 2) clap(t + b * 0.5, 0.27);
      hat(t + b * 0.5 + 0.25, 0.1);
      if (full) { hat(t + b * 0.5 + 0.125, 0.035, -0.3); hat(t + b * 0.5 + 0.375, 0.035, -0.3); }
    }
    for (const [o, d, up] of [[0, 0.42, 0], [0.75, 0.22, 0], [1, 0.2, 12], [1.5, 0.4, 0]]) bass(t + o, r + up, d);
    c.forEach((m, i) => { for (const o of [0, 0.75, 1.5]) keys(t + o, m + 12, 0.28, 0.062, (i - 1.5) * 0.35); pad(t, m, 2, full ? 0.035 : 0.022, (i - 1.5) * 0.5); });
    const arp = [0, 2, 1, 3, 2, 1, 3, 2];
    arp.forEach((k, i) => mallet(t + i * 0.25, c[k] + 24, i % 2 ? 0.05 : 0.075, i % 2 ? 0.55 : -0.55));
    if (full) (bar % 2 ? lead2 : lead).forEach(([m, o]) => mallet(t + o, m, 0.13, 0.05));
  }
  for (let i = 0; i < 8; i++) clap(25 + i * 0.125, 0.05 + i * 0.022);
  // 마무리
  for (const [t, c, r] of [[26, chords[0], 41], [28, chords[3], 46]]) {
    crash(t, 0.11); bass(t, r, 1.8, 0.38);
    for (let b = 0; b < 4; b++) { kick(t + b * 0.5, 0.65); if (b % 2) clap(t + b * 0.5, 0.25); hat(t + b * 0.5 + 0.25, 0.09); }
    c.forEach((m, i) => { keys(t, m + 12, 1.7, 0.1, (i - 1.5) * 0.35); pad(t, m, 2, 0.045, (i - 1.5) * 0.5); });
    [84, 88, 91, 88, 84, 81, 84, 88].forEach((m, i) => mallet(t + i * 0.25, m, 0.12, i % 2 ? 0.4 : -0.4));
  }
  [41, 53, 60, 64, 67, 72].forEach((m, i) => keys(30, m, 0.9, 0.15, (i - 2.5) * 0.2)); kick(30, 0.8); mallet(30, 89, 0.18); bell(30, 96, 0.06);

  // 장면 전환과 앱 동작
  for (const [t, a, b] of [[5.65, 0.5, 0.5], [10.85, 0.7, -0.7], [15.85, -0.7, 0.7], [20.85, 0.7, -0.7], [25.7, -0.5, 0.3]]) whoosh(t, 0.85, 220, 3600, 0.42, a, b);
  for (const t of [7.5, 8, 9, 11, 16, 21, 22.5, 23.5]) tap(t);
  whoosh(7.52, 0.5, 500, 3000, 0.16, 0.5, -0.7); whoosh(8.02, 0.5, 500, 3000, 0.16, 0.5, -0.4);
  pop(9.05, 81, -0.6); pop(9.17, 86, -0.2);
  for (let i = 0; i < 6; i++) pop(11.45 + i * 0.09, 72 + [0, 4, 7, 9, 12, 16][i], 0.1 + i * 0.13, 0.1);
  pop(17, 74, 0); pop(17.5, 79, 0, 0.24); pop(18.5, 84, 0, 0.24);
  for (let i = 0; i < 3; i++) pop(21.5 + i * 0.25, 72 + i * 4, i * 0.35, 0.16);
  [84, 88, 91, 96].forEach((m, i) => bell(23.55 + i * 0.09, m, 0.09, i * 0.25 - 0.3));
  for (let i = 0; i < 16; i++) { const at = 23.6 + i * 0.1 + (noise() + 1) * 0.04, up = 500 + (noise() + 1) * 500; let ph = 0; add(fx, at, 0.09, (t) => { ph += (up * (1 + 9 * t)) / SR; return Math.sin(TAU * ph) * Math.sin(Math.PI * Math.min(1, t / 0.09)); }, { gain: 0.05, pan: noise() * 0.7, send: 0.3 }); }
  for (let i = 0; i < 8; i++) pop(26.35 + i * 0.07, 69 + i * 2, (i % 2 ? 1 : -1) * 0.5, 0.08);

  // 잔향: 빗살 필터 4개 + 전역 통과 2개
  const room = [0, 1].map((c) => {
    const o = new Float32Array(N);
    for (const d of [1687, 1601, 2053, 2251]) { const L = d + c * 37, b = new Float32Array(L); let lp = 0; for (let i = 0, k = 0; i < N; i++) { const y = b[k]; lp += 0.45 * (y - lp); b[k] = wet[c][i] + lp * 0.8; o[i] += y * 0.25; k = (k + 1) % L; } }
    for (const L of [556 + c * 19, 225 + c * 11]) { const b = new Float32Array(L); for (let i = 0, k = 0; i < N; i++) { const y = b[k], x = o[i]; b[k] = x + y * 0.5; o[i] = y - x * 0.5; k = (k + 1) % L; } }
    return o;
  });
  // 킥이 칠 때 음악을 살짝 눌러 박자를 살린다.
  const duck = new Float32Array(N).fill(1);
  for (const k of kicks) for (let i = 0, s = Math.round(k * SR); i < SR * 0.25 && s + i < N; i++) duck[s + i] = Math.min(duck[s + i], 0.6 + 0.4 * (i / (SR * 0.25)));

  const pcm = Buffer.alloc(44 + N * 4);
  pcm.write('RIFF', 0); pcm.writeUInt32LE(36 + N * 4, 4); pcm.write('WAVEfmt ', 8); pcm.writeUInt32LE(16, 16); pcm.writeUInt16LE(1, 20); pcm.writeUInt16LE(2, 22);
  pcm.writeUInt32LE(SR, 24); pcm.writeUInt32LE(SR * 4, 28); pcm.writeUInt16LE(4, 32); pcm.writeUInt16LE(16, 34); pcm.write('data', 36); pcm.writeUInt32LE(N * 4, 40);
  for (let i = 0; i < N; i++) {
    const fade = Math.min(1, (N - i) / (SR * 0.7));
    for (const c of [0, 1]) {
      const v = Math.tanh(0.85 * (music[c][i] * duck[i] + drums[c][i] + fx[c][i] + room[c][i])) * fade;
      pcm.writeInt16LE(Math.round(v * 32000), 44 + i * 4 + c * 2);
    }
  }
  writeFileSync(path, pcm);
}
