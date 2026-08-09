local TextBoxMethods = {
	extends = Node,
}


TextBoxMethods.render = function(ControlNode)
	-- this function runs on every frame
	local current_char = ControlNode.current_text:sub(ControlNode.revealed_count, ControlNode.revealed_count)
	local special_chars = {",", ".", "?", "!"}
	local delay = false;

		for _, v in ipairs(special_chars) do
			if current_char == v then
				delay = true
			end
		end;

	if delay then
		ControlNode.max_time = 0.5
	else
		ControlNode.max_time = 0.05
	end

	local revealed = ControlNode.current_text:sub(1, ControlNode.revealed_count)
	local remaining = ControlNode.current_text:sub(ControlNode.revealed_count + 1)

	ControlNode.TextNode.text =
	"[color=" .. ControlNode.reveal_colour .. "]" ..
	revealed .. "[/color]" ..
	"[color=" .. ControlNode.hidden_colour .. "]" ..
	remaining .. "[/color]"

	ControlNode.revealed_count = ControlNode.revealed_count + 1
	return;
end;

TextBoxMethods.startInteraction = function(ControlNode)
	GlobalVariables.global_interact = false

	for _, v in ipairs(GlobalVariables.interacted) do
		if table.concat(ControlNode.total_dialogue) == v and ControlNode.alternate_dialogue then
			ControlNode.total_dialogue = ControlNode.alternate_dialogue
		end
	end;
	return;
end;

TextBoxMethods.endInteraction = function(ControlNode)
	table.insert(GlobalVariables.interacted, table.concat(ControlNode.total_dialogue))
	GlobalVariables.global_interact = true
	GlobalVariables:get_node("InteractCooldown"):start()

	GlobalVariables.interaction_done:emit(ControlNode.spawner_id)

	function ControlNode:test()
		GlobalVariables.global_interact = true
		return
	end


	return;
end;
return TextBoxMethods;


