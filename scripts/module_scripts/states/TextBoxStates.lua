local TextBoxStates = {
	extends = Node,
}

local GenericMethods = require("GenericMethods");
local TextBoxMethods = require("TextBoxMethods");

TextBoxStates.Active = {
	-- this is default state
	Enter = function(self)
		TextBoxMethods.startInteraction(self)
		self.sound = ResourceLoader:load("res://audio/undertale-text.mp3")
    self.hidden_colour = "black";
    self.reveal_colour = "white";

    self.timer = 0;
    self.max_time = 0.02;

    self.dialogue_index = self.dialogue_index or 1 -- dont nil
		self.current_text = self.total_dialogue[self.dialogue_index]
		self.revealed_count = 0

    self.TextNode.text = self.current_text -- dont nil
		TextBoxMethods.render(self)
		return;
	end;

	Exit = function(self)
		self.hidden_colour = nil;
		self.reveal_colour = nil;
		self.timer = nil;
		self.max_time = nil;
		self.current_text = nil
		self.revealed_count = nil;
		return;
	end;

	Input = function(self, event)
		if Input:is_action_just_pressed("ALTERNATE") then
			self.revealed_count = #self.current_text;
			TextBoxMethods.render(self)
			GenericMethods.playSound(self, self.sound)
		end;
		return;
	end;

	Update = function(self, dt)
		if self.revealed_count > #self.current_text then
			self:switchState(TextBoxStates.Idle)
			return;
		end;

		self.timer = self.timer + dt
		if self.timer >= self.max_time then
			self.timer = 0
			TextBoxMethods.render(self)
			GenericMethods.playSound(self, self.sound)
		return;
		end
	end;

	Physics_Update = function(self, dt)
		return;
	end;
}

TextBoxStates.Idle = {
	-- allow dialogue to progress if there's more text, otherwise close textbox
	-- if there's alternate dialogue afterward, set self.textProperty to that
	-- im not actually calling it textProperty just dont know what to call it yet
	-- probably self.dialogue
	Enter = function(self)
		self.dialogue_index = self.dialogue_index + 1
		return;
	end;

	Exit = function(self)
		return;
	end;

	Input = function(self, event)
		if Input:is_action_just_pressed("INTERACT") then
			if self.dialogue_index <= #self.total_dialogue then
				self:switchState(TextBoxStates.Active)
			else

				TextBoxMethods.endInteraction(self)
				self:queue_free()
			end

		end;

		return;
	end;

	Update = function(self, dt)
		return;
	end;

	Physics_Update = function(self, dt)
		return;
	end;
}

return TextBoxStates
