---
title: Game Core Specification
capability: game-core
version: 1.0.0
---

## ADDED Requirements

### GR-001: Player Character Movement

The player character must move horizontally at the bottom of the screen using keyboard input.

#### Scenario: Player moves left with left arrow key

Given the game is running
And the Player character is on screen
When the user holds the left arrow key
Then the Player moves left at 400 pixels per second
And the Player stays within screen boundaries (20px margin)

#### Scenario: Player moves right with right arrow key

Given the game is running
And the Player character is on screen
When the user holds the right arrow key
Then the Player moves right at 400 pixels per second
And the Player stays within screen boundaries (20px margin)

#### Scenario: Player stops when no input

Given the game is running
And the Player character character is moving
When the user releases all movement keys
Then the Player stops moving

### GR-002: Star Falling and Collision

Stars must spawn from the top of the screen and fall downward, detecting collision with the player.

#### Scenario: Star spawns at random position

Given the game is running
When the spawn timer triggers
Then a new Star instance is created
And the Star appears at a random X position (80-880)
And the Star appears at Y position -30 (above visible area)

#### Scenario: Star falls at constant speed

Given a Star instance exists
And the Star is on screen
When the game processes a frame
Then the Star moves downward at 300 pixels per second

#### Scenario: Star caught by player

Given a Star instance exists
And the Player character is below the Star
When the Star collides with the Player
Then the Star is removed from the scene
And a "caught" signal is emitted with 10 points

#### Scenario: Star missed (hits bottom)

Given a Star instance exists
And the Star is on screen
When the Star's Y position exceeds screen height (540)
Then the Star is removed from the scene
And a "missed" signal is emitted with -1 point

### GR-003: Scoring System

The game must track and display the player's score, updating in real-time.

#### Scenario: Score increases when star caught

Given the player's current score is N
When a Star is caught
Then the score increases by 10
And the score display updates immediately
And the score is never negative

####: Score decreases when star missed

Given the player's current score is N
When a Star is missed (hits bottom)
Then the score decreases by 1
And the score display updates immediately
And the score never goes below 0

#### Scenario: Score displays in top-left corner

Given the game is running
When the game renders
Then a white label displays the current score
And the label is positioned at (20, 20)
And the label uses a 32-point font

### GR-004: Game Initialization

The game must initialize with correct settings and start with default values.

#### Scenario: Game configures viewport size

Given a new Godot project is created
When the project settings are configured
Then the viewport size is set to 960x540
And the Compatibility renderer is selected

#### Scenario: Game starts with zero score

Given the game is launched
When the Main scene initializes
Then the score is set to 0
And the score display shows "0"

#### Scenario: Star spawn timer starts automatically

Given the game is launched
When the Main scene initializes
Then the spawn timer is running
And stars spawn every 0.8 seconds

### GR-005: Visual Elements

Game elements must have appropriate visual appearance for gameplay clarity.

#### Scenario: Player appears as blue circle

Given the Player character exists
When the game renders
Then the Player displays as a blue circle
And the Player has a radius of 30 pixels

#### Scenario: Star appears as yellow shape

Given a Star instance exists
When the game renders
Then the Star displays as a yellow star or circle
And the Star has a size of approximately 24x24 pixels

#### Scenario: Game has visible background

Given the game is a running
When the game renders
Then a background is visible
And the background is dark blue or has a gradient
