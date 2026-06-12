local CameraShakeEvent = game:GetService("ReplicatedStorage").Remotes.CameraShakeEvent
local FootStepEvent = game:GetService("ReplicatedStorage"):WaitForChild("Remotes").FootStepNoise

local MaxDistance = 150
local expoAmount = 1.11
-- the function below just returns the closest players which are less than the MaxDistance value from the dinosaur player
local function ClosePlayers(MainPlayerHRP)
	local ClosePlayers = {}

	for _,player in pairs(game:GetService("Players"):GetPlayers()) do

		if player.Character:FindFirstChild("HumanoidRootPart") then

			local hrp = player.Character.HumanoidRootPart ::BasePart
			local distance =  (hrp.Position -MainPlayerHRP.Position).Magnitude
			
			if distance <= MaxDistance and distance ~= 0  and  MainPlayerHRP ~= hrp then
				table.insert(ClosePlayers,player)
			end
		end
	end
	return ClosePlayers
end
-- the function below just handles the actual shaking of the camera by looping through the closest player table
local function Shake(mag,MainPlayerHRP:BasePart)

	local ClosePlayers = ClosePlayers(MainPlayerHRP)
	for _,player in pairs(ClosePlayers) do
			
		if player.Character:FindFirstChild("HumanoidRootPart") then
			local Shake = {}
			local hrp = player.Character.HumanoidRootPart ::BasePart
			local distance = (hrp.Position - MainPlayerHRP.Position).Magnitude
				
			local Base = 0.2*(MaxDistance/(distance+0.1))
			Base = Base^(expoAmount*mag)
		
			local randomDirection = math.random(0,1)
			if randomDirection == 1 then
				randomDirection = 1
			else
				randomDirection = -1
			end
			local ShakeX = randomDirection*(Base*(1+math.rad(-5,5)/100))
				
			Shake.X = ShakeX 
			Shake.Y = 0
			Shake.Z = 0 
			
			CameraShakeEvent:FireClient(player,Shake)
		end
	end
end	

local function RayCast(Origin: Vector3, Direction: Vector3, Params: RaycastParams): RaycastResult
	local RayResult = workspace:Raycast(Origin, Direction, Params)
	return RayResult
end

local function CreatRayCastParams(Dinosaur)
	local Params = RaycastParams.new()

	Params.FilterType = Enum.RaycastFilterType.Exclude
	Params.FilterDescendantsInstances = {Dinosaur}
	
	return Params
end

local StepTestDistance = Vector3.new(0,-14,0)

CameraShakeEvent.OnServerEvent:Connect(function(MainPlayer,mag)
	Shake(mag,MainPlayer.Character:FindFirstChild("HumanoidRootPart"))
end)

FootStepEvent.OnServerEvent:Connect(function(MainPlayer,Foot:string,DinosaurState:string)

	if MainPlayer.Character then
		local Dinosaur = MainPlayer.Character ::Model
		local HumanoidRootPart = Dinosaur:FindFirstChild("HumanoidRootPart")::BasePart
		local Humanoid = Dinosaur:FindFirstChild("Humanoid") ::Humanoid

		if HumanoidRootPart and Humanoid then
			
			if Humanoid.Health > 0 then
				
				local HorizontalOffset = HumanoidRootPart.CFrame.RightVector * 3
				
				if Foot == "Left" then
					HorizontalOffset = HorizontalOffset*-1
				end
				
				local OriginPosition = HumanoidRootPart.Position + HumanoidRootPart.CFrame.LookVector * 2.5 + HorizontalOffset--Dinosaur.Body.RootBone.Body["LegC "..string.sub(Foot,1,1)]	
				local Params = CreatRayCastParams(Dinosaur)
				
				local Material = ""
				local RayResult = RayCast(OriginPosition,StepTestDistance,Params)
			
				if RayResult ~= nil then
					Material = RayResult.Material.Name
				end
				
				FootStepEvent:FireAllClients(HumanoidRootPart,Material,DinosaurState)
			end
		end
	end
end)

