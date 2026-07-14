# AAA First-Person Controller

This project includes a modular Godot 4.7 first-person controller foundation intended for open-world action games. The implementation is original and is split into data resources, scene nodes, gameplay signals, and optional integration points.

## Folder Structure

- `scenes/player/aaa_fps_player.tscn` - production-ready `CharacterBody3D` player scene with camera, spring arm, collision, interaction ray, `AnimationPlayer`, `AnimationTree`, and `Skeleton3D` placeholders.
- `scripts/player/PlayerController.gd` - authoritative movement, camera, interaction, weapon-event, surface, damage, and signal hub.
- `scripts/player/fps/resources/` - inspector-editable movement, camera, and surface resource types.
- `scripts/player/fps/states/` - reusable finite-state resource base for project-specific state implementations.
- `scripts/player/fps/interaction/` - component-driven interaction API for doors, loot, NPCs, vehicles, switches, and pickups.
- `scripts/player/fps/debug/` - debug overlay for velocity, FPS, current state, floor normal, and camera angles.
- `resources/player/` - default movement, camera, and surface profiles.

## Scene Hierarchy

```text
AAAFPSPlayer (CharacterBody3D)
├── CollisionShape3D
├── StandingCheck (ShapeCast3D)
├── Head (Node3D)
│   ├── CameraSpring (SpringArm3D)
│   │   └── Camera3D
│   └── InteractionRay (RayCast3D)
├── AnimationPlayer
├── AnimationTree
└── Skeleton3D
```

## Input Map

The controller uses existing actions (`move_forward`, `move_back`, `move_left`, `move_right`, `jump`, `sprint`, `interact`, `fire`, `aim`, `reload`) and adds `crouch`, `crawl`, `slide`, `vault`, `climb`, and `swim`.

## API and Signals

Movement and audio are intentionally decoupled. Subscribe to these signals to drive audio, VFX, animation events, UI, networking, or telemetry:

- `movement_state_changed(previous, current)`
- `footstep(surface, position, speed)`
- `jumped(position)`
- `landed(position, impact_velocity, surface)`
- `fall_damage(amount)`
- `traversal_event(kind, position)`
- `interaction_prompt_changed(prompt)`
- `interaction_completed(target)`
- `weapon_action_requested(action)`
- `camera_impulse_requested(kind, amount)`
- `health_changed(current, maximum)`

## Feature Coverage

Implemented foundations include walking, running, variable sprinting, crouch/crawl inputs, coyote time, jump buffering, variable jump height, smooth acceleration/deceleration, ground and air friction, slope sliding, landing impact, fall damage, rigid body pushing, vault/mantle probes, ladder/climb/swim state hooks, SpringArm camera collision, dynamic FOV, procedural bob and breathing, independent weapon-action signals, raycast interaction, hold/tap interaction component, surface profiles, and debug overlay support.

Advanced traversal such as ropes, ziplines, underwater volumes, elevators, and multiplayer prediction should be added as specialized components that drive the same public state and signal APIs rather than being hard-coded into interactable object types.

## Setup Guide

1. Instance `res://scenes/player/aaa_fps_player.tscn` in a level.
2. Assign customized `FPSMovementProfile`, `FPSCameraProfile`, and `SurfaceProfile` resources in the Inspector.
3. Connect audio systems to movement signals instead of adding audio players to the controller.
4. Connect weapon systems to `weapon_action_requested`; keep weapon recoil and inventory independent from movement.
5. Add `InteractableComponent` to interactive nodes and connect its completion signal to object-specific behavior.
6. Add `FPSDebugOverlay` to test levels and set `controller_path` to the player when profiling movement.

## Extension Guide

- Create concrete `FPSMovementState` resources for game-specific states such as `zipline`, `ladder`, `rope`, `mantle`, `disabled`, and `dead`.
- Replicate input commands and compact state snapshots for multiplayer; do not replicate raw camera nodes.
- Add water, gravity, wind, and material volumes as Area3D components that adjust profile multipliers or request movement-state transitions.
- Use AnimationTree state machines and BlendSpaces named after the controller states for seamless animation blending.
- Drive foot, hand, and weapon IK from `Skeleton3D` and weapon sockets; keep IK solvers optional so the controller remains cheap when distant or network-proxied.
