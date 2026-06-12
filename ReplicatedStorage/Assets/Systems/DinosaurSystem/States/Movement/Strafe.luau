local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local MovementEnums = require(game.ReplicatedStorage.Data.Enums.Movement)
local MovementTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local Strafe = {}
Strafe.__index = Strafe

function Strafe.new(Parent, Dependencies, Shared)
	local self: MovementTypes.State = BaseState.new(MovementEnums.States.Strafe, Parent, Dependencies, Shared)
	setmetatable(self, Strafe)

	self.PreviousState = nil
	self.LAnimStopPosition = 0
	self.LAnimStopTime = 0
	self.RAnimStopPosition = 0
	self.RAnimStopTime = 0
	self.BAnimStopPosition = 0
	self.BAnimStopTime = 0

	return self
end

function Strafe:HandleInput(Input: InputObject | Enum.HumanoidStateType)
	local self: MovementTypes.State = self

	if Input == Enum.HumanoidStateType.Swimming then
		return self.Parent.States.SwimWalk
	elseif Input == "Enter Slide" then
		return self.Parent.States.Slide
	end

	if typeof(Input) == "Instance" and type(Input) == "userdata" then
		if Input.KeyCode == Enum.KeyCode.W 
			and Input.UserInputState == Enum.UserInputState.Begin then
			return self.Parent.States.Walk
			
		elseif self.Shared.HelperFunctions:IsWASD(Input.KeyCode) 
			and Input.UserInputState == Enum.UserInputState.End
			and not self.Shared.HelperFunctions:AnyWASDKeyDown() then
			return self.Parent.States.WalkIdle
			
		elseif Input.KeyCode == Enum.KeyCode.X 
			and Input.UserInputState == Enum.UserInputState.End then
			return self.PreviousState

		end
	end
end

function Strafe:Update(DeltaTime: number)
	local self: MovementTypes.State = self
	
	self.Shared.UpdateMoveComponent(self, DeltaTime)
	
	if self.Shared.Configuration.CurrentWalkSpeed > 6.5 then
		return
	end
	
	self.Shared.UpdateRotationComponent(self, DeltaTime)

	local MoveForwards = self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.W)
	local MoveBackwards =self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.S)
	local MoveRight = self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.D)
	local MoveLeft = self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.A)
	local StrafeLeft = self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.X) and MoveLeft
	local StrafeBackwards = self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.X) and MoveBackwards
	local StrafeRight = self.Shared.UserInputService:IsKeyDown(Enum.KeyCode.X) and MoveRight
	
	local Animator = self.Shared.Animator
	if not self.Parent.Shared.Animations.StrafeLeftAnim then
		self.Parent.Shared.Animations.StrafeLeftAnim = Animator:LoadAnimation(self.Shared.AnimationFolder.StrafeLeft)
	end
	if not self.Parent.Shared.Animations.WalkBackAnim then
		self.Parent.Shared.Animations.WalkBackAnim = Animator:LoadAnimation(self.Shared.AnimationFolder.WalkBack)
	end
	if not self.Parent.Shared.Animations.StrafeRightAnim then
		self.Parent.Shared.Animations.StrafeRightAnim = Animator:LoadAnimation(self.Shared.AnimationFolder.StrafeRight)
	end

	if StrafeBackwards and not self.Shared.Animations.WalkBackAnim.IsPlaying then
		self.Shared.Animations.WalkBackAnim:Play(3)
		self.Shared.Animations.StrafeLeftAnim:Stop(1)
		self.Shared.Animations.StrafeRightAnim:Stop(1)
		
		if self.Shared.Animations.WalkBackAnim.WeightCurrent < 0.6 then
			local DeltaTime = os.clock() - self.BAnimStopTime
			self.Shared.Animations.WalkBackAnim.TimePosition = self.BAnimStopPosition + DeltaTime
		end

	elseif StrafeLeft and not self.Shared.Animations.StrafeLeftAnim.IsPlaying then
		self.Shared.Animations.StrafeLeftAnim:Play(1, 1)
		self.Shared.Animations.StrafeRightAnim:Stop(1)
		self.Shared.Animations.WalkBackAnim:Stop(1)
		
		if self.Shared.Animations.StrafeLeftAnim.WeightCurrent ~= 0 then
			local DeltaTime = os.clock() - self.LAnimStopTime
			self.Shared.Animations.StrafeLeftAnim.TimePosition = self.LAnimStopPosition + DeltaTime
		end

	elseif StrafeRight and not self.Shared.Animations.StrafeRightAnim.IsPlaying then
		self.Shared.Animations.StrafeRightAnim:Play(1, 1)
		self.Shared.Animations.StrafeLeftAnim:Stop(1)
		self.Shared.Animations.WalkBackAnim:Stop(1)
		
		if self.Shared.Animations.StrafeRightAnim.WeightCurrent ~= 0 then
			local DeltaTime = os.clock() - self.RAnimStopTime
			self.Shared.Animations.StrafeRightAnim.TimePosition = self.RAnimStopPosition + DeltaTime
		end
	end
end

function Strafe:Enter(OldState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Parent.CurrentState = self
	self.PreviousState = OldState
	self.Shared.TweenService.get("WalkSpeedTween"):SetTarget(self.Shared.Configuration.CrouchWalkSpeed)
	self.Shared.TweenService.get("RotationSpeedTween"):SetTarget(self.Shared.Configuration.StrafeAngularSpeed)
	
	return true
end

function Strafe:Exit(NewState: MovementTypes.State)
	local self: MovementTypes.State = self

	self.Shared.Animations.StrafeLeftAnim:Stop(1)
	self.Shared.Animations.StrafeRightAnim:Stop(1)
	self.Shared.Animations.WalkBackAnim:Stop(1)
	
	self.LAnimStopPosition = self.Shared.Animations.StrafeLeftAnim.TimePosition
	self.LAnimStopTime = os.clock()
	self.RAnimStopPosition = self.Shared.Animations.StrafeRightAnim.TimePosition
	self.RAnimStopTime = os.clock()
	self.BAnimStopPosition = self.Shared.Animations.WalkBackAnim.TimePosition
	self.BAnimStopTime = os.clock()

	return true
end

return Strafe
