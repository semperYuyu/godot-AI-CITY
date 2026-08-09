local ItemDisplay = {
	extends = GridContainer,
	current_display = "";
}

local function clear_children(node)
	for i = 0, node:get_child_count() - 1 do
		local child_node = node:get_child(i)
		node:remove_child(child_node)
		child_node:queue_free()
	end

	return;
end;

function ItemDisplay:_ready()
	Scene_InventoryItem = ResourceLoader:load("uid://b05q6xxalptr8");
end;

function ItemDisplay:_on_cnsum_pressed()
	if self.current_display ~= "CNSUM" then
		self.current_display = "CNSUM"
		clear_children(self)
		for _, Item in ipairs(Inventory.consumables) do
			local InventoryItem = Scene_InventoryItem:instantiate()
			InventoryItem.text = Item.name
			self:add_child(InventoryItem)
		end
	end
end;

function ItemDisplay:_on_equip_pressed()

	if self.current_display ~= "EQUIP" then
		self.current_display = "EQUIP"
		clear_children(self)
	end
end;

function ItemDisplay:_on_keys_pressed()

	if self.current_display ~= "KEYS" then
		self.current_display = "KEYS"
		clear_children(self)
	end
end;
return ItemDisplay
