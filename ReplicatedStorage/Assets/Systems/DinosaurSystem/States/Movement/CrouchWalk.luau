local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local CrouchWalk = {}
CrouchWalk.__index = CrouchWalk

function CrouchWalk.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.CrouchWalk, Parent, Dependencies, Shared)
	setmetatable(self, CrouchWalk)

	self.NewState = nil
	self.AnimStopPosition = 0
	self.AnimStopTime = 0

	return self
end

function CrouchWalk:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self

	if Input == Enum.HumanoidStateType.Swimming then
		return self.Parent.States.SwimWalk
	elseif Input == "Enter Slide" then
		return self.Parent.States.Slide
	end

	if typeof(Input) == "Instance" and type(Input) == "userdata" then
		if Input.KeyCode == Enum.KeyCode.LeftShift 
			and Input.UserInputState == Enum.UserInputState.Begin 
			and self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.Run

		elseif self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) 
			and Input.UserInputState == Enum.UserInputState.Begin 
			and self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.Run

		elseif Input.KeyCode == Enum.KeyCode.C 
			and Input.UserInputState == Enum.UserInputState.Begin 
			and self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.Walk

		elseif Input.KeyCode == Enum.KeyCode.C 
			and Input.UserInputState == Enum.UserInputState.Begin then
			return self.Parent.States.WalkIdle

		elseif self.Shared.HelperFunctions:IsWASD(Input.KeyCode) 
			and Input.UserInputState == Enum.UserInputState.End 
			and not self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.CrouchIdle
		end

		local Strafe = self.Shared.StrafeInputComponent(self, Input)

		if Strafe then
			return Strafe
		end
	end
end

function CrouchWalk:Update(DeltaTime: number)
	local self: MovementTypes.State = self

	self.Shared.UpdateMoveComponent(self, DeltaTime)
	self.Shared.UpdateRotationComponent(self, DeltaTime)
end

function CrouchWalk:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Parent.CurrentState = self
	self.Shared.Animations.CrouchWalk:Play(2, 1)
	self.Shared.TweenService.get("WalkSpeedTween"):SetTarget(self.Shared.Configuration.CrouchWalkSpeed)

	if self.Shared.Animations.CrouchWalk.WeightCurrent ~= 0 then
		local DeltaTime = os.clock() - self.AnimStopTime
		self.Shared.Animations.CrouchWalk.TimePosition = self.AnimStopPosition + DeltaTime
	end

	return true
end

function CrouchWalk:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Shared.Animations.CrouchWalk:Stop(3)
	self.AnimStopPosition = self.Shared.Animations.CrouchWalk.TimePosition
	self.AnimStopTime = os.clock()

	if NewState ~= self.Parent.States.CrouchIdle then
		self.Shared.Animations.CrouchIdle:Stop(3)
	end
	
	return true
end

return CrouchWalk
