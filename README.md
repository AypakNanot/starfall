# Starfall - Catch Falling Objects

A simple falling objects catching game built with Godot 4.

## Game Features

- **Player controls**: Horizontal blue paddle at the bottom of the screen
  - Left/Right arrow keys to move
  - Dynamic paddle size: catch a star → +10 width, miss a star → -20 width (min 60, max 260)
  - Player speed: 1000 px/s

- **Stars**:
  - One star always on screen
  - Stars fall with rotation (12°/s)
  - Speed increases as score goes up: +25% every 200 points, max 2x speed
  - Catch animation: pop and fade out
  - +10 points when caught, -1 point when missed

- **Background**:
  - Scrolling parallax starfield
  - Random twinkling (blinking) stars
  - Deep space dark blue background

- **Pause**:
  - Press **SPACE** to toggle pause/play
  - "PAUSED" text blinks in center of screen when paused

## How to Play

1. Open the project in **Godot Engine 4.2+**
2. Click Play (F5)
3. Use arrow keys to move the paddle
4. Catch falling yellow stars
5. Avoid missing stars (shrinks your paddle)
6. Get the highest score possible!

## Project Structure

```
starfall/
├── scenes/
│   ├── Main.tscn       # Main game scene
│   ├── Player.tscn     # Player paddle scene
│   └── Star.tscn       # Falling star scene
├── scripts/
│   ├── Main.gd         # Game controller logic
│   ├── Player.gd       # Player movement & dynamic width
│   └── Star.gd         # Star falling & collision
├── assets/
│   └── textures/       # SVG assets
├── project.godot       # Godot project configuration
└── CLAUDE.md           # Project documentation
```

## Controls

| Key | Action |
|-----|--------|
| ← / → | Move paddle left/right |
| **SPACE** | Pause / Resume game |

## Game Configuration

All game balance constants are in the script files:

- `Player.gd`: `SPEED`, `INITIAL_WIDTH`, `HEIGHT`, `MIN_WIDTH`, `MAX_WIDTH`, `WIDTH_CHANGE_CAUGHT`, `WIDTH_CHANGE_MISSED`
- `Star.gd`: `BASE_FALL_SPEED`, `ROTATION_SPEED`
- `Main.gd`: `SPAWN_INTERVAL`, `NUM_STARS` (background stars), `SCROLL_SPEED`

## Requirements

- Godot Engine 4.2 or later
- Rendering: Compatibility mode (gl_compatibility)
- Resolution: 960x540 fixed

## License

MIT
