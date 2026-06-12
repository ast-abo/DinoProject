local Players = game:GetService("Players")
local PlayerState = require("./PlayerStateServer")

Players.PlayerAdded:Connect(function(player)
	local success = PlayerState.Init(player)

	if success then
		print(`[PlayerState] Loaded data for {player.Name}`)
	end
end)

Players.PlayerRemoving:Connect(function(player)
	PlayerState.SaveData(player)
end)