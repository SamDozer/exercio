# Bundled fonts

All fonts here are licensed under the **SIL Open Font License 1.1**, which
permits bundling and redistribution inside this open-source application. The
full licence text for each family is in `licenses/`.

Fonts are bundled locally and loaded from the app package. **Nothing is fetched
at runtime** — the app must work fully offline.

| Family | File | Copyright | Licence |
|---|---|---|---|
| Manrope | `Manrope[wght].ttf` | 2018 The Manrope Project Authors | OFL 1.1 |
| Space Grotesk | `SpaceGrotesk[wght].ttf` | 2020 The Space Grotesk Project Authors | OFL 1.1 |
| Cormorant | `Cormorant[wght].ttf` | 2015 The Cormorant Project Authors | OFL 1.1 |
| Orbitron | `Orbitron[wght].ttf` | 2018 The Orbitron Project Authors | OFL 1.1 |
| Bodoni Moda | `BodoniModa[opsz,wght].ttf` | 2020 The Bodoni Moda Project Authors | OFL 1.1 |
| Rajdhani | `Rajdhani-Regular.ttf`, `Rajdhani-SemiBold.ttf` | 2014 Indian Type Foundry | OFL 1.1 |
| Press Start 2P | `PressStart2P-Regular.ttf` | 2012 The Press Start 2P Project Authors | OFL 1.1 |

Orbitron and Press Start 2P carry Reserved Font Names; they are shipped
unmodified, so no renaming is required.

## Weights

Five families ship as **variable fonts** — a single file covers every weight the
themes use, which is smaller than bundling separate static weights.

Rajdhani and Press Start 2P have no variable release. Only the weights the
themes actually use are bundled: Rajdhani Regular (400) and SemiBold (600), and
Press Start 2P's single weight.

## Adding or changing a font

1. Add the file here and its `OFL.txt` to `licenses/`.
2. Register the family in `pubspec.yaml`.
3. Reference it from a theme's `FontFamilies` — **never** from a widget.
4. Add it to the loader in `test/theme_goldens_test.dart` so artifacts render it.

`test/theme_typography_test.dart` asserts every declared file exists and that
every family has an OFL 1.1 licence, so a missing file fails a test rather than
a screen.
