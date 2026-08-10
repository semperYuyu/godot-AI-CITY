local NPCInteractArea = {
	extends = Area3D,
	item_given = false;
}

function NPCInteractArea:_ready()
	local InteractableStateController = require("InteractableStateController")
	local InteractableMethods = require("InteractableMethods")
	local Equippables = require("Equippables");
	local Consumables = require("Consumables");
	local KeyItems = require("KeyItems");

	local first = {
	"Take this";
	"It\'ll be useful i think";
	"(You got the Fish).";
	"(You got the Stick).";
	"(You got the API Key).";
}
	local second =
	{
		":D"
	}

	InteractableStateController.new(self, "INTERACT", false, function()
		InteractableMethods.spawnTextBox(self, first, second);
		-- self necessary so i can track who spawned the textbox
		end)

-- 	GlobalVariables.interaction_done:connect(Callable(function(spawner_id)
-- 		-- this is here so that it runs at the END of the textbox instead of during it
-- 			if not self.item_given then
-- 				Inventory:addConsumable(Consumables.Fish, spawner_id, self);
-- 				Inventory:addEquippable(Equippables.Stick, spawner_id, self);
-- 				Inventory:addKeyItem(KeyItems.API_Key, spawner_id, self);
-- 			end
-- 	end))
-- end

function NPCInteractArea:_input(event)
	self:input(event)
end

function NPCInteractArea:_process(dt)
	self:process(dt)
end

function NPCInteractArea:_physics_process(dt)
	self:physics_process(dt)
end

return NPCInteractArea;
