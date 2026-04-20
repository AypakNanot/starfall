---
title: Godot Catch Falling Objects Game
description: A simple game where players catch falling stars with a character
version: 1.0.0
---

# Godot Catch Falling Objects Game

A Godot 4 game where players control a character at the bottom of the screen to catch falling stars.

## Project Overview

- **Engine**: Godot 4.2+
- **Renderer**: Compatibility Mode
- **Resolution**: 960x540
- **Language**: GDScript

## Core Mechanics

- Player controls a blue circle at the bottom of the screen
- Stars fall from the top at random positions
- Catching a star adds 10 points
- Missing a star (it hits the bottom) subtracts 1 point
- Game runs indefinitely with real-time score display

## Scenes

- `Player.tscn` - The controllable character
- `Star.tscn` - Falling collectible objects
- `Main.tscn` - Main game scene with UI and game logic
