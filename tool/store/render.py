#!/usr/bin/env python3
"""스토어 이미지 합성: build/store/raw의 원본 → build/store/out의 등록용 이미지.

HTML을 헤드리스 Chrome으로 그린다. 문구·색·배치는 이 파일에서만 고친다.
사용법: python3 tool/store/render.py [이름 일부 ...]
"""

import re
import shutil
import subprocess
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.parse import unquote, urlparse

ROOT = Path(__file__).resolve().parents[2]
RAW = ROOT / "build/store/raw"
OUT = ROOT / "build/store/out"
FONTS = ROOT / "assets/fonts/Pretendard"
GARMENTS = ROOT / "tool/store/garments"
CHROME = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"

# (배경, 작은 제목, 제목, 보조 문구, 원본 화면)
FRAMES = [
    ("dark", "옷장이모", "몇 번 입었는지,<br>언제 빨지 기억해요", "", "home_selected"),
    ("mint", "내 옷장", "가진 옷을<br>한눈에 찾아요", "종류·계절·상태로 골라 보기", "wardrobe"),
    ("light", "착용 기록", "입은 날,<br>한 번만 누르세요", "착용 횟수가 옷마다 쌓여요", "detail"),
    ("green", "세탁 바구니", "빨 때가 된 옷만<br>모아 드려요", "색과 세탁 방법별로 나눠 확인", "laundry_selected"),
    ("light", "알림", "세탁할 옷이 있으면<br>알려드려요", "원하는 시간에, 필요한 알림만", "settings"),
    ("dark", "내 기기에 저장", "가입 없이<br>바로 시작하세요", "옷 사진과 기록은 내 기기에 저장돼요", "add"),
]

BASE = f"""<!doctype html><meta charset=utf-8><style>
@font-face{{font-family:P;src:url("{(FONTS / 'Pretendard-Bold.otf').as_uri()}");font-weight:700}}
@font-face{{font-family:P;src:url("{(FONTS / 'Pretendard-Medium.otf').as_uri()}");font-weight:500}}
*{{box-sizing:border-box;margin:0}}
body{{font-family:P;word-break:keep-all;overflow:hidden;position:relative;-webkit-font-smoothing:antialiased}}
.light{{background:#ECEFE7;color:#2E342D}}.mint{{background:#CAE9E2;color:#2E342D}}
.green{{background:#DDE8C6;color:#2E342D}}.dark{{background:#47645E;color:#fff}}
.k{{font-weight:700;color:#47645E}}.dark .k{{color:#CAE9E2}}
h1{{font-weight:700;line-height:1.22;letter-spacing:-.025em}}
.s{{font-weight:500;opacity:.82}}
.g{{position:absolute;filter:drop-shadow(0 26px 34px rgba(20,34,30,.28))}}
</style>"""


def garment(name, x, y, w, rot=0):
    src = (GARMENTS / f"{name}.png").as_uri()
    return (
        f'<img class=g src="{src}" style="left:{x}px;top:{y}px;width:{w}px;'
        f'transform:rotate({rot}deg)">'
    )


def ios_frame(i):
    bg, kicker, title, sub, shot = FRAMES[i]
    src = (RAW / f"ios/{shot}.png").as_uri()
    hero = i == 0
    behind = (
        garment("cable-knit", -150, 640, 520, -14)
        + garment("oxford-shirt", 950, 610, 520, 13)
        if hero
        else ""
    )
    top = 860 if hero else 800
    status = (
        '<b>9:41</b><i class=isl></i>'
        '<svg viewBox="0 0 150 40" width=172 height=46 fill="#2E342D">'
        "<rect x=0 y=24 width=7 height=12 rx=2 /><rect x=11 y=18 width=7 height=18 rx=2 />"
        "<rect x=22 y=11 width=7 height=25 rx=2 /><rect x=33 y=4 width=7 height=32 rx=2 />"
        '<path d="M70 5c-8 0-15 3-20 8l5 5c4-4 9-6 15-6s11 2 15 6l5-5c-5-5-12-8-20-8zm0 13c-4 0-8 2-11 5l11 12 11-12c-3-3-7-5-11-5z"/>'
        '<rect x=101 y=6 width=40 height=28 rx=9 fill=none stroke="#2E342D" stroke-width=3 opacity=.5 />'
        "<rect x=106 y=11 width=30 height=18 rx=5 /><rect x=144 y=15 width=4 height=10 rx=2 opacity=.5 /></svg>"
    )
    return f"""{BASE}<style>body{{width:1320px;height:2868px;text-align:center;padding-top:180px}}
.k{{font-size:52px}}h1{{font-size:124px;margin-top:24px}}.s{{font-size:56px;margin-top:28px}}
.p{{position:absolute;left:140px;top:{top}px;width:1040px;height:2300px;border-radius:150px;padding:20px;
background:#1d221f;box-shadow:0 50px 120px rgba(20,34,30,.35)}}
.v{{position:relative;width:1000px;height:2260px;border-radius:130px;overflow:hidden;background:#FAFAF5}}
.v img{{position:absolute;left:0;top:0;width:1000px}}
.v b{{position:absolute;left:96px;top:43px;font-size:46px;color:#2E342D}}
.v svg{{position:absolute;right:70px;top:48px}}
.isl{{position:absolute;left:345px;top:30px;width:310px;height:88px;border-radius:50px;background:#000}}
</style><body class={bg}>{behind}<div class=k>{kicker}</div><h1>{title}</h1>
{f'<div class=s>{sub}</div>' if sub else ''}
<div class=p><div class=v><img src="{src}">{status}</div></div>"""


