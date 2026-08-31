local Consumables = {}

local default_stats = {
  name = "Bepis";
  placement = "Hand_Right";
  description = "a can of mysterious fluid";
  stm_restored = 10;
  hp_restored = 10;
  mesh_path = "res://models/Bepis.glb";
  index = -1; -- not something you need to set manually ever, just here for reference
  -- index is going to be here for removal, but i wont touch it until i actually set that up
}

Consumables.Bepis = {
  -- deliberately empty
}

Consumables.Bread = {
  name = "Bread";
  description = "a slice of bread";
  stm_restored = 1;
  hp_restored = 3;
}


Consumables.Apple = {
  name = "Apple";
  placement = "Hand_Right";
  description = "an apple !";
  stm_restored = 5;
  hp_restored = 5;
  mesh_path = "res://models/Apple.glb";
}

Consumables.Orange = {
  name = "Orange";
  description = "an orange !";
  stm_restored = 2;
  hp_restored = 2;
}

Consumables.Pear = {
  name = "Pear";
  placement = "Hand_Right";
  description = "a pear !";
  stm_restored = 6;
  hp_restored = 7;
  mesh_path = "res://models/Pear.glb";
}

Consumables.Pineapple = {
  name = "Pineapple";
  description = "a pineapple !";
  stm_restored = 10;
  hp_restored = -5;
  mesh_path = "res://models/Anana.glb";
}

Consumables.Fish = {
  name = "Fih 🐟";
  description = "a fih !";
  stm_restored = 10;
  hp_restored = 15;
  mesh_path = "res://models/Fih.glb";
}



for i, v in pairs(Consumables) do
  -- if forgot to set some properties for any items, this loop will set them to default
  setmetatable(v, { __index = default_stats })
end;

return Consumables;