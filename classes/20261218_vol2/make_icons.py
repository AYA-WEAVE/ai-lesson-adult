# アイコンを -10°〜10° でランダムに傾け(拡大縮小の比率は維持・切り取りなし・影なし)、
# 傾けた後の外接サイズが 150pt 四方に収まるよう image/ に出力する
import random
from PIL import Image
SRC = "/private/tmp/claude-501/-Users-shumasui-Documents-study-typst-test/59792c30-84fa-4df2-b040-a55d5bf5d59e/images"
ICONS = {"excel": 2, "pdf": 3, "html": 4, "markdown": 5, "pptx": 6}
BOX = 450  # 150pt × 3px/pt
rng = random.Random(11)
for name, n in ICONS.items():
    im = Image.open(f"{SRC}/{n}.png").convert("RGBA")
    ang = rng.choice([-1, 1]) * rng.uniform(4, 10)  # 傾きが分かるよう 4°〜10°
    im = im.rotate(ang, resample=Image.BICUBIC, expand=True)  # 角は透明
    k = BOX / max(im.size)
    im = im.resize((round(im.width * k), round(im.height * k)), Image.LANCZOS)
    im.save(f"image/icon_{name}.png")
    print(name, round(ang, 1), im.size)
