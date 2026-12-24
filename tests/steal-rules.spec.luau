--!strict
local StealRules = require("../src/StealRules")
local Slots = require("../src/Slots")

local function ctx(over: { [string]: any }): StealRules.Context
	local c: any = {
		thiefId = 1,
		ownerId = 2,
		thiefCarrying = false,
		slotHasHero = true,
		inTransit = false,
		lockedUntil = 0,
		now = 100,
		ownerPlaytime = 1000,
		protectSeconds = 300,
		thiefHasFreeSlot = true,
	}
	for k, v in over do
		c[k] = v
	end
	return c
end

return {
	["first free slot skips taken ones and reports full"] = function()
		assert(Slots.firstFree({ ["1"] = true, ["3"] = true }, 4) == 2)
		assert(Slots.firstFree({ ["1"] = true, ["2"] = true }, 2) == nil)
		assert(Slots.count({ ["1"] = true, ["5"] = true }) == 2)
	end,

	["a normal steal is allowed"] = function()
		assert((StealRules.check(ctx({}))))
	end,

	["you cannot steal from yourself, a locked base, or a newcomer"] = function()
		assert(not StealRules.check(ctx({ ownerId = 1 })))
		assert(not StealRules.check(ctx({ lockedUntil = 101 })))
		assert(not StealRules.check(ctx({ ownerPlaytime = 299 })))
		assert(not StealRules.check(ctx({ inTransit = true })))
		assert(not StealRules.check(ctx({ thiefHasFreeSlot = false })))
		assert(not StealRules.check(ctx({ thiefCarrying = true })))
	end,

	["the lock ends exactly at lockedUntil"] = function()
		assert((StealRules.check(ctx({ lockedUntil = 100, now = 100 }))))
	end,
}
