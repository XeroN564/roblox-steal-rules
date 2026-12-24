--!strict
-- Slots - plot slot bookkeeping. Slots are keyed "1".."N" (DataStore-safe).

local Slots = {}

function Slots.key(i: number): string
	return tostring(i)
end

--- First empty slot index, or nil when the plot is full.
function Slots.firstFree(heroes: { [string]: any }, count: number): number?
	for i = 1, count do
		if heroes[Slots.key(i)] == nil then
			return i
		end
	end
	return nil
end

function Slots.count(heroes: { [string]: any }): number
	local n = 0
	for _ in heroes do
		n += 1
	end
	return n
end

return Slots
