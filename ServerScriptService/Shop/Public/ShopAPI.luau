local Cashier = require("../Internal/Cashier")

local ShopAPI = {}

function ShopAPI:Init(Shared, Dependencies)
	self.Shared = Shared
	self.Dependencies = Dependencies
end

function ShopAPI:HandleCheckout(Player, ItemEnum)
	Cashier:HandleCheckout(Player, ItemEnum)
end

return ShopAPI