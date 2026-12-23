# Lagoon Reverie for PyCharm

**潟湖遐想** · a dual-mode, Obsidian-inspired palette for JetBrains PyCharm.

Low-saturation cyan, orchid, sage and coral on a soft paper-white canvas for
daylight; the same lagoon colors lifted onto Nord Dark `#2E3440` for night.
Both modes are tuned for the **Islands UI** look. The palette covers Python as
well as TypeScript/JavaScript, common configuration formats and the web stack.

<p align="center">
  <img src="screenshots/lagoon-reverie-light.png" width="49%" alt="Lagoon Reverie Light">
  <img src="screenshots/lagoon-reverie-dark.png" width="49%" alt="Lagoon Reverie Dark">
</p>

<p align="center"><sub>Lagoon Reverie Light · Ayu Light (Islands UI) &nbsp;&nbsp;|&nbsp;&nbsp; Lagoon Reverie Dark · Nord Islands</sub></p>

<p align="center">
  <img src="screenshots/lagoon-reverie-typescript-light.png" width="49%" alt="Lagoon Reverie Light TypeScript">
  <img src="screenshots/lagoon-reverie-typescript-dark.png" width="49%" alt="Lagoon Reverie Dark TypeScript">
</p>

<p align="center"><sub>TypeScript in Lagoon Reverie Light and Lagoon Reverie Dark</sub></p>

![TOML configuration in Lagoon Reverie Dark](screenshots/lagoon-reverie-config-dark.png)

The Obsidian reference that started it all (AnuPpuccin + its extended
Nord Light flavor):

![Obsidian reference](screenshots/obsidian-reference.jpg)

> The PyCharm screenshots are cropped to the editor area.

## What's included

| File | Purpose |
|---|---|
| `themes/Lagoon Reverie Light.icls` | Full editor color scheme for the light Islands UI |
| `themes/Lagoon Reverie Dark.icls` | Full editor color scheme for the dark Islands UI |
| `palette.json` | Final light and dark palettes in machine-readable form |
| `plugin/` | JetBrains plugin source, build script and Marketplace distribution ZIP |
| `examples/preview.py` | Sample Python for checking syntax colors |
| `examples/languages/` | TypeScript, JavaScript, JSON, YAML, TOML, INI, dotenv, properties, CSS, HTML, Markdown and shell previews |
| `screenshots/` | Obsidian reference plus Python, TypeScript and config previews |
| `NOTICE.md` / `LICENSE` | Attribution and BSL-1.1 license text |

## The two modes

| | Lagoon Reverie Light | Lagoon Reverie Dark |
|---|---|---|
| UI theme | **Ayu Light (Islands UI)** | **Nord Islands** |
| UI theme ID | `com.ayuislands.theme.light.islands` | `com.scottmcmullan.nord-islands-theme` |
| Editor scheme | `Lagoon Reverie Light` | `Lagoon Reverie Dark` |
| Editor background | `#FCFCFC` | **Nord Dark `#2E3440`** |
| Default identifiers | `#8FBCBB` | `#88C0D0` |
| Keywords | `#B48EAD` | `#D6A3DE` |
| Built-ins / method calls | `#D8AC54` | `#EBCB8B` |
| Strings / docstrings | `#88A76C` | `#A3BE8C` |
| Numbers | `#5E81AC` | `#C0A7BB` |
| Comments / decorators | `#6B7785` | `#8C9AAF` |
| Operators | `#BF616A` | `#D68691` |
| Punctuation / definitions | `#5C6166` | `#9DA9B8` |

The dark palette is intentionally a little more luminous than the light one:
it is calibrated for contrast against Nord Dark `#2E3440`, not against black.
The editor gutter, current-line highlight, selection, console background,
indent guides and scrollbars are also from the Nord Dark family.

Full per-token values, including annotations, parameters, local variables,
f-strings and string escapes, are in [`palette.json`](palette.json). Both
schemes preserve the local editor font settings: **JetBrainsMono Nerd Font
Mono**, 16 pt, line spacing 1.1, ligatures enabled.

### Beyond Python

Version 1.1.0 extends the same palette to the languages used around a typical
Python project. Every existing non-Python syntax attribute was remapped from
the original Ayu hues, and missing modern attribute keys were added for:

- **JavaScript / JSX** and **TypeScript / TSX**
- **JSON / JSONC**, **YAML**, **TOML**, **INI**, **dotenv** and Java
  **properties**
