local PlayerStates = {};
local PlayerMethods = require("PlayerMethods");
local GenericMethods = require("GenericMethods");

PlayerStates.Idle = {
	Enter = function (self)
		GenericMethods.loopAnimation(self, "Idle")
		return;
	end;

	Exit = function (self)
		GenericMethods.stopAnimation(self)
		return;
	end;

	Input = function(self, event)

	end;

	Update = function (self)
		if not self:is_on_floor() then
			self:switchState(PlayerStates.Fall);
			return;
		elseif PlayerMethods.attemptMovement() and Input:is_action_pressed("ALTERNATE") then
			self:switchState(PlayerStates.Run);
			return;
		elseif PlayerMethods.attemptMovement() then
			self:switchState(PlayerStates.Walk);
			return;
		elseif PlayerMethods.attemptJump() and self:is_on_floor() then
			self:switchState(PlayerStates.Jump);
			return;
		elseif Input:is_action_pressed("TEST_ANIM") then
			self:switchState(PlayerStates.Test_Anim);
			return;
		end
	end;

	Physics_Update = function (self)
		-- do nothing !
		PlayerMethods.allowMenu()
	end;
}

PlayerStates.Walk = {
	Enter = function (self)
		self.move_speed = 8
		GenericMethods.loopAnimation(self, "Walk");
		return;
	end;

	Exit = function (self)
		self.move_speed = nil;
		GenericMethods.stopAnimation(self);
		return;
	end;

	Input = function(self, event)

	end;

	Update = function (self, dt)
		if PlayerMethods.attemptJump() then
			self:switchState(PlayerStates.Jump)
			return;
		elseif not self:is_on_floor() then
			self:switchState(PlayerStates.Fall)
			return;
		elseif Input:is_action_pressed("ALTERNATE") then
			self:switchState(PlayerStates.Run)
			return;
		elseif not PlayerMethods.attemptMovement() then
				self:switchState(PlayerStates.Idle)
			return;
		end;
	end;

	Physics_Update = function (self, dt)
		PlayerMethods.move(self);
		PlayerMethods.allowMenu()
	end;
}

PlayerStates.Run = {
	Enter = function (self)
		self.move_speed = 20
		GenericMethods.loopAnimation(self, "Run")
		return;
	end;

	Exit = function (self)
		self.move_speed = nil;
		GenericMethods.stopAnimation(self)
		return;
	end;

	Input = function(self, event)
	end;

	Update = function (self)
		if not Input:is_action_pressed("ALTERNATE") and not PlayerMethods.attemptMovement() or not Input:is_action_pressed("ALTERNATE") then
			self:switchState(PlayerStates.Idle)
			return;
		elseif Input:is_action_pressed("JUMP") then
			self:switchState(PlayerStates.Jump)
			return;
		elseif not self:is_on_floor() then
			self:switchState(PlayerStates.Fall)
			return;
		end
	end;

	Physics_Update = function (self)
		PlayerMethods.move(self)
	end;
}

PlayerStates.Jump = {
	Enter = function (self)
		self.gravity = GlobalVariables.gravity;
		self.minimum_jump_strength = 30
		self.max_jump_strength = 300;
		self.velocity = Vector3(self.velocity.x, self.minimum_jump_strength, self.velocity.z)
		GlobalVariables.global_interact = false;
		GenericMethods.playAnimation(self, "Jump")
		return;
	end;

	Exit = function (self)
		self.gravity = nil;
		self.minimum_jump_strength = nil;
		self.max_jump_strength = nil;
		GenericMethods.stopAnimation(self)
		return;
	end;

	Input = function(self, event)

	end;

	Update = function (self, dt)
			if self.velocity.y <= 0 then
			self:switchState(PlayerStates.Fall)
			return;
		end;
	end;

	Physics_Update = function (self, dt)
		PlayerMethods.jump(self, dt)
	end;
}

PlayerStates.Fall = {
	Enter = function (self)
		local fall_sound = ResourceLoader:load("res://audio/Flowery_voiceclip_I'm_falling.wav")
		self.SoundController.volume_db = -30.00;
		self.gravity = GlobalVariables.gravity;
		GlobalVariables.global_interact = false;
		GenericMethods.playSound(self, fall_sound);
		GenericMethods.playAnimation(self, "Fall")
		return;
	end;

	Exit = function (self)
		self.gravity = nil;
		self.velocity = Vector3.ZERO
		GlobalVariables.global_interact = true
		GenericMethods.stopAnimation(self)
		return;
	end;

	Input = function(self, event)

	end;

	Update = function (self)
		if self:is_on_floor() then
			self:switchState(PlayerStates.Idle)
			return;
		end;
	end;

	Physics_Update = function (self, dt)
		GenericMethods.fall(self, dt)
	end;
}

PlayerStates.Test_Anim = {
	Enter = function (self)
		GenericMethods.playAnimation(self, "HoldItem")
		return;
	end;

	Exit = function (self)
		GenericMethods.stopAnimation(self)
		return;
	end;

	Input = function(self, event)

	end;

	Update = function (self)
		if not Input:is_action_pressed("TEST_ANIM") then
			self:switchState(PlayerStates.Idle)
			return;
		end;
	end;

	Physics_Update = function (self, dt)
	end;
}



return PlayerStates;
