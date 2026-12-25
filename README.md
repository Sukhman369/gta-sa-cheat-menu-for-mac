# gta-sa-cheat-menu-for-mac

A fullscreen-friendly, one-click **GTA San Andreas – The Definitive Edition** cheat menu for macOS, powered by [Hammerspoon](https://www.hammerspoon.org/).

## Features
- **Floats over macOS Fullscreen Spaces** (`popUpMenu` level + `canJoinAllSpaces` + `fullScreenAuxiliary`)
- **Non-activating overlay** so clicking a cheat does **not** pause the game
- **4 × 3 Quick-Tap Grid** — zero tabs, zero scrolling, color-coded for fast muscle memory
- **Reliable game-friendly keystrokes** with key hold duration (`25 ms`) + cheat queue so rapid clicks never scramble letters
- **Smart `Esc` handling** — closes the menu cleanly only while open, leaving `Esc` free for in-game Pause otherwise

## Controls
- **`F8`** or **`Ctrl + Alt + C`** (Windows keyboard) — toggle the cheat menu
- **`Esc`** or **`×`** — close the menu
- Click any **toggleable** cheat a second time to deactivate it

## Included Cheats (12)
| Category | Cheat | Code |
| :--- | :--- | :--- |
| Player & Police | Inf. Health | `BAGUVIX` |
| Player & Police | Clear Wanted | `ASNAEB` |
| Player & Police | Max Veh. Stats | `NATURALTALENT` |
| Weapons | Pro Weapons (Set 2) | `PROFESSIONALSKIT` |
| Weapons | Nutter Weapons (Set 3) | `UZUMYMW` |
| Weapons | Inf. Ammo (No Reload) | `FULLCLIP` |
| Vehicles & Physics | Spawn Jetpack | `ROCKETMAN` |
| Vehicles & Physics | Bloodring Banger | `OLDSPEEDDEMON` |
| Vehicles & Physics | Car Hop & Grip | `STICKLIKEGLUE` |
| Vehicles & Physics | Flying Cars | `CHITTYCHITTYBANGBANG` |
| World | Very Sunny Weather | `ICIKPYH` |
| World | Fast Clock | `YSOHNUL` |

## Setup
1. Install Hammerspoon:
   ```bash
   brew install --cask hammerspoon
   ```
2. Grant **Accessibility** permission in *System Settings → Privacy & Security → Accessibility*.
3. Symlink `init.lua`:
   ```bash
   ln -sf /Users/tony/Desktop/Repos/gta-sa-cheat-menu-for-mac/init.lua ~/.hammerspoon/init.lua
   ```
4. Click the **Hammerspoon menu bar icon → Reload Config**.

> **Reminder:** Using cheats in *The Definitive Edition* disables achievements/trophies on that save file. Keep a separate save slot for cheats.
