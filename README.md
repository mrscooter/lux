# ✨ lux

A friendly CLI wrapper for [g213-led](https://github.com/SebiTimeworx/g213-led) to control Logitech G213 Prodigy keyboard lighting with presets, gradients, and more.

<p align="center">
  <img src="media_assets/demo_pics/gradient.jpeg" width="45%">
  <img src="media_assets/demo_pics/slovakia.jpeg" width="45%">
</p>

## Features

- 🏳️ **Named presets** — Apply country flags, royal colors, and special effects with simple names
- 🎨 **Custom colors** — Set any RGB hex color
- **Gradients** — Smooth color transitions across keyboard zones
- 🔄 **Rotation mode** — Cycle through presets automatically
- 🎲 **Random mode** — Surprise yourself with random colors, gradients, or presets
- 🏷️ **Aliases** — Multiple names for the same preset (e.g., `USA`, `Murica`, `FREEDOM` 🦅)

## Requirements

- Python 3.10+
- [g213-led](https://github.com/SebiTimeworx/g213-led) installed and in PATH

## Installation

```bash
git clone https://github.com/mrscooter/lux.git
cd lux
chmod +x lux

# Optional: add to PATH
sudo ln -s $(pwd)/lux /usr/local/bin/lux
```

## Usage

### Apply a preset

```bash
lux Slovakia          # 🇸🇰 Slovak flag (also: slovakia, Slovensko, slovensko)
lux Vatican           # 🇻🇦 Vatican flag (also: Vaticano)
lux royal-blue        # 🔵 Solid color
```

### List all presets

```bash
lux -l
lux --list
```

### Custom RGB color

```bash
lux -rh ff0000        # 🔴 Solid red
lux --rgbhex 00ff00   # 🟢 Solid green
```

<img src="media_assets/demo_pics/some-color.jpeg" width="50%">

### Gradient

```bash
lux -g ff0000 0000ff        # 🔴 ➜ 🔵 Red to blue
lux --gradient ff0000 0000ff
lux -g ff0000 0000ff -v     # Verbose: shows each zone color
```

<img src="media_assets/demo_pics/gradient.jpeg" width="50%">

### Random mode

```bash
lux -R                # 🎰 Full surprise: random preset, color, zones, or gradient
lux -R flag           # 🏳️ Random flag preset
lux -R color          # 🎨 Random color preset
lux -R classic        # 🏛️ Random classical art era preset
lux -R wife           # 💙 Random pick from the wife's presets
lux -R preset         # Random preset from all categories
lux -R -v             # Verbose: also shows random colors, zones and gradients
```

### Rotation mode

```bash
lux -r                # Cycle through every named preset (flags, colors, specials, classics, wife)
lux -r flags          # Cycle through all flag presets
lux -r colors         # Cycle through all color presets
lux -r specials       # Cycle through all special presets
lux -r classics       # Cycle through all classical art era presets
lux -r wife           # Cycle through the wife's presets
lux -r flags -i 3     # 3 second interval (default: 5)
lux -r flags -v       # Verbose: shows current preset
```

### Options

| Option | Short | Description |
|--------|-------|-------------|
| `--list` | `-l` | List all available presets |
| `--rgbhex RRGGBB` | `-rh` | Apply raw RGB hex color |
| `--gradient LEFT RIGHT` | `-g` | Apply gradient between two colors |
| `--random [CATEGORY]` | `-R` | Random mode (flag/color/classic/wife/preset/all) |
| `--rotate [CATEGORY]` | `-r` | Rotate through presets (flags/colors/specials/classics/wife/all, default: all) |
| `--interval SECONDS` | `-i` | Rotation interval (default: 5) |
| `--verbose` | `-v` | Show detailed output |

### Tab completion

Preset names, categories and options complete on Tab, also after `sudo`. The names come from `lux` itself, so new presets show up without touching the scripts.

zsh, in `~/.zshrc` after `compinit` (after `source $ZSH/oh-my-zsh.sh` when using oh-my-zsh):

```bash
fpath+=(/path/to/lux/completions)
autoload -Uz _lux && compdef _lux lux
```

bash, in `~/.bashrc`:

```bash
source /path/to/lux/completions/lux.bash
```

## Available Presets

### Flags
🇸🇰 Slovakia · 🇺🇸 USA · 🇻🇦 Vatican · 🇵🇱 Poland · 🇭🇷 Croatia · 🇧🇹 Bhutan · 🇲🇳 Mongolia · 🇺🇬 Uganda

<p>
  <img src="media_assets/demo_pics/slovakia.jpeg" width="32%">
  <img src="media_assets/demo_pics/vatican.jpeg" width="32%">
  <img src="media_assets/demo_pics/uganda.jpeg" width="32%">
</p>

### Colors
🔵 royal-blue · 💚 emerald-green · 🍷 bordeaux · ❤️ royal-red · 💜 royal-purple
🥇 gold · 💎 sapphire · ❤️‍🔥 ruby · 🔮 amethyst · 🤍 ivory · 🍇 burgundy · 🌊 navy · 🥉 bronze

### Special
🌈 rainbow · 💚 magic-green (aka `i-am-hacker` 🧑‍💻) · 🌆 synthwave · 🌌 aurora
🔥 this-is-fine (aka `prod-is-down`) · 🧮 accountant · 🎄 christmas (aka `vianoce`)

### Classics
𓂀 tutankhamun · 🏺 amphora · 🦅 SPQR · 🤍 veronika (aka `vera-icon`) · 🌿 perpetua · 🟡 byzantine · 📖 charlemagne (aka `godescalc`) · 👑 regnum-sclavorum (aka `great-moravia`, `old-slavs`)
☦️ cyril-methodius (aka `greek-catholic`, `ikonostas`) · 📜 illuminated (aka `scriptorium`, `ctrl-c-ctrl-v`) · ⛪ stained-glass
🕯️ candlelight (aka `monk-mode`) · ⚗️ alchemy · 🕊️ rublev (aka `trinity`) · ⚜️ joan-of-arc (aka `johanka`, `jeanne-d-arc`)
🎨 fresco (aka `renaissance`) · 🐚 botticelli (aka `birth-of-venus`) · 🌗 chiaroscuro (aka `baroque`) · 🦪 vermeer (aka `girl-with-a-pearl-earring`)
🪽 sobieski (aka `winged-hussars`) · ⛪ slepciansky (aka `saviour-of-vienna`) · 🎻 vivaldi (aka `four-seasons`) · 🎀 rococo

### Wife's picks
💙 klein-blue (aka `blue-monochrome`) · 🔴 stranger-things (aka `upside-down`) · 🍂 gilmore-girls (aka `stars-hollow`)
⚡ harry-potter (aka `hogwarts`) · ❤️ love-actually (aka `laska-nebeska`) · 💍 lord-of-the-rings (aka `lotr`) · 🛒 kaufland

Run `lux -l` for the full list with aliases.

---

## For Developers

### Project Structure

```
lux
├── lux                    # Entry point script
├── completions/
│   ├── _lux               # zsh completion
│   └── lux.bash           # bash completion
└── lux_core/
    ├── __init__.py
    ├── cli.py             # Argument parsing and main logic
    ├── presets.py         # Preset definitions
    └── runner.py          # g213-led subprocess wrapper
```

### Adding a preset

Edit `lux_core/presets.py` and add to `_PRESET_DEFINITIONS`:

```python
# Solid color
{
    "aliases": ["my-color", "mycolor"],
    "description": "Optional description",
    "category": PresetCategory.COLOR,
    "type": "solid",
    "color": "ff00ff",
},

# Multi-zone (5 zones, left to right)
{
    "aliases": ["my-flag"],
    "description": "My country flag",
    "category": PresetCategory.FLAG,
    "type": "regions",
    "colors": ["ff0000", "ffffff", "0000ff", "ffffff", "ff0000"],
},
```

Categories: `PresetCategory.FLAG`, `PresetCategory.COLOR`, `PresetCategory.SPECIAL`, `PresetCategory.CLASSICAL`, `PresetCategory.WIFE`

### How it works

`lux` is a thin wrapper around `g213-led`. It translates presets into `g213-led` commands:

- Solid colors: `g213-led -a RRGGBB`
- Per-zone colors: `g213-led -r 1 COLOR1 && g213-led -r 2 COLOR2 ...`

The keyboard has 5 lighting zones (left to right).

---

## 🍺 License

```
THE BEER-WARE LICENSE (Revision 42):
mrscooter89@proton.me wrote this file. As long as you retain this notice
you can do whatever you want with this stuff. If we meet some day, and you
think this stuff is worth it, you can buy me a beer in return. 🍻
```
