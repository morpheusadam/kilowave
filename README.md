<div align="center">

# Kilowave

**A SynthWave '84 theme for [Kilo Code](https://marketplace.visualstudio.com/items?itemName=kilocode.kilo-code).**

Neon pink, cyan and deep violet â€” across every Kilo panel.

[![License: MIT](https://img.shields.io/badge/license-MIT-ff7edb?style=flat-square)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Windows-463a6b?style=flat-square)](#install)
[![Panels](https://img.shields.io/badge/panels-6-36f9f6?style=flat-square)](#whats-covered)

</div>

---

Kilo's panels have no theme system of their own â€” they borrow colours from your active VSCode theme. Kilowave overrides them at the source, so **Kilo goes full synthwave while the rest of your editor stays exactly as you like it**.

Install it, reload, and every Kilo surface is themed. One command to undo.

## Palette

| | Role | Hex |
|---|---|---|
| ![](https://readme-swatches.vercel.app/1a1726?style=round) | Background | `#1a1726` |
| ![](https://readme-swatches.vercel.app/262335?style=round) | Surface | `#262335` |
| ![](https://readme-swatches.vercel.app/1f1d2b?style=round) | Elevated | `#1f1d2b` |
| ![](https://readme-swatches.vercel.app/2a2640?style=round) | Input | `#2a2640` |
| ![](https://readme-swatches.vercel.app/463a6b?style=round) | Border | `#463a6b` |
| ![](https://readme-swatches.vercel.app/ff7edb?style=round) | **Accent** | `#ff7edb` |
| ![](https://readme-swatches.vercel.app/36f9f6?style=round) | **Link** | `#36f9f6` |
| ![](https://readme-swatches.vercel.app/72f1b8?style=round) | Success | `#72f1b8` |
| ![](https://readme-swatches.vercel.app/fede5d?style=round) | Warning | `#fede5d` |
| ![](https://readme-swatches.vercel.app/fe4450?style=round) | Error | `#fe4450` |

## Highlights

**Thinking that looks like thinking.** Reasoning cards render italic under an uppercase label. While the model is still streaming, the edge turns cyan and the label pulses â€” so *thinking* and *thought* never look the same.

**Tool cards that breathe.** A running tool glows softly and settles the moment it finishes. `completed` goes green, `interrupted` goes orange and struck through, failures take a red edge.

**Code worth reading.** Shiki blocks get a border, radius and a proper mono stack with ligatures off. Inline code becomes a pink chip instead of a grey smudge.

**Decisions that look like decisions.** Permission prompts carry a distinct orange edge â€” when Kilo asks for approval, it shouldn't blend into the transcript.

**Finish where it counts.** Glass overlays with backdrop blur, real `kbd` chips in tooltips, gradient progress bars, tabular numbers that don't jitter as they tick, thin violet scrollbars.

**Considerate by default.** One consistent focus ring throughout, and `prefers-reduced-motion` switches every animation off.

## What's covered

All six Kilo webviews â€” not just the chat:

| Panel | File |
|---|---|
| Chat | `webview.css` |
| Diff viewer | `diff-viewer.css` |
| Virtual diff | `diff-virtual.css` |
| Agent manager | `agent-manager.css` |
| Marketplace | `marketplace.css` |
| KiloClaw | `kiloclaw.css` |

## Install

> **Requirements** â€” Windows, PowerShell, and Kilo Code already installed.

```powershell
git clone https://github.com/morpheusadam/kilowave.git
cd kilowave
powershell -ExecutionPolicy Bypass -File .\apply.ps1
```

Then run **Developer: Reload Window** in VSCode (`Ctrl+Shift+P`).

The script finds your installed Kilo version on its own, backs up each stock stylesheet to `.css.bak`, and patches from that backup â€” so running it twice is safe.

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
| `01-base.css` | VSCode theme variables (`--vscode-*`) â€” the base recolour |
| `02-pro.css` | Typography, terminal, overlays, `kbd` chips, micro-interactions |
| `03-states.css` | Kilo's own design tokens, code blocks, reasoning, task tools, live states |

**Layer 3 is the one that matters.** Kilo ships a semantic token system of its own â€” roughly 212 tokens like `--text-weak`, `--surface-inset-base`, `--icon-success-base` â€” and *those* paint most of the widgets. The `--vscode-*` variables alone only get you part of the way. Kilo defines its dark values under `.dark` / `[data-theme=dark]`, which outrank `:root`, which is why the overrides carry `!important`.

### Make it yours

Every colour flows from the variables at the top of `01-base.css` (`--sw-bg`, `--sw-pink`, `--sw-cyan`, â€¦) and the token block in `03-states.css`. Edit those, re-run `apply.ps1`, reload.

Want to add your own tweaks? Drop an `NN-*.css` file next to `apply.ps1` â€” say `04-mine.css`. The script globs `[0-9][0-9]-*.css` and picks it up automatically, no script edits required.

## Caveats

Read these before installing â€” they're the honest trade-offs:

- **It patches; it doesn't extend.** Kilowave writes into Kilo's extension folder. That's reversible (`-Revert`, plus every `.bak`), but it isn't a supported extension point, and Kilo makes no promises about it.
- **Updates wipe it.** Every Kilo update means re-running `apply.ps1`.
- **Selectors can drift.** The styling hooks onto Kilo's internal `[data-slot=â€¦]` attributes. A future release may rename them, leaving parts of the theme inert â€” visually incomplete rather than broken.
- **Syntax colours stay Kilo's.** Shiki writes token colours inline on each span, where CSS can't reach. The code block *container* is themed; the keyword colours aren't.
- **Windows only.** The installer is PowerShell. The CSS itself is portable â€” on macOS or Linux, append the layers to the same files by hand.

## Credits

Palette inspired by [SynthWave '84](https://github.com/robb0wen/synthwave-vscode) by Robb Owen.
Not affiliated with Kilo Code.

## License

[MIT](LICENSE)
