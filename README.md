# Modding SEND MORE MEN

Hooks and documentation for people who make mods for [SEND MORE MEN](https://store.steampowered.com/app/5571410/), and for the AI tools they work with.

- **[HOOKS.md](HOOKS.md)**: every hook, what it gives you, what you can give back and where it works
- **[CHANGES.md](CHANGES.md)**: what is new or different in each version of the game
- **[llms.txt](llms.txt)**: the same in one file, to hand to an AI

The hooks are in the game **from 1.12.19**.

## What you can count on
- **Once a hook is in the game, its name does not change from update to update.** The same goes for what a hook hands you and what it takes back.
- **If one ever has to change, this repo is updated with that game update**, and the patch notes say so. [CHANGES.md](CHANGES.md) gets a line for every version of the game, also when nothing changed for mods.
- **Names inside the game's own script are not part of this.** They can change with any update, so a mod that searches or edits the script can break each time. Where a hook does what you need, it is the safer choice.

## Start here
```js
const mods = window.SMMMods?.v1;
if (mods?.hooks?.includes('camera')) {
  mods.mod({ name: 'Behind the man', version: '1.0' });
  mods.camera(() => {
    const man = mods.controlled();
    if (!man) return;
    const x = man.x - Math.cos(man.facing) * 4, z = man.z - Math.sin(man.facing) * 4;
    return {
      x, y: Math.max(man.y + 2.2, mods.groundHeight(x, z) + 0.5), z,
      targetX: man.x, targetY: man.y + 1.6, targetZ: man.z,
    };
  });
}
```
This puts the camera behind the man you control.

## Good to know
- Mods are unofficial. They are not checked, hosted or supported by the game.
- Do not pass on any of the game's files or code. A mod contains only your own work.
- Declaring your mod or using your first hook marks the game MODDED.
- In multiplayer, players with the same game version and the same mod files can play together. Different files are refused.
- Workshop items hold data only. Never put scripts or installers in one.

## Adding a mod to the game
**This is unofficial and at your own risk.** It is not supported, it can stop the game from starting, and a game update removes your change. Keep a copy of the file you change. Verifying the game files in your store puts the original back. This was tried on Linux only.

1. In the game's `resources` folder, unpack `app.asar` (for example with the `asar` tool).
2. Put your script, say `mymod.js`, next to `app/index.html`.
3. Add this line at the end of `app/index.html`: `<script defer src="mymod.js"></script>`. Without `defer` your script runs before the game is there.
4. Pack the folder into `app.asar` again.

Nothing else in the page has to change. Ship only your own script and tell people to add the line themselves: never pass on the game's files.

## Asking for a hook
Open an issue and say what your mod needs to do, not only which value it needs. Bugs in the game itself belong in the [Steam discussions](https://steamcommunity.com/app/5571410/discussions/).
