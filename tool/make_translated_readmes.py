"""Writes docs/readme/README.<language>.md and the language row in README.md.

    python tool/make_translated_readmes.py

The text is the store description of that language, from fastlane/, so there is
one place to fix a sentence. Run it from the repository root after changing a
description.
"""

import os
import re

STORE = 'fastlane/metadata/android'
OUT = 'docs/readme'
REPO = 'https://github.com/SamDozer/exercio'

# README file code, fastlane folder, the language's own name.
LANGUAGES = [
    ('ar', 'ar', 'العربية'),
    ('fa', 'fa', 'فارسی'),
    ('es', 'es-ES', 'Español'),
    ('pt', 'pt-BR', 'Português (Brasil)'),
    ('fr', 'fr-FR', 'Français'),
    ('de', 'de-DE', 'Deutsch'),
    ('it', 'it-IT', 'Italiano'),
    ('ru', 'ru-RU', 'Русский'),
    ('tr', 'tr-TR', 'Türkçe'),
    ('hi', 'hi-IN', 'हिन्दी'),
    ('id', 'id', 'Indonesia'),
    ('zh', 'zh-CN', '简体中文'),
    ('ja', 'ja-JP', '日本語'),
    ('ko', 'ko-KR', '한국어'),
]
RIGHT_TO_LEFT = {'ar', 'fa'}
START, END = '<!-- languages:start -->', '<!-- languages:end -->'


def language_row(current, to_readme, to_folder):
    parts = [
        '<b>English</b>' if current == 'en'
        else f'<a href="{to_readme}README.md">English</a>'
    ]
    for code, _, name in LANGUAGES:
        parts.append(
            f'<b>{name}</b>' if code == current
            else f'<a href="{to_folder}README.{code}.md">{name}</a>')
    return ' · '.join(parts)


def read(folder, name):
    with open(f'{STORE}/{folder}/{name}.txt', encoding='utf-8') as file:
        return file.read().strip()


def write(path, text):
    with open(path, 'w', encoding='utf-8', newline='\n') as file:
        file.write(text)


def translated(code, folder):
    # "<b>Heading</b>" on its own line becomes a Markdown heading.
    body = re.sub(r'^<b>(.+)</b>$', r'### \1\n', read(folder, 'full_description'),
                  flags=re.MULTILINE)
    direction = 'rtl' if code in RIGHT_TO_LEFT else 'ltr'
    latest = f'{REPO}/releases/latest/download/Exercio-arm64-v8a.apk'
    obtainium = ('https://apps.obtainium.imranr.dev/redirect'
                 f'?r=obtainium://add/{REPO}')
    return f'''<!-- Made by tool/make_translated_readmes.py. Edit fastlane/metadata/android/{folder}/ instead. -->
<div align="center">

<img src="../branding/readme-banner.png" alt="Exercio" width="100%">

# Exercio

<div dir="{direction}">

**{read(folder, 'short_description')}**

</div>

<a href="{latest}"><img src="../branding/badges/download-apk.svg" alt="Download the APK for Android phones" height="60"></a>
<a href="https://exercio.en.uptodown.com/android"><img src="../branding/badges/uptodown.svg" alt="Get it on Uptodown" height="60"></a>
<a href="{obtainium}"><img src="../branding/badges/obtainium.svg" alt="Get updates with Obtainium" height="60"></a>

{language_row(code, '../../', '')}

</div>

<div dir="{direction}">

{body}

</div>
'''


os.makedirs(OUT, exist_ok=True)
for code, folder, _ in LANGUAGES:
    write(f'{OUT}/README.{code}.md', translated(code, folder))

with open('README.md', encoding='utf-8') as file:
    readme = file.read()
row = language_row('en', '', f'{OUT}/')
readme, count = re.subn(f'{START}.*?{END}', f'{START}\n{row}\n{END}', readme,
                        flags=re.DOTALL)
assert count == 1, 'README.md lost its language markers'
write('README.md', readme)
print('wrote', len(LANGUAGES), 'files to', OUT)
