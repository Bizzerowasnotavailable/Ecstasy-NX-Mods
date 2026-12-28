-- The game's main loop waits until the screen was refreshed twice since its last picture, counts that here, and moves everything by the time
-- that passed. One more on the counter, once per picture, and it waits for one refresh only.
local REFRESHES = 0x4B0B04

while true do
  poke(REFRESHES, "u32", peek(REFRESHES) + 1)
  wait(0)
end
