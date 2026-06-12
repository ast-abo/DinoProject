local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local GuiEnums = require(game.ReplicatedStorage.Data.Enums.GuiEnums)
local GuiTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes

local TweenService = game:GetService("TweenService")

local Home = setmetatable({}, BaseState)
Home.__index = Home

function Home.new(Parent, Dependencies, Shared)
	-- nil is enum
	local self: GuiTypes.State = BaseState.new(GuiEnums.States.Home, Parent, Dependencies, Shared)
	setmetatable(self, Home)

	self.FolderButtons = {
		"Play", "Shop", "Settings", "Guide"
	}

	return self
end

function Home:HandleInput(Input: string | InputObject | Enum.HumanoidStateType)
	local self: GuiTypes.State = self

end

function Home:Update(DeltaTime: number)
	local self: GuiTypes.State = self

end

function Home:Enter(OldState: GuiTypes.State)
	local self: GuiTypes.State = self
	self.Dependencies.HomeScreen.Parent = self.Dependencies.LocalPlayer.PlayerGui

	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToTransparent.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToTransparent.PropertyTable)
	TransitionTween:Play()

	task.wait(self.Dependencies.Config.ConnectionDelayTime)

	self.Janitor:Add(self.Dependencies.HomeScreen.Play.ImageButton.Activated:Connect(function()
		self.Parent:SetState(GuiEnums.States.SelectTeam)
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
	end), "Disconnect")

	self.Janitor:Add(self.Dependencies.HomeScreen.Shop.ImageButton.Activated:Connect(function()
		self.Parent:SetState(GuiEnums.States.Shop)
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
	end), "Disconnect")

	self.Janitor:Add(self.Dependencies.HomeScreen.Settings.ImageButton.Activated:Connect(function()
		self.Parent:SetState(GuiEnums.States.Settings)
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
	end), "Disconnect")

	self.Janitor:Add(self.Dependencies.HomeScreen.Guide.ImageButton.Activated:Connect(function()
		self.Dependencies.MainMenuSounds.Button_Reject:Play()
	end), "Disconnect")

	for _, Descendant in self.Dependencies.HomeScreen:GetDescendants() do
		if not table.find(self.FolderButtons, Descendant.Name) then
			continue
		end

		local MouseEnter, MouseLeave = self.Dependencies.MouseEvents.new(Descendant.ImageButton)

		self.Janitor:Add(MouseEnter:Connect(function()
			game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
			self.Dependencies.TweenHelper:TextHighlight(Descendant.TextLabel)
			self.Dependencies.TweenHelper:IconExpand(Descendant.Highlight)
		end), "Disconnect")


		self.Janitor:Add(MouseLeave:Connect(function()
			self.Dependencies.TweenHelper:TextUnhighlight(Descendant.TextLabel)
			self.Dependencies.TweenHelper:IconShrink(Descendant.Highlight)
		end), "Disconnect")
	end

	return true
end

function Home:Exit(NewState: GuiTypes.State)
	local self: GuiTypes.State = self

	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToOpaque.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToOpaque.PropertyTable)
	TransitionTween:Play()

	self.Janitor:Cleanup()

	for _, Descendant in self.Dependencies.HomeScreen:GetDescendants() do
		if not table.find(self.FolderButtons, Descendant.Name) then
			continue
		end

		self.Dependencies.TweenHelper:TextUnhighlight(Descendant.TextLabel)
		self.Dependencies.TweenHelper:IconShrink(Descendant.Highlight)
	end

	TransitionTween.Completed:Wait()
	self.Dependencies.HomeScreen.Parent = game.ReplicatedStorage.Assets.Gui.MainMenu
	return true
end

return Home
