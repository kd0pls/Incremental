# Incremental

An idle/clicker incremental game built with Godot 4.

## Overview

This is a simple incremental/idle clicker game where players click to gather resources and purchase upgrades that generate passive income over time.

## Features

- **Click Mechanic**: Click the button to gain resources
- **Passive Income**: Purchase upgrades to earn resources automatically
- **Upgrade System**: Buy upgrades that increase both click power and passive income
- **Exponential Growth**: Upgrade costs increase to create a balanced progression curve

## Project Structure

```
Incremental/
├── .github/
│   └── copilot-instructions.md
├── scenes/
│   └── main.tscn          # Main game scene
├── scripts/
│   └── main.gd            # Main game logic
├── icon.svg               # Project icon
├── project.godot          # Godot project configuration
└── README.md              # This file
```

## Getting Started

### Prerequisites

- [Godot 4.3](https://godotengine.org/download) or later

### Running the Project

1. Clone this repository
2. Open Godot 4
3. Click "Import" and navigate to the project folder
4. Select `project.godot`
5. Click "Import & Edit"
6. Press F5 to run the game

## Gameplay

1. Click the "Click Me!" button to gain resources
2. When you have enough resources, click "Upgrade" to:
   - Increase your click power
   - Generate passive income per second
3. Watch your resources grow exponentially!

## Development

This project uses:
- **Engine**: Godot 4.3
- **Language**: GDScript
- **Rendering**: Forward Plus

### Key Scripts

- `scripts/main.gd`: Contains all game logic including:
  - Resource management
  - Click handling
  - Upgrade system
  - UI updates

## Future Enhancements

Potential features to add:
- Multiple upgrade types
- Prestige/rebirth system
- Achievements
- Save/load functionality
- Visual effects and animations
- Sound effects and music
- Multiple resource types
- Building/generator system

## License

This project is open source and available for educational purposes.
