<!-- Author: Ozy -->

# TankWarningsReaper

Tank warnings for WoW Classic with typed miss announcements and smart AoE handling.

## Features

- Typed miss detection using `COMBAT_LOG_EVENT_UNFILTERED`:
  - Warrior: Taunt/Growl/Challenging Shout → announce only RESIST/IMMUNE
  - Warrior: Mocking Blow → announce MISS/PARRY/BLOCK
  - Druid: Growl/Challenging Roar → announce only RESIST/IMMUNE
- First-resist-only for AoE taunts (reduces spam): announces only the first resist/immune per cast window
- Include target name toggle (“Taunt RESIST on %t!”)
- Per-context output routing (Raid: RAID_WARNING/RAID/YELL/SAY; Party: PARTY/YELL/SAY; Solo: YELL/SAY)
- Activation and optional 3s expiration warnings for major cooldowns
- Localized via the addon’s `Localization.lua`

## Commands

- `/twr`, `/tankreaper`, `/tankwarningsreaper` → open/close options

## Options

- Enable/disable outputs per context and channel
- Toggle announcements per ability
- Show expiration warnings (3s before end) for Last Stand and Shield Wall
- Include target name in failure messages

## Install

1. Copy the `TankWarningsReaper` folder into your `Interface/AddOns` directory
2. Launch the game and enable TankWarningsReaper
3. Type `/twr` to open the options

## Notes

- The options panel uses `BackdropTemplate`, `UICheckButtonTemplate`, and `UIPanelButtonTemplate` for compatibility with modern clients.
- AoE taunt resist aggregation uses a short (≈1s) window to capture the first resist/immune only.

## Development

- Saved variables: `TankWarningsReaperSV`
- Main files:
  - `TankWarningsReaper.toc`
  - `TankWarningsReaper.lua`
  - `TankWarningsReaper.xml`
  - `Localization.lua`

## License

MIT License — see `LICENSE`.


