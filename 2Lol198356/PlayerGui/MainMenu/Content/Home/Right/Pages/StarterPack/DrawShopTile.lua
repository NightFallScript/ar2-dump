-- Decompiled using ByteFall
-- discord.gg/pHTnqmmWzk
return function(p1)
	local v2, v3 = p1.Configs.ShopConfig.findId(function(p1)
		return p1.Name == "Starter Kit Bandit"
	end)

	if v2 then
		local replicatedStorage = game:GetService("ReplicatedStorage")
		local v5 = p1.Interface.MainMenu:GetAPI("Store")
		local meta = replicatedStorage.ShopConfig.Pages.Meta
		local foundChild = replicatedStorage.ShopConfig:FindFirstChild(v3.Name, true)
		local styling = require(meta.Styling)
		local images = require(meta.Images)

		if foundChild then
			local t1 = {
				Type = "Image",
				Width = 2,
				Item = require(foundChild),
				BackgroundColor = styling.Grey,
				BackgroundImage = images.DefaultBackdrop,
				GradientColor = styling.GradientGrey100,
				GradientTransparency = styling.GradientFade,
				Image = "rbxassetid://94350596787511",
				ImageColor = styling.PureWhite,
				ImageSize = UDim2.new(1, 0, 1, 0),
				ImageScaleMode = Enum.ScaleType.Crop,
				ImageTileSize = UDim2.new(1, 0, 1, 0)
			}

			t1 = v5:MakeTile(v2, function()
				if p1.Interface.MainMenu:Show("Store") then
					v5:PromptProductPage(v2)
				end
			end)
			t1.Gui.Parent = script.Parent
			t1.Gui.Size = UDim2.fromScale(1, 1)
			t1:Draw()
		end
	end
end
