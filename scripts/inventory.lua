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

Inventory.Consume = function()

end;

Inventory.Equip = function(self, Item)
	-- i gotta find a way to not need to pass self...
	local Equip_Spots = {
		Head = {
			path = "Head_EQP_Spot/Head_EQP_Mesh";
			position = Vector3(0.014, -1.512, 0.002);
		};

		Hand_Right = {
			path = "Hand_R_EQP_Spot/Hand_R_EQP_Mesh";
			position = Vector3(-0.073, 0.618, 0.42);
		};
	}

	local equip_placement = Equip_Spots[Item.placement]
	local Scene_Item = ResourceLoader:load(Item.mesh_path)
	local Player_Equip_Spot = GlobalVariables:get_node("/root/Environment/Player/Model/Armature/Skeleton3D/" .. equip_placement.path)
	local Equip_Item = Scene_Item:instantiate()
	Equip_Item.position = equip_placement.position
	local current_equip = Player_Equip_Spot:get_child(0)

	if current_equip then
		Player_Equip_Spot:remove_child(current_equip)
		current_equip:queue_free()
	end

	Player_Equip_Spot:add_child(Equip_Item)

end;


return Inventory;
