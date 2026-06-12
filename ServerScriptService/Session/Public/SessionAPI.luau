local Spawner = require("../Internal/Spawner")

local Session = {}

function Session:Init(Dependencies)
	self.Dependencies = Dependencies
end

function Session:SpawnCharacter(Player, CharacterId)
	Spawner:SpawnCharacter(Player, CharacterId)
end

function Session:UpdateCharacterCount(Player, CharacterId)
	Spawner:UpdateCharacterCount(Player, CharacterId)
end

function Session:OnPlayerAdded(Player)
	Spawner:OnPlayerAdded(Player)
end

function Session:OnPlayerRemoved(Player)
	Spawner:OnPlayerRemoved(Player)
end

return Session