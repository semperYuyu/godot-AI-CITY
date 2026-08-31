local GlobalVariables = {
	extends = Node;
	global_interact = true;
	choice_open = false; -- got to separate these into more specific globals
	menu_open = false;
	gravity = 100;
	mouse_sensitivity = 0.2 / 25; -- max should be 1, allow to be changed via slider
	await_completion = {};
	interacted = {}; -- array of all interacted with items in each individual room ; this needs to be reset on room exit
	settings = {};
	-- store inventory data in JSON and settings in ConfigFile

	-- signals
	interaction_done = signal("spawner");
	-- signals

}

local function find_module(dir, module, is_root_dir)
		dir = dir:sub(-1, -1) == "/" and dir or dir .. "/"
		local module_scripts = DirAccess:open(dir)

		module_scripts:list_dir_begin()
		local current_item = module_scripts:get_next()

		while current_item ~= "" do

			if module_scripts:current_is_dir() and not current_item:match('%.%.?') then

				local can_search_more = find_module(dir .. current_item .. "/", module)
				if can_search_more then return can_search_more end
			elseif current_item == (module .. '.lua') and not module_scripts:current_is_dir() then

				return dir .. current_item
			end

			current_item = module_scripts:get_next()
		end

		module_scripts:list_dir_end()

		if is_root_dir then
			error('Could not find module: ' .. module, 2)
		end;

		return nil;
end;

local function load_module(module)
	local static_path = 'res://scripts/module_scripts'

	local dynamic_path = find_module(static_path, module, true)
	local file = FileAccess:open(dynamic_path, FileAccess.READ)
	local file_content = file:get_as_text()
	file:close()
	return load(file_content)
end;

function GlobalVariables:upon_completion(spawner, callback, not_one_shot)
	local spawner_id = spawner:get_instance_id();
	self.await_completion[spawner_id] = callback;

	if not not_one_shot then
		self.await_completion[spawner_id .. "_one_shot"] = "-mfd-";
	end
end;


function GlobalVariables:_ready()
	table.insert(package.searchers, 1, load_module)
	local GenericMethods = require("GenericMethods")
	GenericMethods.toggleMouseLock()

	self.interaction_done:connect(Callable(function(spawner_id)
	local callback = GlobalVariables.await_completion[spawner_id]

	if callback then
		callback()
		if self.await_completion[spawner_id .. "_one_shot"] then
			GlobalVariables.await_completion[spawner_id] = nil;
		end
	end;

end))
end;

return GlobalVariables;