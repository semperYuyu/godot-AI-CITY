local Equippables = {}

local default_stats = {
	name = "Broken Stick";
	type = "Weapon";
	placement = "Hand_Right";
	description = "A stick, snapped in half";
	dmg = 1;
	def = 1;
	mesh_path = "res://models/BrokenStick.glb";
}

Equippables.Stick = {
	name =  "Stick";
	type = "Weapon";
	placement = "Hand_Right";
	description = "a stick";
	dmg = 2;
	mesh_path = "res://models/Stick.glb";
}

Equippables.Hat = {
	name = "Hat";
	type = "Armour";
	placement = "Head";
	description = "a hat";
	def = 2;
	mesh_path = "res://models/Hat.glb";
}

Equippables.Umbrella = {
	name = "Umbrella";
	type = "Utility";
	placement = "Hand_Right";
	description = "an umbrella :D";
	mesh_path = "res://models/Umbrella.glb";
}


for _, v in pairs(Equippables) do
	setmetatable(v, { __index = default_stats })
end;

return Equippables
