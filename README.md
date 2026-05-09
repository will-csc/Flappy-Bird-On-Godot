# Flappy Bird

A simple Flappy Bird clone made with Godot 4.5.

## Overview
<img width="275" height="183" alt="image" src="https://github.com/user-attachments/assets/da034bc2-19fd-46d4-b832-83bafe33f160" />

This project recreates the core Flappy Bird gameplay loop:

- Press the jump key to start the run
- Flap upward to avoid pipes and the ground
- Score points by passing through pipe gaps
- Restart from the game over screen after a crash

The project uses a small scene-based structure with separate scripts for the bird, pipe spawning, ground movement, UI, and game state management.

## Features

- Endless side-scrolling gameplay
- Bird flap and idle animations
- Randomized pipe spawn height
- Score tracking
- Game over screen with restart button
- Simple fade effect on crash

## Controls

- `Space`: Jump / start the game
- `RESTART` button: Reload the current scene after game over

## Requirements

- Godot Engine `4.5`

## How To Run

1. Open Godot 4.5.
2. Import or open this folder as a project.
3. Open the project.
4. Run the main scene or press `F5` to launch the game.

Main scene:

- `res://scenes/main.tscn`

## Project Structure

```text
assets/    Art assets and font
scenes/    Main game scenes
scripts/   GDScript gameplay logic
project.godot
```

## Main Scripts

- `scripts/bird.gd`: Handles jumping, gravity, movement, and bird rotation
- `scripts/spawn_timer.gd`: Spawns moving pipe pairs and emits score/crash signals
- `scripts/ground.gd`: Scrolls the ground and detects collisions
- `scripts/game_manager.gd`: Coordinates game start, scoring, and game over flow
- `scripts/ui.gd`: Updates the score and handles restart UI
- `scripts/fade.gd`: Plays the fade animation on game over

## Notes

- The project window is set to `288 x 512`, matching the classic mobile-style layout.
- The jump action is mapped to the `Space` key in the project input settings.
