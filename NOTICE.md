# Notices

## Ayu Islands (light and dark editor schemes)

`themes/Lagoon Reverie Light.icls` is a modified version of the
`AyuIslandsLight.xml` editor color scheme shipped with **Ayu Islands**
v2.8.9. `themes/Lagoon Reverie Dark.icls` is a modified version of its
`AyuIslandsDark.xml` counterpart.

- Upstream project: <https://github.com/barad1tos/ayu-jetbrains>
- Copyright: © 2026 Roman Borodavkin
- Upstream license: Business Source License 1.1 (BSL-1.1)
- The upstream license text is reproduced in `LICENSE`.

Ayu Islands supplies the base editor surfaces, syntax attributes for
non-Python languages, and (for light mode) the warm caret/selection accent.
This repository modifies the schemes by:

- overriding Python syntax attributes with a Lagoon Reverie palette derived
  from an Obsidian AnuPpuccin setup;
- recolouring the base scheme's JavaScript, TypeScript, JSON, YAML, CSS,
  HTML, shell, Markdown and other syntax attributes into that same palette,
  and adding missing attribute keys for modern formats such as TOML, INI,
  dotenv and additional TypeScript/JSON/YAML tokens (v1.1.0);
- setting the default text foreground to the lagoon cyan used for Python
  identifiers;
- softening neutral dark tones in the light scheme for readability;
- for dark mode: replacing the editor surfaces with a Nord Dark palette
  (`#2E3440` editor background and surfaces), brightening the pastel Python
  colors for that surface, and preserving the local editor typography.

These modifications are distributed under the same BSL-1.1 terms. This is
not an official Ayu Islands release and is not endorsed by its author.

## Nord Islands (separately installed UI theme)

Dark-mode screenshots use the **Nord Islands** UI theme by Scott McMullan,
installed separately from JetBrains Marketplace:

- Plugin: <https://plugins.jetbrains.com/plugin/30841-nord-islands>
- Author: <https://github.com/scottmcmullan>
- Plugin ID: `com.scottmcmullan.nord-islands-theme`
- Tested version: 1.0.4

Nord Islands is not bundled in this repository. Dark mode's `#2E3440`
editor surface and related editor-surface colors follow the Nord Dark palette
used by that theme; the editor scheme itself remains an Ayu-derived BSL-1.1
scheme with this repository's Lagoon overrides. Install Nord Islands from
Marketplace if you want the matching window chrome.

## Obsidian / AnuPpuccin

The palette was sampled from a local Obsidian setup using **AnuPpuccin**
and its extended **Nord Light / Nord Dark** flavors. Only color values and
the public example code shown in the screenshot are used here; no
AnuPpuccin CSS or Obsidian application files are included.

- AnuPpuccin: <https://github.com/AnubisNekhet/AnuPpuccin>
- Nord palette: <https://www.nordtheme.com/>
- Ayu color reference used by Ayu Islands: <https://github.com/ayu-theme/ayu-colors>
