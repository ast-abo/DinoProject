local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local GuiEnums = require(game.ReplicatedStorage.Data.Enums.GuiEnums)
local GuiTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local StartEH = setmetatable({}, BaseState)
StartEH.__index = StartEH

function StartEH.new(Parent, Dependencies, Shared)
	-- nil is enum
	local self: GuiTypes.State = BaseState.new(GuiEnums.States.StartEH, Parent, Dependencies, Shared)
	setmetatable(self, StartEH)

	return self
end

function StartEH:HandleInput(Input: string | InputObject | Enum.HumanoidStateType)
	local self: GuiTypes.State = self

end

function StartEH:Update(DeltaTime: number)
	local self: GuiTypes.State = self
end

function StartEH:Enter(OldState: GuiTypes.State)
	local self: GuiTypes.State = self

	return true
end

function StartEH:Exit(NewState: GuiTypes.State)
	local self: GuiTypes.State = self
	return true
end

return StartEH
