-- L2 + R2 + down calls somebody with a gun who comes along and defends the player.
local MOST = 2
local PERSON, GUN, GUN_MODEL = 74, 23, 282  -- a man of the street; an Uzi: the weapon's number and its model
local KIND = 21                             -- somebody of a mission: no gang, no police

local guards = {}

local function call()
  load_model(PERSON)
  load_model(GUN_MODEL)
  local x, y, z = game.get_offset_from_char_in_world_coords(game.get_player_char(PLAYER), 0, -3, 0)
  local guard = game.create_char(KIND, PERSON, x, y, z)
  game.give_weapon_to_char(guard, GUN, 9999)
  game.set_char_health(guard, 200)
  game.set_char_accuracy(guard, 80)
  game.set_char_heed_threats(guard, 1)
  game.set_char_as_player_friend(guard, PLAYER, 1)
  game.set_player_as_leader(guard, PLAYER)
  guards[#guards + 1] = {who = guard, blip = game.add_blip_for_char(guard)}
  game.mark_model_as_no_longer_needed(PERSON)
  game.mark_model_as_no_longer_needed(GUN_MODEL)
end

while true do
  if held("l2") and held("r2") and pressed("down") and game.is_player_playing(PLAYER) and #guards < MOST then
    call()
    say("Somebody has your back.", 2500)
  end
  for i = #guards, 1, -1 do
    local guard = guards[i]
    if game.is_char_dead(guard.who) then
      game.remove_blip(guard.blip)
      game.mark_char_as_no_longer_needed(guard.who)
      table.remove(guards, i)
    end
  end
  wait(0)
end
