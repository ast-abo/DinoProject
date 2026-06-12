local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local GuiEnums = require(game.ReplicatedStorage.Data.Enums.GuiEnums)
local GuiTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local Inactive = setmetatable({}, BaseState)
Inactive.__index = Inactive

function Inactive.new(Parent, Dependencies, Shared)
	-- nil is enum
	local self: GuiTypes.State = BaseState.new(GuiEnums.States.Inactive, Parent, Dependencies, Shared)
	setmetatable(self, Inactive)

	return self
end

function Inactive:HandleInput(Input: string | InputObject | Enum.HumanoidStateType)
	local self: GuiTypes.State = self
	
end

function Inactive:Update(DeltaTime: number)
	local self: GuiTypes.State = self
end

function Inactive:Enter(OldState: GuiTypes.State)
	local self: GuiTypes.State = self
	
	self.Dependencies.CameraEffects:DisableTiltToMouse()
	self.Dependencies.CameraEffects.Subject = self.Dependencies.LocalPlayer.Character.CameraPart
	self.Dependencies.CameraEffects:SetCameraToCharacter()
	
	local DinoSystem = game.ReplicatedStorage.Assets.Systems.DinosaurSystem:Clone()
	DinoSystem.Parent = self.Dependencies.LocalPlayer.PlayerScripts
	
	local TweenInformation = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
	local Tween: Tween = self.Dependencies.TweenService:Create(self.Dependencies.BlackScreen.Frame, TweenInformation, 
		{BackgroundTransparency = 1})

	Tween:Play()
	
	return true
end

function Inactive:Exit(NewState: GuiTypes.State)
	local self: GuiTypes.State = self
	return true
end

return Inactive
