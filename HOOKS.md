# Hooks

Everything hangs on `window.SMMMods.v1`. The hooks are in the game from 1.12.19. Distances are in meters, times in seconds, angles in radians, `y` is up. Screen positions and the wheel are in the browser's pixels. You get frozen copies of values: nothing you do with them changes the game.

## Before your first hook
| Call | What it does |
|---|---|
| `version` | `{ major, minor }`, now 1 and 1. A new minor version adds things, what is there keeps its meaning |
| `hooks` | the names of the hooks this version of the game has: `frame`, `camera`, `input`, `controlled`, `groundHeight`. Look here before you use one |
| `mod({ name, version })` | says which mod you are. Returns `true`, or `null` when it is refused |

About `mod()`:
- `name` and `version` are both needed, as text. `name` is cut at 40 characters and `version` at 20, and some punctuation is dropped.
- At most 16 mods can be declared.
- Call it before your first hook. In multiplayer the game compares name and version, so raise the version with every release of your mod.

Registering a hook (`on('frame')`, `camera`, `input`) gives back a function that switches it off again, or `null` if it is refused. That function returns `true` the first time and `false` after that. At most 32 registrations at a time, the battle events below included.

If one of these three fails 5 times within a minute it is switched off and the game goes on without it. A thrown error and a rejected promise both count. The game does not wait for promises.

While a lobby is open, while connecting and in a match, `mod()` is refused, and so is the first hook of a game that has used none. Register when your script loads. Hooks registered before go on working in the match.

## See and control
| Hook | When | What you get | What you can give back |
|---|---|---|---|
| `on('frame', fn)` | once for every picture | `time, dt, paused, battleId, tick` | nothing |
| `camera(fn)` | after the game has placed its camera | `x, y, z, targetX, targetY, targetZ, fov` | the same fields with your own values, or nothing to leave it alone |
| `input(fn)` | before the game sees a key, a mouse button, a mouse move or the wheel | `kind, code, down, x, y, dx, dy, wheel` | `true` to keep it from the game |
| `keyFor(action)` | when you ask | the `KeyboardEvent.code` of the key the player has set for an action, or `null` | |
| `controlled()` | when you ask | the man under control: `id, team, x, y, z, facing`, or `null` | |
| `groundHeight(x, z)` | when you ask | the height of the ground there, or `null` if `x` or `z` is not a number | |

### Frame
`time` counts seconds since the page loaded, `dt` the seconds since your last picture (0 on the first).

### Camera
- `fov` is the vertical view angle in degrees.
- A field you leave out keeps its value.
- The whole answer is refused if a value is not a number, `fov` is outside 1 to 170, a place is more than 10 million meters out, or the camera stands on its target.
- Your view is for the picture: the game goes on placing its own camera underneath, and sounds that start in the battle are still set by that one.
- Several camera functions run in the order they were registered, each given what the one before left.
- It is called only while the game is placing its camera, so not while a menu holds the picture still.

### Input
`kind` is `key`, `button`, `move` or `wheel`. `code` is the key's `KeyboardEvent.code`, or `Mouse0` (left), `Mouse1` (middle), `Mouse2` (right) and so on, else `null`. Fields that do not apply are 0 or false.

- Escape always reaches the game.
- In menus you see the input but cannot keep it: title screen, pause menu, editors, deploy screen, multiplayer lobby, the screens of the game modes, questions and end cards.
- A release goes with its press. If the game saw a key or button go down, it also sees it come up, whatever you answer then. If you kept the press, the game gets neither the release nor the clicks it makes.
- A held key is told once, not again as it repeats.
- What is typed into a text field is never handed to you.
- Only the player's own presses are handed out, not events that a script makes. The controller is not covered.

### Action names for `keyFor`
One man: `pc.fwd`, `pc.back`, `pc.left`, `pc.right`, `pc.sprint`, `pc.walk`, `pc.kneel`, `pc.prone`, `pc.kick`, `pc.pick`, `pc.use`, `pc.mount`, `pc.reload`, `pc.lock`, `pc.switch`, `pc.ready`, `pc.drop`, `pc.prim`, `pc.side`, `pc.frag`, `pc.smoke`, `pc.dress`, `pc.next`, `pc.prev`, `pc.hints`, `pc.take`.

Camera and view: `cam.fwd`, `cam.back`, `cam.left`, `cam.right`, `cam.rotl`, `cam.rotr`, `cam.auto`, `cam.hud`, `cam.cards`, `cam.icons`, `cmd.pause`, `cmd.slow`, `cmd.slower`, `cmd.faster`.

### The man under control
`x, y, z` is where he is drawn. `facing` is 0 toward +x and grows toward +z.

## Where the hooks work
In Custom Battle, scenarios, the other single-player modes and multiplayer matches: all five. In replays: `on('frame')`, `camera` and `groundHeight`; `input` is not called and `controlled()` is `null`.

## Multiplayer
- Two players with the same game version and the same mod files play together. Different files cannot join each other, and neither can a modded and an unmodded game.
- The game compares its own script, the contents of every other script on the page, and the names and versions of the declared mods. Keep your scripts next to the game's page, not on another site.
- If your script loads more files, raise your declared version whenever one of them changes, so that both players have the same.
- Have every script in place before the lobby opens. One added later is not part of the match, the rematch or a rejoin.
- A game that uses hooks without declaring a mod matches only another such game with the same scripts.

## Follow a battle
For offline Custom Battles: Fight, or Deploy and then Start, retries included. Outside of one, `battle()`, `settings()` and `units()` give `null`, and the three events can only be registered there or on the title screen. None of them is available in a match.

| Call | What you get |
|---|---|
| `battle()` | `battleId, tick, seed, phase` (`deploy`, `fight` or `ended`). Once it has ended also `outcome, winner, active` |
| `settings()` | `battleId, mapId, distance, morale, teams`. For each team: `team, armyId, posture, general, difficulty` |
| `units()` | for every unit: `battleId, id, team, typeId, active, hp, maxHp, x, z` |
| `on('start', fn)` | the fight begins |
| `on('step', fn)` | after every step of the fight. It can run several times per picture |
| `on('end', fn)` | the result, once: `outcome` (`win`, `draw`, `aborted`, `restarted`), `winner`, `active` |

Look up a unit by `battleId` and `id` together. Keep your functions short, the game waits for them. A `start`, `step` or `end` function that fails once is removed.

## What a hook cannot do
A hook changes what a player sees and presses, never how a battle is decided. That keeps replays and matches in step.
