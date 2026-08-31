local InventoryItem = {
	extends = Button,
}

function InventoryItem:_ready()
	self.text = self.Item.name;
end;

function InventoryItem:_on_pressed()
	if not GlobalVariables.choice_open then
		GlobalVariables.choice_open = true;

		local Scene_ConfirmDialogue = ResourceLoader:load("uid://b0qh116esilia");
		local Array_Choice = self:get_node("/root/Environment/UI/Choices");

		local ConfirmDialogue = Scene_ConfirmDialogue:instantiate()
		ConfirmDialogue.Item = self.Item;
		Array_Choice:add_child(ConfirmDialogue)

	end
end;


return InventoryItem
