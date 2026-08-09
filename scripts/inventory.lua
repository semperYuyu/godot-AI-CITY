local Inventory = {
		extends = Node;
		consumables = {}; -- 16 max / removable
		equippables = {}; -- unlimited / removable
		key_items = {}; -- unlimited / unremovable
};

local function verifyID(emitter_id, caller_id)
	return emitter_id == caller_id;
end;

Inventory.addConsumable = function(self, item, emitter_id, caller)
	-- lua is forcing me to pass self
	-- this has so many parameters because this is being called after an interaction
	local caller_id = caller:get_instance_id()
	print(emitter_id, caller_id)
	if verifyID(emitter_id, caller_id) then
		caller.item_given = true;
		item.index = #self.consumables + 1;

		if #self.consumables < 16 then
			table.insert(self.consumables, item)
		end
	end
	return;
end;


Inventory.addEquippable = function(self, item, emitter_id, caller)
	local caller_id = caller:get_instance_id()
	if verifyID(emitter_id, caller_id) then
		caller.item_given = true;
		table.insert(self.equippables, item)
	end
	return;
end;;


Inventory.addKeyItem = function(self, item, emitter_id, caller)
	local caller_id = caller:get_instance_id()
	if verifyID(emitter_id, caller_id) then
		caller.item_given = true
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

