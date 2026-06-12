local ShopAPI = require("./Public/ShopAPI")

local RequestCheckout = game.ReplicatedStorage.Remotes.ShopRemotes.RequestCheckout

local Shared = {}
local Dependencies = {}

ShopAPI:Init()

RequestCheckout.OnServerEvent:Connect(function(Player, ItemEnum)
	ShopAPI:HandleCheckout(Player, ItemEnum)
end)

