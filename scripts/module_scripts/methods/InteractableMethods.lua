local InteractableMethods = {
  extends = Node;
};
-- if any parameters need to be passed into any of these functions, and youre using it as a function for an interactable
-- make sure to wrap the function in an anonymous one inside of the file importing the function
-- i.e.
--[[
  InteractableStateController.new(Node, type, function() InteractableMethods.spawnTextBox({"words omg omg"}) end)
]]

InteractableMethods.spawnTextBox = function(SpawningNode, primary_dialogue, secondary_dialogue)
  local Scene_TextBox = ResourceLoader:load("uid://c2ssllmammc33")
  local Array_TextBoxes = GlobalVariables:get_node("/root/Environment/UI/TextBoxes")
  local TextBox = Scene_TextBox:instantiate()
  print("SpawningNode", SpawningNode)
  if not SpawningNode then
    error([[You need to pass the node calling this function as the first parameter, otherwise dialogue will
    get VERY messed up]])
  end
  TextBox.spawner_id = SpawningNode:get_instance_id();

  TextBox.total_dialogue = primary_dialogue;
  TextBox.alternate_dialogue = secondary_dialogue or primary_dialogue;

  if GlobalVariables.global_interact and GlobalVariables:get_node("InteractCooldown").time_left <= 0 then
			Array_TextBoxes:add_child(TextBox);
		end;
    return;
end;

return InteractableMethods;
