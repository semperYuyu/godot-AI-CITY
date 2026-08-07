local CameraMethods = {};

CameraMethods.zoomCamera = function(camera, event)
	local springBlocked = camera.CameraSpring:get_hit_length() < camera.CameraSpring.spring_length

	if event:is_class("InputEventMouseButton") and event.pressed then
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN and not springBlocked then
			camera.CameraSpring.spring_length = clamp(camera.CameraSpring.spring_length + camera.zoom_speed, 0, camera.max_zoom)
		elseif event.button_index == MOUSE_BUTTON_WHEEL_UP then
			camera.CameraSpring.spring_length = clamp(camera.CameraSpring.spring_length - camera.zoom_speed, 0, camera.max_zoom)
		end;
	end
	return;
end;

CameraMethods.pivotCamera = function(camera)
	local limited_x = clamp(camera.VPivot.rotation.x - camera.mouse_delta.y * GlobalVariables.mouse_sensitivity, math.rad(-90), math.rad(90))
	camera.VPivot.rotation = Vector3(limited_x, 0, 0)
	camera.HPivot.rotation = Vector3(0, camera.HPivot.rotation.y - camera.mouse_delta.x * GlobalVariables.mouse_sensitivity, 0)
	camera.mouse_delta = Vector2.ZERO
end;

CameraMethods.getMousePos = function(camera, event)
	if event:is_class("InputEventMouseMotion") then
		camera.mouse_delta = event.relative;
	end
end;



return CameraMethods;