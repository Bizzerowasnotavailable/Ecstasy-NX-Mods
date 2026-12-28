-- Changes two numbers in the player's own copy of the game, before it starts. The columns are explained in the file itself:
-- `ecstasy mod disc DATA/HANDLING.CFG` prints it. The name is column 1, so its letter N is column 14 and its letter O is column 15.
set_value("DATA/HANDLING.CFG", "INFERNUS", 14, 300.0)  -- the highest speed, 230 before
set_value("DATA/HANDLING.CFG", "INFERNUS", 15, 38.0)   -- the engine's power, 29 before
set_text("INFERNS", "Infernus GT")
