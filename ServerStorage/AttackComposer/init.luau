local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local DebounceService = require(game.ReplicatedStorage.AuxiliaryModules.DebounceService).get()

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")
local Animator = Humanoid:WaitForChild("Animator")
local Body = Character:WaitForChild("Body")

local AttackEvent = game.ReplicatedStorage.Remotes:WaitForChild("AttackEvent")

local Debounce = {}
local HitPlayers = {}
local Connections = {}

local Debug = false

local Params = OverlapParams.new()
Params.FilterType = Enum.RaycastFilterType.Exclude
Params.FilterDescendantsInstances = {Character}

local Visualizer = Instance.new("Part")
Visualizer.CFrame = CFrame.new(0, 0, 0)
Visualizer.Size = Vector3.zero
Visualizer.Anchored = true
Visualizer.CanCollide = false
Visualizer.Transparency = 1
Visualizer.Parent = Character

local function HandleHitBox(Attack): never
	if Debug then
		Visualizer.Transparency = 0.5
		
		task.delay(0.5, function()
			Visualizer.Transparency = 1
		end)
	end
	
	task.delay(0.5, function()
		Connections.AttackConnection:Disconnect()
	end)
	
	Connections.AttackConnection = RunService.Heartbeat:Connect(function() 
		local Position = Body:FindFirstChild(Attack.Position, true).WorldCFrame.Position
		local HitBoxCFrame = CFrame.new(Position.X, Position.Y - 5, Position.Z)
		Visualizer.CFrame = HitBoxCFrame
		Visualizer.Size = Attack.Size

		local Results = workspace:GetPartBoundsInBox(HitBoxCFrame, Attack.Size, Params)
		
		for _, Part in Results do
			local HumanoidFound = Part.Parent:FindFirstChildOfClass("Humanoid") or Part.Parent.Parent:FindFirstChildOfClass("Humanoid")
			if not HumanoidFound then
				continue
			end

			local TargetCharacter = Part:FindFirstAncestorWhichIsA("Model")
			local TargetHumanoid = TargetCharacter:FindFirstChildOfClass("Humanoid")

			if HitPlayers[TargetCharacter] then
				continue
			end

			HitPlayers[TargetCharacter] = TargetCharacter

			task.delay(1, function()
				HitPlayers[TargetCharacter] = nil
			end)

			Attack.TargetCharacter = TargetCharacter
			Attack.TargetHumanoid = TargetHumanoid

			AttackEvent:FireServer(Attack)
		end
	end)
end

local AttackComposer = {}
AttackComposer.__index = AttackComposer


function AttackComposer.new(Configuration)
	return setmetatable(Configuration, AttackComposer)
end

function AttackComposer:_Init()
	UserInputService.InputBegan:Connect(function(Input, GameProcessedEvent)
		if GameProcessedEvent then 
			return
		end

		if Input.KeyCode ~= self.KeyCode or Input.UserInputState ~= Enum.UserInputState.Begin then
			return
		end

		if DebounceService:Debounce("Action", 3.5) then
			return
		end
		
		local AnimationTrack = Animator:LoadAnimation(self.Animation)
		AnimationTrack:Play(4, 5, 0.8)

		self.Audio:Play()
		
		
		task.spawn(function()
			task.wait(1)
			print(AnimationTrack.IsPlaying)

			AnimationTrack:AdjustWeight(0.0001, 4)

			task.wait(2)
			AnimationTrack:Stop(2)
		end)

		AnimationTrack:GetMarkerReachedSignal("Action"):Once(function()
			HandleHitBox(self)
		end)
	end)
end

return AttackComposer
