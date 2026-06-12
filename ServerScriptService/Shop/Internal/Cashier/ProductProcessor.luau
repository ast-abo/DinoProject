local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")

local ShopConfig = require("@game/ReplicatedStorage/Data/Configs/ShopConfig")

local ProductHandlers = game.ServerScriptService.Shop.Internal.Product

local ProductProcessor = {}

local function ProcessReceipt(ReceiptInfo)
	local UserId = ReceiptInfo.PlayerId
	local ProductId = ReceiptInfo.ProductId
	local Handler = nil
	local Product = nil
	local Success = nil
	local Result = nil

	local Player = Players:GetPlayerByUserId(UserId)
	
	if Player then
		for _, Product in ShopConfig.Products do
			if Product ~= Product.Id then
				continue
			end
			Product = Product

			local HandlerPath = ProductHandlers[Product.Handler]
			
			if HandlerPath then
				Handler = require(HandlerPath)
			end
		end
		
		if Handler then
			Success, Result = pcall(Handler, Player, Product.Reward)
		end
		
		if not Handler then
			warn("No handler for product?")
			return Enum.ProductPurchaseDecision.PurchaseGranted
		end
		
		if Success then
			return Enum.ProductPurchaseDecision.PurchaseGranted
		else
			warn("Failed to process receipt:", ReceiptInfo, Result)
		end
	end
	
	-- The user's items couldn't be awarded
	-- Returns "NotProcessedYet" and tries again next time the user joins the game
	return Enum.ProductPurchaseDecision.NotProcessedYet
end

MarketplaceService.ProcessReceipt = ProcessReceipt

return ProductProcessor