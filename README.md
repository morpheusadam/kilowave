# Kilo SynthWave

A **SynthWave '84** theme for the [Kilo Code](https://marketplace.visualstudio.com/items?itemName=kilocode.kilo-code) VSCode extension.

Kilo's webview panels don't ship a theme system of their own — they inherit colours from your active VSCode theme. This patch overrides them directly, so the Kilo panels can be SynthWave while the rest of your editor stays on whatever theme you like.

It covers **all six** Kilo panels: chat, diff viewer, virtual diff, agent manager, marketplace, and KiloClaw.

## Palette

| Role | Colour |
|---|---|
| Background | `#1a1726` |
| Surface | `#262335` |
| Elevated | `#1f1d2b` |
| Input | `#2a2640` |
| Border | `#463a6b` |
| Accent (pink) | `#ff7edb` |
| Link (cyan) | `#36f9f6` |
| Success | `#72f1b8` |
| Warning | `#fede5d` |
| Error | `#fe4450` |

## What it styles

- **Chat** — user messages as elevated cards with a pink edge; tool cards that glow on hover and *breathe* while running
- **Thinking** — reasoning cards render italic with an uppercase label; while streaming, the edge turns cyan and the label pulses, so "thinking" reads differently from "thought"
- **Code** — Shiki blocks get a border, radius and mono stack; inline code becomes a pink chip
- **Diffs** — synthwave green/red, with a distinct orange edge on permission prompts (a decision moment should look like one)
- **States** — `completed` green, `interrupted` orange and struck through, errors red-edged, finished todos recede
- **Widgets** — glass overlays with backdrop blur, `kbd` chips in tooltips, gradient progress bars, thin purple scrollbars
- **A11y** — one consistent focus ring, and `prefers-reduced-motion` disables every animation

## Install

> Requires PowerShell on Windows. Kilo Code must already be installed.

```powershell
git clone https://github.com/morpheusadam/kilo-synthwave.git
cd kilo-synthwave
powershell -ExecutionPolicy Bypass -File .\apply.ps1
```

Then run **Developer: Reload Window** in VSCode (`Ctrl+Shift+P`).

The script finds your installed Kilo version automatically, backs up each stock `.css` to `.css.bak`, and appends the theme layers.

### Uninstall

```powershell
powershell -ExecutionPolicy Bypass -File .\apply.ps1 -Revert
```

Restores every file from its `.bak`. Reload the window afterwards.

### After a Kilo update

Kilo updates overwrite `dist/`, which removes the patch. Just run `apply.ps1` again.

## How it works

`apply.ps1` appends CSS layers to Kilo's compiled stylesheets in `dist/`. Layers apply in filename order:

| Layer | Purpose |
|---|---|
| `01-base.css` | VSCode theme variables (`--vscode-*`) — the base recolour |
| `02-pro.css` | Typography, terminal, overlays, kbd chips, micro-interactions |
| `03-states.css` | Kilo's own design tokens (`--text-weak`, `--surface-inset-base`, …) plus code blocks, reasoning, task tools, live states |

Layer 3 matters most: Kilo has its own semantic token system (~212 tokens), and *those* are what actually paint most widgets — not the `--vscode-*` variables. Kilo defines its dark values under `.dark` / `[data-theme=dark]`, which outrank `:root`, so the overrides carry `!important`.

To add your own layer, drop an `NN-*.css` file next to `apply.ps1` — the script picks it up automatically, no edits needed.

### Recolouring it

Every colour flows from the variables at the top of `01-base.css` (`--sw-bg`, `--sw-pink`, `--sw-cyan`, …) and the token block in `03-states.css`. Change those and re-run `apply.ps1`.

## Caveats

Worth knowing before you install:

- **Patching, not extending.** This edits files inside Kilo's extension folder. It's reversible (`-Revert`, plus `.bak` files), but it is not a supported extension point.
- **Updates wipe it.** Re-run `apply.ps1` after every Kilo update.
- **Selectors can drift.** The styling hooks onto Kilo's internal `[data-slot=…]` attributes. A Kilo release may rename them, which makes parts of the theme inert — visually incomplete, not broken.
- **Syntax colours are untouched.** Shiki sets token colours inline on each span, so CSS can't reach them. The code block *container* is themed; the keyword colours stay Kilo's.
- **Windows only.** The script is PowerShell. The CSS itself is portable — on macOS/Linux you can append the layers by hand.

## License

MIT
