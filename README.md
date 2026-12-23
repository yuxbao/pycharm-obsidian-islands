# Obsidian Islands Light for PyCharm

把 Obsidian 里低饱和、柔和的 Python 语法配色带进 PyCharm，并针对
**Ayu Light (Islands UI)** 的浅色界面重新调整了背景、光标、选中态和暗色高亮。

An Obsidian-inspired pastel Python palette for PyCharm, tuned for the
**Ayu Light (Islands UI)** theme.

## Preview

Obsidian reference:

![Obsidian reference](screenshots/obsidian-reference.jpg)

PyCharm with `Obsidian Islands Light` + Ayu Light (Islands UI):

![PyCharm Islands Light editor preview](screenshots/pycharm-islands-light.png)

> The PyCharm screenshot is cropped to the editor area.

## What's included

- `themes/Obsidian Islands Light.icls` — the complete, importable PyCharm
  editor color scheme.
- `palette.json` — the final palette in a machine-readable form.
- `examples/preview.py` — sample code used for checking syntax colors.
- `screenshots/` — reference and result previews.
- `LICENSE` / `NOTICE.md` — attribution and license information.

## Tested environment

- PyCharm 2026.3 on macOS
- [Ayu Islands](https://plugins.jetbrains.com/plugin/30373-ayu-islands)
  v2.8.9, UI theme **Ayu Light (Islands UI)**
  (`com.ayuislands.theme.light.islands`)
- Editor font: JetBrainsMono Nerd Font Mono 17, line spacing 1.1,
  ligatures enabled
- Reference Obsidian theme: **AnuPpuccin** with the enabled
  `extended-colorschemes` snippet and the **Nord** light flavor
  (`ctp-nord-light`)

The `.icls` file can also be imported without the Ayu Islands plugin. In that
case the syntax colors work normally, but the surrounding IDE chrome will
come from whichever UI theme you already use.

## Installation

### 1. Ayu Islands UI (optional, recommended)

1. Install the **Ayu Islands** plugin from JetBrains Marketplace.
2. Open **Settings → Appearance & Behavior → Appearance**.
3. Set **Theme** to **Ayu Light (Islands UI)**.
   The orange accent used by this theme is `#F29718`.

If you also want the exact pairing, the corresponding UI theme ID is
`com.ayuislands.theme.light.islands`.

### 2. Import the color scheme

1. Open **Settings → Editor → Color Scheme**.
2. Open the gear menu next to the scheme selector and choose
   **Import Scheme…**.
3. Pick `themes/Obsidian Islands Light.icls`.
4. Select **Obsidian Islands Light** and apply.

On macOS you can also copy the file into the PyCharm configuration directory
and restart PyCharm:

```bash
cp "themes/Obsidian Islands Light.icls" \
  "$HOME/Library/Application Support/JetBrains/PyCharm2026.3/colors/"
```

The version in the directory name may differ for other PyCharm releases.

### 3. Optional font

The included scheme carries the original font settings:
`JetBrainsMono Nerd Font Mono`, 17 pt, line spacing 1.1, ligatures on.
You can change them in **Settings → Editor → Color Scheme → Color Scheme Font**
or **Font** without affecting the syntax colors.

## Palette

The syntax hues come from the active Obsidian AnuPpuccin Nord Light palette.
The dark neutral tones were then softened for the Islands UI light surfaces.

| Role | PyCharm attribute(s) | Color |
|---|---|---|
| Editor background | `TEXT` background | `#FCFCFC` |
| Default identifiers / annotations / keyword arguments / direct function calls | `TEXT` foreground, `PY.ANNOTATION`, `PY.KEYWORD_ARGUMENT`, `PY.FUNCTION_CALL` | `#8FBCBB` |
| Keywords (`from`, `import`, `class`, `def`, `return`, …) | `PY.KEYWORD`, `PY.KEYWORD.OPERATOR` | `#B48EAD` |
| Built-in names (`str`, `print`, …) | `PY.BUILTIN_NAME` | `#D8AC54` |
| Numbers | `PY.NUMBER` | `#5E81AC` |
| Strings, docstrings, escapes | `PY.STRING.U`, `PY.STRING.B`, `PY.DOC_COMMENT`, `PY.VALID_STRING_ESCAPE` | `#88A76C` |
| Comments and decorators | `PY.LINE_COMMENT`, `PY.DECORATOR` | `#6B7785` |
| Operators (`=`, `+`, `->`, …) | `PY.OPERATION_SIGN` | `#BF616A` |
| Punctuation and definitions | `PY.PARENTHS`, `PY.BRACKETS`, `PY.BRACES`, `PY.COMMA`, `PY.DOT`, `PY.CLASS_DEFINITION`, `PY.FUNC_DEFINITION`, `PY.NESTED_FUNC_DEFINITION` | `#5C6166` |
| Method calls (`.invoke()`, …) | `PY.METHOD_CALL` | `#D8AC54` |
| Parameters / local variables / special names / type parameters | `PY.PARAMETER`, `PY.SELF_PARAMETER`, `PY.LOCAL_VARIABLE`, `PY.PREDEFINED_*`, `PY.TYPE_PARAMETER` | `#8FBCBB` |
| Invalid string escape | `PY.INVALID_STRING_ESCAPE` | `#BF616A` |

The f-string-specific attributes are kept in the same green string family as
the Obsidian reference.

### Islands UI integration

The non-Python portion and editor chrome come from **Ayu Islands Light**:

| Surface | Color |
|---|---|
| Caret | `#F29718` |
| Current-line highlight | `#F297181A` |
| Selection | `#035BD626` |
| Inactive selection | `#035BD612` |
| Gutter background | `#FCFCFC` |
| Line numbers | `#828E9F66` |
| Indent guides | `#828E9F2E` |
| Console background | `#F8F9FA` |
| Search result background | `#FFE294` |

Compared with the first Obsidian-only version, the neutral darks were made
less black for the white Islands UI background:

- punctuation, class names, function definitions: `#2E3440` → `#5C6166`
- comments and decorators: `#434C5E` → `#6B7785`

## Known limitations

- PyCharm maps both `=` and `:` to `PY.OPERATION_SIGN`. This theme keeps that
  attribute red (`#BF616A`) to match Obsidian's red `=`, so colons are also
  red. If you prefer dark colons, change
  **Python → Braces and Operators → Operation sign** to `#5C6166`; the `=`
  sign will then be dark too.
- `TEXT` is a global default, so making ordinary Python identifiers cyan
  also affects text that falls back to the global default in other languages.
  Non-Python syntax attributes are otherwise taken from Ayu Islands Light.
- PyCharm's built-in Python highlighter has no separate standard attribute
  for arbitrary attribute access such as `module.attribute`; calls are covered
  by `PY.METHOD_CALL`.

## Credits and license

The theme is a modified version of the **Ayu Islands Light** editor scheme
from [Ayu Islands](https://github.com/barad1tos/ayu-jetbrains) by
Roman Borodavkin. Ayu Islands is licensed under the Business Source License
1.1 (BSL-1.1); see `LICENSE` and `NOTICE.md`.

The Obsidian-side inspiration is [AnuPpuccin](https://github.com/AnubisNekhet/AnuPpuccin)
with its extended Nord Light flavor. Only color values were used as
inspiration; no Obsidian theme CSS is bundled here.
