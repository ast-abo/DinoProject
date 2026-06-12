local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local GuiEnums = require(game.ReplicatedStorage.Data.Enums.GuiEnums)
local GuiTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local TweenService = game:GetService("TweenService")

local Shop = setmetatable({}, BaseState)
Shop.__index = Shop

function Shop.new(Parent, Dependencies, Shared)
	-- nil is enum
	local self: GuiTypes.State = BaseState.new(GuiEnums.States.Shop, Parent, Dependencies, Shared)
	setmetatable(self, Shop)
	
	self.BackMouseEnter, self.BackMouseLeave = self.Dependencies.MouseEvents.new(self.Dependencies.ShopScreen.Back)

	return self
end

function Shop:HandleInput(Input: string | InputObject | Enum.HumanoidStateType)
	local self: GuiTypes.State = self
end

function Shop:Update(DeltaTime: number)
	local self: GuiTypes.State = self
end

function Shop:Enter(OldState: GuiTypes.State)
	local self: GuiTypes.State = self
	self.Dependencies.ShopScreen.Parent = self.Dependencies.LocalPlayer.PlayerGui

	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToTransparent.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToTransparent.PropertyTable)
	TransitionTween:Play()

	self.Janitor:Add(self.BackMouseEnter:Connect(function()
		game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
		self.Dependencies.TweenHelper:TransitionButtonEnter(self.Dependencies.ShopScreen.Back)
	end), "Disconnect")


	self.Janitor:Add(self.BackMouseLeave:Connect(function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.ShopScreen.Back)
	end), "Disconnect")
	
	self.Janitor:Add(self.Dependencies.ShopScreen.Back.Activated:Connect(function()
		self.Parent:SetState(GuiEnums.States.Home)
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
		self.Dependencies.TweenHelper:TransitionButtonActivated(self.Dependencies.ShopScreen.Back)
	end), "Disconnect")
	
	return true
end

function Shop:Exit(NewState: GuiTypes.State)
	local self: GuiTypes.State = self

	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToOpaque.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToOpaque.PropertyTable)
	TransitionTween:Play()
	
	self.Janitor:Cleanup()
	
	task.delay(self.Dependencies.Config.TransitionButtonResetDelay, function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.ShopScreen.Back)
	end)

	TransitionTween.Completed:Wait()
	self.Dependencies.ShopScreen.Parent = game.ReplicatedStorage.Assets.Gui.MainMenu
	return true
end

return Shop
