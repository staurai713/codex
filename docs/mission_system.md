# Mission System

Missions are `MissionDefinition` resources with original titles, faction ownership, prerequisites, rewards, and objective dictionaries. `MissionManager` loads definitions from `res://resources/missions`, starts a selected mission, tracks objective completion, and emits lifecycle signals.

## Objective Dictionary Shape

Each objective uses:

```gdscript
{
  "id": "secure_manifest",
  "description": "Recover the sealed harbor manifest.",
  "target_count": 1,
  "current_count": 0,
  "optional": false
}
```

## Example Arc

The starter mission, **Steamline Errand**, introduces Cinder Quay, the Kettle Union, a courier task, and low-level city heat without copying missions from existing open-world crime games.
