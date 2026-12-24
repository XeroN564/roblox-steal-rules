--!strict
-- StealRules - may this thief take this hero right now? Returns ok plus a
-- player-facing reason when not.

export type Context = {
	thiefId: number,
	ownerId: number,
	thiefCarrying: boolean,
	slotHasHero: boolean,
	inTransit: boolean,
	lockedUntil: number,
	now: number,
	ownerPlaytime: number,
	protectSeconds: number,
	thiefHasFreeSlot: boolean,
}

local StealRules = {}

function StealRules.check(c: Context): (boolean, string?)
	if c.thiefId == c.ownerId then
		return false, "That's your own hero!"
	end
	if c.thiefCarrying then
		return false, "You're already carrying a hero."
	end
	if not c.slotHasHero or c.inTransit then
		return false, "Nothing to steal here."
	end
	if c.now < c.lockedUntil then
		return false, "This base is locked."
	end
	if c.ownerPlaytime < c.protectSeconds then
		return false, "This player is new and protected."
	end
	if not c.thiefHasFreeSlot then
		return false, "Your base is full."
	end
	return true, nil
end

--- Is a player still under newcomer protection?
function StealRules.isProtected(playtime: number, protectSeconds: number): boolean
	return playtime < protectSeconds
end

return StealRules
