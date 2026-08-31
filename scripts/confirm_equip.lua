local confirm_equip = {
	extends = Panel,
}

function confirm_equip:_ready()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE; -- test code, remove later
	local TextLabel = self:get_node("RichTextLabel")
	print("mewow")
	self.Item = self.Item and self.Item or { name = "<Nil Item>"}
	TextLabel.text = "Equip " .. self.Item.name .. " ?";
end;

function confirm_equip:_on_yes_pressed()
	Inventory:Equip(self.Item)
	GlobalVariables.choice_open = false;
	self:queue_free()
end

function confirm_equip:_on_no_pressed()
	GlobalVariables.choice_open = false;
	self:queue_free()
end
return confirm_equip
