# Film Emulation (Lightroom Classic Plugin)

A floating-window Adobe Lightroom Classic plugin for applying color and black-and-white film stock looks with live sliders for **Intensity**, **Fade**, and **Curve Temp**, toggles for **Grain** and **Color/B&W Mix**, plus **Prev/Next** cycling, **Before/After**, **Revert**, and **Re-Apply**.

## Installation

1. Put `info.lua`, `FilmStocks.lua`, and `FilmEmulationDialog.lua` inside a folder named `FilmEmulation.lrplugin`.
2. In Lightroom Classic, open **File > Plug-in Manager…** and click **Add**.
3. Select the `FilmEmulation.lrplugin` folder and enable the plugin.

## Usage

1. Select one or more photos in Lightroom Classic.
2. Open **Film Emulation…** from the **Library**, **Develop**, or **Export** menu.
3. Pick a film stock button or use **◀ Prev** / **Next ▶** to cycle through all 29 film stocks.
4. Adjust **Intensity** (`0%–150%`), **Fade** (`-20` to `+45`), or **Curve Temp** (`-30` to `+30`, color stocks only), and toggle **Grain** or **Color/B&W Mix** (applies HSL mixer adjustments on color stocks and Black & White Mix filter values on B&W stocks) as needed.
5. Use **Before/After**, **Revert** (restores session backups), or **Re-Apply** from the dialog.

## Included Film Stocks

- **Color (17):**
  - **Kodak:** Kodak Portra 160, Kodak Portra 400, Kodak Portra 800, Kodak Gold 200, Kodak UltraMax 400, Kodak Ektar 100, Kodachrome 64, Kodak Vision3 250D, Kodak Vision3 500T
  - **Fujifilm:** Fuji Velvia 50, Fuji Provia 100, Fuji Superia 400, Fuji Pro 400H
  - **CineStill:** Cinestill 400D, Cinestill 800T, Cinestill 50D
- **Black & White (12):**
  - **Kodak:** Kodak Tri-X 400, Kodak T-Max 400, Kodak Double-X 5222
  - **Ilford:** Ilford HP5 Plus, Ilford FP4 Plus, Ilford Delta 100, Ilford Delta 400, Ilford Delta 3200, Ilford XP2 Super
  - **Fujifilm:** Fujifilm Neopan Acros II
  - **Agfa:** Agfa APX 100, Agfa APX 400

## Files

- `info.lua` — Plugin metadata, version (`1.1.1`), and menu entries.
- `FilmStocks.lua` — Film stock presets, tone curves, color grading, HSL mixer (`HSL`), Black & White Mix (`BWMix`), and category/manufacturer layout.
- `FilmEmulationDialog.lua` — Floating UI, curve/HSL/B&W mix/setting calculations, session backup/Before-After/revert, and live watcher.
