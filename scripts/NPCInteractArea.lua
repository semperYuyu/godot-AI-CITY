local NPCInteractArea = {
	extends = Area3D,
}

function NPCInteractArea:_ready()
	local InteractableStateController = require("InteractableStateController")
	local InteractableMethods = require("InteractableMethods")
	local Consumables = require("Consumables")

	local first = {"Take this", "It\'ll be useful i think", "(You got the Bread)."}
	local second = {":D"}

	InteractableStateController.new(self, "INTERACT", false, function()
		InteractableMethods.spawnTextBox(self, first, second);
		-- self necessary so i can track who spawned the textbox
		end)

	GlobalVariables.interaction_done:connect(Callable(function(spawner_name)
			Inventory:addConsumable(Consumables.Bread, spawner_name, self.name)
	end), Object.CONNECT_ONE_SHOT)
end

function NPCInteractArea:_input(event)
	self:input(event)
end

function NPCInteractArea:_process(dt)
	self:process(dt)
end

function NPCInteractArea:_physics_process(dt)
	self:physics_process(dt)
end
return NPCInteractArea
