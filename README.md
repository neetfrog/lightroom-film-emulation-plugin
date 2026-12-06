# Film Emulation (Lightroom Classic Plugin)

A floating-window Adobe Lightroom Classic plugin for applying color and black-and-white film stock looks with live sliders for **Intensity**, **Fade**, **Curve Temp**, and **Grain**, plus **Prev/Next** cycling, **Virtual Copy**, **Revert**, and **Re-Apply**.

## Installation

1. Put `info.lua`, `FilmStocks.lua`, and `FilmEmulationDialog.lua` inside a folder named `FilmEmulation.lrplugin`.
2. In Lightroom Classic, open **File > Plug-in Manager…** and click **Add**.
3. Select the `FilmEmulation.lrplugin` folder and enable the plugin.

## Usage

1. Select one or more photos in Lightroom Classic.
2. Open **Film Emulation…** from the **Library**, **Develop**, or **Export** menu.
3. Pick a film stock button or use **◀ Prev** / **Next ▶** to cycle through the 18 stocks.
4. Adjust **Intensity** (`0%–150%`), **Fade** (`-20` to `+45`), **Curve Temp** (`-30` to `+30`, color stocks only), or **Grain** as needed.
5. Use **Virtual Copy**, **Re-Apply**, or **Revert** (restores session backups) from the dialog.

## Included Film Stocks

- **Color:** Kodak Portra 400, Portra 800, Gold 200, Ektar 100, Kodachrome 64; Fuji Velvia 50, Provia 100, Superia 400, Pro 400H; CineStill 800T, 50D.
- **Black & White:** Kodak Tri-X 400, T-Max 400; Ilford HP5 Plus, FP4 Plus, Delta 100; Agfa APX 100, APX 400.

## Files

- `info.lua` — Plugin metadata, version (`1.1.1`), and menu entries.
- `FilmStocks.lua` — Film stock presets and category/manufacturer layout.
- `FilmEmulationDialog.lua` — Floating UI, curve/setting calculations, session backup/revert, and live watcher.
