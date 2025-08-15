--[[
    AzaHub Script - Blox Fruits Automation
    Red-themed UI with Frame, Misc, Stats, Status tabs
    Complete with loadstring implementations
--]]

-- Load Library (Main Loadstring)
local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Library.lua"))()

-- Set Red Theme
library:SetLibraryTheme('red')

-- Main Window
local window = library:CreateWindow({
    Title = "AzaHub | Blox Fruits",
    Center = true,
    AutoShow = true,
    Size = UDim2.new(0, 600, 0, 500)
})

-- Tabs
local frameTab = window:AddTab("Frame")
local miscTab = window:AddTab("Misc") 
local statsTab = window:AddTab("Stats")
local statusTab = window:AddTab("Status")

-- ========================
-- FRAME TAB CONTENT
-- ========================
local frameSection = frameTab:AddLeftGroupbox("Frame Settings")

-- Frame Type Selection
frameSection:AddDropdown("FrameType", {
    Values = {"Melee", "Gun", "Sword"},
    Default = 1,
    Text = "Frame Type"
})

-- Auto Frame Toggles
frameSection:AddToggle("AutoFrame", {
    Text = "Auto Frame Level",
    Default = false,
    Callback = function(value)
        if value then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/AzaHubScripts/AutoFrame/main.lua"))()
        else
            -- Code to stop auto frame
        end
    end
})

frameSection:AddToggle("AutoChest", {
    Text = "Auto Frame Chest", 
    Default = false,
    Callback = function(value)
        if value then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/AzaHubScripts/AutoChest/main.lua"))()
        else
            -- Code to stop auto chest
        end
    end
})

frameSection:AddToggle("AutoBones", {
    Text = "Auto Frame Bones",
    Default = false,
    Callback = function(value)
        if value then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/AzaHubScripts/AutoBones/main.lua"))()
        else
            -- Code to stop auto bones
        end
    end
})

-- ========================
-- MISC TAB CONTENT  
-- ========================
local miscSection = miscTab:AddLeftGroupbox("Speed Settings")

miscSection:AddSlider("FrameSpeed", {
    Text = "Frame Speed %",
    Min = 100,
    Max = 1000,
    Default = 100,
    Callback = function(value)
        loadstring(game:HttpGet("https://raw.githubusercontent.com/AzaHubScripts/SetSpeed/main.lua"))(value)
    end
})

miscSection:AddSlider("ChestSpeed", {
    Text = "Chest Speed %",
    Min = 100,
    Max = 1000,
    Default = 100
})

local attackSection = miscTab:AddRightGroupbox("Attack Settings")

attackSection:AddToggle("AutoAttack", {
    Text = "Auto Attack",
    Default = false,
    Callback = function(value)
        if value then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/AzaHubScripts/AutoAttack/main.lua"))()
        end
    end
})

attackSection:AddToggle("HyperAttack", {
    Text = "Hyper Fast Attack",
    Default = false,
    Callback = function(value)
        if value then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/AzaHubScripts/HyperAttack/main.lua"))()
        end
    end
})

attackSection:AddToggle("AutoAttackPlayer", {
    Text = "Auto Attack Player",
    Default = false,
    Callback = function(value)
        if value then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/AzaHubScripts/AttackPlayers/main.lua"))()
        end
    end
})

-- ========================
-- STATS TAB CONTENT
-- ========================
local statsSection = statsTab:AddLeftGroupbox("Auto Stats")

statsSection:AddInput("MeleeStats", {
    Text = "Melee Stats",
    Default = "0",
    Numeric = true
})

statsSection:AddInput("GunStats", {
    Text = "Gun Stats", 
    Default = "0",
    Numeric = true
})

statsSection:AddInput("SwordStats", {
    Text = "Sword Stats",
    Default = "0",
    Numeric = true
})

statsSection:AddDropdown("PriorityStats", {
    Values = {"Melee", "Gun", "Sword", "All"},
    Default = 1,
    Text = "Priority Stats"
})

-- ========================
-- STATUS TAB CONTENT
-- ========================
local statusSection = statusTab:AddLeftGroupbox("Information")

statusSection:AddLabel("Script Status: Active")
statusSection:AddLabel("Farming Status: Idle")
statusSection:AddLabel("Enemies Killed: 0")
statusSection:AddLabel("Chests Opened: 0")

-- UI Config
library:OnUnload(function()
    print("AzaHub Unloaded!")
end)

library:SetWatermarkVisibility(true)
library:SetWatermark('AzaHub | v1.0')

-- UI Toggle Key
library.KeybindFrame.Visible = false
