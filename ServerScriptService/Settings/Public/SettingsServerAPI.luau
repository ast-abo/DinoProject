local PlayerSettingsSave = require("../Internal/PlayerSettingsSave")

local ServerSettingsAPI = {}

function ServerSettingsAPI:Init(Shared, Dependencies)
	self.Shared = Shared
	self.Dependencies = Dependencies
end

function ServerSettingsAPI:SetSetting(Player, Setting, Value)
	PlayerSettingsSave:SetSetting(Player, Setting, Value)
end

return ServerSettingsAPI
