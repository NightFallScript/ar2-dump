-- Decompiled using ByteFall
-- discord.gg/pHTnqmmWzk
game:GetService("RunService")

local replicatedFirst = game:GetService("ReplicatedFirst")
local framework = replicatedFirst:WaitForChild("Framework")
local loading = require((replicatedFirst:WaitForChild("Loading")))
local v4 = require(framework)
local v5 = loading(v4)

v4.load()
v5:Wait()

local interface = v4.Libraries.Interface
local fade = v4.Interface.Fade
local Players = v4.Classes.Players
local world = v4.Libraries.World
local globals = v4.Configs.Globals
local network = v4.Libraries.Network
network:Send("Onboarding Step", "Boot Client Loaded")
v4.Configs.Keybinds:Load()
v4.Libraries.UserSettings:Load()
v4.Libraries.UserStatistics:Load()
v4.Libraries.Discovery:Load()
v4.Libraries.Purchases:Load()
network:Send("Onboarding Step", "Boot Settings Loaded")
v4.clientReady()
v4.Libraries.Music:Play("MainTheme", 20)
fade:Fade(0, 0.1):Wait()
v4.clientReady()
interface:ClearLoadingGui()
v4.Interface.SaveData:TryWarning()
v4.Interface.GamepadTest:TryWarning()
v4.Interface.FilterServer:TryWarning()
network:Send("Onboarding Step", "Boot Checks Done")

local u12 = false

Players.new()

local mainMenu = v4.Interface.MainMenu

task.spawn(world.PrepareMap, world, function(p1, p2)
	if u12 then
		fade:SetText("world loading: %s, %s", p1 or "", p2 or "")
	end
end)
fade:SetText("")

if globals.QuickPlay then
	Players.playButtonPress()
else
	mainMenu:Start("Home", function()
		u12 = true
		Players.playButtonPress()
	end)
end

game:GetService("GuiService").GuiNavigationEnabled = false
game:GetService("GuiService").AutoSelectGuiEnabled = false
v4.Libraries.Network:Add("Moderation Dump", function(p1, p2, p3, p4)
	warn(string.format("Moderation Status (%s) for UserId %d: Current Timestamp: %d", p3, p2, p1))
	v4.Configs.Globals.printTable(p4)
end)
