local LastDirection = Vector3.zero

local function UpdateMoveComponent(State, DeltaTime: number)
	--if Sliding then
	--return
	--end
	local Shared = State.Shared
	local StateMachine = State.Parent
	local HumanoidRootPart = Shared.Character.HumanoidRootPart
	local LinearVelocity: LinearVelocity = HumanoidRootPart.LinearVelocity
	
	local MoveForwards = Shared.UserInputService:IsKeyDown(Enum.KeyCode.W)
	local MoveBackwards = Shared.UserInputService:IsKeyDown(Enum.KeyCode.S)
	local MoveRight = Shared.UserInputService:IsKeyDown(Enum.KeyCode.D)
	local MoveLeft = Shared.UserInputService:IsKeyDown(Enum.KeyCode.A)
	local StrafeLeft = Shared.UserInputService:IsKeyDown(Enum.KeyCode.X) 
		and MoveLeft 
		and StateMachine.CurrentState == StateMachine.States.Strafe
		and Shared.Configuration.CurrentWalkSpeed < 6.5
	
	local StrafeBackwards = Shared.UserInputService:IsKeyDown(Enum.KeyCode.X) 
		and MoveBackwards 
		and StateMachine.CurrentState == StateMachine.States.Strafe
		and Shared.Configuration.CurrentWalkSpeed < 6.5
	
	local StrafeRight = Shared.UserInputService:IsKeyDown(Enum.KeyCode.X) 
		and MoveRight 
		and StateMachine.CurrentState == StateMachine.States.Strafe 
		and Shared.Configuration.CurrentWalkSpeed < 6.5

	local Direction
	local Velocity
	
	if StateMachine.CurrentState == StateMachine.States.Slide then
		return
	end
	
	if Shared.Configuration.Sliding then
		return
	end	

	if StrafeBackwards then
		Direction = -HumanoidRootPart.CFrame.LookVector
	elseif StrafeLeft then
		Direction = -HumanoidRootPart.CFrame.RightVector
	elseif StrafeRight then
		Direction = HumanoidRootPart.CFrame.RightVector
	elseif Shared.HelperFunctions:AnyWASDKeyDown() then
		Direction = HumanoidRootPart.CFrame.LookVector
	end
	
	if Direction then
		LastDirection = Direction
	end

	if not Direction then
		Direction = LastDirection
	end

	if Shared.Configuration.CurrentWalkSpeed > 0 and not Shared.HelperFunctions:AnyWASDKeyDown() then
		local LastDirection = LinearVelocity.VectorVelocity.Unit
		if LastDirection ~= LastDirection then
			LastDirection = Vector3.zero
		end
		
		LinearVelocity.VectorVelocity = LastDirection * Shared.Configuration.CurrentWalkSpeed
	else
		LinearVelocity.VectorVelocity = Direction * Shared.Configuration.CurrentWalkSpeed
	end
	
	Shared.Configuration.CurrentWalkSpeed = Shared.TweenService.get("WalkSpeedTween"):Update(DeltaTime)
end

return UpdateMoveComponent
