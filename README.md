# Emberwake City

**Emberwake City** is an original Godot 4.7 open-world urban action sandbox starter project. It defines a fictional volcanic bay metropolis, original factions, placeholder gameplay systems, reusable controllers, and data-driven resources for missions, weapons, vehicles, inventory items, shops, NPC schedules, and world districts.

## Run

1. Open `project.godot` in Godot 4.7.
2. Run `res://scenes/main/Main.tscn`.

## Original Setting

The game is set in Emberwake, a rain-bright port city built around warm geothermal canals, glass markets, terraced cliff roads, reclaimed rail yards, and ash-silver beaches. Public order is strained by corporate salvage guilds, neighborhood courier crews, city inspectors, dock unions, street medics, and rival smuggling syndicates. All names, missions, factions, maps, UI labels, and placeholder assets are original to this repository.

## Included Systems

- Autoload managers for game state, world streaming, crime response, missions, and saving.
- Strongly typed player, vehicle, weapon, civilian AI, and police AI scripts.
- Resource classes for data-driven content.
- Placeholder scenes and `.tres` assets to validate the project structure.
- Documentation in `docs/architecture.md`, `docs/world_design.md`, and `docs/mission_system.md`.

## AAA First-Person Controller

The project now includes a modular Godot 4.7 first-person controller foundation at `res://scenes/player/aaa_fps_player.tscn`. It uses `CharacterBody3D`, `Camera3D`, `SpringArm3D`, `AnimationPlayer`, `AnimationTree`, `Skeleton3D`, exported resources, signals, and component-driven interaction hooks. See `docs/first_person_controller.md` for setup, API, signal, and extension documentation.
