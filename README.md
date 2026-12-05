# Treasure Collector 2D

A 2D platformer game developed with **Godot Engine (GDScript)** alongside a complete, HCI-driven **UI/UX Case Study & Interactive Prototype** designed in **Figma**.

## Overview & Gameplay
Players navigate across **3 progressively challenging levels** (`1152×648` resolution) to collect coins, gems, and **3 Golden Keys** while avoiding environmental hazards and enemies (cacti, ground patrol enemies, and flying bees).

### Core Features
- **3 Progressive Levels:** Escalating platforming layouts and enemy behaviors from Level 1 to Level 3.
- **Health & Score-Based Revive Mechanic:** 3-heart health system featuring a Game Over recovery option (`Continue: +1 Heart - 1000 pts`) that dynamically enables or disables based on the player's current score.
- **Complete State Management:** Main Menu with global audio toggle (`Sound: ON/OFF`), How-to-Play instructions, Gameplay HUD, Pause Menu, Error Prevention confirmation modals, Level Complete transitions, and Final Victory celebration effects.

## UI/UX Design & Interactive Prototype (Figma)
The interface was designed around core **Human-Computer Interaction (HCI)** principles—including *Visibility of System Status*, *Error Prevention* (confirmation dialogs), *User Control and Freedom*, and *Affordance* (active vs. disabled revive button states).

- **Interactive Figma Prototype:** [Launch Live Prototype](https://www.figma.com/proto/NUCo5yEtKpjhNDrKaqVjC6/Treasure-Collector-2D?node-id=12-303&starting-point-node-id=3%3A2&t=WXEamvl163oVibpV-1&scaling=contain&content-scaling=fixed)
- **Figma Source File:** Included in [`design/Treasure-Collector-2D.fig`](design/Treasure-Collector-2D.fig)

### Complete UI/UX Screen Showcase (12 Screens)

| Main Menu | Instructions | Exit Confirmation |
| :---: | :---: | :---: |
| ![Main Menu](screenshots/01%20-%20Main%20Menu.png) | ![Instructions](screenshots/02%20-%20Instructions.png) | ![Exit Confirm](screenshots/03%20-%20Exit%20Confirm.png) |

| Level 1 Gameplay | Level 2 Gameplay | Level 3 Gameplay |
| :---: | :---: | :---: |
| ![Level 1](screenshots/04A-%20Gameplay%20HUD.png) | ![Level 2](screenshots/04B%20-%20Level%202%20Gameplay.png) | ![Level 3](screenshots/04C-%20Level%203%20Gameplay.png) |

| Pause Menu | Main Menu Confirmation | Level Complete |
| :---: | :---: | :---: |
| ![Pause Menu](screenshots/05%20-%20Pause%20Menu.png) | ![Menu Confirm](screenshots/06%20-%20Main%20Menu%20Confirm.png) | ![Level Complete](screenshots/07%20-%20Level%20Complete.png) |

| Game Over (Revive Active) | Game Over (Revive Disabled) | Final Victory |
| :---: | :---: | :---: |
| ![Game Over Active](screenshots/08A%20-%20Game%20Over%20(Active).png) | ![Game Over Disabled](screenshots/08B%20-%20Game%20Over%20(Disabled).png) | ![Final Victory](screenshots/09%20-%20Final%20Victory.png) |

## How to Play (Windows)
1. Open the [**Releases**](https://github.com/EngRetag/Treasure-Collector-2D/releases) section on the right side of this repository.
2. Download `TreasureCollector2D.zip` and extract it.
3. Double-click `TreasureCollector2D.exe` to play.

### Controls
- **Move:** `Left / Right Arrows` or `A / D`
- **Jump / Double Jump:** `Space`, `Up Arrow`, or `W`
- **Pause:** Click the top-left `Pause` button

## Tech Stack
- **Game Engine:** Godot Engine
- **Language:** GDScript
- **UI/UX Design & Prototyping:** Figma
