local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = game.Players.LocalPlayer

--local Abilities = game.ReplicatedStorage:WaitForChild("AbilityComposers")

local Animations = require(ReplicatedStorage.Modules.Anims)
local TweenService = require(ReplicatedStorage.Modules.TweenService)

local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local CurrentCamera = workspace.CurrentCamera
local CameraPart

local Configuration = require(ReplicatedStorage.Data.Configs.Dinosaurs[Character:GetAttribute("Id")])

local XRotationTween = TweenService.new(
	"XRotationTween",
	Configuration.XRotationSpeed,
	Configuration.XRotation,
	Configuration.XRotation
)

local YRotationTween = TweenService.new(
	"YRotationTween",
	Configuration.NarrowAngularSpeed,
	Configuration.YRotation,
	Configuration.YRotation
)

local ZRotationTween = TweenService.new(
	"ZRotationTween",
	Configuration.ZRotationSpeed,
	Configuration.ZRotation,
	Configuration.ZRotation
)

local RotationSpeedTween = TweenService.new(
	"RotationSpeedTween",
	Configuration.YRotationSpeed,
	Configuration.CurrentAngularSpeed,
	Configuration.CurrentAngularSpeed
)

local WalkSpeedTween = TweenService.new(
	"WalkSpeedTween",
	Configuration.WalkSpeedTweenSpeed,
	Configuration.CurrentWalkSpeed,
	Configuration.CurrentWalkSpeed
)

local function Init()
	-- Setting Values --
	LocalPlayer.CameraMaxZoomDistance = Configuration.CameraMaxZoomDistance
	LocalPlayer.CameraMinZoomDistance = Configuration.CameraMinZoomDistance
	CurrentCamera.CameraSubject = CameraPart
end

--for _, AbilityConfiguration in Configuration.AbilityConfigurations do
--	local AbilityModule = require(Abilities[AbilityConfiguration.Module])

--	local Ability = AbilityModule.new(AbilityConfiguration)
--	Ability:_Init()
--end

local uis = game:GetService("UserInputService")
local char = script.Parent::Model
local ContextActionService = game:GetService("ContextActionService")

local function blockAction(actionName, inputState, inputObject)
	return Enum.ContextActionResult.Sink
end

for _, seat in workspace:GetDescendants() do
	if seat:IsA("Seat") or seat:IsA("VehicleSeat") then 
		seat.Disabled = not seat.Disabled
	end
end


--ContextActionService:BindAction(
--	"DisableMove", 
--	blockAction, 
--	false, 
--	Enum.PlayerActions.CharacterForward,
--	Enum.PlayerActions.CharacterBackward,
--	Enum.PlayerActions.CharacterLeft,
--	Enum.PlayerActions.CharacterRight
--)

ContextActionService:BindAction(
	"DisableJump",
	blockAction,
	false, 
	Enum.PlayerActions.CharacterJump
)

local KEYS = "LeftControl,RightControl"

local mouseLockController = LocalPlayer
	.PlayerScripts
	:WaitForChild("PlayerModule")
	:WaitForChild("CameraModule")
	:WaitForChild("MouseLockController")

local obj = mouseLockController:FindFirstChild("BoundKeys")
if obj then
	obj.Value = KEYS
else
	obj = Instance.new("StringValue")
	obj.Name = "BoundKeys"
	obj.Value = KEYS
	obj.Parent = mouseLockController
end

LocalPlayer.CharacterAdded:Connect(function(Character)
	Init()
	
	Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
	CurrentCamera = workspace.CurrentCamera
	CameraPart = Character:WaitForChild("CameraPart")
	Animations:ReloadAnimations()
	
	print("test")
end)