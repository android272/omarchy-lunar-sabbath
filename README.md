# Lunar Sabbath

An offline Omarchy bar plugin for the Moon: phase, calendar, lunar cycle, events, and local moonrise and moonset. Configurable Sabbath rules are part of the same widget, so one plugin covers both the astronomy and the counting systems.

The plugin does not decide which Sabbath count is correct. The active rule is labeled on the panel, and switching rules updates the gold highlighting and the Sabbath lists.

Vibecoded: built with AI assistance rather than typed by hand.

## Bar

The widget is separate from the clock. It draws the illuminated portion of the Moon, north up: waxing light is on the right. A new moon is a dark disk with a rim so the empty moon stays visible. Every other phase is only the lit shape, with no ring. The disk uses the bar color. On a Sabbath under the active rule it turns gold.

- Left click opens the panel on the tab you last left open. The first open is Tonight.
- Middle click opens the panel on the next Sabbath, counting today when today is one.
- Right click cycles the bar label: moon only, illumination percent, `S` on Sabbath days, and the word Sabbath on Sabbath days.
- The hover tooltip shows the phase, illumination, days until the next Sabbath, and the active rule.

Extra labels are hidden when the bar is vertical. The mode still cycles, and the tooltip names it.

## Panel

Tonight, Calendar, Cycle, Sabbaths, and Events share one selected date. The Cycle tab draws one lunar month, new moon to new moon, with the dates of the principal phases and cards that open those dates on Tonight. The Sabbaths tab lists the next eight Sabbaths from the selected date, starting with the first one on or after it. Countdowns are measured from today, and Sabbaths already past read `past`. The keyboard button to the left of Settings opens the hotkey list. Settings open from the cog button. Either menu closes from its X button.

Keyboard, when the panel is open and a text field is not focused:

| Key | Action |
| --- | --- |
| 1–5 | Tonight, Calendar, Cycle, Sabbaths, Events |
| Left / H, Right / L | Previous or next day |
| Up / K, Down / J | Previous or next week |
| T | Today |
| N | Next new moon |
| F | Next full moon |
| B | Next Sabbath |
| G | Settings |
| ? | Hotkeys |
| Esc | Close hotkeys or settings, then the panel |
| Tab / Shift+Tab | Next or previous shell panel |

## Sabbath rules

Lunar days are local civil dates, midnight to midnight. A location is not required for the phase or the Sabbath count.

- **1 / 8 / 15 / 22 / 29.** Day 1 is the new moon, marked as a special day rather than a Sabbath. Sabbaths are days 8, 15, 22, and 29. Day 30, when the month has one, is only a transition.
- **7 / 14 / 21 / 28.** Sabbaths fall on those lunar days.
- **Continuous week (Saturday).** An unbroken Saturday Sabbath for comparison. It ignores the new-moon basis.

The new-moon basis shifts lunar day 1:

- Calculated conjunction: the local date of the astronomical new moon.
- First visible crescent, +1 day.
- First visible crescent, +2 days.

These offsets are a simple stand-in for first visibility, not a sighting model.

## Location

Moonrise, moonset, and local eclipse visibility use a latitude, longitude, and IANA timezone. Phase and Sabbaths work without them and follow the computer's timezone. The shell has no `Intl` timezone database, so a saved timezone is read from `/usr/share/zoneinfo`.

Settings can search a small built-in city list, save a place entered by hand, or clear the active location while keeping saved places. Times are 24-hour.

## Events

The Events tab shows the next few notable events after the selected date, in chronological order. Countdowns are measured from today, so they stay the same as you navigate, and events already past read `past`. Times are offline approximations.

- **Solar and lunar eclipses.** Estimated from the same low-precision Sun and Moon used for the phase. Total lunar eclipses are labeled **Blood Moons** and drawn with a red ring/tinted moon. Penumbral lunar eclipses are included and described as subtle. A solar eclipse's global type can differ from what is visible at the saved location.
- **Supermoons and Micromoons.** Full moons that are unusually close to or far from Earth, using a distance threshold and labeled with the Moon's distance.
- **Blue Moons and Black Moons.** Calendar-month definition: the second full moon or second new moon in a calendar month.
- **Perigee and Apogee.** The Moon's closest and farthest approach in an anomalistic cycle.
- **Solstices and Equinoxes.** Seasonal Sun events, included because they are useful nearby astronomical markers.

Each card draws the Moon on the left at that event's phase, with a subtle size cue for closer/farther events. Blood Moons and Blue Moons keep their red or blue tint in the calendar, cycle, and Sabbath lists too.

## Requirements

- Omarchy Quattro with the `omarchy-shell` plugin system. The plugin targets the 4.5 / 4.6 plugin APIs.
- Nothing else at runtime. The phase, calendar, Sabbath, and event calculations are local JavaScript; the plugin is fully offline.
- For development checks only: Node.js, Python 3, `qmllint`, and Quickshell (`qs`).

## Install

Install from the public repository with the Omarchy CLI:

```bash
omarchy plugin add https://github.com/android272/omarchy-lunar-sabbath.git --enable
```

The plugin ID is `io.github.android272.lunar-sabbath`. The manifest places it on the right side of the bar by default. If the widget does not appear immediately, rescan the shell plugin directory:

```bash
omarchy-shell shell rescanPlugins
omarchy plugin enable io.github.android272.lunar-sabbath
```

To install from a local checkout instead:

```bash
omarchy plugin validate .
install_dir="${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/plugins/io.github.android272.lunar-sabbath"
rm -rf "$install_dir"
mkdir -p "$install_dir"
cp -a "$PWD"/. "$install_dir"/
omarchy-shell shell rescanPlugins
omarchy plugin enable io.github.android272.lunar-sabbath
```

Run that from the repository, not from your home directory. `cp -a .` from `~` tries to copy your home directory into the plugin folder. If enable says the plugin is not known, run the `rescanPlugins` line first.

Settings are stored in `${XDG_STATE_HOME:-~/.local/state}/lunar-sabbath/settings.json`. The directory is mode `0700` and the file is mode `0600`. After the first save, that file wins over the `shell.json` seed (`displayMode`, `sabbathRule`, `newMoonBasis`). The same file stores the last selected tab.

## Remove

Disable the widget and remove the checkout:

```bash
omarchy plugin disable io.github.android272.lunar-sabbath
omarchy plugin remove io.github.android272.lunar-sabbath --yes
```

Removing the plugin does not delete its saved settings. Delete them explicitly if you want a clean state:

```bash
rm -rf "${XDG_STATE_HOME:-$HOME/.local/state}/lunar-sabbath"
```

## Checks

```bash
scripts/check.sh
```

That runs the calculation tests, `omarchy plugin validate`, `qmllint`, and headless Quickshell smokes for the astronomy library, the drawn moon, and settings persistence. The smokes use a temporary state directory and do not enable the plugin.

## License

MIT. See [LICENSE](LICENSE).
