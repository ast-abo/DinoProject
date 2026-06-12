local SessionAPI = require("./Public/SessionAPI")

local SpawnRequest = game.ReplicatedStorage.Remotes.MenuRemotes.SpawnRequest
local UpdateCharacterCount = game.ReplicatedStorage.Remotes.MenuRemotes.UpdateCharacterCount

local Dependencies = {
	SpawnRequest = SpawnRequest,
	UpdateCharacterCount = UpdateCharacterCount
}

SessionAPI:Init(Dependencies)


SpawnRequest.OnServerEvent:Connect(function(Player, CharacterId)
	SessionAPI:SpawnCharacter(Player, CharacterId)
end)

UpdateCharacterCount.OnServerEvent:Connect(function(Player, CharacterId)
	SessionAPI:UpdateCharacterCount(Player, CharacterId)
end)

game.Players.PlayerAdded:Connect(function(Player)
	SessionAPI:OnPlayerAdded(Player)
end)

game.Players.PlayerRemoving:Connect(function(Player)
	SessionAPI:OnPlayerRemoved(Player)
end)
