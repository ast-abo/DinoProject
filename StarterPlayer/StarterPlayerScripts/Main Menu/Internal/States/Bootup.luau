--!nonstrict
local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local GuiEnums = require(game.ReplicatedStorage.Data.Enums.GuiEnums)
local GuiTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)
local RunService = game:GetService("RunService")

local Bootup = setmetatable({}, BaseState)
Bootup.__index = Bootup

function Bootup.new(Parent, Dependencies, Shared)
	-- nil is enum
	local self: GuiTypes.State = BaseState.new(GuiEnums.States.Bootup, Parent, Dependencies, Shared)
	setmetatable(self, Bootup)

	self.Dependencies.ContentProvider:PreloadAsync(self.Shared.Assets, function(Content)
		--print("✅ Asset With Id "..Content.." Loaded.")
		self.Shared.AssetsLoaded += 1

		if self.Shared.AssetsLoaded == self.Shared.AssetCount and self.Dependencies.LoadingScreen then
			self.Dependencies.LocalPlayer:SetAttribute("Loaded", true)
		end
	end)
	
	
	if RunService:IsStudio() and self.Dependencies.Config.SkipVideo then
		task.delay(0.1, function()
			self.Parent:SetState(GuiEnums.States.Home)
		end)
	else
		self.Dependencies.BootupScreen.Video.Ended:Connect(function()
			self.Parent:SetState(GuiEnums.States.Home)
		end)
	end
	
	self.Dependencies.UpdatePlayerData.OnClientEvent:Connect(function(Data)
		self.Shared.PlayerData = Data
	end)
	
	return self
end

function Bootup:HandleInput(Input: string | InputObject | Enum.HumanoidStateType)
	local self: GuiTypes.State = self

end

function Bootup:Update(DeltaTime: number)
	local self: GuiTypes.State = self
end

function Bootup:Enter(OldState: GuiTypes.State)
	local self: GuiTypes.State = self
	
	self.Dependencies.CameraEffects:EnableTiltToMouse()
	--self.Dependencies.BootupScreen.Video:Play()
	self.Dependencies.BlackScreen.Parent = self.Dependencies.LocalPlayer.PlayerGui
	
	return true
end

function Bootup:Exit(NewState: GuiTypes.State)
	local self: GuiTypes.State = self
	
	local TweenInformation = TweenInfo.new(self.Dependencies.Config.TransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	local Tween: Tween = self.Dependencies.TweenService:Create(self.Dependencies.BlackScreen.Frame, TweenInformation, 
		{BackgroundTransparency = 0})

	Tween:Play()
	Tween.Completed:Wait()
	
	self.Dependencies.BootupScreen.Parent = game.ReplicatedStorage.Assets.Gui.MainMenu
	
	return true
end

return Bootup
