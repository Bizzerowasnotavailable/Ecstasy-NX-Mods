<h1 align="center">Ecstasy-NX Mods</h1>

<p align="center">Mods for <a href="https://github.com/Bizzerowasnotavailable/Ecstasy-NX">Ecstasy-NX</a>, the static recompilation of
<a href="https://libertycity.net/files/gta-vice-city/207326-gta-tropical-edition-ps2-port.html">GTA Tropical Edition (PS2 port)</a> for the Switch</p>

A mod is a small folder of text: Lua that runs the game's own script commands, and changes to its data. People write them, and AI agents can too:
[AGENTS.md](AGENTS.md) takes one from an idea to a pull request.

> **No game files here, and there never will be.** A mod says what to change in the player's own copy. Put in only what you made yourself.

## The mods

| Mod | What it does |
|---|---|
| [car-delivery](mods/car-delivery) | L2 + R2 + right puts a car in front of you, each time another one |
| [bodyguard](mods/bodyguard) | L2 + R2 + down calls somebody who defends you |
| [parcel-run](mods/parcel-run) | L2 + R2 + left starts a side job: three parcels against the clock |
| [speedometer](mods/speedometer) | The speed of what you drive |
| [sixty-fps](mods/sixty-fps) | Up to 60 new pictures a second instead of 30, as many as the machine can make. The game's speed stays the same. |
| [fast-infernus](mods/fast-infernus) | A faster Infernus with a name of its own: changed data, no script |
| [coordinates](mods/coordinates) | Where you are, for people who make mods |

## Play them

They need a build of Ecstasy-NX from 28 December 2026 or later.

- In the launcher: page **Get mods**, choose one, then switch it on under **Mods**.
- By hand: copy its folder to `mods/` next to `ecstasy.nro`.

## Make one

**With an AI agent:** open this repository in it and say what you want, for example *"Read AGENTS.md. Make a mod where every taxi is fast and
pink."* The agent can check and test the mod itself on a PC that has Ecstasy-NX built.

**By hand:** copy the example that is closest and change it.

```
mods/my-mod/
  mod.ini      name, version, author, about
  main.lua     runs with the game
  data.lua     changes the game's files and texts before it starts
  files/       whole files of your own in place of the game's
```

- [What Lua can do](docs/lua.md)
- [All 805 commands of the game](docs/commands.txt); what they do is explained in the [Sanny Builder Library](https://library.sannybuilder.com/#/vc)

Then open a pull request. A check runs `ecstasy mod check` on it, and once it is merged the mod is in everybody's launcher.

## License

GPL-3.0-or-later, unless a mod's folder has a license file of its own. By sending a mod you agree to that.
