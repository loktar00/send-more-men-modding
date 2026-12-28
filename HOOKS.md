# Hooks

Everything hangs on `window.SMMMods.v1`. Distances are in meters, times in seconds, angles in radians. You get plain copies of values: changing them changes nothing in the game.

**Not in the public game yet (1.12.18):** everything under "Before your first hook" except `version`, and everything under "See and control". They are being built and can still change until they ship. "Follow a battle" works today.

## Before your first hook
| Call | What it does |
|---|---|
| `version` | `{ major, minor }`. A new minor version adds things, what is there keeps its meaning |
| `hooks` | the names of the hooks this version of the game has. Look here before you use one |
| `mod({ name, version })` | says which mod you are. In multiplayer the game compares name and version, so raise the version with every release of your mod |

Each hook you register gives back a function that switches it off again, or `null` if it is not available right now. Register your hooks before the player opens a lobby. A function of yours that fails 5 times within a minute is switched off, and the game goes on without it.

## See and control
| Hook | When | What you get | What you can give back |
|---|---|---|---|
| `on('frame', fn)` | once for every picture | `time, dt, paused, battleId, tick` | nothing |
| `camera(fn)` | after the game has placed its camera | `x, y, z, targetX, targetY, targetZ, fov` | the same fields with your own values, or nothing to leave it alone |
| `input(fn)` | before the game sees a key, a mouse button, a mouse move or the wheel | `kind, code, down, x, y, dx, dy, wheel` | `true` to keep it from the game. Escape always reaches the game |
| `keyFor(action)` | when you ask | the key the player has set for an action, for example `'pc.reload'` | |
| `controlled()` | when you ask | the man under control: `id, team, x, y, z, facing`, or `null` | |
| `groundHeight(x, z)` | when you ask | the height of the ground there | |

## Follow a battle
For offline Custom Battles. Outside of one you get `null`. In 1.12.18 a mod that uses these calls cannot play multiplayer until the game is started again without it.

| Call | What you get |
|---|---|
| `battle()` | `battleId, tick, seed, phase`, and how it ended |
| `settings()` | `battleId, mapId, distance, morale, teams` |
| `units()` | for every unit: `battleId, id, team, typeId, active, hp, maxHp, x, z` |
| `on('start', fn)` | the fight begins |
| `on('step', fn)` | after every step of the battle. It can run several times per picture |
| `on('end', fn)` | the result, once: `outcome` (`win`, `draw`, `aborted`, `restarted`), `winner`, `active` |

Look up a unit by `battleId` and `id` together. Keep your functions short, the game waits for them.

## What a hook cannot do
A hook changes what a player sees and presses, never how a battle is decided. That keeps replays and matches in step.
