local ItemDisplay = {
	extends = GridContainer,
	current_display = "";
}

local function clearChildren(node)
	-- have to iterate backwards, as remove_child shifts the indices of the nodes
	-- unless theyre removed from the end of the list
	for i = node:get_child_count() - 1, 0, -1 do
		local child_node = node:get_child(i)
		node:remove_child(child_node)
		child_node:queue_free()
	end

	return;
end;

local function setDisplay(Grid, Table)
	local tables = {
		CNSUM = Inventory.consumables;
		EQUIP = Inventory.equippables;
		KEYS = Inventory.key_items;
	}

	if not tables[Table] then
		error("Table needs to be either CNSUM, EQUIP, or KEYS")
	end

	if Grid.current_display ~= Table then
		Grid.current_display = Table

		if Grid:get_child_count() > 0 then
			clearChildren(Grid)
		end

		for _, Item in ipairs(tables[Table]) do
			local InventoryItem = Scene_InventoryItem:instantiate()
			InventoryItem.text = Item.name
			Grid:add_child(InventoryItem)
		end;
	end;

	return
end;


function ItemDisplay:_ready()
	Scene_InventoryItem = ResourceLoader:load("uid://b05q6xxalptr8");
end;

function ItemDisplay:_on_cnsum_pressed()
	setDisplay(self, "CNSUM")
end;

function ItemDisplay:_on_equip_pressed()
	setDisplay(self, "EQUIP")
end;

function ItemDisplay:_on_keys_pressed()
	setDisplay(self, "KEYS")
end;
return ItemDisplay
