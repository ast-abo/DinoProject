local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local SwimIdle = {}
SwimIdle.__index = SwimIdle

function SwimIdle.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.SwimIdle, Parent, Dependencies, Shared)
	setmetatable(self, SwimIdle)

	self.PreviousState = nil

	return self
end

function SwimIdle:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self

	if Input == Enum.HumanoidStateType.Running then
		return self.Parent.States.WalkIdle
	elseif Input == "Enter Slide" then
		return self.Parent.States.Slide
	end

	if typeof(Input) == "Instance" and type(Input) == "userdata" then
		if self.Shared.HelperFunctions:IsWASD(Input.KeyCode) 
			and self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
			return self.Parent.States.SwimRun

		elseif Input.KeyCode == Enum.KeyCode.LeftShift 
			and self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.SwimRun

		elseif self.Shared.HelperFunctions:IsWASD(Input.KeyCode) then
			return self.Parent.States.SwimWalk

		end
	end
end

function SwimIdle:Update(DeltaTime: number)
	local self: MovementTypes.State = self

	self.Shared.UpdateMoveComponent(self, DeltaTime)
	self.Shared.UpdateRotationComponent(self, DeltaTime)
end

function SwimIdle:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Parent.CurrentState = self
	self.PreviousState = OldState

	self.Shared.Animations.SwimIdle:Play(3, 1)
	self.Shared.TweenService.get("WalkSpeedTween"):SetTarget(0)

	return true
end

function SwimIdle:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Shared.Animations.SwimIdle:Stop(1, 1)

	return true
end

return SwimIdle
