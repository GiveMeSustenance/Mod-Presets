local TEMPLATES = require("widgets/redux/templates")

local GLOBAL = GLOBAL
local modEnv = GLOBAL.getfenv(1)
local rawget, setmetatable = GLOBAL.rawget, GLOBAL.setmetatable
setmetatable(modEnv, {
    __index = function(self, index)
        return rawget(GLOBAL, index)
    end,
})

_G = GLOBAL
local mod_collection = GetModConfigData("MOD_COLLECTION")

--[[ Helpful Functions
KnownModIndex:GetClientModNamesTable()
--IsWorkshopMod(v.modname)
--TheSim:GetWorkshopVersion(v.modname)

KnownModIndex:GetServerModNamesTable()

KnownModIndex:DoesModExistAnyVersion(mod)
TheSim:SubscribeToMod(mod)

KnownModIndex:GetModInfo(modname)

KnownModIndex:HasModConfigurationOptions(modname)

KnownModIndex:IsModEnabled(modname)
KnownModIndex:Enable(modname)
KnownModIndex:Disable(modname)

KnownModIndex:Save()
TheSim:Quit()

ForceAssetReset()
SimReset()

ModManager:GetEnabledModNames()
KnownModIndex:GetModsToLoad()
]]

--[[ TODO

change mod preset from main menu?
auto change mod preset based on server?
disable only mods not in the list we enable later

]]

local survival_mods = {
    "workshop-1923504381", -- Advanced Warning
    "workshop-2480826828", -- Ground Chest
    "workshop-2887843688", -- Range Viewer
    "workshop-2369560337", -- Rotate Character Model
    "workshop-3118961381", -- Brightshade Protection Range
    "workshop-3129830621", -- Shadow Wizard Money Gang Cast Sound
    "workshop-3002467728", -- Wicker's Book Ranges
    "workshop-2325441848", -- Action Queue Reborn 2 (RWYS Supported)
    "workshop-1290774114", -- Admin Scoreboard+
    "workshop-1601725838", -- Advanced Controls
    "workshop-2227491828", -- Auto-Recall Abigail
    "workshop-3169441836", -- Better Crash Screen
    "workshop-2706972372", -- Auto-Unequip on 1-20% (2025 Update)
    "workshop-2849308125", -- Auto Walking
    "workshop-2954239602", -- Bone Armor Cooldown Visualization
    "workshop-2976382468", -- Bone Helm Shadow Toggle
    "workshop-1120124958", -- Boss Indicators
    "workshop-2525856394", -- Burning Timer
    "workshop-2425870442", -- Charlie likes ya cut, G (Client Side)
    "workshop-376333686", -- Combined Status
    "workshop-3317960157", -- Configs Extended
    "workshop-727774324", -- Craft Pot [DS, ROG, SW, DST]
    "workshop-2336105249", -- Crockpot Repeater
    "workshop-2634508979", -- Disable map pausing
    "workshop-2622561786", -- Domestication Calculator
    "workshop-3025695264", -- Don't attack beefalo follower
    "Dont Pick Winbots", -- Dont Pickup Winbots
    "workshop-2525858933", -- Environment Pinger
    "workshop-351325790", -- Geometric Placement
    "workshop-352373173", -- Gesture Wheel
    "workshop-1786850129", -- Hellish Hellhounds from Hell
    "workshop-1536691420", -- Hide Stuff
    "workshop-1161879946", -- Idea Testing
    "workshop-661284815", -- Improved Force Attack
    "workshop-2111412487", -- Lazy Controls
    "workshop-3454549303", -- Menu Rift
    "workshop-2540904396", -- Mod Keybinds
    "workshop-3283692696", -- Nightberry Beta Filter
    "workshop-2795617613", -- No Ellipsis
    "workshop-1877306887", -- Observer Camera [Reworked]
    "workshop-3174001190", -- Old Void Cowls
    "workshop-368686576", -- Overlays Disabler
    "workshop-2016036704", -- Place Statues
    "workshop-3010482680", -- Predict Scythe Range
    "workshop-2950867280", -- Rain Forecast Widget
    "workshop-2468454883", -- Shadowo Watchers
    "workshop-2973905799", -- Show Nicknames FIXED
    "workshop-1653324376", -- Skins extender
    "workshop-2302837868", -- Snapping tills
    "workshop-343753877", -- Status Announcements
    "Sus's Custom Mute Mod", -- Sus's Custom Mute Mod
    "workshop-3277261287", -- Teletransport Planner
    "workshop-2896126381", -- Too Many Items Revisited
    "workshop-3175756875", -- True Stack Size
    "workshop-2893492379", -- Use Main Menu In Game[Client]
    "workshop-2805969793", -- WX78 Nightvision filter (夜视滤镜)
    "workshop-2276751009", -- You look ridiculous sound effect for wardrobe Client Version
    "workshop-3466103413", -- 更多插画&动态壁纸&音乐/more wallpaper
    "workshop-3159057939", -- Beefalo Bell Warning
    "workshop-2681531754", -- Lureplant Farm Helper
    "workshop-1996803343", -- Push mod
    --"workshop-", -- 
}

