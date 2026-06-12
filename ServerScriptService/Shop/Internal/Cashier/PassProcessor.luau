local MarketplaceService = game:GetService("MarketplaceService")

local ShopConfig = require("@game/ReplicatedStorage/Data/Configs/ShopConfig")

local PassHandlers = game.ServerScriptService.Shop.Internal.PassHandlers


local PassProcessor = {}


local function OnPassPurchased(Player, PassId, Success)
	if Success then
		print(Player.Name .. " purchased the Pass with ID " .. PassId)
		
		for _, Pass in ShopConfig.Passes do
			if PassId ~= Pass.Id then
				continue
			end
			
			local HandlerPath = PassHandlers[Pass.Handler]
			
			if not HandlerPath then
				return warn("No handler for pass")
			end

			local Handler = require(HandlerPath)
			Handler(Player, Pass.Reward)
		end
	end
end

-- Connect PromptGamePassPurchaseFinished events to the function
MarketplaceService.PromptGamePassPurchaseFinished:Connect(OnPassPurchased)

return PassProcessor