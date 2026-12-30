#!/usr/bin/env python3
"""화면 녹화 → App Store 앱 미리보기(886×1920). Play 소개 영상은 promo/render.mjs가 만든다.

구간 경계는 촬영 로그의 STORE_MARK를 쓴다. 자막 이미지는 render.py가 만든다.
"""

import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
RAW = ROOT / "build/store/raw"
OUT = ROOT / "build/store/out"
SECTIONS = ["home", "wardrobe", "detail", "laundry", "end"]
LEAD = 0.6  # 첫 동작 전에 보여 줄 시간
TRIM = 1.2  # 마지막 정지 화면에서 덜어 낼 시간


def marks(platform):
    log = (RAW / platform / "video.log").read_text(errors="replace")
    at = {k: int(v) for k, v in re.findall(r"STORE_MARK (\w+) (\d+)", log)}
    raw = next((RAW / platform).glob("raw.m*"))
    length = float(
        subprocess.check_output(
            ["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", raw]
        )
    )
    # 녹화는 ready 직후 시작해 end 직후 끝난다. 끝을 기준으로 맞춘다.
    begin = at["end"] / 1000 - length
    start = at["home"] / 1000 - begin - LEAD
    cuts = [at[s] / 1000 - begin - start for s in SECTIONS]
    cuts[4] -= TRIM
    return raw, start, cuts


def encode(raw, start, length, inputs, graph, out):
    cmd = ["ffmpeg", "-v", "error", "-y", "-ss", f"{start:.3f}", "-t", f"{length:.3f}", "-i", raw]
    for i in inputs:
        cmd += ["-loop", "1", "-framerate", "30", "-t", f"{length:.3f}", "-i", i]
    # 소리가 없는 스테레오 트랙을 넣는다(App Store 미리보기 규격).
    cmd += ["-f", "lavfi", "-t", f"{length:.3f}", "-i", "anullsrc=r=44100:cl=stereo"]
    cmd += [
        "-filter_complex", graph, "-map", "[v]", "-map", f"{len(inputs) + 1}:a",
        "-c:v", "libx264", "-profile:v", "high", "-level", "4.0", "-pix_fmt", "yuv420p",
        "-preset", "slow", "-crf", "16", "-maxrate", "12M", "-bufsize", "12M", "-r", "30",
        "-color_primaries", "bt709", "-color_trc", "bt709", "-colorspace", "bt709",
        "-c:a", "aac", "-b:a", "256k", "-t", f"{length:.3f}", "-movflags", "+faststart", out,
    ]
    subprocess.run(cmd, check=True)
    return out


def ios():
    raw, start, cuts = marks("ios")
    graph = "[0:v]fps=30,scale=886:1920:flags=lanczos,setsar=1[b0];"
    for i in range(4):
        a = cuts[i] + (0.35 if i else -0.4)
        b = a + 2.9
        graph += (
            f"[{i + 1}:v]format=rgba,fade=in:st={a:.2f}:d=0.25:alpha=1,"
            f"fade=out:st={b:.2f}:d=0.25:alpha=1[c{i}];"
            f"[b{i}][c{i}]overlay=enable='between(t,{a:.2f},{b + 0.3:.2f})'[b{i + 1}];"
        )
    graph += "[b4]null[v]"
    return encode(
        raw, start, cuts[4], [OUT / f"video/caption-{i}.png" for i in range(4)],
        graph, OUT / "ios/preview-886x1920.mp4",
    )


if __name__ == "__main__":
    print(ios().relative_to(ROOT))
