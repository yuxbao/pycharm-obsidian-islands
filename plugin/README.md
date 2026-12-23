# Lagoon Reverie plugin

This directory packages the two Lagoon Reverie editor color schemes as a
JetBrains plugin so they can be distributed through JetBrains Marketplace.

The plugin contributes:

- `Lagoon Reverie Light` — for Ayu Light (Islands UI)
- `Lagoon Reverie Dark` — for Nord Islands with Nord Dark `#2E3440`

It contains editor color schemes only. For the full Islands UI window
chrome, install the separate free UI plugins **Ayu Islands** and
**Nord Islands**, as described in the repository [README](../README.md).

## Build

```bash
./build.sh
```

The reproducibly generated distribution is
`dist/lagoon-reverie-1.1.0.zip`.

## Install a local build

On macOS, unpack the zip into:

```text
~/Library/Application Support/JetBrains/PyCharm2026.3/plugins/
```

Restart PyCharm, then look for both schemes under
**Settings → Editor → Color Scheme**.

Plugin ID: `io.github.yuxbao.lagoon-reverie`

## License

The bundled editor schemes are modified from Ayu Islands Light/Dark
(© 2026 Roman Borodavkin, BSL-1.1). The repository-level `LICENSE` and
`NOTICE.md` apply.
