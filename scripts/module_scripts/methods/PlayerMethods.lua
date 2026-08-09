local PlayerMethods = {};

local GenericMethods = require("GenericMethods")

PlayerMethods.attemptMovement = function ()
	if (Input:is_action_pressed("MOVE_LEFT") or
	Input:is_action_pressed("MOVE_RIGHT") or
	Input:is_action_pressed("MOVE_FORWARD") or
	Input:is_action_pressed("MOVE_BACKWARD")) and
	GlobalVariables.global_interact then
		return true;
	end;
	return false;
end;

PlayerMethods.attemptJump = function ()
	if Input:is_action_just_pressed("JUMP") and GlobalVariables.global_interact then
		return true;
	end;
	return false;
end;

PlayerMethods.allowMenu = function ()

		if Input:is_action_just_pressed("MENU") then
			local Scene_OptionsMenu = ResourceLoader:load("uid://bgn8kmy02xafg");
			local Array_Menus	 = GlobalVariables:get_node("/root/Environment/UI/Menus");
			local OptionsMenu = Scene_OptionsMenu:instantiate();

			if not GlobalVariables.menu_open and GlobalVariables.global_interact then
				GlobalVariables.menu_open = true;
				Array_Menus:add_child(OptionsMenu)
				GenericMethods.toggleMouseLock()
			elseif GlobalVariables.menu_open then

				local last_child = Array_Menus:get_child(Array_Menus:get_child_count() - 1)
				Array_Menus:remove_child(last_child)
				last_child:queue_free()

				if (Array_Menus:get_child_count() == 0) then
					GlobalVariables.menu_open = false;
					GenericMethods.toggleMouseLock()
				end
			end
		end;
	return;
end;

PlayerMethods.move = function(self)
		if not self.Camera then
			error("Make sure player node has a camera assigned to Camera property\ni.e. self.Camera = [CameraNode]")
		end;
		self.direction = Input:get_vector("MOVE_LEFT", "MOVE_RIGHT", "MOVE_FORWARD", "MOVE_BACKWARD"):normalized()
		self.velocity = self.Camera.global_transform.basis * Vector3(self.direction.x, 0, self.direction.y) * self.move_speed
		if self.velocity:length() > 0 then
		self.Model.rotation = Vector3(self.rotation.x, atan2(self.velocity.x, self.velocity.z), self.rotation.z)
		end
		self:move_and_slide()
		return;
end;

PlayerMethods.jump = function(self, dt)
		if Input:is_action_pressed("JUMP") and self.velocity.y < self.max_jump_strength then
			self.velocity = Vector3(self.velocity.x, self.velocity.y + (self.max_jump_strength / 5) * dt, self.velocity.z)
		end;

		self.velocity = Vector3(self.velocity.x, self.velocity.y - self.gravity * dt, self.velocity.z)
		self:move_and_slide()
		return;
end;


return PlayerMethods;
