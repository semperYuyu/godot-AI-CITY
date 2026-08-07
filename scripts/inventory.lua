local Inventory = {
		extends = Node;
		consumables = {}; -- 16 max / removable
		equippables = {}; -- unlimited / removable
		key_items = {}; -- unlimited / unremovable
};

local function verifyCaller(emitter_name, caller_name)
	return emitter_name == caller_name;
end;

Inventory.addConsumable = function(self, item, emitter_name, caller_name)
	-- lua is forcing me to pass self
	-- this has so many parameters because this is being called after an interaction
	if verifyCaller(emitter_name, caller_name) then
		item.index = #self.consumables + 1;

		if #self.consumables < 16 then
			table.insert(self.consumables, item)
		end
	end
	return;
end;


Inventory.addEquippable = function(self, item, emitter_name, caller_name)
	if verifyCaller(emitter_name, caller_name) then
		table.insert(self.equippables, item)
	end
	return;
end;;


Inventory.addKeyItem = function(self, item, emitter_name, caller_name)
	if verifyCaller(emitter_name, caller_name) then
		table.insert(self.key_items, item)
	end
	return;
end;


Inventory.removeConsumable = function()

end;


Inventory.removeEquippable = function()

end;

Inventory.useConsumable = function()
	
end;

Inventory.useEquippable = function()

end;


return Inventory;

