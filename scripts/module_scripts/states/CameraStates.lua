local CameraStates = {};
local CameraMethods = require("CameraMethods");


CameraStates.Locked = {
	Enter = function(self)
		return;
	end;

	Exit = function(self)
		return;
	end;

	Input = function(self, event)
		CameraMethods.getMousePos(self, event);
		CameraMethods.zoomCamera(self, event);
	end;

	Update = function(self)
		if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE then
			self:switchState(CameraStates.Unlocked)
			return;
		end;
	end;

	Physics_Update = function(self, dt)
		CameraMethods.pivotCamera(self)
	end;
}

CameraStates.Unlocked = {
	Enter = function(self)
		return;
	end;

	Exit = function(self)
		return;
	end;

	Input = function(self, event)
		CameraMethods.zoomCamera(self, event)
	end;

	Update = function(self)
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED then
			self:switchState(CameraStates.Locked)
			return;
		end;
	end;

	Physics_Update = function(self)
		return;
	end;
}

return CameraStates;
