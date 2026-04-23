# Keyboard & Input UX

Non-obvious input behaviours worth remembering.

## Key remaps

| Physical key | Actual behaviour |
|---|---|
| CapsLock | Ctrl |
| Right Alt | Compose key (see below) |

## App launcher shortcuts

| Shortcut | Action |
|---|---|
| Super+Space | rofi app launcher |
| Super+Period | rofimoji emoji picker (light skin tone) |
| Super+Return | Terminal (kitty) |
| Super+Shift+S | Screenshot (region select → saved to file) |
| Super+Shift+C | Color picker (picks from screen → hex copied to clipboard) |

## Window management

| Shortcut | Action |
|---|---|
| Super+H/J/K/L | Resize active window (left/down/up/right) |
| Super+Shift+H/J/K/L | Move window in layout |
| Super+Arrows | Move focus |
| Super+C | Close window |
| Super+F | Fullscreen |
| Super+Shift+E | Exit Hyprland |

## Compose key

Right Alt is the compose key. Press it, then a sequence to produce special characters. Examples:

| Sequence | Output |
|---|---|
| RAlt `'` `e` | é |
| RAlt `"` `u` | ü |
| RAlt `^` `e` | ê |
| RAlt `~` `n` | ñ |
| RAlt `-` `-` `-` | — (em dash) |
| RAlt `-` `-` | – (en dash) |
| RAlt `n` `b` | ⬭ (nib angle — 2D nib footprint) |
| RAlt `p` `t` | 📐 (pen-to-paper — 3D pen tilt) |
| RAlt `/` `/` | ⟋ (penmanship slant — 2D letter lean; overrides default `\`) |

Press Escape to cancel an in-progress compose sequence.

Note: compose sequences do not work in kitty due to kitty's keyboard protocol. Use a graphical app if you need them.

## Scroll speed

The TrackPoint and touchpad scroll speed can be tuned live from the ironbar sensitivity
sliders (currently a work in progress — scroll or drag to adjust).

Hold **PrtScr** while scrolling for temporarily faster scroll speed (applies to both
TrackPoint and touchpad). Releases back to normal on key release.
