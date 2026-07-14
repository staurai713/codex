# Architecture

## Scene Hierarchy
- `scenes/main/Main.tscn`: boot scene, world directors, test arena, player, sample enemy, sample boss, and HUD.
- `scenes/player/Player.tscn`: CharacterBody3D with `PlayerRPGController`, `HealthComponent`, `StaminaComponent`, `PoiseComponent`, and `AnimationTree`.
- `scenes/enemies/VeilboundFootman.tscn`: enemy CharacterBody3D using `EnemyAIController` and NavigationAgent3D.
- `scenes/bosses/HollowStarSeraph.tscn`: boss scene using `BossController`.

## Code Modules
Combat resources describe damage, stamina costs, block windows, combo chains, weapon arts, and scaling. Components own reusable state such as health, stamina, poise, inventory, and progression. Controllers consume components and emit signals for animation, UI, audio, and quests.

## Extension Guide
Create new content by adding Resource files first, then wiring scenes to the generic controllers. Avoid hard-coded quest, item, enemy, or weapon logic when a Resource field or signal can be used instead.
