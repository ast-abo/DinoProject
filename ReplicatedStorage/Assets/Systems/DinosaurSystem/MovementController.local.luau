local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = game.Players.LocalPlayer

--local HeadController = require("./Internal/HeadController")
local StateMachineService = require(ReplicatedStorage.Modules.StateMachineService)

local PlayerScripts = LocalPlayer.PlayerScripts
local States = PlayerScripts.DinosaurSystem.States
local StateFolder = States.Movement
local StateComponents = States.Components.Movement
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid: Humanoid = Character:WaitForChild("Humanoid")
local Id = Character:GetAttribute("Id")

local Shared = {
	UserInputService = UserInputService,
	Character = Character,
	TweenService = require(ReplicatedStorage.Modules.TweenService),
	Animations = require(ReplicatedStorage.Modules.Anims),
	HelperFunctions = require(ReplicatedStorage.Utilities.HelperFunctions),
	Configuration = require(ReplicatedStorage.Data.Configs.Dinosaurs[Id]),
	FreeFallInputComponent = require(StateComponents.FreeFallInputComponent),
	SitInputComponent = require(StateComponents.SitInputComponent),
	StrafeInputComponent = require(StateComponents.StrafeInputComponent),
	UpdateMoveComponent = require(StateComponents.UpdateMoveComponent),
	UpdateRotationComponent = require(StateComponents.UpdateRotationComponent),
}

local Dependencies = {
	
}

local MovementStateMachine = StateMachineService.new(
	"MovementStateMachine",
	"WalkIdle",
	StateFolder,
	Dependencies,
	Shared
)

LocalPlayer.CharacterAdded:Connect(function(Character)
	Shared.Character = Character
	
	local MovementStateMachine = StateMachineService.new(
		"MovementStateMachine",
		"WalkIdle",
		StateFolder,
		Dependencies,
		Shared
	)
end)

UserInputService.InputBegan:Connect(function(InputObject, GPE)
	if GPE then
		return
	end
	
	MovementStateMachine:HandleInput(InputObject)
end)

UserInputService.InputEnded:Connect(function(InputObject, GPE)
	if GPE then
		return
	end
	
	MovementStateMachine:HandleInput(InputObject)
end)

RunService.Heartbeat:Connect(function(DeltaTime)
	if not MovementStateMachine then
		return
	end
	
	MovementStateMachine:Update(DeltaTime)
end)

LocalPlayer.CharacterAdded:Connect(function(Character)
	local Humanoid = Character:WaitForChild("Humanoid")
	
	Humanoid.StateChanged:Connect(function(OldState, NewState)
		MovementStateMachine:HandleInput(NewState)
	end)
end)


