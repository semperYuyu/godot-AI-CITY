local GenericMethods = {};
-- any methods used across multiple nodes
-- really need to break all of these into more specific files, not just one called 'GenericMethods'

GenericMethods.randomNumber = function(max)
	local rng = RandomNumberGenerator:new()
	rng:randomize()
	return rng:randi_range(1, max)
end;

GenericMethods.randomAngle = function(maxDegrees)
	local rng = RandomNumberGenerator:new()
	rng:randomize()
	return math.rad(rng:randi_range(1, maxDegrees))
end;

GenericMethods.playSound = function(self, sound)
	if not self.SoundController then
		error("Give the node an AudioStreamPlayer3D and assign it to the SignController property\ni.e. self.SoundController = [AudioNode]")
	end
	self.SoundController.stream = sound
	self.SoundController:play()
	return;
end;

GenericMethods.playAnimation = function(self, animation)
	self.Model:get_node("AnimationPlayer"):play(animation)
	return;
end;

GenericMethods.loopAnimation = function(self, animation)
	self.Model:get_node("AnimationPlayer"):get_animation(animation).loop_mode = Animation.LOOP_LINEAR
	self.Model:get_node("AnimationPlayer"):play(animation)
	return;
end;

GenericMethods.stopAnimation = function(self)
	self.Model:get_node("AnimationPlayer"):stop()
	return;
end;

-- eventually transition these animation methods to use animation tree node

GenericMethods.fall = function(self, dt)
		self.velocity = Vector3(self.velocity.x, self.velocity.y - self.gravity * dt, self.velocity.z)
		self:move_and_slide()
end;

GenericMethods.toggleMouseLock = function()
	Input.mouse_mode = Input.mouse_mode == Input.MOUSE_MODE_VISIBLE and Input.MOUSE_MODE_CAPTURED or Input.MOUSE_MODE_VISIBLE;
	GlobalVariables.global_interact = GlobalVariables.global_interact == false and true or false;
end;
return GenericMethods;
