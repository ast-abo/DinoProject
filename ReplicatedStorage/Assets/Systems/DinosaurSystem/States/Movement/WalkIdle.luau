local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)


local WalkIdle = {}
WalkIdle.__index = WalkIdle

function WalkIdle.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.WalkIdle, Parent, Dependencies, Shared)
	setmetatable(self, WalkIdle)

	self.NewState = nil

	return self
end

function WalkIdle:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self

	if Input == Enum.HumanoidStateType.Swimming then
		return self.Parent.States.SwimIdle
	elseif Input == "Enter Slide" then
		return self.Parent.States.Slide
	end
	
	if typeof(Input) == "Instance" and type(Input) == "userdata" then
		local Strafe = self.Shared.StrafeInputComponent(self, Input)
		local Sit = self.Shared.SitInputComponent(self, Input)
		
		if Strafe then
			return Strafe
		end
		
		if Sit then
			return Sit
		end

		if Input.KeyCode == Enum.KeyCode.LeftShift 
			and Input.UserInputState == Enum.UserInputState.Begin 
			and self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.Run

		elseif self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
			and Input.UserInputState == Enum.UserInputState.Begin
			and self.Shared.HelperFunctions:IsWASD(Input.KeyCode) then
			return self.Parent.States.Run

		elseif self.Shared.HelperFunctions:IsWASD(Input.KeyCode)
			and Input.UserInputState == Enum.UserInputState.Begin then
			return self.Parent.States.Walk

		elseif Input.KeyCode == Enum.KeyCode.C 
			and Input.UserInputState == Enum.UserInputState.Begin then
			return self.Parent.States.CrouchIdle
		end
	end
end

function WalkIdle:Update(DeltaTime: number)
	local self: MovementTypes.State = self

	self.Shared.UpdateMoveComponent(self, DeltaTime)
	self.Shared.UpdateRotationComponent(self, DeltaTime)
end

function WalkIdle:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Parent.CurrentState = self
	
	local Animator = self.Shared.Animator
	if not self.Parent.Shared.Animations.IdleAnim then
		self.Parent.Shared.Animations.IdleAnim = Animator:LoadAnimation(self.Shared.AnimationFolder.Idle)
	end

	self.Parent.Shared.Animations.IdleAnim:Play(self.Shared.Configuration.IdleAnimFadeIn, 1)
	self.Shared.TweenService.get("WalkSpeedTween"):SetTarget(0)

	return true
end

function WalkIdle:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Shared.Animations.IdleAnim:Stop(1)
	
	return true
end

return WalkIdle
