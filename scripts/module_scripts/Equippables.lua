local Equippables = {}

local default_stats = {
	name = "Broken Stick";
	description = "a stick, snapped in half";
	dmg = 1;
}

Equippables.Stick = {
	name =  "Stick";
	description = "a stick";
	dmg = 2;
}


for _, v in pairs(Equippables) do
	setmetatable(v, { __index = default_stats })
end;

return Equippables
