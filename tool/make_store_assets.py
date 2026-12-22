"""Builds the store listing images from the logo and the screenshots.

    python tool/make_store_assets.py

Run it from the repository root after tool/optimize_screenshots.py. It writes
the feature graphic (1024x500, the size Google Play and F-Droid expect), the
store icon, and the numbered phone screenshots under fastlane/.
"""

import os
import shutil

from PIL import Image, ImageDraw

SHOTS = 'docs/screenshots'
IMAGES = 'fastlane/metadata/android/en-US/images'
SCALE = 2  # Drawn large, then reduced, so rounded corners stay smooth.

ORDER = [
    '06-practice-mode',
    '01-home',
    '04-guitar-dna-result',
    '05-generated-routine',
    '08-history',
    '09-session-review',
    '02-practice-library',
]


def rounded(image, radius):
    mask = Image.new('L', image.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        (0, 0, image.width - 1, image.height - 1), radius, fill=255)
    out = image.convert('RGBA')
    out.putalpha(mask)
    return out


def feature_graphic():
    canvas = Image.new('RGB', (1024 * SCALE, 500 * SCALE), (255, 255, 255))

    # The supplied logo sits on a very light grey, which shows as a box on
    # white.
    logo = Image.open('docs/branding/exercio-logo.png').convert('L')
    logo = logo.point(lambda p: 255 if p > 235 else p).convert('RGB')
    logo.thumbnail((340 * SCALE, 340 * SCALE), Image.LANCZOS)
    canvas.paste(logo, (30 * SCALE, (canvas.height - logo.height) // 2))

    x = 400
    for name, top in [('01-home', 70), ('06-practice-mode', 30),
                      ('04-guitar-dna-result', 70)]:
        shot = Image.open(f'{SHOTS}/{name}.png').convert('RGB')
        width = 185 * SCALE
        shot = shot.resize((width, shot.height * width // shot.width),
                           Image.LANCZOS)
        shot = rounded(shot, 18 * SCALE)
        canvas.paste(shot, (x * SCALE, top * SCALE), shot)
        x += 200

    return canvas.resize((1024, 500), Image.LANCZOS)


os.makedirs(f'{IMAGES}/phoneScreenshots', exist_ok=True)
graphic = feature_graphic()
graphic.save('docs/branding/feature-graphic.png', optimize=True)
graphic.save(f'{IMAGES}/featureGraphic.png', optimize=True)

icon = Image.open('docs/branding/exercio-mark.png').convert('RGB')
icon.resize((512, 512), Image.LANCZOS).save(f'{IMAGES}/icon.png', optimize=True)

for number, name in enumerate(ORDER, start=1):
    shutil.copyfile(f'{SHOTS}/{name}.png',
                    f'{IMAGES}/phoneScreenshots/{number}.png')

print('wrote', IMAGES)
