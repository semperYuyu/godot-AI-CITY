local PlayerStates = {
	extends = Node,
}

local function attemptMovement()
	if (Input:is_action_pressed("MOVE_LEFT") or
	Input:is_action_pressed("MOVE_RIGHT") or
	Input:is_action_pressed("MOVE_FORWARD") or
	Input:is_action_pressed("MOVE_BACKWARD")) and
	GlobalVariables.global_interact then
		return true;
	end;

	return false;
end;

local function attemptJump()
	if Input:is_action_just_pressed("JUMP") and GlobalVariables.global_interact then
		return true;
	end;
	return false;
end;

local function allowMouseLockToggle()
	if Input:is_action_just_pressed("MENU") and GlobalVariables.global_interact then
		Input.mouse_mode = Input.mouse_mode == Input.MOUSE_MODE_VISIBLE and Input.MOUSE_MODE_CAPTURED;
	end;

	return;
end;

local function playSound(self, sound)
	self.SoundController.stream = sound
	self.SoundController:play()
	return;
end;

local function loopAnimation(self, animation)
	self.Model:get_node("AnimationPlayer"):get_animation(animation).loop_mode = Animation.LOOP_LINEAR
	self.Model:get_node("AnimationPlayer"):play(animation)
	return;
end;

local function stopAnimation(self)
	self.Model:get_node("AnimationPlayer"):stop()
	return;
end;

local function playAnimation(self, animation)
	self.Model:get_node("AnimationPlayer"):play(animation)
	return;
end

PlayerStates.Idle = {
	Enter = function (self)
		loopAnimation(self, "Idle")
		return;
	end;

	Exit = function (self)
		stopAnimation(self)
		return;
	end;

	Input = function(self, event)

	end;

	Update = function (self)
		if not self:is_on_floor() then
			self:switchState(PlayerStates.Fall);
			return;
		elseif attemptMovement() and Input:is_action_pressed("ALTERNATE") then
			self:switchState(PlayerStates.Run);
			return;
		elseif attemptMovement() then
			self:switchState(PlayerStates.Walk);
			return;
		elseif attemptJump() and self:is_on_floor() then
			self:switchState(PlayerStates.Jump);
			return;
		end;
	end;

	Physics_Update = function (self)
		-- do nothing !
		allowMouseLockToggle()
	end;
}

PlayerStates.Walk = {
	Enter = function (self)
		self.move_speed = 8
		loopAnimation(self, "Walk");
		return;
	end;

	Exit = function (self)
		self.move_speed = nil;
		stopAnimation(self);
		return;
	end;

	Input = function(self, event)

	end;

	Update = function (self, dt)
		if attemptJump() then
			self:switchState(PlayerStates.Jump)
			return;
		elseif not self:is_on_floor() then
			self:switchState(PlayerStates.Fall)
			return;
		elseif Input:is_action_pressed("ALTERNATE") then
			self:switchState(PlayerStates.Run)
			return;
		elseif not attemptMovement() then
				self:switchState(PlayerStates.Idle)
			return;
		end;
	end;

	Physics_Update = function (self, dt)
		-- make this a function so that run state can use it too... later
		self.direction = Input:get_vector("MOVE_LEFT", "MOVE_RIGHT", "MOVE_FORWARD", "MOVE_BACKWARD"):normalized()
		self.velocity = self.Camera.global_transform.basis * Vector3(self.direction.x, 0, self.direction.y) * self.move_speed
		if self.velocity:length() > 0 then
		self.Model.rotation = Vector3(self.rotation.x, atan2(self.velocity.x, self.velocity.z), self.rotation.z)
		end
		self:move_and_slide()
		allowMouseLockToggle()
	end;
}

PlayerStates.Run = {
	Enter = function (self)
		self.move_speed = 16
		loopAnimation(self, "Run")
		return;
	end;

	Exit = function (self)
		self.move_speed = nil;
		stopAnimation(self)
		return;
	end;

	Input = function(self, event)
	end;

	Update = function (self)
		if not Input:is_action_pressed("ALTERNATE") and not attemptMovement() or not Input:is_action_pressed("ALTERNATE") then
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
				self.direction = Input:get_vector("MOVE_LEFT", "MOVE_RIGHT", "MOVE_FORWARD", "MOVE_BACKWARD"):normalized()
		self.velocity = self.Camera.global_transform.basis * Vector3(self.direction.x, 0, self.direction.y) * self.move_speed
		if self.velocity:length() > 0 then
		self.Model.rotation = Vector3(self.rotation.x, atan2(self.velocity.x, self.velocity.z), self.rotation.z)
		end
		self:move_and_slide()
		allowMouseLockToggle()
	end;
}

PlayerStates.Jump = {
	Enter = function (self)
		self.gravity = GlobalVariables.gravity;
		self.minimum_jump_strength = 30
		self.max_jump_strength = 300;
		self.velocity = Vector3(self.velocity.x, self.minimum_jump_strength, self.velocity.z)
		GlobalVariables.global_interact = false;
		playAnimation(self, "Jump")
		return;
	end;

	Exit = function (self)
		self.gravity = nil;
		self.minimum_jump_strength = nil;
		self.max_jump_strength = nil;
		stopAnimation(self)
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
		if Input:is_action_pressed("JUMP") and self.velocity.y < self.max_jump_strength then
			self.velocity = Vector3(self.velocity.x, self.velocity.y + (self.max_jump_strength / 5) * dt, self.velocity.z)
		end;

		self.velocity = Vector3(self.velocity.x, self.velocity.y - self.gravity * dt, self.velocity.z)
		self:move_and_slide()
	end;
}

PlayerStates.Fall = {
	Enter = function (self)
		local fall_sound = ResourceLoader:load("res://audio/Flowery_voiceclip_I'm_falling.wav")
		self.SoundController.volume_db = -30.00;
		self.gravity = GlobalVariables.gravity;
		GlobalVariables.global_interact = false;
		playSound(self, fall_sound)
		loopAnimation(self, "Fall")
		return;
	end;

	Exit = function (self)
		self.gravity = nil;
		self.velocity = Vector3.ZERO
		GlobalVariables.global_interact = true
		stopAnimation(self)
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
		self.velocity = Vector3(self.velocity.x, self.velocity.y - self.gravity * dt, self.velocity.z)
		self:move_and_slide()
	end;
}



return PlayerStates;
