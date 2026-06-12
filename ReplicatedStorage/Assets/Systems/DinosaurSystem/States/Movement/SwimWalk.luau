local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local SwimWalk = {}
SwimWalk.__index = SwimWalk

function SwimWalk.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.SwimWalk, Parent, Dependencies, Shared)
	setmetatable(self, SwimWalk)

	self.AnimStopPosition = 0
	self.AnimStopTime = 0

	return self
end

function SwimWalk:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self

	if Input == Enum.HumanoidStateType.Running then
		return self.Parent.States.Run
	elseif Input == "Enter Slide" then
		return self.Parent.States.Slide
	end

	if typeof(Input) == "Instance" and type(Input) == "userdata" then
		if self.Shared.HelperFunctions:IsWASD(Input.KeyCode) 
			and Input.UserInputState == Enum.UserInputState.End 
			and not self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.SwimIdle

		elseif Input.KeyCode == Enum.KeyCode.LeftShift 
			and Input.UserInputState == Enum.UserInputState.Begin then
			return self.Parent.States.SwimRun
		end
	end
end

function SwimWalk:Update(DeltaTime: number)
	local self: MovementTypes.State = self

	self.Shared.UpdateMoveComponent(self, DeltaTime)
	self.Shared.UpdateRotationComponent(self, DeltaTime)
end

function SwimWalk:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Parent.CurrentState = self

	if OldState == self.Parent.States.SwimRun then
		self.Shared.Animations.SwimMove:AdjustSpeed(1)
		self.Shared.TweenService.get("WalkSpeedTween"):SetTarget(self.Shared.Configuration.RunWalkSpeed)
	else
		self.Shared.Animations.SwimMove:Play(1, 1, 2)
		self.Shared.TweenService.get("WalkSpeedTween"):SetTarget(self.Shared.Configuration.DefaultWalkSpeed)
	end
	
	if self.Shared.Animations.SwimMove.WeightCurrent ~= 0 then
		local DeltaTime = os.clock() - self.AnimStopTime
		self.Shared.Animations.SwimMove.TimePosition = self.AnimStopPosition + DeltaTime
	end
	
	self.Shared.TweenService.get("WalkSpeedTween"):SetTarget(self.Shared.Configuration.DefaultWalkSpeed)

	return true
end

function SwimWalk:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self

	if NewState ~= self.Parent.States.SwimRun then
		self.Shared.Animations.SwimMove:Stop(1)
	end
	
	self.AnimStopPosition = self.Shared.Animations.RunAnim.TimePosition
	self.AnimStopTime = os.clock()

	return true
end

return SwimWalk