def play_frame(i):
    """Google Play: 기기 프레임 없이, 문구는 화면 높이의 20% 안에 둔다."""
    bg, _, title, _, shot = FRAMES[i]
    src = (RAW / f"android/{shot}.png").as_uri()
    return f"""{BASE}<style>body{{width:1080px;height:1920px;text-align:center;padding-top:76px}}
h1{{font-size:88px}}
.v{{position:absolute;left:110px;top:372px;width:860px;height:1700px;border-radius:56px;overflow:hidden;
background:#FAFAF5;box-shadow:0 30px 80px rgba(20,34,30,.28)}}
.v img{{position:absolute;left:0;top:-58px;width:860px}}
</style><body class={bg}><h1>{title}</h1><div class=v><img src="{src}"></div>"""


def header():
    """제품 페이지 헤더 21:9. 글자는 가운데 안전 영역 1646×661(1097, 493) 안에 둔다."""
    left = (
        garment("canvas-tote", -70, 700, 400, -8)
        + garment("beige-coat", 250, 230, 700, -4)
        + garment("green-cardigan", 30, -190, 620, 9)
    )
    right = (
        garment("navy-blazer", 2860, 180, 740, 5)
        + garment("indigo-jeans", 3400, 800, 440, 9)
        + garment("stripe-tee", 3290, -170, 640, -10)
    )
    far = garment("cable-knit", 720, 1000, 640, 8) + garment(
        "oxford-shirt", 2440, 1020, 640, -9
    )
    return f"""{BASE}<style>body{{width:3840px;height:1646px}}
.t{{position:absolute;left:1097px;top:493px;width:1646px;height:661px;display:flex;align-items:center;
justify-content:center;text-align:center}}h1{{font-size:196px;color:#2E342D}}</style>
<body class=mint>{left}{right}{far}<div class=t><h1>몇 번 입었는지,<br>언제 빨지 기억해요</h1></div>"""


def _chip(name, title, note, worn, cycle, x):
    src = (GARMENTS / f"{name}.png").as_uri()
    return f"""<div class=c style="left:{x}px"><div class=im><img src="{src}"></div>
<div class=n>{title}</div><div class=m><span>{note}</span><span>{worn}/{cycle}</span></div>
<div class=bar><i style="width:{worn / cycle * 100:.0f}%"></i></div></div>"""


def search():
    """검색 결과 3:2. 핵심은 안전 영역 2168×1030(836, 765) 안에 둔다."""
    cards = (
        _chip("green-cardigan", "세이지 카디건", "착용 횟수", 2, 5, 92)
        + _chip("beige-coat", "베이지 울 코트", "착용 횟수", 4, 10, 836)
        + _chip("oxford-shirt", "옥스퍼드 셔츠", "세탁 필요", 2, 2, 1580)
        + _chip("cable-knit", "케이블 니트", "착용 횟수", 2, 4, 2324)
        + _chip("indigo-jeans", "인디고 데님", "착용 횟수", 2, 5, 3068)
    )
    return f"""{BASE}<style>body{{width:3840px;height:2560px}}
.t{{position:absolute;left:836px;top:765px;width:2168px;text-align:center}}h1{{font-size:188px;line-height:1.15}}
.c{{position:absolute;top:1045px;width:680px;height:750px;border-radius:64px;background:#fff;color:#2E342D;padding:32px 40px;
box-shadow:0 36px 80px rgba(15,28,24,.3)}}
.im{{height:430px;margin:0 -8px 26px;border-radius:44px;background:#F3F4EE;display:flex;align-items:center;justify-content:center}}
.im img{{max-width:86%;max-height:390px}}
.n{{font-size:66px;font-weight:700;letter-spacing:-.02em}}
.m{{display:flex;justify-content:space-between;font-size:50px;font-weight:500;color:#5B6159;margin:12px 0 18px}}
.bar{{height:18px;border-radius:9px;background:#E3E7DD}}.bar i{{display:block;height:100%;border-radius:9px;background:#576342}}
</style><body class=dark><div class=t><h1>입은 횟수로 챙기는 세탁 시기</h1></div>{cards}"""


