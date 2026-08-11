local NPCStates = {
	extends = Node,
}

local GenericMethods = require("GenericMethods")

local function distanceToPlayer(NPC)
	local player_position = Vector3(NPC.target.global_position.x, 0, NPC.target.global_position.z)
	return NPC.global_position:distance_to(player_position)
end;

NPCStates.Idle = {
	Enter = function (self)
		self.maxIdleTime = 4;
		self.currentIdleTime = GenericMethods.randomNumber(self.maxIdleTime);
		GenericMethods.loopAnimation(self, "Idle");
		return;
	end;

	Exit = function (self)
		self.idleTimeSet = nil;
		self.currentIdleTime = nil;
		self.maxIdleTime = nil;
		GenericMethods.stopAnimation(self)
		return;
	end;

	Input = function(self, event)
	end;

	Update = function (self, dt)

		if not self:is_on_floor() then
			self:switchState(NPCStates.Fall)
			return;
		end;

		if self.target then
			self:switchState(NPCStates.Follow)
			return;
		end;

		if self.currentIdleTime <= 0 then
			self:switchState(NPCStates.IdleWalk)
			return;
		end;

		self.currentIdleTime = self.currentIdleTime - dt
	end;

	Physics_Update = function (self)
		-- do nothing !
	end;
}

NPCStates.IdleWalk = {
	Enter = function (self)
		self.rotation = Vector3(0, GenericMethods.randomAngle(360), 0);
		self.speed = 8;
		self.maxWalkTime = 5;
		self.currentWalkTime = GenericMethods.randomNumber(self.maxWalkTime)
		GenericMethods.loopAnimation(self, "Walk")
		return;
	end;

	Exit = function (self)
		self.speed = nil;
		self.maxWalkTime = nil;
		self.currentWalkTime = nil;
		GenericMethods.stopAnimation(self)
		return;
	end;

	Input = function(self, event)

	end;

	Update = function (self, dt)

		if not self:is_on_floor() then
			self:switchState(NPCStates.Fall)
			return;
		elseif self.target then
			self:switchState(NPCStates.Follow)
			return;
		elseif self.currentWalkTime <= 0 then
			self:switchState(NPCStates.Idle)
			return;
		end;

		self.currentWalkTime = self.currentWalkTime - dt;
	end;

	Physics_Update = function (self, dt)
		self.velocity = self.global_transform.basis * Vector3(0, 0, -self.speed)
		self:move_and_slide()
	end;
}

NPCStates.Follow = {
	Enter = function (self)
		self.speed = 7;
		self.stoppingDistance = 4;
		return;
	end;

	Exit = function (self)
		self.direction = nil;
		self.speed = nil;
		self.stoppingDistance = nil;
		GenericMethods.stopAnimation(self)
		return;
	end;

	Input = function(self, event)

	end;

	Update = function (self, dt)
		if not self.target then
			self:switchState(NPCStates.Idle)
			return;
		elseif not self:is_on_floor() then
			self:switchState(NPCStates.Fall)
			return;
		end;
	end;

	Physics_Update = function (self, dt)
		if not self.target then return end;

		self:look_at(Vector3(self.target.position.x, self.position.y, self.target.position.z)) -- looks at player x and z, ignores player y so it doesnt FLY

		if distanceToPlayer(self) > self.stoppingDistance then
			GenericMethods.loopAnimation(self, "Walk")
			self.velocity = self.global_transform.basis * Vector3(0, 0, -self.speed)
			self:move_and_slide()
		else
			GenericMethods.loopAnimation(self, "Idle")
		end


	end;
}

NPCStates.Fall = {
	Enter = function (self)
		self.gravity = GlobalVariables.gravity;
		GenericMethods.loopAnimation(self, "Fall")
		return;
	end;

	Exit = function (self)
		-- print(self.name .. " is no longer falling :D")
		self.gravity = nil;
		self.velocity = Vector3(self.velocity.x, 0, self.velocity.z)
		GenericMethods.stopAnimation(self)
		return;
	end;

	Input = function(self, event)

	end;

	Update = function (self)
		if self:is_on_floor() then
			self:switchState(NPCStates.Idle)
			return;
		end;
	end;

	Physics_Update = function (self, dt)
		GenericMethods.fall(self, dt)
	end;
}

return NPCStates
