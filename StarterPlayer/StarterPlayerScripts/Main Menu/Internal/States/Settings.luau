local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local GuiEnums = require(game.ReplicatedStorage.Data.Enums.GuiEnums)
local GuiTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local TweenService = game:GetService("TweenService")

local Settings = setmetatable({}, BaseState)
Settings.__index = Settings

function Settings.new(Parent, Dependencies, Shared)
	-- nil is enum
	local self: GuiTypes.State = BaseState.new(GuiEnums.States.Settings, Parent, Dependencies, Shared)
	setmetatable(self, Settings)
	
	self.BackMouseEnter, self.BackMouseLeave = self.Dependencies.MouseEvents.new(self.Dependencies.SettingsScreen.Back)

	return self
end

function Settings:HandleInput(Input: string | InputObject | Enum.HumanoidStateType)
	local self: GuiTypes.State = self
end

function Settings:Update(DeltaTime: number)
	local self: GuiTypes.State = self
end

function Settings:Enter(OldState: GuiTypes.State)
	local self: GuiTypes.State = self
	self.Dependencies.SettingsScreen.Parent = self.Dependencies.LocalPlayer.PlayerGui

	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToTransparent.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToTransparent.PropertyTable)
	TransitionTween:Play()
	
	self.Janitor:Add(self.BackMouseEnter:Connect(function()
		game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
		self.Dependencies.TweenHelper:TransitionButtonEnter(self.Dependencies.SettingsScreen.Back)
	end), "Disconnect")


	self.Janitor:Add(self.BackMouseLeave:Connect(function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.SettingsScreen.Back)
	end), "Disconnect")
	
	self.Janitor:Add(self.Dependencies.SettingsScreen.Back.Activated:Connect(function()
		self.Parent:SetState(GuiEnums.States.Home)
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
		self.Dependencies.TweenHelper:TransitionButtonActivated(self.Dependencies.SettingsScreen.Back)
	end), "Disconnect")
	
	return true
end

function Settings:Exit(NewState: GuiTypes.State)
	local self: GuiTypes.State = self

	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToOpaque.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToOpaque.PropertyTable)
	TransitionTween:Play()
	
	self.Janitor:Cleanup()
	
	task.delay(self.Dependencies.Config.TransitionButtonResetDelay, function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.SettingsScreen.Back)
	end)
	
	TransitionTween.Completed:Wait()
	self.Dependencies.SettingsScreen.Parent = game.ReplicatedStorage.Assets.Gui.MainMenu
	return true
end

return Settings