- **CSS / SCSS / SASS**, **HTML** and **XML**
- **Shell (Bash)** and **Markdown**
- Existing Java, Kotlin, Go, Rust and other language attributes in the base
  scheme are recoloured to the same Lagoon hues as well

| Role | Light | Dark |
|---|---:|---:|
| Keywords | `#B48EAD` | `#D6A3DE` |
| Strings and escapes | `#88A76C` | `#A3BE8C` |
| Numbers and literals | `#5E81AC` | `#C0A7BB` |
| Functions, methods, decorators | `#D8AC54` | `#EBCB8B` |
| Types, variables, keys and properties | `#8FBCBB` | `#88C0D0` |
| Comments | `#6B7785` | `#8C9AAF` |
| Operators | `#BF616A` | `#D68691` |
| Punctuation | `#5C6166` | `#9DA9B8` |

For example, TypeScript interfaces, classes, type aliases and parameters use
the cyan family; keywords are orchid; strings are sage; regular expressions,
decorators and function names are gold. JSON/YAML/TOML keys are cyan, string
values green, and numbers/booleans/dates the blue-lilac pair. TOML, INI,
dotenv and properties keys are mapped explicitly rather than left to the
IDE fallback palette. A dedicated neutral `MARKDOWN_TEXT` attribute is also
provided for Markdown prose.

Try the samples in [`examples/languages/`](examples/languages/) in PyCharm to
see each format in context.

## JetBrains Marketplace

Lagoon Reverie is also packaged as a JetBrains plugin (plugin ID
`io.github.yuxbao.lagoon-reverie`, numeric ID `37645`):

