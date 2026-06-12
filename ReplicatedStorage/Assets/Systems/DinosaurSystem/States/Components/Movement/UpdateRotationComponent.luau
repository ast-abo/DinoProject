local UserInputService = game:GetService("UserInputService")

local Params = RaycastParams.new()
Params.FilterType = Enum.RaycastFilterType.Exclude
Params.IgnoreWater = true

local Offset = 0
local PreviousY = 0
local LastY = 0
local Offset = 0
local ClockwiseRotation = 0
local CounterClockwiseRotation = 0
local ClockwiseOrientationRateOfChange = 0
local ClockwiseOrientationChange = 0
local CounterClockwiseOrientationRateOfChange = 0
local CounterClockwiseOrientationChange = 0
local Angle = 0
local SensitiveClockwiseAngle = 10
local SensitiveCounterClockwiseAngle = 10
local Direction = Vector3.new(0, -10, 0)
local MoveDirection = Vector3.zero
local Clockwise = false
local CounterClockwise = false
local DeltaOrientationDebounce = false
local SlideDebounce = false

local function RayCast(Origin: Vector3, Direction: Vector3, Params: RaycastParams): RaycastResult
	local RayResult = workspace:Raycast(Origin, Direction, Params)

	return RayResult
end

local function UpdateRotationComponent(State, DeltaTime: number)
	
	local StateMachine = State.Parent
	local Shared = State.Shared
	local Object = Shared.Character
	local Humanoid = Object.Humanoid
	local HumanoidRootPart = Object.HumanoidRootPart
	local AlignOrientation: AlignOrientation = HumanoidRootPart.AlignOrientation
	local LinearVelocity: LinearVelocity = HumanoidRootPart.LinearVelocity
	local CurrentCamera = workspace.CurrentCamera
	
	local YRotationTween = Shared.TweenService.get("YRotationTween")
	local XRotationTween = Shared.TweenService.get("XRotationTween")
	local ZRotationTween = Shared.TweenService.get("ZRotationTween")
	local RotationSpeedTween = Shared.TweenService.get("RotationSpeedTween")
	
	local MoveForwards = UserInputService:IsKeyDown(Enum.KeyCode.W)
	local MoveBackwards = UserInputService:IsKeyDown(Enum.KeyCode.S)
	local MoveRight = UserInputService:IsKeyDown(Enum.KeyCode.D)
	local MoveLeft = UserInputService:IsKeyDown(Enum.KeyCode.A)
	local StrafeLeft = UserInputService:IsKeyDown(Enum.KeyCode.X) and MoveLeft
	local StrafeBackwards = UserInputService:IsKeyDown(Enum.KeyCode.X) and MoveBackwards
	local StrafeRight = UserInputService:IsKeyDown(Enum.KeyCode.X) and MoveRight
	
	local _, Cy, _ = CurrentCamera.CFrame:ToOrientation()
	local CurrentY = HumanoidRootPart.Orientation.Y
	local AlignCFrame = AlignOrientation.CFrame
	local IsSwimming = Humanoid:GetState() == Enum.HumanoidStateType.Swimming

	Params.FilterDescendantsInstances = {Object}
	local A = RayCast(HumanoidRootPart.RayPos1.WorldPosition, Direction, Params)
	local B = RayCast(HumanoidRootPart.RayPos2.WorldPosition, Direction, Params)
	local C = RayCast(HumanoidRootPart.RayPos3.WorldPosition, Direction, Params)
	-- Uses a three point ray for accuracy
	if A and B and C and not IsSwimming then
		local UpVector = -((A.Position-B.Position):Cross(C.Position-B.Position)).Unit
		local AngleSlope = math.deg(math.acos(UpVector.Y))
		local RightVector = (AlignOrientation.CFrame.LookVector:Cross(UpVector)).Unit

		AlignCFrame = CFrame.fromMatrix(HumanoidRootPart.Position, RightVector, UpVector)
	else
		AlignCFrame = CFrame.fromOrientation(0, 0, 0)
	end

	if A or B or C then
		local Ray = A or B or C

		local AngleSlope = math.deg(math.acos(math.clamp(Ray.Normal.Y, -1, 1)))

		local WordUpVector = Vector3.new(0, 1, 0)
		local WorldRightVector = Ray.Normal:Cross(WordUpVector)
		local SlopeVector = Ray.Normal:Cross(WorldRightVector)

		if AngleSlope >= Shared.Configuration.MaxSlope then
			LinearVelocity.VectorVelocity = SlopeVector.Unit * (AngleSlope / 3)
			
			if StateMachine.CurrentState ~= StateMachine.States.Slide then
				StateMachine:HandleInput("Enter Slide")
			end
		else
			
			task.spawn(function()
				if StateMachine.CurrentState ~= StateMachine.States.Slide then
					return
				end

				if SlideDebounce then 
					return
				end
				SlideDebounce = true
				--AnimationControllers.StopRunAnimations()
				--AnimationControllers.StopWalkAnimations()
				--AnimationControllers.StopCrouchAnimations()
				--WalkBackAnim:AdjustWeight(1, 1)

				task.wait(0.5)

				--WalkBackAnim:AdjustWeight(0.0001, 1)

				StateMachine:HandleInput("Exit Slide")
				SlideDebounce = false
			end)
		end
	end
	
	if not PreviousY then
		PreviousY = CurrentY
	end

	local DeltaY = (CurrentY - PreviousY + 540) % 360 - 180
	PreviousY = CurrentY

	if -0.05 < DeltaY and DeltaY < 0.05 then
		MoveDirection = Vector3.zero
		ClockwiseOrientationChange = 0
		CounterClockwiseOrientationChange = 0
		CounterClockwise = false
		Clockwise = false
		Shared.Animations.LeftTurn:Stop(1)
		Shared.Animations.RightTurn:Stop(1)

	elseif DeltaY > 0 then -- counterclockwise
		MoveDirection = -HumanoidRootPart.CFrame.RightVector
		CounterClockwiseOrientationChange += math.abs(DeltaY)
		ClockwiseOrientationChange = 0
		Shared.Animations.LeftTurn:Play(1, 1.6)
		Shared.Animations.RightTurn:Stop(1)
		Clockwise = false
		CounterClockwise = true
	elseif DeltaY < 0 then -- clockwise
		MoveDirection = HumanoidRootPart.CFrame.RightVector
		ClockwiseOrientationChange += math.abs(DeltaY)
		CounterClockwiseOrientationChange = 0
		Shared.Animations.RightTurn:Play(1, 1.6)
		Shared.Animations.LeftTurn:Stop(1)
		Clockwise = true
		CounterClockwise = false
	end

	if not DeltaOrientationDebounce
		and State ~= StateMachine.States.Strafe
		and State ~= StateMachine.States.Sit
	then
		task.spawn(function()
			DeltaOrientationDebounce = true
			task.wait(1)
			DeltaOrientationDebounce = false
		end)
		
		if Shared.Configuration.CurrentAngularSpeed > Shared.Configuration.WideAngularSpeed then
			SensitiveCounterClockwiseAngle = 0.001
			SensitiveClockwiseAngle = 0.001
		else
			SensitiveCounterClockwiseAngle = 10
			SensitiveClockwiseAngle = 10
		end

		if ClockwiseOrientationChange < SensitiveClockwiseAngle and Clockwise then
			RotationSpeedTween:SetTarget(Shared.Configuration.NarrowAngularSpeed)
		elseif ClockwiseOrientationChange >= SensitiveClockwiseAngle and Clockwise then
			RotationSpeedTween:SetTarget(Shared.Configuration.WideAngularSpeed)
		elseif CounterClockwiseOrientationChange < SensitiveCounterClockwiseAngle and CounterClockwise then
			RotationSpeedTween:SetTarget(Shared.Configuration.NarrowAngularSpeed)
		elseif CounterClockwiseOrientationChange >= SensitiveCounterClockwiseAngle and CounterClockwise then
			RotationSpeedTween:SetTarget(Shared.Configuration.WideAngularSpeed)
		end

		local _, CurrentY2, _ = AlignOrientation.CFrame:ToOrientation()

		if math.abs(LastY - CurrentY2) < 0.1 then
			RotationSpeedTween:SetTarget(Shared.Configuration.NarrowAngularSpeed)
		end
		LastY = CurrentY2


		ClockwiseOrientationChange = 0
		CounterClockwiseOrientationChange = 0
	end

	PreviousY = CurrentY

	local ZMultiplier = MoveDirection:Dot(-HumanoidRootPart.CFrame.RightVector)

	if State == StateMachine.States.Run or State == StateMachine.States.SwimRun then
		Angle = Shared.Configuration.RunMaxTilt
	elseif State == StateMachine.States.CrouchWalk then
		Angle = Shared.Configuration.CrouchMaxTilt
	else
		Angle = Shared.Configuration.WalkMaxTilt
	end

	local Zt = ZMultiplier * Angle


	if StrafeLeft or StrafeRight or StrafeBackwards then
		Offset = 0

	elseif MoveForwards then
		if MoveRight then
			Offset = -45
		elseif MoveLeft then
			Offset = 45
		else
			Offset = 0
		end

	elseif MoveBackwards then
		if MoveRight then
			Offset = -135
		elseif MoveLeft then
			Offset = 135
		else
			Offset = 180
		end

	elseif MoveRight then
		Offset = -90

	elseif MoveLeft then
		Offset = 90
	end
	
	local Sx, Sy, Sz = AlignCFrame:ToOrientation()

	XRotationTween:SetTarget(CFrame.fromOrientation(Sx, 0, 0))
	ZRotationTween:SetTarget(CFrame.fromOrientation(0, 0, Sz + Zt))
	
	YRotationTween:SetSpeed(Shared.Configuration.CurrentAngularSpeed)
	
	if Shared.HelperFunctions:AnyWASDKeyDown() and State ~= StateMachine.States.Sit then
		YRotationTween:SetTarget(CFrame.fromOrientation(0, Cy + math.rad(Offset), 0))
		Shared.Configuration.YRotation = YRotationTween:Update(DeltaTime)
	end
	
	-- Checks if the player is swimming and makes head above water
	if IsSwimming then
		XRotationTween:SetTarget(CFrame.fromOrientation(math.rad(5), 0, 0))
		ZRotationTween:SetTarget(CFrame.fromOrientation(0, 0, Zt))
	end
	
	Shared.Configuration.CurrentAngularSpeed = RotationSpeedTween:Update(DeltaTime)
	Shared.Configuration.ZRotation = ZRotationTween:Update(DeltaTime)
	Shared.Configuration.XRotation = XRotationTween:Update(DeltaTime)
	
	local X, _, _ = Shared.Configuration.XRotation:ToOrientation()
	local _, Y, _ = Shared.Configuration.YRotation:ToOrientation()
	local _, _, Z = Shared.Configuration.ZRotation:ToOrientation()

	AlignOrientation.CFrame = CFrame.fromOrientation(X, Y, Z)
end

return UpdateRotationComponent