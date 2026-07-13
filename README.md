# Neon Harbor: Ashfall

An original Godot 4.7 open-world crime action sandbox prototype. It provides a scalable project layout, data-driven missions, streaming districts, AI/crime/economy/save foundations, placeholder scenes, and extensible components without copying any existing franchise content.

## Run
Open `project.godot` in Godot 4.7 and run `scenes/main/Main.tscn`.

## Identity
The setting is **Neon Harbor**, a coastal megacity bordered by ash desert, alpine forest, lakes, docks, tunnels, an airport, suburbs, and finance towers. Factions, missions, names, and mechanics are original placeholders intended for expansion.

## Architecture Highlights
- Autoload managers for game state, save/load, streaming, missions, crime, and economy.
- Composition components for health, stamina, inventory, weapons, vehicles, schedules, and interactables.
- Data-driven `MissionDefinition` resources.
- Streaming world cells around the player.
- Networking-ready command/event boundaries documented in `docs/ARCHITECTURE.md`.