**[Lagoon Reverie on JetBrains Marketplace](https://plugins.jetbrains.com/plugin/37645-lagoon-reverie)**

Version 1.1.0 (multi-language palette) was submitted for the Marketplace review
on 2026-12-23. JetBrains normally performs its final check within two business
days; the listing is not public until that review is complete. After approval, install it from
**Settings → Plugins → Marketplace → Lagoon Reverie**, then find both schemes
under **Settings → Editor → Color Scheme**.

You can also test the uploaded build offline via
**Settings → Plugins → gear → Install Plugin from Disk…** and selecting
[`plugin/dist/lagoon-reverie-1.1.0.zip`](plugin/dist/lagoon-reverie-1.1.0.zip).
The plugin supplies the two editor color schemes. For the complete Islands UI
appearance, still install the two free UI themes listed below.

## Requirements

Tested on **PyCharm 2026.3 (macOS)**.

For the complete Islands UI appearance, install both free IDE themes from
JetBrains Marketplace:

1. [Ayu Islands](https://plugins.jetbrains.com/plugin/30373-ayu-islands)
   v2.8.9 — light UI **Ayu Light (Islands UI)**.
2. [Nord Islands](https://plugins.jetbrains.com/plugin/30841-nord-islands)
   v1.0.4 — dark UI **Nord Islands**.

The `.icls` files are self-contained editor schemes and can also be imported
without the UI plugins; only the surrounding window chrome will then come
from your current UI theme.

## Installation

### 1. Install the two editor schemes

**Settings → Editor → Color Scheme → gear → Import Scheme…** and import both:

- `themes/Lagoon Reverie Light.icls`
- `themes/Lagoon Reverie Dark.icls`

Or copy them into PyCharm's configuration folder and restart the IDE. On
macOS with PyCharm 2026.3 that is:

```bash
cp themes/Lagoon\ Reverie\ Light.icls \
   themes/Lagoon\ Reverie\ Dark.icls \
   "$HOME/Library/Application Support/JetBrains/PyCharm2026.3/colors/"
```

The version in the directory name will differ for other PyCharm releases.

### 2. Install and pair the UI themes

1. Install **Ayu Islands** and **Nord Islands** from Marketplace and restart
   PyCharm once.
2. Open **Settings → Appearance & Behavior → Appearance**.
3. Set the light UI theme to **Ayu Light (Islands UI)** and the dark UI theme to
   **Nord Islands**.
4. Set the light editor scheme to **Lagoon Reverie Light** and the dark editor
   scheme to **Lagoon Reverie Dark**.
5. Turn on **Sync with OS** so PyCharm follows macOS light/dark appearance.

**Ayu Islands users:** turn off Ayu Islands' own *Follow system appearance*
setting. It competes with PyCharm's native Sync with OS. The native pairing
above is what was tested for this release.

On macOS the resulting `options/laf.xml` contains the following pairings:

```xml
<component name="LafManager" autodetect="true">
  <laf themeId="com.ayuislands.theme.light.islands" />
  <preferred-light-laf themeId="com.ayuislands.theme.light.islands" />
  <preferred-dark-laf themeId="com.scottmcmullan.nord-islands-theme" />
  <preferred-light-editor-scheme editorSchemeId="Lagoon Reverie Light" />
  <preferred-dark-editor-scheme editorSchemeId="Lagoon Reverie Dark" />
  <!-- laf-to-scheme mappings are maintained by the IDE -->
</component>
```

Change the OS appearance and PyCharm should move between the light pair and
the dark pair on its own. The two themes and both editor schemes are kept
separately, so either can also be selected manually if you prefer.

### 3. Optional font

The schemes carry the original font settings. You can change them under
**Settings → Editor → Color Scheme → Color Scheme Font** or **Font** without
affecting syntax colors.

## Palette detail

### Python syntax

| Role | Light | Dark |
|---|---:|---:|
| Default identifiers | `#8FBCBB` | `#88C0D0` |
| Keywords / keyword operators | `#B48EAD` | `#D6A3DE` |
| Built-in names | `#D8AC54` | `#EBCB8B` |
| Numbers | `#5E81AC` | `#C0A7BB` |
| Strings, docstrings, valid escapes | `#88A76C` | `#A3BE8C` |
| Comments, decorators | `#6B7785` | `#8C9AAF` |
| Operators / invalid escapes | `#BF616A` | `#D68691` |
| Punctuation, class/function definitions | `#5C6166` | `#9DA9B8` |
| Keyword arguments, function calls, annotations | `#8FBCBB` | `#88C0D0` |
| Method calls | `#D8AC54` | `#EBCB8B` |
| Parameters, locals, special names, type parameters | `#8FBCBB` | `#88C0D0` |

### Islands UI surfaces

| Surface | Light | Dark |
|---|---:|---:|
| Editor / gutter background | `#FCFCFC` | `#2E3440` |
| Caret | `#F29718` | `#D8DEE9` |
| Current-line background | `#F297181A` | `#3B4252` |
| Selection | `#035BD626` | `#434C5E` |
| Line numbers | `#828E9F66` | `#4C566A` |
| Indent guides | `#828E9F2E` | `#3B4252` |
| Console background | `#F8F9FA` | `#2E3440` |
| Search-result background | `#FFE294` | `#434C5E` |

## Design notes

- Light mode keeps the original Obsidian AnuPpuccin (Nord Light) hues on an
  `#FCFCFC` surface with Ayu's warm accent and cool blue selection.
- Dark mode switches the background and editor surfaces to the Nord Dark
  palette used by Nord Islands, while the syntax palette is brightened for
  comfortable reading on `#2E3440`.
- JavaScript/TypeScript, configuration formats, the web stack and shell use
  the same Lagoon roles as Python; missing modern attribute keys were added
  instead of relying on the old Ayu fallback colors.
- Neutral grays were deliberately softened: punctuation and definitions are
  `#5C6166` in light mode and `#9DA9B8` in dark mode, instead of black.

## Known limitations

- PyCharm maps both `=` and `:` to `PY.OPERATION_SIGN`. The theme keeps that
  attribute chromatic (`#BF616A` light / `#D68691` dark), so colons match the
  operator color. Change **Python → Braces and Operators → Operation sign**
  to the punctuation color if you prefer dark/gray colons instead.
- `TEXT` is global. Making ordinary Python identifiers the lagoon cyan also
  affects plain text in other languages that falls back to the global
  default. Language-specific tokens (including Markdown prose) are overridden
  separately.
- PyCharm's built-in Python highlighter has no standard attribute for
  arbitrary plain attribute access (`module.attribute`); calls are covered by
  `PY.METHOD_CALL`.

## Credits and license

Light is based on the **Ayu Islands Light** editor scheme; dark is based on
**Ayu Islands Dark**. Ayu Islands is © 2026 Roman Borodavkin and licensed
under BSL-1.1. This repository is a modified community derivative and is not
an official Ayu Islands release. See [`LICENSE`](LICENSE) and
[`NOTICE.md`](NOTICE.md).

Dark adds a Nord Dark surface palette (`#2E3440`) and pairs with the
separately installed **Nord Islands** UI theme by Scott McMullan. Nord Islands
is not bundled here; please install it from Marketplace.

The palette originated from an Obsidian setup using
[AnuPpuccin](https://github.com/AnubisNekhet/AnuPpuccin) with its extended
Nord Light / Nord Dark flavors. Only color values and small sample code are
included; no Obsidian theme CSS is bundled.
