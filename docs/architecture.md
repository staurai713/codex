# Architecture

Emberwake City uses a modular Godot 4.7 layout designed for incremental prototyping.

## Autoload Managers

- `GameManager` owns high-level play state, player registration, pause flow, and cross-system events.
- `WorldStreamingManager` tracks the player grid coordinate and emits district activation signals.
- `CrimeSystem` stores reported crimes, calculates heat, and broadcasts enforcement escalation.
- `MissionManager` loads `MissionDefinition` resources and advances objective state.
- `SaveManager` serializes stable dictionaries supplied by managers and gameplay actors.

## Scene and Script Boundaries

Controllers are reusable node scripts rather than hard-coded scene singletons. Data that designers tune belongs in resources under `resources/`; runtime coordination belongs in `scripts/managers`, `scripts/crime`, `scripts/missions`, and `scripts/save`.

## Data-Driven Resources

The project includes typed resource scripts for missions, weapons, vehicles, inventory items, shops, NPC schedules, and world districts. These resources can be edited in the inspector and referenced by scenes or managers.

## Event Flow

Signals provide loose coupling: weapons emit `fired`, crimes emit `heat_changed`, world streaming emits `district_loaded`, and missions emit state changes. Future networking can wrap these signals in command objects without rewriting controller internals.
