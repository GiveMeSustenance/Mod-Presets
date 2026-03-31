name ="Mod Presets"
description = ""
author = "Sustenance"
version = "1.0"
api_version_dst = 10
priority = -97

icon_atlas = "modicon.xml"
icon = "modicon.tex"

dst_compatible = true
all_clients_require_mod = false
client_only_mod = true

local no_yes_options = {
	{ description =  "No", data = false },
	{ description = "Yes", data =  true }
}

local function LinearOptions(min, max, step, desc)
	desc = desc or ""
    local options = {}
	local index = 1
    for dat = min, max, step do
		options[index] = { description = dat .. desc, data = dat }
		index = index + 1
    end
    return options
end

local mod_batches = {
	{description = "Survival", 	data = 1},
	{description = "Forge", 	data = 2},
	{description = "Gorge", 	data = 3},
	{description = "Speedrun", 	data = 4},
}

configuration_options = 
{
    {
		name = "MOD_COLLECTION",
		label = "Mod Collection",
		hover = "Mods for Forge",
		options = mod_batches,
		default = 1,
    }
}