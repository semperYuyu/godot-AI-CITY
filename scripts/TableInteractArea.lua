local TableInteractArea = {
	extends = Area3D,
}

function TableInteractArea:_ready()
	local InteractableStateController = require("InteractableStateController")
	local InteractableMethods = require("InteractableMethods")
	local Equippables = require("Equippables");
	local Consumables = require("Consumables");
	local KeyItems = require("KeyItems");

	local first = {
	"Spawning one of every item";
	"Also a hat :D";
	"And a stick!!";
	}
	local second =
	{
		"Have some more :3";
	}

	InteractableStateController.new(self, "INTERACT", false, function()
		InteractableMethods.spawnTextBox(self, first, second);
		-- self necessary so i can track who spawned the textbox
		end)

	GlobalVariables:upon_completion(self, function()
		-- this is here so that it runs at the END of the textbox instead of during it
				for _, Item in pairs(Consumables) do
					Inventory:addConsumable(Item);
				end

				for _, Item in pairs(Equippables) do
					Inventory:addEquippable(Item);
				end

				for _, Item in pairs(KeyItems) do
					Inventory:addKeyItem(Item);
				end

				Inventory:Equip(Equippables.Hat)
				Inventory:Equip(Equippables.Stick)

	end, true)
end

function TableInteractArea:_input(event)
	self:input(event)
end

function TableInteractArea:_process(dt)
	self:process(dt)
end

function TableInteractArea:_physics_process(dt)
	self:physics_process(dt)
end

return TableInteractArea
