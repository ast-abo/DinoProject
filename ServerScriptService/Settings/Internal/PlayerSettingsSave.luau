local Players = game.Players
local RequestSettingChange = game.ReplicatedStorage.Remotes.DataRemotes.RequestSettingChange
local RequestSettingsData = game.ReplicatedStorage.Remotes.DataRemotes.RequestSettingsData
local PlayerState = require(game.ReplicatedStorage.Modules.PlayerState.PlayerStateServer)

local PlayerSettingsSave = {}

function PlayerSettingsSave:Init(Shared, Dependencies)
	self.Shared = Shared
	self.Dependencies = Dependencies
end

function PlayerSettingsSave:SetSetting(Player, SettingId, Value)
	PlayerState.SetPath(Player, "Settings."..SettingId, Value)
end

RequestSettingChange.OnServerEvent:Connect(function(Player, Setting, Value)
	PlayerSettingsSave:SetSetting(Player, Setting, Value)
end)

RequestSettingsData.OnServerInvoke = function(Player)
	local SettingsData = PlayerState.Get(Player, "Settings")
	return SettingsData
end

return PlayerSettingsSave
