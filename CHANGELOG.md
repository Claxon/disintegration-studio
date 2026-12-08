# Changelog

## 1.1.0

- **Updates itself with Nova Updater.** Installing registers the plugin with Nova Updater, the Nova Reaction tray app that keeps apps up to date, and installs Nova Updater too if this computer hasn't got it. Nova Updater then installs each new version of the plugin by itself; Photoshop picks it up the next time it starts. Uninstalling stops it.
- The installer asks nothing, so it can run hidden, and running it again over an installed version is fine. If Photoshop is open it waits for it to close, as before.

## 1.0.1

- **If Photoshop closes while the plugin is working**, the next time you use it the plugin says which step it was on and stops doing that step by itself: it uses its JavaScript engine instead of the WebAssembly one, asks you to select the subject instead of running Select Subject, uses Content-Aware Fill instead of Generative Fill, or encodes the preview itself. The log of that session is kept as `disintegration-log-previous.txt`.
- The WebAssembly engine is now started after the plugin has loaded, not while it loads.
- The plugin no longer probes the graphics card (canvas and WebGL) at start-up just to write it in the log.

## 1.0.0

First public release.

- **Quick Disintegrate**: one menu command that finds the subject, fills the background behind it, chooses a direction and applies the effect with the look you last used.
- **Open Disintegration Studio…**: one dialog with a large live preview on the left and the settings on the right, on seven tabs: Subject, Paint, Dispersion, Tips, Particles, Motion and Look. **Cancel / Apply / OK** sit at the top of the settings. The dialog can be resized, remembers its size and the tab you last used, and shows the version that is running.
- **Subject**: found with Select Subject, taken from your own selection, picked by dragging a box around it (one person in a crowd, say), or taken from a layer that is already cut out.
- **Background** behind the subject: Generative Fill, Content-Aware Fill, or none. Generative Fill falls back to Content-Aware Fill when it is not available.
- **Automatic dispersion** that chooses the direction with the most room and starts at the subject's leading edge, from one side, from a point or from all edges. Aim it by dragging the start point and the arrow on the preview, or with the direction dial.
- **Paint** regions to disperse or protect, with brush size, edge, strength and **Blend**: paint fades out past its edge, and across the fade fewer pieces leave, they are smaller and they stay closer. The brush outline shows the edge, where the soft edge starts to fade, and how far Blend reaches. The **Mask** view shows what is removed and what is protected.
- **14 brush tips** for the pieces — chips, flakes, crumbs, splatter, grit, ash, slivers, dry brush, petals, smoke, dust, shards, squares and dots — each in several variations, mixed in any proportion with a coloured mix bar and a library to pick from.
- **New Brush Tip from Selection or Layer**: turn any selection, or any image on a layer, into a brush tip of your own (up to 12).
- Every piece bites a hole of its own shape out of the subject, so the holes match the flying pieces. Pieces take their colour, and optionally their picture detail, from the part of the subject they came from.
- Particle, motion and look settings with live pictures of what they do, 14 built-in presets, your own presets, Shuffle, undo/redo, and **Fine** adjustment for precise values.
- **Fast live preview**: the effect is worked out by an engine compiled to WebAssembly (with the same engine in JavaScript as a fallback), and while you drag, paint or aim, the preview draws a quicker draft and sharpens when you stop.
- **Non-destructive result**: a *Disintegration* layer group holding *Particles*, *Subject* (with a layer mask) and *Background fill*. Select it and open the dialog again to edit the effect.
- 8-bit and 16-bit RGB documents.
- One-click Windows installer that makes sure Photoshop loads the version you installed.
