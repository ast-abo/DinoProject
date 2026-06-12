local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local Walk = {}
Walk.__index = Walk

function Walk.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.Walk, Parent, Dependencies, Shared)
	setmetatable(self, Walk)

	self.NewState = nil
	self.AnimStopPosition = 0
	self.AnimStopTime = 0

	return self
end

function Walk:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self
	
	if Input == Enum.HumanoidStateType.Swimming then
		return self.Parent.States.SwimWalk
	elseif Input == "Enter Slide" then
		return self.Parent.States.Slide
	end
	
	if typeof(Input) == "Instance" and type(Input) == "userdata" then
		local Strafe = self.Shared.StrafeInputComponent(self, Input)

		if Strafe then
			return Strafe
		end

		if self.Shared.HelperFunctions:IsWASD(Input.KeyCode) 
			and Input.UserInputState == Enum.UserInputState.End 
			and not self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.WalkIdle

		elseif Input.KeyCode == Enum.KeyCode.LeftShift 
			and Input.UserInputState == Enum.UserInputState.Begin then
			return self.Parent.States.Run

		elseif Input.KeyCode == Enum.KeyCode.C 
			and Input.UserInputState == Enum.UserInputState.Begin then
			return self.Parent.States.CrouchWalk
		end
	end
end

function Walk:Update(DeltaTime: number)
	local self: MovementTypes.State = self
	
	self.Shared.UpdateMoveComponent(self, DeltaTime)
	self.Shared.UpdateRotationComponent(self, DeltaTime)
end

function Walk:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Parent.CurrentState = self
	
	self.Shared.TweenService.get("WalkSpeedTween"):SetTarget(self.Shared.Configuration.DefaultWalkSpeed)
	local Animator = self.Shared.Animator
	if not self.Parent.Shared.Animations.WalkAnim then
		self.Parent.Shared.Animations.WalkAnim = Animator:LoadAnimation(self.Shared.AnimationFolder.Walk)
	end

	self.Parent.Shared.Animations.WalkAnim:Play(self.Shared.Configuration.WalkAnimFadeIn, 1)
	
	if self.Shared.Animations.WalkAnim.WeightCurrent ~= 0 then
		local DeltaTime = os.clock() - self.AnimStopTime
		self.Shared.Animations.WalkAnim.TimePosition = self.AnimStopPosition + DeltaTime
	end
	
	return true
end

function Walk:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self
	
	self.AnimStopPosition = self.Shared.Animations.WalkAnim.TimePosition
	self.AnimStopTime = os.clock()
	
	local MinSpeed = self.Shared.Configuration.MinimumWalkSpeed
	local MaxSpeed = self.Shared.Configuration.RunWalkSpeed
	local MinFade = self.Shared.Configuration.MinFadeOut
	local MaxFade = self.Shared.Configuration.MaxFadeOut

	local SpeedFactor = (self.Shared.Configuration.CurrentWalkSpeed - MinSpeed) / (MaxSpeed - MinSpeed)
	SpeedFactor = math.clamp(SpeedFactor, 0, 1) 
	local FadeTime = MinFade + (MaxFade - MinFade) * SpeedFactor

	self.Shared.Animations.WalkAnim:Stop(FadeTime)
	
	return true
end

return Walk
