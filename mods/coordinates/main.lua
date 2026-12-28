-- Shows where the player is and which way they look, for everybody who makes mods and needs a place.
while true do
  if game.is_player_playing(PLAYER) then
    local x, y, z = game.get_player_coordinates(PLAYER)
    local place = string.format("%.1f  %.1f  %.1f  heading %.0f", x, y, z, game.get_player_heading(PLAYER))
    draw_text(320, 20, place:gsub("-", "minus "), {centre = true, size = 0.8})  -- the game's letters have no minus sign
    if held("l2") and held("r2") and pressed("up") then print(place) end
  end
  wait(0)
end
