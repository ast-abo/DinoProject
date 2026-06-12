--!strict
-- GUI type definitions
local Janitor = require("@game/ReplicatedStorage/Modules/Janitor")
local StateMachineTypes = require("@game/ReplicatedStorage/Data/Types/StateMachineTypes")

export type State = {
	Parent: StateMachineTypes.StateMachine,
	Janitor: Janitor.Janitor,
	
	Dependencies: {
	},
	
	Shared: {
		Skin: {},
		CharacterConfig: {},
		DinoConfig: {},
		Spawn: string,
		PlayerData: {
			
		},
	},
}
return {}
