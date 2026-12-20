# Revival

**A 2D roguelike game built from scratch in Java (Swing + Java2D), without any game engine.**
Bachelor's thesis project in Computer Engineering — Università Mercatorum (2026).

<p align="center">
  <img src="screenshots/title.png" width="49%" alt="Title screen">
  <img src="screenshots/floor1-boss.png" width="49%" alt="Floor 1 boss fight">
  <img src="screenshots/floor2-shop.png" width="49%" alt="Shop on floor 2">
  <img src="screenshots/floor3-combat.png" width="49%" alt="Combat room on floor 3">
</p>

## About

*Revival* is a top-down roguelike in which every floor represents a stage of growing up:
**school**, **growth** and **work**. Each floor is made of rooms to explore, enemies to defeat
and a boss to face before moving on.

The whole game — game loop, rendering, collisions, enemy AI, items and room transitions — is
written in plain Java on top of Swing and Java2D, with no external game engine or library.

The in-game text is in Italian.

## Features

- **Custom game loop** at a fixed 60 FPS, rendering on a Swing `JPanel` via Java2D
- **Procedurally generated floors** from a seed: the same seed always gives the same run, and
  a custom seed can be entered from the title screen
- **Three floors** with room transitions and a floor exit unlocked after each boss
- **Several enemy types** built on a shared class hierarchy: basic, armored, heavy, ranged,
  trickster, bosses and a final boss
- **Projectile system**, including enemy projectiles and splitting projectiles
- **Items and loot**: health and coin pickups, stat items, healing items and a loot system
- **Shop** where coins can be spent on upgrades
- **Collision detection**, sound effects and music, fullscreen support
- **Automated checks** that verify key behaviours (boss placement, room transitions, floor
  exit, enemy crowding, death screen)

## Tech stack

| Area            | Technology                               |
| --------------- | ---------------------------------------- |
| Language        | Java 17                                  |
| Graphics        | Swing, Java2D                            |
| Build           | `javac` via shell scripts (no build tool) |
| Version control | Git                                      |

## Getting started

**Requirements:** JDK 17 or newer, macOS or Linux.

```sh
# clone the repository
git clone https://github.com/danielemoschillo2-beep/revival.git
cd revival

# compile and run
./scripts/run.sh
```

`run.sh` compiles the sources into `bin/` and starts the game. To compile only, use
`./scripts/build.sh`.

### Automated checks

```sh
./scripts/check.sh
```

Builds the game, then compiles and runs every program in `checks/` without opening a window.
Each check prints `OK` or `FAIL`; the script exits with an error if any check fails.

## Controls

| Key               | Action                                       |
| ----------------- | -------------------------------------------- |
| `W` `A` `S` `D`   | Move                                         |
| Arrow keys        | Shoot in that direction                      |
| `Enter`           | Interact: buy in the shop, take the floor exit |
| `C`               | Character screen (stats and passive items)   |
| `P`               | Pause                                        |
| `F11`             | Toggle fullscreen                            |

On the death screen, `Enter` starts a new run.

Development shortcuts, kept for testing: `Q` skips to the next floor, `K` clears the current
room, `T` shows the frame draw time, `R` on the death screen continues from the same room.

## Project structure

```
VRM/
├── config/    # constants and game variables
├── entity/    # player, enemies, bosses, projectiles
├── item/      # pickups, items, loot system, shop offers
├── main/      # game loop, panel, input, collisions, UI, sound, resources
├── room/      # rooms, floor layout and procedural generation
└── res/       # textures, sounds and other assets
checks/        # automated verification programs
scripts/       # build.sh, run.sh and check.sh
screenshots/   # images used in this README
```

## Credits

- **Development:** Daniele Moschillo
- **Textures:** partly by **Cornei.G**
- Some textures and the verification programs in `checks/` were made with the help of AI tools.

## License

All rights reserved. The code is published for portfolio and evaluation purposes.
