"""Builds the store listing images from the logo and the screenshots.

    python tool/make_store_assets.py

Run it from the repository root after tool/optimize_screenshots.py. It writes
the feature graphic (1024x500, the size Google Play and F-Droid expect), the
store icon, the numbered phone screenshots under fastlane/, and the banner at
the top of the README.
"""

import os
import shutil

from PIL import Image, ImageDraw, ImageFilter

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


def white_logo():
    """The logo in white on transparent, for dark backgrounds."""
    logo = Image.open('docs/branding/exercio-logo.png').convert('L')
    # Dark ink becomes opaque, and the light grey box behind it disappears.
    ink = logo.point(lambda p: max(0, min(255, (235 - p) * 255 // 205)))
    out = Image.new('RGBA', logo.size, (255, 255, 255, 0))
    out.putalpha(ink)
    return out


def readme_banner():
    """Five real screens in five languages, on a dark card."""
    width, height = 1640 * SCALE, 860 * SCALE
    canvas = Image.new('RGBA', (width, height), (10, 12, 16, 255))
    glow = Image.new('RGBA', (width, height), (0, 0, 0, 0))
    ImageDraw.Draw(glow).ellipse(
        (width * 0.18, height * 0.25, width * 0.82, height * 1.25),
        fill=(70, 140, 220, 95))
    glow = glow.resize((width // 16, height // 16)).filter(
        ImageFilter.GaussianBlur(14)).resize((width, height), Image.BICUBIC)
    canvas = Image.alpha_composite(canvas, glow)

    logo = white_logo()
    # The mark and the word sit one above the other in the file. Side by side
    # they leave more room for the screens.
    mark = logo.crop((190, 50, 840, 675))
    word = logo.crop((50, 705, 990, 860))
    mark.thumbnail((130 * SCALE, 130 * SCALE), Image.LANCZOS)
    word.thumbnail((370 * SCALE, 90 * SCALE), Image.LANCZOS)
    gap = 34 * SCALE
    left = (width - mark.width - gap - word.width) // 2
    top = 42 * SCALE
    canvas.alpha_composite(mark, (left, top))
    canvas.alpha_composite(
        word,
        (left + mark.width + gap, top + (mark.height - word.height) // 2))

    # Outside in, so the middle screen ends up on top.
    for name, centre, phone, y in [
        ('languages/hi-03-guitar-dna-question', 190, 270, 330),
        ('languages/es-05-generated-routine', 1450, 270, 330),
        ('languages/ja-04-guitar-dna-result', 488, 305, 270),
        ('languages/ar-06-practice-mode', 1152, 305, 270),
        ('06-practice-mode', 820, 345, 205),
    ]:
        shot = Image.open(f'{SHOTS}/{name}.png').convert('RGB')
        shot = shot.resize(
            (phone * SCALE, shot.height * phone * SCALE // shot.width),
            Image.LANCZOS)
        edge = 5 * SCALE
        frame = Image.new(
            'RGB', (shot.width + 2 * edge, shot.height + 2 * edge),
            (62, 70, 84))
        frame.paste(rounded(shot, 26 * SCALE).convert('RGB'), (edge, edge),
                    rounded(shot, 26 * SCALE))
        frame = rounded(frame, 31 * SCALE)
        canvas.alpha_composite(
            frame, (centre * SCALE - frame.width // 2, y * SCALE))

    return rounded(canvas, 36 * SCALE).resize((1640, 860), Image.LANCZOS)


os.makedirs(f'{IMAGES}/phoneScreenshots', exist_ok=True)
graphic = feature_graphic()
graphic.save('docs/branding/feature-graphic.png', optimize=True)
graphic.save(f'{IMAGES}/featureGraphic.png', optimize=True)

readme_banner().save('docs/branding/readme-banner.png', optimize=True)

icon = Image.open('docs/branding/exercio-mark.png').convert('RGB')
icon.resize((512, 512), Image.LANCZOS).save(f'{IMAGES}/icon.png', optimize=True)

for number, name in enumerate(ORDER, start=1):
    shutil.copyfile(f'{SHOTS}/{name}.png',
                    f'{IMAGES}/phoneScreenshots/{number}.png')

print('wrote', IMAGES)
