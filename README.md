# Veil of Asterfall

**Veil of Asterfall** is an original Godot 4.7 dark fantasy action RPG framework. It provides a modular, data-driven foundation for methodical third-person combat, exploration, RPG progression, enemy AI, boss encounters, quests, inventory, persistent NPCs, saving, and atmospheric world systems.

## Run

1. Open `project.godot` in Godot 4.7.
2. Run `res://scenes/main/Main.tscn`.
3. Use the test arena to validate lock-on combat, stamina, enemy behavior, boss phase transitions, inventory, quests, and save/load hooks.

## Original Setting

Asterfall is a continent under a black aurora called the Mourning Veil. Ancient star-forges beneath ruined kingdoms leak luminous ash that mutates beasts, wakes buried saints, and twists the ambitions of surviving factions. The framework, names, lore, mechanics, placeholder levels, enemies, and bosses are original to this repository.

## Included Systems

- CharacterBody3D player controller with locomotion, lock-on, dodge, jump, crouch, mantle, swim, ladder, and stance hooks.
- Component-based health, stamina, poise, status, inventory, equipment, and RPG progression scripts.
- Data-driven Resources for weapons, spells, classes, enemies, bosses, quests, NPCs, items, regions, and audio events.
- Enemy AI and boss state machines with patrol, search, chase, flank, retreat, abilities, group coordination, phases, weak points, arenas, and rewards.
- World, UI, audio, optimization, save, quest, NPC, and documentation scaffolding for expansion into a commercial-quality project.

## Documentation

- `docs/DESIGN_BIBLE.md` — universe, factions, combat pillars, world regions, enemies, bosses, and progression.
- `docs/ARCHITECTURE.md` — scene hierarchy, code modules, data-driven resources, signals, and extension guide.
- `docs/SETUP_GUIDE.md` — setup, controls, test arena, profiling, and production notes.
