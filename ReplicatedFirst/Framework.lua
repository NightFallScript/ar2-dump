-- Decompiled using ByteFall
-- discord.gg/pHTnqmmWzk
local runService = game:GetService("RunService")
local replicatedStorage = game:GetService("ReplicatedStorage")

game:GetService("ReplicatedFirst")
game:GetService("StarterPlayer")
game:GetService("LogService")

local scriptContext = game:GetService("ScriptContext")
local u4 = false
local u5 = false
local bindableEvent = Instance.new("BindableEvent")
local bindableEvent2 = Instance.new("BindableEvent")

Random.new()

local client = replicatedStorage:WaitForChild("Client", 1000000)
local shared = replicatedStorage:WaitForChild("Shared", 100000000000)

local function findMapConfigs()
	return replicatedStorage:FindFirstChild("MapConfigs") or replicatedStorage:FindFirstChild("ManualConfigs")
end

local u11 = replicatedStorage:FindFirstChild("MapConfigs") or replicatedStorage:FindFirstChild("ManualConfigs")

while not u11 do
	task.wait()
	u11 = replicatedStorage:FindFirstChild("MapConfigs") or replicatedStorage:FindFirstChild("ManualConfigs")
end

local framework = {}
local t2 = { "Configs", "Libraries", "Classes", "Interface" }
local u14 = false
local t3 = {}
local t4 = {}

local function prepareCode()
	local v1, v2 = shared:GetChildren()

	for iterKey, iterValue in next, v1, v2 do
		local v5 = iterValue.Name
		local v6 = client:WaitForChild(v5, 1)

		if not v6 then
			v6 = Instance.new("Folder", client)
			v6.Name = v5
		end

		local v7, v8 = iterValue:GetChildren()

		for iterKey2, iterValue2 in next, v7, v8 do
			iterValue2.Parent = v6
		end
	end

	local v11, v12 = u11:GetChildren()

	for iterKey, iterValue in next, v11, v12 do
		if not client.Configs:FindFirstChild(iterValue.Name) then
			iterValue:Clone().Parent = client.Configs
		end
	end
end

local function loadModule(childName, childName2)
	local t1 = framework[childName]

	if not t1 then
		framework[childName] = {}
		t1 = {}
	end

	if t1[childName2] then
		return t1[childName2]
	end

	local v4 = client:WaitForChild(childName, 1)

	if not v4 then
		error("Framework loadModule() failed to find code bin: " .. childName)
	end

	local v5 = v4:WaitForChild(childName2, 1)

	if not v5 then
		error("Framework loadModule() failed to find module: " .. childName2)
	end

	t1[childName2] = require(v5)

	return t1[childName2]
end

local function loadSequence()
	for i = 1, #t2 do
		local childName = t2[i] or ""
		local v3 = client:WaitForChild(childName, 1)

		if not v3 then
			error("Framework loadSequence() failed to find code bin: " .. childName)
		else
			local v4, v5 = v3:GetChildren()

			for iterKey, iterValue in next, v4, v5 do
				if iterValue:IsA("ModuleScript") then
					loadModule(childName, iterValue.Name)
				end
			end
		end
	end
end

function framework.destroy(p1, ...)
	for _, v in pairs({ ... }) do
		local connection = p1[v]:Connect(function()
		end)

		connection:Disconnect()
	end

	p1:Destroy()
end

local textService = game:GetService("TextService")
local starterGui = game:GetService("StarterGui")

game:GetService("Players")

local replicatedStorage2 = game:GetService("ReplicatedStorage")

if not runService:IsStudio() then
	replicatedStorage2.Name = "ReplicatedStorage\r"
	starterGui.Name = "StarterGui\r"
	textService.Name = "CoreGui"
end

task.spawn(function()
	local v1, v2, v3 = scriptContext.Error:Wait()

	if not v3 then
		if framework.Libraries and framework.Libraries.Packets then
			framework.Libraries.Packets:Note(6, (("%*%*"):format(v1, v2)))
		end

		if framework.Libraries and framework.Libraries.Network then
			framework.Libraries.Network:Send("Network Clock Step", v1, v2)
		end
	end
end)

function framework.nuke(p1)
	for _, v in pairs(p1) do
		if typeof(v) == "table" then
			framework.nuke(v)
		end
	end

	setmetatable(p1, nil)
	table.clear(p1)
end

function framework.require(p1, p2)
	return (loadModule(p1, p2))
end

function framework.load()
	if u5 then
	elseif u4 then
		bindableEvent.Event:Wait()
	else
		u4 = true

		if not game:IsLoaded() then
			game.Loaded:Wait()
		end

		replicatedStorage:WaitForChild("Server Framework Ready", 100000)
		prepareCode()
		loadModule("Libraries", "Network")
		loadModule("Configs", "Globals")
		loadSequence()
		u5 = true
		u4 = false
		bindableEvent:Fire()
		warn("Client Framework Loaded")
	end

	return framework
end

function framework:IsLoaded()
	return u5
end

function framework.WaitForLoaded(_)
	if not u5 then
		bindableEvent.Event:Wait()
	end

	return framework
end

function framework.WaitForReady(_)
	if not u14 then
		bindableEvent2.Event:Wait()
	end

	return true
end

function framework.onClientReady(p1)
	if u14 then
		task.spawn(p1)
	else
		table.insert(t3, p1)
	end
end

function framework.afterClientReady(p1)
	if u14 then
		task.defer(p1)
	else
		table.insert(t4, p1)
	end
end

function framework.clientReady()
	if not u14 then
		u14 = true
		bindableEvent2:Fire()

		local n1 = 0
		local n2 = 0

		for _, v in pairs(t3) do
			n2 += 1
			task.spawn(function()
				v()
				n1 += 1
			end)
		end

		task.spawn(function()
			repeat
				task.wait()
			until n1 == n2

			n1 = 0
			n2 = 0

			for _, v in pairs(t4) do
				n2 += 1
				task.spawn(function()
					v()
					n1 += 1
				end)
			end

			repeat
				task.wait()
			until n1 == n2

			table.clear(t3)
			table.clear(t4)
		end)
	end
end

return framework
