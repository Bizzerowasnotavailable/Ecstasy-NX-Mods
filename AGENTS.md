# Making a mod: guide for AI agents

A mod is one folder, `mods/<name>/`, with `mod.ini` and at least one of `main.lua` (runs with the game), `data.lua` (changes the game's data before it
starts) and `files/` (whole files of your own). This page is the whole way from an idea to a pull request.

## Rules

1. **Nothing of the game goes in here:** no file of it, changed or not, and nothing taken out of it. To change a file of the game, change it in the
   player's copy with `data.lua`. Put in only what you or your user made.
2. Change only the folder of your mod. `index.txt` is made by the check after a merge.
3. The folder's name: a-z, 0-9 and `-`, at most 32 letters. `mod.ini` in plain ASCII.
4. A mod that listens to the controller uses **L2 + R2 + a direction** (or another button with them). The game itself uses all the others.
5. Say only what you saw. "Checked, not tested in the game" is a fine sentence in a pull request.

## The tool

`ecstasy` belongs to [Ecstasy-NX](https://github.com/Bizzerowasnotavailable/Ecstasy-NX).

- **To check scripts**, only Rust is needed:
  `cargo install --locked --git https://github.com/Bizzerowasnotavailable/Ecstasy-NX ecstasy`
- **To test in the game**, the user needs a folder of Ecstasy-NX that was built with their own disc image. Ask where it is. `mod test` and `mod disc`
  are run inside that folder, as `./target/release/ecstasy`. If there is none, go on without testing and say so.

## Step by step

1. **Copy the nearest example** to `mods/<name>/`:

   | Example | Shows |
   |---|---|
   | `car-delivery` | a button, loading a model, creating a car |
   | `bodyguard` | people, weapons, markers on the map, tidying up |
   | `parcel-run` | a small mission: places, a clock, messages, money |
   | `speedometer` | text on the screen for every picture |
   | `fast-infernus` | only `data.lua`: handling and a name |

2. **Fill in `mod.ini`:** `name`, `version`, `author` (the user's choice, no e-mail), `about` in one sentence, with the buttons.

3. **Write the script.** [docs/lua.md](docs/lua.md) has all functions, [docs/commands.txt](docs/commands.txt) all 805 commands with the values they take
   and give. Search it with grep; do not guess names. What a command does: https://library.sannybuilder.com/#/vc

4. **Check it**, until it says `ok`:

   ```
   ecstasy mod check mods/<name>
   ```

   It finds wrong syntax, unknown commands and names, and wrong numbers of values. It cannot know whether the mod does what it should.

5. **Test it** in the folder of Ecstasy-NX. This plays a new game without a window, in less than a minute:

   ```
   ./target/release/ecstasy mod test <path to>/mods/<name> --press 3700:l2+r2+up:10
   ```

   - There are 60 frames in a second. From frame 3600 on the player stands in a quiet street by day; press nothing before.
   - `--press FRAME:BUTTON+BUTTON:LENGTH` can be given many times. `3800:triangle:20` gets into the nearest car, `4100:cross:300` drives.
   - It ends at frame 5400; `--frames 7200` plays on.
   - It shows what the mods print and their errors. **Look at the pictures too**, in `work/modtest/<name>/`, one for every 200 frames. A mod
     without an error can still do nothing.
   - Several folders in one command are played together.
   - Never put these pictures or logs into a commit: they show the game.

6. **Open a pull request** with the one folder. Say what the mod does, with which buttons, and what you tested.

## What goes wrong most often

- **The game stands still:** a loop without `wait(0)` (the script is stopped with an error), or `game.display_text` without
  `game.set_text_wrapx(640)`. Use `draw_text`.
- **Nothing appears:** the model was not loaded. `load_model(id)` comes before `create_car`, `create_char`, `create_object` and weapons.
- **It works once:** what was created was never let go (`mark_..._as_no_longer_needed`, `remove_blip`), and the game has run out of room.
- **An error after dying or loading:** ask `game.is_player_playing(PLAYER)` before doing anything with the player, each time around the loop. A car or a
  person of yours can be gone as well: `game.is_car_dead(car)`, `game.is_char_dead(char)`.
- **The mission fails or passes by itself:** the mod uses L1 or another button of the game.
- **A value does not change:** `set_value` counts columns from 1, and the first is the name. Print the file with
  `./target/release/ecstasy mod disc DATA/HANDLING.CFG` and count.
- **Coordinates:** x grows to the east, y to the north, z upwards; a heading of 0 looks north and grows to the left. For the ground at a place:
  `game.get_ground_z_for_3d_coord(x, y, z)`.
