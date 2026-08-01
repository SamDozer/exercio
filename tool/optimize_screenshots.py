"""Halves the captured screenshots and re-encodes them.

`flutter test test/screenshots_test.dart --tags screenshots --update-goldens`
writes at the test surface's device pixel ratio, which is three times larger
than a README needs. Run this afterwards:

    python tool/optimize_screenshots.py

Idempotent in practice only in the sense that running it twice halves twice —
regenerate the captures first if you need to start over.
"""

import glob
import os

from PIL import Image

total_before = total_after = 0
for path in sorted(glob.glob('docs/screenshots/**/*.png', recursive=True)):
    before = os.path.getsize(path)
    image = Image.open(path)
    image = image.resize((image.width // 2, image.height // 2), Image.LANCZOS)
    image.convert('RGB').save(path, optimize=True)
    after = os.path.getsize(path)
    total_before += before
    total_after += after
    print(f'{os.path.basename(path):34} {image.width}x{image.height}  '
          f'{before // 1024:>4} KB -> {after // 1024:>4} KB')

print(f'\ntotal {total_before // 1024} KB -> {total_after // 1024} KB')
