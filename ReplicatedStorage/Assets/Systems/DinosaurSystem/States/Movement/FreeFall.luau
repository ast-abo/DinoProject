local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local FreeFall = {}
FreeFall.__index = FreeFall

function FreeFall.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.FreeFall, Parent, Dependencies, Shared)
	setmetatable(self, FreeFall)

	self.NewState = nil
	self.PreviousState = nil

	return self
end

function FreeFall:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self

end



function FreeFall:Update(DeltaTime: number)
	local self: MovementTypes.State = self
	
	
end

function FreeFall:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Parent.CurrentState = self

	return true
end

function FreeFall:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self

	return true
end

return FreeFall
