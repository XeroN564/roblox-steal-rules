# roblox-steal-rules

Server rules for "steal from another player's base" games: base locks, newcomer protection, carry limits and free slots. Each refusal comes with a message to show the player.

Taken from my Roblox game *Steal a Hero Girl*.

## Usage

Build the context on the server from your own data. Never trust these values from the client.

```lua
local ok, reason = StealRules.check({
	thiefId = thief.UserId,
	ownerId = owner.UserId,
	thiefCarrying = false,
	slotHasHero = true,
	inTransit = false,
	lockedUntil = base.lockedUntil,
	now = os.time(),
	ownerPlaytime = ownerData.Playtime,
	protectSeconds = 300,
	thiefHasFreeSlot = Slots.firstFree(thiefData.Heroes, 8) ~= nil,
})
if not ok then
	notify(thief, reason)
end
```

## Test

Runs without Roblox Studio, using [Lune](https://github.com/lune-org/lune):

```bash
aftman install
lune run test
```
