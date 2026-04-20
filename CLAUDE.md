# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Godot 4.2+ game project called "Catch Falling Objects". Players control a blue circle character at the bottom of the screen to catch falling yellow stars. Each caught star adds 10 (+10), each missed star (touches bottom) subtracts 1 (-1). The game runs indefinitely with real-time score display.

## Running the Game

- Open the project in Godot Engine 4.2 or higher
- Press F5 or click the "Play" button to run the game
- Use left/right arrow keys to move the player character

## Architecture

### Scene Structure

The game uses three main scenes with a clear separation of concerns:

1. **Main.tscn (Node2D)** - Game controller that manages spawning, scoring, and UI
   - Spawns stars at random X positions (80-880) at Y=-30 every 0.8 seconds
   - Tracks score (minimum 0) and updates ScoreLabel
   - Contains Player instance, SpawnTimer, CanvasLayer with ScoreLabel, and ColorRect background

2. **Player.tscn (CharacterBody2D)** - Player character
   - Blue circle (60x60 pixels)
   - Moves at 400 px/s using ui_left/ui_right input
   - Clamped to screen boundaries with 20px margin
   - Uses CharacterBody2D.move_and_slide() for collision

3. **Star.tscn (Area2D)** - Falling collectible
   - Yellow star (24x24 pixels)
   - Falls at 300 px/s using direct position updates
   - Emits `caught(10)` signal on Player collision
   - Emits `missed(-1)` signal when passing SCREEN_HEIGHT (540)

### Signal Flow

```
SpawnTimer.timeout → Main._on_spawn_timer_timeout()
  → instantiate Star → connect caught/missed signals → add_child

Star.body_entered → Star._on_body_entered()
  → if body is Player: caught.emit(10) → queue_free()

Star._process → if position.y > 540: missed.emit(-1) → queue_free()

Star.caught → Main._on_star_caught() → score += 10 → print("+10") → update UI

Star.missed → Main._on_star_missed() → score = max(0, score - 1) → print("-1") → update UI
```

### Project Configuration

- **Resolution**: 960x540 (viewport)
- **Renderer**: Compatibility (gl_compatibility)
- **Main Scene**: res://scenes/Main.tscn
- **Window**: Non-resizable, windowed display mode

### Key Constants

```gdscript
# Player (Player.gd)
SPEED = 400.0          # Movement speed in px/s
MARGIN = 20.0          # Screen boundary padding

# Star (Star.gd)
FALL_SPEED = 300.0     # Falling speed in px/s
SCREEN_HEIGHT = 540.0  # Height of viewport

# Main (Main.gd)
SPAWN_INTERVAL = 0.8    # Seconds between star spawns
SPAWN_X_MIN = 80.0     # Minimum spawn X position
SPAWN_X_MAX = 880.0     # Maximum spawn X position
SPAWN_Y = -30.0        # Spawn Y position (above screen)
```

## OpenSpec Workflow

This project uses OpenSpec for managing changes and requirements:

- **Proposal stage**: `/openspec:proposal` - Create design documents (proposal.md, design.md, tasks.md, spec deltas)
- **Apply stage**: `/openspec:apply` - Implement the approved proposal
- **Archive stage**: `/openspec:archive` - Archive completed changes

OpenSpec files are stored in `openspec/` directory:
- `project.md` - Project overview
- `changes/<id>/` - Individual change proposals with implementation plans and spec deltas

## File Organization

- `scenes/` - Godot scene files (.tscn)
- `scripts/` - GDScript files (.gd)
- `assets/textures/` - SVG sprite assets
- `openspec/` - OpenSpec proposal and specification files

## When Modifying the Game

- Adjust game balance by modifying constants in respective script files
- Change spawn rate: Modify Main.gd SPAWN_INTERVAL
- Change difficulty: Adjust Star.gd FALL_SPEED or spawn timer
- Change scoring: Modify point values in Star.gd signal emissions
- Visual changes: Edit SVG assets in assets/textures/ or scene properties