local forge_mods = {
    "workshop-3466103413", -- 更多插画&动态壁纸&音乐/more wallpaper
    "workshop-2893492379", -- Use Main Menu In Game[Client]
    "workshop-2896126381", -- Too Many Items Revisited
    "workshop-343753877", -- Status Announcements
    "workshop-1653324376", -- Skins extender
    "workshop-2973905799", -- Show Nicknames FIXED
    "workshop-2795617613", -- No Ellipsis
    "workshop-2540904396", -- Mod Keybinds
    "workshop-3454549303", -- Menu Rift
    "workshop-2525858933", -- Environment Pinger
    "workshop-3317960157", -- Configs Extended
    "workshop-376333686", -- Combined Status
    "workshop-1903101575", -- Auto-Join
    "workshop-2633691546", -- Toggle Lag Compensation
    "workshop-2102343328", -- Better Toggle Click To Move For Forge
    "workshop-2889463324", -- Forge Cooldown Approximation
    "workshop-2995056740", -- Forge Ranges
    "workshop-2959120781", -- Forge Speedrun Timer
    "workshop-2897064746", -- Forge Wanda Resurrection Cooldown Approximation
    "workshop-1207844600", -- LEMME SMASH
    "workshop-1335523586", -- More Players+
    "workshop-352373173", -- Gesture Wheel
    "workshop-3466103413", -- 更多插画&动态壁纸&音乐/more wallpaper
}

local gorge_mods = {
    "workshop-3466103413", -- 更多插画&动态壁纸&音乐/more wallpaper
    "workshop-2893492379", -- Use Main Menu In Game[Client]
    "workshop-2896126381", -- Too Many Items Revisited
    "workshop-343753877", -- Status Announcements
    "workshop-1653324376", -- Skins extender
    "workshop-2973905799", -- Show Nicknames FIXED
    "workshop-2795617613", -- No Ellipsis
    "workshop-2540904396", -- Mod Keybinds
    "workshop-3454549303", -- Menu Rift
    "workshop-351325790", -- Geometric Placement
    "workshop-2525858933", -- Environment Pinger
    "workshop-3317960157", -- Configs Extended
    "workshop-376333686", -- Combined Status
    "workshop-1948762120" -- Re-Gorge-itated (Client)
}

local function read_file(file)
  local arr = {}
  local handle  = io.open(file,"r")
  if not handle then return end
  local value = handle:read("*line")
  while value do
    table.insert( arr, value )
    value = handle:read("*line")
  end
  handle:close()
  return arr
end

local function write_file(list, preset_num)
    local save_file = io.open("unsafedata/[Mod Presets] Preset "..preset_num..".txt", "w")
    if not save_file or save_file == nil then return end

    for _,mod_name in pairs(list) do
        save_file:write(mod_name)
        save_file:write("\n")
    end

    save_file:close()
end

local mod_list = {}
local function get_mods(preset_num)
    mod_list = read_file("unsafedata/[Mod Presets] Preset "..preset_num..".txt")
end

-- GLOBAL.TheInput:AddKeyDownHandler(307, function()
--     local enabled_mods = ModManager:GetEnabledModNames()
--     write_file(enabled_mods, 9)

--     local pending_mods = KnownModIndex:GetModsToLoad()
--     write_file(pending_mods, mod_collection)
-- end)

AddClassPostConstruct("screens/redux/mainscreen", function(self, ...)

        local any_disabled = false

        --choose mod list
        get_mods(mod_collection)

        local enabled_mods = ModManager:GetEnabledModNames()

        --disable all mods
        if enabled_mods then
            for _, mod in pairs(enabled_mods) do
                if mod ~= "Mod Presets" then
                    KnownModIndex:Disable(mod)
                end
            end
        end

        --enabled all mods in the mod list
        if mod_list then
            for _, mod in pairs(mod_list) do
                KnownModIndex:Enable(mod)
            end
        end

        KnownModIndex:Save()
        TheSim:ResetError()
end)

-- Add buttons
local button_height = 50
local button_name = "Save Mod Preset"
AddClassPostConstruct("screens/redux/modsscreen", function(self, ...)

    self.save_button = self.optionspanel:AddChild(
        TEMPLATES.StandardButton(
            function()
                -- local enabled_mods = ModManager:GetEnabledModNames()
                -- write_file(enabled_mods, 9)

                local pending_mods = KnownModIndex:GetModsToLoad()
                write_file(pending_mods, mod_collection)

                print("[Mod Presets] Mod Preset "..tostring(mod_collection).." Saved")
            end,
            button_name,
            {string.len(button_name) * 11, button_height}
        )
    )
    self.save_button:SetPosition(350, 320)
    self.save_button:SetScale(1)
end)