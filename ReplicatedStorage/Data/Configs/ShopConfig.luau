local ShopEnum = require("../Enums/ShopEnums")
local CharacterEnums = require("../Enums/CharacterEnums")

local ShopConfig = {
	Products = {
		[ShopEnum.Products["Ten Robux"]] = {
			Id = 3601325059,
			Handler = ShopEnum.Handler.Donate,
		},
	},
	
	Passes = {
		--[ShopEnum.Passes["Test Pass"]] = {
		--	Id = 1863152711,
		--	Handler = ShopEnum.Handler.PurchaseCharacter,
		--	Reward = CharacterEnums.Test,
		--}
	}
}

return ShopConfig
