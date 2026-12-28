# What Lua can do

Lua 5.4, without `io`, `os` and `require`. Each mod has globals of its own. An error stops only the script that made it; it is shown in the game's
help box and written to the log (`ps2run.log` next to the program).

## main.lua: runs with the game

It starts when the player is in the game, also after loading a save, and always from the top. A mod keeps nothing in a save game.

| | |
|---|---|
| `game.create_car(141, x, y, z)` | One of the 805 [commands](commands.txt), run by the game itself. Returns what the command gives; a question gives `true` or `false`. |
| `PLAYER` | The player, for all commands that want one. `game.get_player_char(PLAYER)` is their figure. |
| `wait(ms)` | Lets the game go on. `wait(0)` is until the next picture. **Every loop that does not end needs one.** |
| `thread(f)` | Runs a function beside this script |
| `load_model(id)` | Loads a model and waits for it; needed before creating anything. Afterwards `game.mark_model_as_no_longer_needed(id)`. |
| `held("l2")`, `pressed("up")` | Is the button down? Was it pressed just now? `leftx lefty rightx righty` give -128 to 127. |
| `say(words, ms)` | A line at the bottom of the screen |
| `help(words)` | The box in the corner |
| `big(words, ms, style)` | Large letters, style 1 to 6 |
| `draw_text(x, y, words, look)` | For one picture, so once per `wait(0)`. The screen is 640 x 448. `look`: `size`, `width`, `height`, `r g b a`, `centre`, `right`. |
| `text(words)` | A name for words of your own, for commands that want the name of a text: `game.print_now(text("Hi"), 2000, 1)` |
| `mod_file("list.txt")` | A file from the mod's own folder |
| `peek(address, kind)`, `poke(address, kind, value)` | The PS2's memory. Kinds: `u8 i8 u16 i16 u32 i32 f32`. For what no command reaches. |
| `print(...)` | Writes to the log |

Buttons: `l1 l2 r1 r2 up down left right start select square triangle cross circle l3 r3`, by their PlayStation names.

## data.lua: before the game starts

| | |
|---|---|
| `set_value(path, row, column, value)` | One value in a table like `DATA/HANDLING.CFG`. `row` is what the line begins with, `column` counts from 1. |
| `set_text("INFERNS", "Infernus GT")` | Other words for a text of the game |
| `read_file(path)`, `write_file(path, data)` | A whole file of the game, also one in an archive: `MODELS/GTA3.IMG/INFERNUS.DFF` |
| `mod_file(path)`, `print(...)` | As above |

These changes come together when several mods are on. `files/` replaces whole files by path (`files/DATA/WEAPON.DAT`), so there the last mod wins:
use `data.lua` where you can.

## Good to know

- **Buttons:** L2 + R2 with a direction is free. The game's own scripts use L1, triangle, circle, cross, square, left and right alone. L3 + R3
  opens the port's menu.
- **Letters:** letters, digits and ordinary punctuation. The game has no picture for the minus sign, draws `/` `=` and `_` as other signs, and an
  accented letter becomes `?`.
- **Colours in words:** `~r~ ~g~ ~b~ ~y~ ~p~ ~h~ ~w~`.
- **Draw text with `draw_text`.** With bare `game.display_text`, call `game.set_text_wrapx(640)` first: left at its small default, the game stops
  as soon as it shows the name of a car.
- **Let go of what you create** (`mark_car_as_no_longer_needed`, `mark_char_as_no_longer_needed`, `remove_blip`), or the game's memory fills up.
- **Numbers** are in the game's files, which `ecstasy mod disc <path>` prints: `DATA/DEFAULT.IDE` has the models of people, cars (130 to 236) and
  weapons, `DATA/WEAPON.DAT` the weapons in their order from 0, `TEXT/AMERICAN.GXT` all texts with their names.
