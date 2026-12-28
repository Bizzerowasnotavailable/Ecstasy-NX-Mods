-- The speed of what the player drives.
while true do
  if game.is_player_playing(PLAYER) and game.is_player_in_any_car(PLAYER) then
    local car = game.store_car_player_is_in_no_save(PLAYER)
    local speed = game.get_car_speed(car) * 3.6  -- the game counts in metres a second
    draw_text(610, 390, string.format("%.0f kmh", speed), {right = true, size = 1.2, r = 120, g = 230, b = 255})
  end
  wait(0)
end
