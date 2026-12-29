# baheeg: a desktop buddy that looks like you

A small cartoon character who lives on your Windows desktop. He wanders along the taskbar, naps, plays guitar, does push-ups, hops onto your windows, tells jokes and reminds you to drink water. When it rains in your city he opens an umbrella.

The default character is BAKOURA. He wears a navy hoodie and grey sweatpants and speaks Franco-Arabic (Egyptian Arabic in Latin letters). See [MAKE_YOUR_OWN.md](MAKE_YOUR_OWN.md) to customize him.

**Wallpapers to go with him** (an animated Alexandria and seven pixel-art stills): see [wallpapers/](wallpapers/README.md).

## Features

- Walks, sits, sleeps, dances, climbs the screen edges, peeks, rides on top of windows. You can drag and throw him.
- 16 outfits, picked from the right-click menu.
- On the wallpaper strip, he walks for three minutes, sits for a one-minute tea break and gets up to walk again. Choose **Sit and drink tea** under **Do something** or in the wallpaper tray's **Make him…** menu to start a break on demand.
- Speech bubbles, jokes, moods, and comments on the app you are using (it reads the program name only, never window titles).
- Pomodoro, timer, water and break reminders, weather.
- Rain mode from live [Open-Meteo](https://open-meteo.com/) data, including gusts that steal the umbrella.
- 8-bit sound effects, and a local control API.

## Requirements

- Windows 10 or 11.
- Python 3 with Tkinter (included in the python.org installer; tick "Add to PATH"). Developed on Python 3.12.
- No packages are needed to run him. Pillow is needed only to redraw the art.

## Run

```
git clone https://github.com/omarashour04/baheeg.git
cd baheeg
```

Then double-click `run_buddy.bat`. No window opens; he just appears.

To start him at login, right-click him and choose Settings, then "Start with Windows". That option adds a Windows startup entry and the `OmarBuddyWatchdog` scheduled task. Toggle it again or run `python supervisor.py --uninstall` to remove both.

If something goes wrong, `run_buddy_debug.bat` keeps a console open with the error.

## Stop

- Right-click him, then Quit. He stays away until your next login or the next `run_buddy.bat`.
- Or double-click `stop_buddy.bat`.
- To remove him: `python supervisor.py --uninstall`, then `python supervisor.py --stop`, then delete the folder and `%APPDATA%\OmarBuddy`.

Other commands: `python supervisor.py --status`, `--install`.

## Control API

Listens on `http://127.0.0.1:47832` (your computer only).

| Request | What it does |
|---|---|
| `GET /status` | What he is doing: outfit, visibility, mute, rain, pomodoro, available actions |
| `GET /weather` (`?refresh=1`) | The last weather reading |
| `POST /cmd` `{"cmd": ..., "value": ...}` | Sends a command |

Commands: `show hide toggle quit start outfit mute pomodoro timer say do follow windows talk reminders ground wallpaper wallpaper_auto weather recenter autostart`

```
{"cmd": "outfit",   "value": "Ferrari Jacket"}
{"cmd": "do",       "value": "tea"}
{"cmd": "pomodoro", "value": "25/5"}
{"cmd": "say",      "value": "Hello!"}
```

## Optional extras

"Ride the tram" and the "Ground: wallpaper strip" option work with the [live Alexandria wallpaper](wallpapers/README.md). Without it he simply finds no tram. "Change wallpaper by time of day" uses images in `Pictures\RetroWallpapers`, named `wp_01_*.png` to `wp_07_*.png`; the [still wallpaper generator](wallpapers/README.md#still-wallpapers-stills) makes a set.

## Files

| File | Purpose |
|---|---|
| `character.json` | **Your buddy**: name, look, outfits, city |
| `phrases.py`, `nokat.py`, `app_react.py` | What he says: lines, jokes, app comments |
| `app.py` | The buddy: movement, menu, behaviours, weather, control API |
| `supervisor.py` | Keeps him running; start, stop, install, uninstall |
| `sprite_art.py`, `anim_defs.py` | Draws the character and defines the animations |
| `build_sprites.py`, `split_sheets.py` | Turn that drawing into the PNGs in `art/` |
| `sprites.py` | Loads the PNGs |
| `menu_ui.py`, `timer_ui.py`, `winutil.py`, `sounds.py`, `tram.py` | Menu, timer window, Windows helpers, sounds, tram feed |
| `art/Small/` | The built art the app loads |

Your settings and your own lines are kept in `%APPDATA%\OmarBuddy`. The name "OmarBuddy" is also used for that folder and the startup entries; it is internal and you can leave it.

## License

[MIT](LICENSE). Copy it, change it and share it; keep the copyright notice.
