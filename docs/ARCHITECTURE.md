# Architecture

## Principles
- Strongly typed GDScript and signals for loose coupling.
- Composition-first entities: player, NPCs, vehicles, weapons, shops, and mission actors are assembled from reusable components.
- Autoload managers expose stable service APIs and avoid scene-specific assumptions.
- Multiplayer preparation: gameplay intent flows through command-like methods (`request_enter_vehicle`, `report_crime`, `start_mission`) so RPC wrappers can be added later.

## World Streaming
`WorldStreamer` tracks a focus node and loads `WorldCellDefinition` entries within a configurable radius. Cells represent downtown, finance, suburbs, industry, docks, airport, countryside, forest, mountains, desert, lakes, rivers, highways, tunnels, and hidden areas.

## Mission Framework
`MissionDirector` consumes `MissionDefinition` resources with typed objectives, rewards, prerequisites, and fail conditions. Designers can add missions without editing code.

## Save System
`SaveSystem` serializes slots to `user://saves/`, including player state, world facts, mission progress, inventory, vehicles, properties, NPC state, and reputation.
