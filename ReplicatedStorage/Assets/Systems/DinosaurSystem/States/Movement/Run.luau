local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local Run = {}
Run.__index = Run

function Run.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.Run, Parent, Dependencies, Shared)
	setmetatable(self, Run)
	
	self.AnimStopPosition = 0
	self.AnimStopTime = 0

	return self
end

function Run:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self

	if Input == Enum.HumanoidStateType.Swimming then
		return self.Parent.States.SwimRun
	elseif Input == "Enter Slide" then
		return self.Parent.States.Slide
	end

	if typeof(Input) == "Instance" and type(Input) == "userdata" then
		if self.Shared.HelperFunctions:IsWASD(Input.KeyCode) 
			and Input.UserInputState == Enum.UserInputState.End 
			and not self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.WalkIdle

		elseif Input.KeyCode == Enum.KeyCode.LeftShift 
			and Input.UserInputState == Enum.UserInputState.End 
			and self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.Walk

		elseif Input.KeyCode == Enum.KeyCode.LeftShift 
			and Input.UserInputState == Enum.UserInputState.End then
			return self.Parent.States.WalkIdle

		elseif Input.KeyCode == Enum.KeyCode.C
			and Input.UserInputState == Enum.UserInputState.Begin then
			return self.Parent.States.CrouchWalk

		end

		local Strafe = self.Shared.StrafeInputComponent(self, Input)

		if Strafe then
			return Strafe
		end
	end
end

function Run:Update(DeltaTime: number)
	local self: MovementTypes.State = self

	self.Shared.UpdateMoveComponent(self, DeltaTime)
	self.Shared.UpdateRotationComponent(self, DeltaTime)
end

function Run:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self
	self.Parent.CurrentState = self
	
	local Animator = self.Shared.Animator
	if not self.Parent.Shared.Animations.RunAnim then
		self.Parent.Shared.Animations.RunAnim = Animator:LoadAnimation(self.Shared.AnimationFolder.Run)
	end
	self.Parent.Shared.Animations.RunAnim:Play(self.Shared.Configuration.RunAnimFadeIn, 1, self.Shared.Configuration.RunAnimationSpeed)
	self.Shared.TweenService.get("WalkSpeedTween"):SetTarget(self.Shared.Configuration.RunWalkSpeed)

	if self.Shared.Animations.RunAnim.WeightCurrent ~= 0 then
		local DeltaTime = os.clock() - self.AnimStopTime
		self.Shared.Animations.RunAnim.TimePosition = self.AnimStopPosition + DeltaTime
	end

	return true
end

function Run:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.AnimStopPosition = self.Shared.Animations.RunAnim.TimePosition
	self.AnimStopTime = os.clock()

	local MinSpeed = self.Shared.Configuration.MinimumWalkSpeed
	local MaxSpeed = self.Shared.Configuration.RunWalkSpeed
	local MinFade = self.Shared.Configuration.MinFadeOut
	local MaxFade = self.Shared.Configuration.MaxFadeOut

	local SpeedFactor = (self.Shared.Configuration.CurrentWalkSpeed - MinSpeed) / (MaxSpeed - MinSpeed)
	SpeedFactor = math.clamp(SpeedFactor, 0, 1) 
	local FadeTime = MinFade + (MaxFade - MinFade) * SpeedFactor

	self.Shared.Animations.RunAnim:Stop(FadeTime)

	return true
end



return Run
