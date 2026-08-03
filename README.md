# Kilowave

A SynthWave '84 colour theme for the [Kilo Code](https://marketplace.visualstudio.com/items?itemName=kilocode.kilo-code) VS Code extension, for Kilo users on Windows who want its panels recoloured without changing their editor theme.

[![License: MIT](https://img.shields.io/badge/license-MIT-ff7edb?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows-463a6b?style=flat-square)](#install)
[![Panels](https://img.shields.io/badge/panels-6-36f9f6?style=flat-square)](#what-is-covered)

## Overview

Kilo's panels have no theme system of their own; they borrow colours from your active VS Code theme. Kilowave overrides them at the source, so Kilo is recoloured while the rest of the editor is untouched. Install it, reload the window, and every Kilo surface is themed. One command undoes it.

### Palette

| | Role | Hex |
|---|---|---|
| ![](https://readme-swatches.vercel.app/1a1726?style=round) | Background | `#1a1726` |
| ![](https://readme-swatches.vercel.app/262335?style=round) | Surface | `#262335` |
| ![](https://readme-swatches.vercel.app/1f1d2b?style=round) | Elevated | `#1f1d2b` |
| ![](https://readme-swatches.vercel.app/2a2640?style=round) | Input | `#2a2640` |
| ![](https://readme-swatches.vercel.app/463a6b?style=round) | Border | `#463a6b` |
| ![](https://readme-swatches.vercel.app/ff7edb?style=round) | Accent | `#ff7edb` |
| ![](https://readme-swatches.vercel.app/36f9f6?style=round) | Link | `#36f9f6` |
| ![](https://readme-swatches.vercel.app/72f1b8?style=round) | Success | `#72f1b8` |
| ![](https://readme-swatches.vercel.app/fede5d?style=round) | Warning | `#fede5d` |
| ![](https://readme-swatches.vercel.app/fe4450?style=round) | Error | `#fe4450` |

### What it changes

- **Reasoning cards** render italic under an uppercase label. While the model is still streaming, the edge turns cyan and the label pulses, so a thinking card and a finished one look different.
- **Tool cards** glow while running and settle when they finish. `completed` goes green, `interrupted` goes orange and struck through, and failures take a red edge.
- **Code blocks** get a border, a radius and a mono stack with ligatures off. Inline code becomes a pink chip.
- **Permission prompts** carry a distinct orange edge, so an approval request does not blend into the transcript.
- **Detail work**: glass overlays with backdrop blur, `kbd` chips in tooltips, gradient progress bars, tabular numbers that do not jitter as they tick, and thin violet scrollbars.
- **Accessibility**: one consistent focus ring throughout, and `prefers-reduced-motion` switches every animation off.

### What is covered

All six Kilo webviews, not just the chat:

| Panel | File |
|---|---|
| Chat | `webview.css` |
| Diff viewer | `diff-viewer.css` |
| Virtual diff | `diff-virtual.css` |
| Agent manager | `agent-manager.css` |
| Marketplace | `marketplace.css` |
| KiloClaw | `kiloclaw.css` |

## Requirements

Windows, PowerShell, and Kilo Code already installed.

## Install

```powershell
git clone https://github.com/morpheusadam/kilowave.git
cd kilowave
powershell -ExecutionPolicy Bypass -File .\apply.ps1
```

Then run **Developer: Reload Window** in VS Code (`Ctrl+Shift+P`).

The script finds your installed Kilo version on its own, backs up each stock stylesheet to `.css.bak`, and patches from that backup, so running it twice is safe.

### Uninstall

```powershell
powershell -ExecutionPolicy Bypass -File .\apply.ps1 -Revert
```

Every file is restored from its backup. Reload the window afterwards.

### After a Kilo update

Updates overwrite Kilo's `dist/` folder and take the theme with it. Run `apply.ps1` again.

## How it works

Kilowave appends CSS layers to Kilo's compiled stylesheets. They apply in filename order:

| Layer | What it does |
|---|---|
| `01-base.css` | VS Code theme variables (`--vscode-*`), the base recolour |
| `02-pro.css` | Typography, terminal, overlays, `kbd` chips, micro-interactions |
| `03-states.css` | Kilo's own design tokens, code blocks, reasoning, task tools, live states |

Layer 3 does most of the work. Kilo ships a semantic token system of its own, roughly 212 tokens such as `--text-weak`, `--surface-inset-base` and `--icon-success-base`, and those paint most of the widgets. The `--vscode-*` variables alone only get part of the way. Kilo defines its dark values under `.dark` and `[data-theme=dark]`, which outrank `:root`, which is why the overrides carry `!important`.

### Customising it

Every colour flows from the variables at the top of `01-base.css` (`--sw-bg`, `--sw-pink`, `--sw-cyan` and so on) and the token block in `03-states.css`. Edit those, re-run `apply.ps1`, and reload.

To add your own tweaks, drop an `NN-*.css` file next to `apply.ps1`, for example `04-mine.css`. The script globs `[0-9][0-9]-*.css` and picks it up automatically; no script edits are required.

## Caveats

- **It patches rather than extends.** Kilowave writes into Kilo's extension folder. That is reversible with `-Revert` and the `.bak` files, but it is not a supported extension point, and Kilo makes no promises about it.
- **Updates wipe it.** Every Kilo update means re-running `apply.ps1`.
- **Selectors can drift.** The styling hooks onto Kilo's internal `[data-slot=…]` attributes. A future release may rename them, leaving parts of the theme inert, which shows up as an incomplete look rather than a break.
- **Syntax colours stay Kilo's.** Shiki writes token colours inline on each span, where CSS cannot reach. The code block container is themed; the keyword colours are not.
- **Windows only.** The installer is PowerShell. The CSS itself is portable: on macOS or Linux, append the layers to the same files by hand.

## Credits

Palette based on [SynthWave '84](https://github.com/robb0wen/synthwave-vscode) by Robb Owen. Not affiliated with Kilo Code.

## License

[MIT](LICENSE)
