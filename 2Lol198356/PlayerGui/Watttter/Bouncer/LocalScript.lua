-- Decompiled using ByteFall
-- discord.gg/pHTnqmmWzk
local tweenService = game:GetService("TweenService")
local players = game:GetService("Players")
local LocalPlayer = players.LocalPlayer
local random = Random.new()

while not LocalPlayer do
	LocalPlayer = players.LocalPlayer
	task.wait()
end

local n1 = 0

local t1 = {
	function(_, p2)
		return Vector2.new(0, random:NextNumber(0, p2.Y))
	end,
	function(_, p2)
		return Vector2.new(random:NextNumber(0, p2.X), 0)
	end,
	function(p1, p2)
		return Vector2.new(1 - p1.X, random:NextNumber(0, p2.Y))
	end,
	function(p1, p2)
		return Vector2.new(random:NextNumber(0, p2.X), 1 - p1.Y)
	end
}

script.Parent.DoxLabel.Text = string.format([[%s
%s
%s]], LocalPlayer.Name, LocalPlayer.UserId, DateTime.now():FormatLocalTime("LL", "en-us"))

while true do
	n1 += 1

	if n1 > #t1 then
		n1 = 1

		local vector2 = Vector2.new(script.Parent.Size.X.Scale, script.Parent.Size.X.Scale)
		local v8 = vector2

		vector2 = Vector2.new(1 - v8.X, 1 - v8.Y)

		local v9 = t1[n1](v8, vector2)
		local scriptParent = script.Parent
		local absolutePosition = scriptParent.AbsolutePosition
		local scriptParent2 = script.Parent
		local scriptParent2Parent = scriptParent2.Parent
		local absoluteSize = scriptParent2Parent.AbsoluteSize
		local n2 = absolutePosition / absoluteSize
		local n3 = v9 - n2
		local magnitude = n3.Magnitude

		v8 = magnitude / 0.05

		local scriptParent3 = script.Parent
		local tweenInfo = TweenInfo.new(v8, Enum.EasingStyle.Linear)
		local uDim2 = UDim2.fromScale(v9.X, v9.Y)
		local t2 = { Position = uDim2 }

		n3 = tweenService:Create(scriptParent3, tweenInfo, t2)
		n2 = n3
		n2:Play()
		n2.Completed:Wait()
	else
		local vector2 = Vector2.new(script.Parent.Size.X.Scale, script.Parent.Size.X.Scale)
		local v23 = vector2

		vector2 = Vector2.new(1 - v23.X, 1 - v23.Y)

		local v24 = t1[n1](v23, vector2)
		local scriptParent4 = script.Parent
		local absolutePosition2 = scriptParent4.AbsolutePosition
		local scriptParent5 = script.Parent
		local scriptParent5Parent = scriptParent5.Parent
		local absoluteSize2 = scriptParent5Parent.AbsoluteSize
		local n4 = absolutePosition2 / absoluteSize2
		local n5 = v24 - n4
		local magnitude2 = n5.Magnitude

		v23 = magnitude2 / 0.05

		local scriptParent6 = script.Parent
		local tweenInfo = TweenInfo.new(v23, Enum.EasingStyle.Linear)
		local uDim2 = UDim2.fromScale(v24.X, v24.Y)
		local t3 = { Position = uDim2 }

		n5 = tweenService:Create(scriptParent6, tweenInfo, t3)
		n4 = n5
		n4:Play()
		n4.Completed:Wait()
	end

	flip = not flip

	continue
end
