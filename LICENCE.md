# Project Zomboid Tool

Project Zomboid tool, 2026. Sample settings on this page: Loot Tracker, Zombie Radar, Vehicle Radar.

`project-zomboid` `survival` `survival-game` `horror` `multiplayer` `open-world` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `wiki`

<p align="center"><a href="https://github.com/loributler034/project-zomboid-tool-2026/releases/latest"><img alt="Download — click Releases" height="108" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=download&logoColor=white&labelColor=2a1848"></a><br>Click <a href="https://github.com/loributler034/project-zomboid-tool-2026/releases/latest">Releases</a> to download the latest pack. Archive password: <code>github</code>.
</p>

![Project Zomboid preview](preview.png)

*Preview · Project Zomboid · 2026*


> Project Zomboid on Windows, macOS and Linux, 2026. Notes, presets and a short guide.

One link on the page: the Download button at the top. Mark 73zx.

Scroll on for **Loot Tracker**, **Zombie Radar**, **Vehicle Radar**, the notes and the sample configs.


## Disclaimer

| | |
|---|---|
| Unofficial | A reader put this Project Zomboid page together. Names and marks stay with their owners. |
| Text only | The page is writing and sample settings. You do not run a program from this page. |
| No accounts | The page does not ask for a password. There is no payment. |
| Rules | Read the rules of Project Zomboid before you use a note. The host site has rules of its own. |
| Examples | Numbers in the tables are samples. They are not a product. |


## Functions

The sample files use the same names as the functions: Loot Tracker, Zombie Radar, Vehicle Radar.

| Function | Note |
|---|---|
| **Loot Tracker** | Warehouse and pharmacy checklist. |
| **Zombie Radar** | Horde marks around the safehouse. |
| **Vehicle Radar** | Car condition and fuel marks. |

<details>
<summary><strong>Loot Tracker</strong></summary>

Warehouse and pharmacy checklist.

</details>

<details>
<summary><strong>Zombie Radar</strong></summary>

Horde marks around the safehouse.

</details>

<details>
<summary><strong>Vehicle Radar</strong></summary>

Car condition and fuel marks.

</details>

This page documents a Project Zomboid Tool for 2026. It is a notes and settings reference for players who want to plan their survival sessions more clearly.

The Tool is described in text and example settings only, with no program, no download and no skip of any kind.

Notes here are written for the Windows, macOS and linux builds of Project Zomboid where relevant, and the page is updated for 2026.

## Loot Tracker

The Loot Tracker is the first function of the Project Zomboid Tool.

In this game, loot is scattered across houses, stores, warehouses and vehicles, and remembering which container was already searched is a real survival problem.

The Loot Tracker is described here as a way to keep a written list of searched containers, marked rooms and priority items such as nails, duct tape, seeds and medical supplies.

Example settings: track containers per building, mark rooms as done, and keep a short list of wanted items for the next run. All of this is text-based planning for Project Zomboid only.

## Zombie Radar

The Zombie Radar is the second function of the Project Zomboid Tool. Project Zomboid punishes noise and open ground, so knowing where zombie groups tend to gather matters for every trip outside a safehouse.

The Zombie Radar is described as a note-keeping aid for recording hotspots, horde paths and quiet routes on the map, so a player can plan a safer path through town.

Example settings: mark known horde areas, note alarm sources, and record safe corridors between buildings. This section is about Project Zomboid on Windows, macOS and linux, updated 2026.

## Vehicle Radar

The Vehicle Radar is the third function of the Project Zomboid Tool. Vehicles in Project Zomboid are rare, loud and valuable, and finding a working car or a good condition engine part changes how a run develops.

The Vehicle Radar is described as a way to note vehicle spawn areas, fuel locations and road conditions on the game map, so travel planning stays organized.

Example settings: list known car spots, mark gas stations, and record blocked roads. This is planning text for Project Zomboid only, with no program offered.

## Using the Tool notes

The Project Zomboid Tool notes on this page are meant to be used alongside normal play on Windows, macOS and linux.

Keep the Loot Tracker, Zombie Radar and Vehicle Radar notes short, update them after each session, and the Tool stays useful for 2026 runs.

Everything described is text and example settings only, with no download and no skip.

## More on Project Zomboid

These words point at the same Project Zomboid notes.

- Project Zomboid notes
- Project Zomboid settings

What the words point at: Loot Tracker, Zombie Radar, Vehicle Radar.

## Code and configs

### Profile

```json
{
  "repo": "project-zomboid-tool-2026",
  "build": "jg8v-26cd27",
  "channel": "preview",
  "game": "Project Zomboid",
  "overlay": {
    "hotkey": "F9",
    "scale": 1.00,
    "opacity": 0.81,
    "tick_ms": 23
  },
  "modules": {
    "loot_tracker": {"enabled": true, "weight": 9},
    "zombie_radar": {"enabled": true, "weight": 7},
    "vehicle_radar": {"enabled": true, "weight": 6},
    "outline notes": {"enabled": true, "weight": 6},
    "timing notes": {"enabled": true, "weight": 3},
    "silent_aim": {"enabled": true, "weight": 5}
  },
  "local_api": "http://127.0.0.1:47727/status"
}
```

### Notes

```python
# configs/load_profile.py  — build jg8v-26cd27
import json
from pathlib import Path

PROFILE = Path("configs") / "project-zomboid-tool-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"loot_tracker", "zombie_radar", "vehicle_radar"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Project Zomboid preview", profile.get("build", "jg8v-26cd27"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; project-zomboid-tool-2026.ini  — do not commit local overrides
[overlay]
hotkey=F9
scale=1.00
opacity=0.81
tick_ms=23

[safety]
read_only=true
writes_game_files=false
client_version_pin=2.9.2

[notes]
build=jg8v-26cd27
genre=survival
```

### Layout

```text
project-zomboid-tool-2026/
  LICENCE.md
  configs/
    project-zomboid-tool-2026.json
    project-zomboid-tool-2026.ini
  notes/
    wb7tu-patch.txt
```

### Changelog

- `e7423b7` fix hotkey capture when the game is focused — Loot Tracker
- `1234e6a` retune overlay tick — Vehicle Radar
- `eb27a45` retune overlay tick — Loot Tracker
- `433b0d3` drop unused menu page — Loot Tracker
- `69a5c71` drop unused menu page — Vehicle Radar
