local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local CrouchIdle = {}
CrouchIdle.__index = CrouchIdle

function CrouchIdle.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.CrouchIdle, Parent, Dependencies, Shared)
	setmetatable(self, CrouchIdle)
	
	self.NewState = nil

	return self
end

function CrouchIdle:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self

	if Input == Enum.HumanoidStateType.Swimming then
		return self.Parent.States.Idle
	elseif Input == "Enter Slide" then
		return self.Parent.States.Slide
	end

	if typeof(Input) == "Instance" and type(Input) == "userdata" then
		local Sit = self.Shared.SitInputComponent(self, Input)

		if Sit then
			return Sit
		end

		if Input.KeyCode == Enum.KeyCode.LeftShift 
			and Input.UserInputState == Enum.UserInputState.Begin 
			and self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.Run

		elseif self.Shared.HelperFunctions:IsWASD(Input.KeyCode) 
			and self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
			return self.Parent.States.Run

		elseif self.Shared.HelperFunctions:IsWASD(Input.KeyCode) then
			return self.Parent.States.CrouchWalk

		elseif Input.KeyCode == Enum.KeyCode.C 
			and Input.UserInputState == Enum.UserInputState.Begin 
			and self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.Walk

		elseif Input.KeyCode == Enum.KeyCode.C 
			and Input.UserInputState == Enum.UserInputState.Begin 
			and self.Shared.HelperFunctions:AnyWASDKeyDown() 
			and self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
			return self.Parent.States.Run

		elseif Input.KeyCode == Enum.KeyCode.C 
			and Input.UserInputState == Enum.UserInputState.Begin then
			return self.Parent.States.WalkIdle

		end

		local Strafe = self.Shared.StrafeInputComponent(self, Input)

		if Strafe then
			return Strafe
		end
	end
end

function CrouchIdle:Update(DeltaTime: number)
	local self: MovementTypes.State = self

	self.Shared.UpdateMoveComponent(self, DeltaTime)
	self.Shared.UpdateRotationComponent(self, DeltaTime)
end

function CrouchIdle:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Parent.CurrentState = self
	self.Shared.Animations.CrouchIdle:Play(1, 1)

	self.Shared.TweenService.get("WalkSpeedTween"):SetTarget(0)

	return true
end

function CrouchIdle:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self

	if not NewState then
		return
	end

	self.Shared.Animations.CrouchIdle:Stop(1)
	
	return true
end

return CrouchIdle
