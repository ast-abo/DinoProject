local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local Slide = {}
Slide.__index = Slide

function Slide.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.Slide, Parent, Dependencies, Shared)
	setmetatable(self, Slide)

	self.Debounce = false
	
	return self
end

function Slide:HandleInput(Input: InputObject | Enum.HumanoidStateType | string)
	local self: MovementTypes.State = self
	
	if Input == "Exit Slide" then
		return self.Parent.States.WalkIdle
	end
end

function Slide:Update(DeltaTime: number)
	local self: MovementTypes.State = self
	
	self.Shared.UpdateMoveComponent(self, DeltaTime)
	self.Shared.UpdateRotationComponent(self, DeltaTime)
end

function Slide:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Parent.CurrentState = self

	return true
end

function Slide:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self
	
	return true
end

return Slide
