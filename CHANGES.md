# Changes for mods

One entry for every version of the game, newest first.

## 1.14.3
- No changes to the mod API or hooks.
- Tools that read or write painted soldiers can preserve an optional `lines` field in a soldier's look. It maps game events to lists of plain-text lines. The event keys are `cry`, `move`, `hurt`, `kill`, `die` and `win`. Each event can hold up to three lines of 32 Unicode code points each. A soldier without custom lines still uses the usual lines. The field travels with shared soldiers, armies and packs.

## 1.14.2
- No changes to the mod API or hooks.
- A multiplayer match now takes an army code of up to 40,000 characters and 400 rows. Before, it was 8,000 characters.
- For tools that read or write painted soldiers: `v` in a drawing (`dr`) can now also hold `e`, the eyes seen from the front: 2 for two eyes, 0 for none. Without it the game shows only the eyes painted in the side view. A painted front of the head keeps its own eyes.

## 1.14.1
- No changes to the mod API or hooks.
- New: soldiers, riders, animals and crews are drawn from every side (NEW SOLDIER ART (BETA)). The game picks the side from the camera in use, so a mod that moves the view with `camera()` gets men seen from the front and from behind. It is a look only: battles play the same with it on or off.
- The player can switch it off, and on a Steam Deck it starts off. Do not count on either look.
- For tools that read or write painted soldiers: a drawing (`dr`) can now also hold `hf` and `hb` (the head from the front and from behind), `tf` and `tb` (the same for the torso) and `v` (the player's choices and marks for these pages). All five are optional, and drawings without them work as before. The game makes a missing front or back from the side.
- An older version of the game leaves these pages out. Saving any soldier there writes all of the painted soldiers back without them.
- A multiplayer match takes an army code of up to 8,000 characters, as before. If the painted fronts and backs make a code longer than that, the match leaves them out and the game makes them from the side.

## 1.13.3
- No changes to the mod API or hooks.

## 1.13.1
- No changes to the mod API or hooks.

## 1.12.21
- No changes to the mod API or hooks.

## 1.12.19
- New (API 1.1): `mod()`, `hooks`, `on('frame')`, `camera()`, `input()`, `keyFor()`, `controlled()`, `groundHeight()`
- Changed: using the mod API no longer closes multiplayer. Players with the same game version and the same mod files can play together.

## 1.12.18 and earlier
- `battle()`, `settings()`, `units()` and the events `start`, `step` and `end`, for offline Custom Battles
