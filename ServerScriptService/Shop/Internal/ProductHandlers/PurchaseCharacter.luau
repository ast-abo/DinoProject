local PlayerState = require("@game/ReplicatedStorage/Modules/PlayerState/PlayerStateServer")

return function(Player, Reward)
	PlayerState.SetPath("Characters."..Reward, {
		Skins = {
			Default = "Default"
		},
	})
end
