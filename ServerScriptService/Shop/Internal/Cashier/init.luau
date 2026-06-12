local MarketplaceService = game:GetService("MarketplaceService")

local ShopConfig = require("@game/ReplicatedStorage/Data/Configs/ShopConfig")

local Cashier = {}

function Cashier:HandleCheckout(Player, ItemEnum)
	if ShopConfig.Products[ItemEnum] then
		MarketplaceService:PromptProductPurchase(Player, ShopConfig.Products[ItemEnum].Id)
		
	elseif ShopConfig.Passes[ItemEnum] then
		local HasPass = false

		local Success, Error = pcall(function()
			HasPass = MarketplaceService:UserOwnsGamePassAsync(Player.UserId, ShopConfig.Passes[ItemEnum].Id)
		end)

		if not Success then
			warn("Error while checking if Player has pass: " .. tostring(Error))
			return
		end

		if HasPass then
			-- Show a message telling user they already own the pass
		else
			-- Prompt pass purchase
			MarketplaceService:PromptGamePassPurchase(ShopConfig.Passes[ItemEnum].Id)
		end
	end
end

return Cashier