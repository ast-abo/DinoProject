local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local StateInt = {}
StateInt.__index = StateInt

function StateInt.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.StateInterface, Parent, Dependencies, Shared)
	setmetatable(self, StateInt)

	self.NewState = nil
	
	return self
end

function StateInt:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self

end

function StateInt:Update(DeltaTime: number)
	local self: MovementTypes.State = self

end

function StateInt:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Parent.CurrentState = self

	return true
end

function StateInt:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self
	
	return true
end

return StateInt
