-- L2 + R2 + right puts a car in front of the player, each time the next one of this list: its model and the name the game has for it.
local cars = {{141, "INFERNS"}, {191, "PCJ600"}, {200, "PATRIOT"}, {150, "TAXI"}, {217, "MAVERIC"}}

local n = 0
while true do
  if held("l2") and held("r2") and pressed("right") and game.is_player_playing(PLAYER) then
    n = n % #cars + 1
    local model, name = cars[n][1], cars[n][2]
    load_model(model)
    local x, y, z = game.get_offset_from_char_in_world_coords(game.get_player_char(PLAYER), 0, 6, 1)
    local car = game.create_car(model, x, y, z)
    game.set_car_heading(car, game.get_player_heading(PLAYER) + 90)
    game.print_now(name, 2000, 1)
    -- from here on the game may take both away again when they are far off
    game.mark_car_as_no_longer_needed(car)
    game.mark_model_as_no_longer_needed(model)
  end
  wait(0)
end
