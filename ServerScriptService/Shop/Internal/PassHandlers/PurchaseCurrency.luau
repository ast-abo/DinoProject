local PlayerState = require("@game/ReplicatedStorage/Modules/PlayerState/PlayerStateServer")


return function(Player, Reward)
	PlayerState.Increment("Currency", Reward)
end
