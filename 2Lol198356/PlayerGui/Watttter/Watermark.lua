-- Decompiled using ByteFall
-- discord.gg/pHTnqmmWzk
local players = game:GetService("Players")
local LocalPlayer = players.LocalPlayer

while not LocalPlayer do
	LocalPlayer = players.LocalPlayer
	task.wait()
end

local t1 = { LocalPlayer.Name, LocalPlayer.UserId, DateTime.now():FormatLocalTime("LL", "en-us") }
local t2 = {}
local v5, v6 = script.Parent:GetChildren()

for iterKey, iterValue in next, v5, v6 do
	if iterValue:IsA("TextLabel") then
		table.insert(t2, iterValue)
	end
end

for i = 1, 49 do
	local clone = script.TextLabel:Clone()
	clone.Parent = script.Parent
	clone.Text = t1[i % #t1 + 1]

	if i % (#t1 + 1) == 0 then
		clone.Text = "EARLY ACCESS"
	end

	if i == 24 then
		clone.Text = ""
	end

	clone.TextColor3 = Color3.fromHSV(1, 0, (i + 1) % 2)
	clone.Position = UDim2.fromScale((i + 0.5) % 7 / 7, math.floor((i - 1) / 7) / 7 + 0.07142857142857142)
	clone.Size = UDim2.fromScale(0.14285714285714285, 0.14285714285714285)

	local vector2 = Vector2.new(0.5, 0.5)
	local n1 = 1 - (vector2 - Vector2.new(clone.Position.X.Scale, clone.Position.Y.Scale)).Magnitude / vector2.Magnitude

	clone.Rotation = -45
	clone.TextTransparency = 0.8 + n1 * 0.2

	local clone2 = script.UIGradient:Clone()
	clone2.Parent = clone
	clone2.Rotation = i % 3 == 0 and -90 or 90
end
