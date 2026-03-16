# Practice Timers

A World of Warcraft addon that replays boss ability timelines at a target dummy using BigWigs bars.

## Requirements

- [BigWigs](https://www.curseforge.com/wow/addons/big-wigs) must be installed and enabled.

## Installation

Copy the `practice-timers` folder into your WoW addons directory:

```
World of Warcraft/_retail_/Interface/AddOns/practice-timers
```

## Usage

1. Open BigWigs settings at least once with `/bw` (required for bars to display)
2. Open the UI with `/pt` or `/practicetimers`
3. Select a **boss** from the dropdown
4. Select a **difficulty** (Heroic or Mythic)
5. Click **Start** — BigWigs bars will begin firing on the pull clock schedule
6. Click **Stop** to halt all timers and clear bars
7. Click **Reset** to stop and reset the pull clock to 0:00

### Slash commands

| Command | Action |
|---|---|
| `/pt` | Toggle the UI open/closed |
| `/pt start` | Start the current selection |
| `/pt stop` | Stop all timers |
| `/pt reset` | Stop and reset the pull clock |

## Supported Bosses

| Boss | Heroic | Mythic |
|---|---|---|
| Averzian | ✓ | ✓ |
| Vorasius | ✓ | ✓ |
| Vanguard | ✓ | |
| VaelgorAndEzzorak | ✓ | |
| Salhadaar | ✓ | ✓ |
| Chimaerus | ✓ | |
