local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local GuiEnums = require(game.ReplicatedStorage.Data.Enums.GuiEnums)
local GuiTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local TweenService = game:GetService("TweenService")

local SelectTeam = setmetatable({}, BaseState)
SelectTeam.__index = SelectTeam

function SelectTeam.new(Parent, Dependencies, Shared)
	-- nil is enum
	local self: GuiTypes.State = BaseState.new(GuiEnums.States.SelectTeam, Parent, Dependencies, Shared)
	setmetatable(self, SelectTeam)
	
	self.Teams = {
		ED = "ED",
		EH = "EH",
		EP = "EP",
	}
	return self
end

function SelectTeam:HandleInput(Input: string | InputObject | Enum.HumanoidStateType)
	local self: GuiTypes.State = self
end

function SelectTeam:Update(DeltaTime: number)
	local self: GuiTypes.State = self
end

function SelectTeam:Enter(OldState: GuiTypes.State)
	local self: GuiTypes.State = self

	self.Dependencies.TeamScreen.Parent = self.Dependencies.LocalPlayer.PlayerGui

	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToTransparent.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToTransparent.PropertyTable)
	TransitionTween:Play()

	task.wait(self.Dependencies.Config.ConnectionDelayTime)

	local BackMouseEnter, BackMouseLeave = self.Dependencies.MouseEvents.new(self.Dependencies.TeamScreen.Back)

	self.Janitor:Add(BackMouseEnter:Connect(function()
		game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
		self.Dependencies.TweenHelper:TransitionButtonEnter(self.Dependencies.TeamScreen.Back)
	end), "Disconnect")

	self.Janitor:Add(BackMouseLeave:Connect(function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.TeamScreen.Back)
	end), "Disconnect")

	self.Janitor:Add(self.Dependencies.TeamScreen.Back.Activated:Connect(function()
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
		
		self.Dependencies.TweenHelper:TransitionButtonActivated(self.Dependencies.TeamScreen.Back)
		
		task.delay(self.Dependencies.Config.TransitionDelayTime, function()
			self.Parent:SetState(GuiEnums.States.Home)
		end)
	end), "Disconnect")

	for _, Descendant in self.Dependencies.TeamScreen:GetDescendants() do
		if not self.Teams[Descendant.Name] then
			continue
		end

		local MouseEnter, MouseLeave = self.Dependencies.MouseEvents.new(Descendant.Select)

		self.Janitor:Add(MouseEnter:Connect(function()
			game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
			self.Dependencies.TweenHelper:IconExpand(Descendant.Highlight)
			self.Dependencies.TweenHelper:TextHighlight(Descendant.Team)
			self.Dependencies.TweenHelper:TextHighlight(Descendant.Description)
		end))


		self.Janitor:Add(MouseLeave:Connect(function()
			self.Dependencies.TweenHelper:IconShrink(Descendant.Highlight)
			self.Dependencies.TweenHelper:TextUnhighlight(Descendant.Team)
			self.Dependencies.TweenHelper:TextUnhighlight(Descendant.Description)
		end))
	end

	self.Janitor:Add(self.Dependencies.TeamScreen.ED.Select.Activated:Connect(function()
		self.Parent:SetState(GuiEnums.States.SelectED)
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
	end))

	self.Janitor:Add(self.Dependencies.TeamScreen.EP.Select.Activated:Connect(function()
		self.Dependencies.MainMenuSounds.Button_Reject:Play()
		--self.StateMachine:SetState(GuiEnums.SubStates.SelectEP)
	end))

	self.Janitor:Add(self.Dependencies.TeamScreen.EH.Select.Activated:Connect(function()
		self.Parent:SetState(GuiEnums.States.SelectEH)
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
	end))

	return true
end

function SelectTeam:Exit(NewState: GuiTypes.State)
	local self: GuiTypes.State = self

	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToOpaque.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToOpaque.PropertyTable)
	TransitionTween:Play()

	self.Janitor:Cleanup()

	for _, Descendant in self.Dependencies.TeamScreen:GetDescendants() do
		if not self.Teams[Descendant.Name] then
			continue
		end
		self.Dependencies.TweenHelper:IconShrink(Descendant.Highlight)
		self.Dependencies.TweenHelper:TextUnhighlight(Descendant.Team)
		self.Dependencies.TweenHelper:TextUnhighlight(Descendant.Description)
	end
	
	task.delay(self.Dependencies.Config.TransitionButtonResetDelay, function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.TeamScreen.Back)
	end)

	TransitionTween.Completed:Wait()

	self.Dependencies.TeamScreen.Parent = game.ReplicatedStorage.Assets.Gui.MainMenu
	return true
end

return SelectTeam
