---
title: Create Catch Falling Objects Game
change-id: create-catch-falling-objects-game
status: proposed
author: Claude Code
created: 2026-04-20
---

# Create Catch Falling Objects Game

## Summary

Create a complete Godot 4 game where players catch falling stars using a character controlled by keyboard input.

## Problem

No game exists in the project. We need to build a complete playable game from scratch with:
- Player character with movement controls
- Falling star objects with collision detection
- Scoring system
- UI for displaying score

## Proposed Solution

Create three scenes with GDScript scripts:

1. **Player.tscn/Player.gd** - CharacterBody2D with blue circle sprite, keyboard-controlled movement, boundary constraints
2. **Star.tscn/Star.gd** - Area2D with star sprite, vertical falling motion, signals for caught/missed events
3. **Main.tscn/Main.gd** - Node2D game controller with Timer for spawning, CanvasLayer with score Label, score tracking

## Impact

New project structure with complete playable game. Users will be able to:
- Move left/right with keyboard
- Catch falling stars for points
- See real-time score updates
- Play indefinitely

## Alternatives Considered

- Using RigidBody2D for Player: Rejected because CharacterBody2D provides better controlled movement for keyboard input
- Using separate scenes for UI: Rejected to keep the project simple and maintainable
- Using physics-based star falling: Rejected in favor of direct position updates for predictable gameplay

## Dependencies

None - this is an initial project creation

## Related Changes

None - this is the first change