def feature():
    """Google Play 그래픽 이미지 1024×500."""
    items = (
        garment("green-cardigan", 520, -60, 210, -8)
        + garment("beige-coat", 700, 40, 230, 4)
        + garment("oxford-shirt", 860, -50, 220, 10)
        + garment("indigo-jeans", 890, 210, 180, -6)
        + garment("cable-knit", 540, 210, 230, 7)
    )
    return f"""{BASE}<style>body{{width:1024px;height:500px}}
.t{{position:absolute;left:64px;top:0;height:500px;display:flex;flex-direction:column;justify-content:center}}
.k{{font-size:28px}}h1{{font-size:58px;margin-top:12px}}.g{{filter:drop-shadow(0 10px 14px rgba(20,34,30,.25))}}</style>
<body class=mint>{items}<div class=t><div class=k>옷장이모</div><h1>몇 번 입었는지,<br>언제 빨지<br>기억해요</h1></div>"""


def caption(text, top=1500):
    """앱 미리보기 자막(투명 배경)."""
    return f"""{BASE}<style>body{{width:886px;height:1920px;background:transparent}}
.b{{position:absolute;left:50%;transform:translateX(-50%);top:{top}px;white-space:nowrap;padding:30px 52px;
border-radius:60px;background:#47645E;color:#fff;font-size:50px;font-weight:700;letter-spacing:-.02em;
box-shadow:0 18px 50px rgba(20,34,30,.4)}}</style><div class=b>{text}</div>"""


CAPTIONS = [
    "입은 옷을 골라 한 번에 기록",
    "가진 옷을 한눈에",
    "옷마다 쌓이는 착용 기록",
    "빨 때가 된 옷만 모아서",
]


def jobs():
    names = ["home", "wardrobe", "wear", "laundry", "reminder", "local"]
    for i, name in enumerate(names):
        yield f"ios/{i + 1:02d}-{name}.png", 1320, 2868, ios_frame(i)
        yield f"play/{i + 1:02d}-{name}.png", 1080, 1920, play_frame(i)
    yield "ios/header-3840x1646.png", 3840, 1646, header()
    yield "ios/search-3840x2560.png", 3840, 2560, search()
    yield "play/feature-1024x500.png", 1024, 500, feature()
    for i in range(4):
        yield f"video/caption-{i}.png", 886, 1920, caption(CAPTIONS[i], 1690 if i == 2 else 1500)


def render(job):
    name, w, h, html = job
    # 원본이 없으면 빈 화면이 그려지므로 먼저 막는다.
    for uri in re.findall(r'file://[^")]+', html):
        if not Path(unquote(urlparse(uri).path)).is_file():
            raise FileNotFoundError(f"{name}: missing {uri}")
    out = OUT / name
    out.parent.mkdir(parents=True, exist_ok=True)
    out.unlink(missing_ok=True)
    # Chrome은 저장 뒤에도 끝나지 않을 때가 있어 파일이 완성되면 직접 종료한다.
    tmp = Path(tempfile.mkdtemp(prefix="closetimo-store-"))
    page, png = tmp / "page.html", tmp / "out.png"
    page.write_text(html, encoding="utf-8")
    transparent = name.startswith("video/caption")
    proc = subprocess.Popen(
        [
            CHROME, "--headless=new", f"--user-data-dir={tmp / 'profile'}",
            "--allow-file-access-from-files", "--hide-scrollbars",
            "--force-device-scale-factor=1", "--force-color-profile=srgb",
            f"--default-background-color={'00000000' if transparent else 'ffffffff'}",
            f"--window-size={w},{h}", f"--screenshot={png}", page.as_uri(),
        ],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )
    try:
        size, deadline = -1, time.time() + 60
        while time.time() < deadline:
            now = png.stat().st_size if png.exists() else -1
            if now > 0 and now == size:
                break
            size = now
            if proc.poll() is not None and now <= 0:
                break
            time.sleep(0.4)
        if not png.exists():
            raise RuntimeError(f"render failed: {name}")
    finally:
        proc.kill()
        proc.wait()
    # 두 스토어 모두 알파 채널이 있는 PNG를 받지 않는다.
    args = [] if transparent else ["-background", "white", "-alpha", "remove", "-alpha", "off"]
    target = "PNG32" if transparent else "PNG24"
    subprocess.run(["magick", png, *args, "-strip", f"{target}:{out}"], check=True)
    shutil.rmtree(tmp, ignore_errors=True)
    got = subprocess.check_output(["magick", "identify", "-format", "%wx%h", out], text=True)
    if got != f"{w}x{h}":
        raise RuntimeError(f"{name}: {got}, expected {w}x{h}")
    if name.startswith("ios/0"):
        # App Store Connect의 6.3형 칸에 그대로 올릴 크기.
        small = OUT / name.replace("ios/", "ios-6.3/")
        small.parent.mkdir(parents=True, exist_ok=True)
        subprocess.run(
            ["magick", out, "-filter", "Lanczos", "-resize", "1206x2622!", "-strip", f"PNG24:{small}"],
            check=True,
        )
    return name


if __name__ == "__main__":
    picked = [j for j in jobs() if not sys.argv[1:] or any(a in j[0] for a in sys.argv[1:])]
    with ThreadPoolExecutor(4) as pool:
        for done in pool.map(render, picked):
            print(done)
