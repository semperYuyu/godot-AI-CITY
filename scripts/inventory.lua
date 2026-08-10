local Inventory = {
		extends = Node;
		consumables = {}; -- 16 max / removable
		equippables = {}; -- unlimited / removable
		key_items = {}; -- unlimited / unremovable
};


Inventory.addConsumable = function(self, item)
	-- lua is forcing me to pass self

		if #self.consumables < 100 then
			table.insert(self.consumables, item)
		end

	return;
end;


Inventory.addEquippable = function(self, item)

		table.insert(self.equippables, item)
	return;
end;;


Inventory.addKeyItem = function(self, item)
		table.insert(self.key_items, item)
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

