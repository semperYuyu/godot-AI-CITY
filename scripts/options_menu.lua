local options_menu = {
	extends = Control,
}

function options_menu:_ready()
	local container = self:get_node("OptionContainer")
	local container_pos = container.position
	container.position = Vector2(container_pos.x, 700)
	local tween = container:create_tween()
	tween:tween_property(container, "position", container_pos, 0.4):set_trans(Tween.TRANS_CIRC)
end;

function options_menu:_on_inventory_button_pressed()
	local Scene_InventoryMenu = ResourceLoader:load("uid://c4j4xl843xudy");
	local Array_Menus = GlobalVariables:get_node("/root/Environment/UI/Menus")
	local InventoryMenu = Scene_InventoryMenu:instantiate()

		if not Array_Menus:get_node_or_null(InventoryMenu.name) then
			Array_Menus:add_child(InventoryMenu);
		else
			Array_Menus:get_node(InventoryMenu.name):queue_free()
		end
end;

function options_menu:_on_exit_button_pressed()
	self:get_tree():quit()
end;

return options_menu
