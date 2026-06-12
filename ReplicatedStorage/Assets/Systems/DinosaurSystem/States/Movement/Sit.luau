local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local Sit = {}
Sit.__index = Sit

function Sit.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.Sit, Parent, Dependencies, Shared)
	setmetatable(self, Sit)
	
	self.PreviousState = nil
	self.IsSitting = false
	self.SitThread = nil

	return self
end

function Sit:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self

	if Input == Enum.HumanoidStateType.Swimming then
		return self.Parent.States.SwimIdle
	elseif Input == "Enter Slide" then
		return self.Parent.States.Slide
	end
	
	if typeof(Input) == "Instance" and type(Input) == "userdata" then
		if Input.KeyCode == Enum.KeyCode.V 
			and Input.UserInputState == Enum.UserInputState.Begin
		then
			return self.PreviousState
		end
		
		if self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
			and Input.UserInputState == Enum.UserInputState.Begin
			and self.Shared.HelperFunctions:IsWASD(Input.KeyCode) then
			return self.Parent.States.Run

		elseif self.Shared.HelperFunctions:IsWASD(Input.KeyCode) then
			return self.Parent.States.Walk

		elseif Input.KeyCode == Enum.KeyCode.C 
			and Input.UserInputState == Enum.UserInputState.Begin then
			return self.Parent.States.CrouchIdle

		end
	end
end

function Sit:Update(DeltaTime: number)
	local self: MovementTypes.State = self

	self.Shared.UpdateMoveComponent(self, DeltaTime)
	self.Shared.UpdateRotationComponent(self, DeltaTime)
end

function Sit:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self
	self.Parent.CurrentState = self
	self.Shared.TweenService.get("RotationSpeedTween"):SetTarget(0)
	self.PreviousState = OldState
	
	local Animator = self.Shared.Animator
	if not self.Parent.Shared.Animations.SitStart then
		self.Parent.Shared.Animations.SitStart = Animator:LoadAnimation(self.Shared.AnimationFolder.SitStart)
	end
	if not self.Parent.Shared.Animations.SitIdle then
		self.Parent.Shared.Animations.SitIdle = Animator:LoadAnimation(self.Shared.AnimationFolder.SitIdle)
	end

	self.SitThread = task.spawn(function()
		self.Shared.Animations.SitStart:Play(1)
		self.Shared.Animations.SitStart.Stopped:Wait()
		self.IsSitting = true

		self.Shared.Animations.SitIdle:Play()
	end)

	return true
end

function Sit:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Shared.Animations.SitStart:Stop(1)
	self.Shared.Animations.SitIdle:Stop(1)
	
	if self.IsSitting then
		self.IsSitting = false
	else
		task.cancel(self.SitThread)
	end

	return true
end

return Sit
