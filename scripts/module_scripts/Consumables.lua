local Consumables = {}

local default_stats = {
  name = "Bepis";
  description = "a Bepis. \'Consume\' to restore some hp and stm.";
  stm_restored = 10;
  hp_restored = 10;
  index = -1; -- not something you need to set manually ever, just here for reference
}

Consumables.Bread = {
  name = "Bread";
  description = "a slice of bread";
  stm_restored = 1;
  hp_restored = 3;
}

Consumables.Bepis = {
  -- deliberately empty
}




for i, v in pairs(Consumables) do
  -- if forgot to set some properties for any items, this loop will set them to default
  setmetatable(v, {__index = default_stats})
end;

return Consumables;