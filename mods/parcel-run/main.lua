-- A side job: three parcels, each to a street some way off, against the clock.
local STOPS, FAR, SECONDS, PAY = 3, 250, 60, 400

local function playing()
  return game.is_player_playing(PLAYER)
end

-- a street about `far` metres away, wherever that is
local function street(far)
  local x, y, z = game.get_player_coordinates(PLAYER)
  local way = math.random() * 2 * math.pi
  return game.get_closest_car_node(x + math.cos(way) * far, y + math.sin(way) * far, z)
end

-- true once the player is there in time
local function deliver(number, ends)
  local x, y, z = street(FAR)
  local blip = game.add_blip_for_coord(x, y, z)
  say("Parcel " .. number .. " of " .. STOPS .. ": bring it to the ~h~marker~w~.", 4000)
  local there, left = false, 0
  repeat
    wait(0)
    left = (ends - game.get_game_timer()) / 1000
    draw_text(610, 130, string.format("%.0f s", math.max(left, 0)), {right = true, size = 1.1, g = left < 10 and 80 or 255, b = 80})
    -- the last 1 draws the marker as well
    there = game.locate_player_any_means_3d(PLAYER, x, y, z, 4, 4, 4, 1)
  until there or left <= 0 or not playing()
  game.remove_blip(blip)
  return there
end

local function job()
  local ends = game.get_game_timer()
  for number = 1, STOPS do
    ends = ends + SECONDS * 1000
    if not deliver(number, ends) then
      if playing() then say("Too late. No money for this one.", 4000) end
      return
    end
    game.add_one_off_sound(0, 0, 0, 1)
  end
  game.add_score(PLAYER, PAY * STOPS)
  big("Delivered!", 4000, 1)
end

while true do
  if held("l2") and held("r2") and pressed("left") and playing() then job() end
  wait(0)
end
