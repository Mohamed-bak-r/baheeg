# Wallpapers

Two sets, made to go with the [desktop buddy](../README.md) and usable without it. Both keep a flat strip at the bottom for him to walk on.

![Corniche view](live/thumb.png)

## Live wallpaper: Alexandria (`live/`)

Seven animated views: the Corniche harbour, Bibliotheca Alexandrina, the city from above, Qaitbay Citadel, Stanley Bridge, Montaza Palace and Raml Station. Weather, sunrise and sunset come from [Open-Meteo](https://open-meteo.com/) (no API key), with rain, storms, fog and night lights.

**Needs:** Windows 10 or 11, Python 3 (with Tkinter for the tray menu; no packages to install), and Microsoft Edge or Chrome.

| To | Do |
|---|---|
| Start now | `start_wallpaper.bat` |
| Start now and at every login | `install_autostart.bat` |
| Stop | `stop_wallpaper.bat`, or Quit in the tray menu |
| Remove from startup and stop | `remove_autostart.bat` |

The wallpaper draws behind your desktop icons. By default it closes its dedicated browser when any app window is visible. The tray controller starts the wallpaper again when you return to the desktop. You can turn this off with **Close when apps are open** in the tray menu. The menu also lets you choose a view, pause the animation and toggle the weather text.

`install_autostart.bat` adds a registry `Run` entry and a scheduled task named `AlexandriaLiveWallpaperWatchdog`. Settings are in `%APPDATA%\AlexandriaWallpaper` and the log is `%TEMP%\alexandria_wp.log`.

Without the runner, you can open `index.html` in a browser (keys: W weather, T fast day, H text, L live), or add it to [Lively Wallpaper](https://github.com/rocksdanister/lively).

### Change the city

Edit `let LAT=31.2001,LON=29.9187;` near the top of `live/index.html` (for Lively, also the two values in `LivelyProperties.json`). For a city outside Egypt, change the `Africa/Cairo` time zone in `cityClock` to match. The scenery and the "Alexandria" labels stay. While the buddy is running, his city's rain and wind are used too (see `character.json`).

### Change the scenes

The Corniche harbour is drawn in `index.html`. The other six are one file each in `live/scenes/`, and each calls `registerScene({id, title, build, draw, lights})`. To add one, copy a scene file, give it a new `id`, add its `<script>` tag in `index.html`, and add it to `VIEW_LABELS` in `live_wallpaper.py` so it shows in the tray menu. Scenes are drawn at 1920x1080, with the walkable strip starting at y=912.

## Still wallpapers (`stills/`)

A script that draws seven pixel-art wallpapers: dawn hills, seaside, pyramids at sunset and at night, a city at dusk and at night, and a cosy room.

```
pip install pillow
python make_wallpapers.py out
```

They are written to `out` in 1080p, 1440p and 4K. To have the buddy change them by time of day, copy the `wp_*.png` files from one size folder into `Pictures\RetroWallpapers` and turn on "Change by time of day" in his menu.
