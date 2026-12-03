-- Decompiled using ByteFall
-- discord.gg/pHTnqmmWzk
local replicatedFirst = game:GetService("ReplicatedFirst")
local replicatedStorage = game:GetService("ReplicatedStorage")
local contentProvider = game:GetService("ContentProvider")
local teleportService = game:GetService("TeleportService")
local starterGui = game:GetService("StarterGui")
local runService = game:GetService("RunService")
local players = game:GetService("Players")
local userInputService = game:GetService("UserInputService")
local playerGui = players.LocalPlayer:WaitForChild("PlayerGui")
local guiMain = replicatedFirst:WaitForChild("GuiMain")
local loadingGui = guiMain:WaitForChild("LoadingGui")
local loadingTemplateGui = Instance.new("ScreenGui")
loadingTemplateGui.Name = "LoadingTemplate"
loadingTemplateGui.Enabled = false
loadingTemplateGui.ResetOnSpawn = false
loadingTemplateGui.DisplayOrder = guiMain.DisplayOrder + 2
loadingGui:Clone().Parent = loadingTemplateGui
loadingTemplateGui.Parent = replicatedFirst

if userInputService.TouchEnabled then
	guiMain.IgnoreGuiInset = true
	guiMain.ScreenInsets = Enum.ScreenInsets.None
	guiMain.ClipToDeviceSafeArea = false
end

starterGui.ResetPlayerGuiOnSpawn = false
starterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)

local u13 = teleportService:GetArrivingTeleportGui()

if u13 then
	u13.DisplayOrder = guiMain.DisplayOrder + 1
	u13.Parent = playerGui
end

guiMain.Parent = playerGui
replicatedFirst:RemoveDefaultLoadingScreen()

local u14 = false
local u15 = false
local bindableEvent = Instance.new("BindableEvent")

local t1 = {
	Wait = function(self, ...)
		return ...
	end
}

local function frameWait()
	return runService.RenderStepped:Wait()
end

local function loadWait()
	return task.wait(0.1)
end

local function dropArrivingGui()
	if u13 then
		u13:Destroy()
		u13 = nil
	end
end

local loadingShade = loadingGui:WaitForChild("Loading Shade")

local function fade(backgroundTransparency, p2)
	local v3 = p2 or 1
	local n1 = 0
	local loadingShadeBackgroundTransparency = loadingShade.BackgroundTransparency

	while v3 > n1 do
		n1 += runService.RenderStepped:Wait()

		local n2 = math.min(1, n1 / v3) ^ 2

		loadingShade.BackgroundTransparency = loadingShadeBackgroundTransparency + (backgroundTransparency - loadingShadeBackgroundTransparency) * n2
	end

	loadingShade.BackgroundTransparency = backgroundTransparency
end

local function waitForFramework(p1, p2)
	p2("waiting for server ready")
	replicatedStorage:WaitForChild("Server Framework Ready", 100000)
	p2("waiting for client ready")
	p1:WaitForLoaded()
end

local function waitForWorldLoaded(_, _)
end

local function waitForPlayerReady(p1, p2)
	p2("waiting for player data ready")

	repeat
		task.wait(0.1)
	until p1.Libraries.Network

	while not p1.Libraries.Network:Fetch("Is Player Ready") do
		task.wait(0.5)
	end
end

local u26 = nil
local imageLabel = loadingGui:WaitForChild("Logo"):WaitForChild("ImageLabel")
local label = loadingGui:WaitForChild("Logo"):WaitForChild("Label"):WaitForChild("Label")
local connection = nil
local n1 = 1

local function setText(p1, ...)
	label.Text = p1:format(...)
end

local t2 = {
	{ "Framework", waitForFramework },
	{ "World", waitForWorldLoaded },
	{ "Player", waitForPlayerReady }
}

function u26(p1)
	local v2 = os.clock()

	if not u13 then
		connection = runService.Heartbeat:Connect(function()
			imageLabel.ImageTransparency = math.clamp(1 - (os.clock() - v2) / 3, 0, 1) ^ 2
		end)
	end

	for i = 1, #t2 do
		n1 = i
		t2[n1][2](p1, setText)
	end

	if connection then
		connection:Disconnect()
	end

	setText("Loading Complete")
end

imageLabel.ImageTransparency = u13 and 0 or 1
task.spawn(function()
	contentProvider:PreloadAsync({ loadingGui })
	runService.RenderStepped:Wait()

	if u13 then
		u13:Destroy()
		u13 = nil
	end
end)

return function(p1)
	if u14 then
		return t1
	end

	if u15 then
		return bindableEvent.Event
	end

	u15 = true
	coroutine.wrap(function()
		fade(1, 0)
		u26(p1)

		if u13 then
			u13:Destroy()
			u13 = nil
		end

		p1.Interface.Fade:Fade(0, 0.5):Wait()
		u14 = true
		u15 = false
		bindableEvent:Fire()
	end)()

	if u14 then
		return t1
	end

	return bindableEvent.Event
end
