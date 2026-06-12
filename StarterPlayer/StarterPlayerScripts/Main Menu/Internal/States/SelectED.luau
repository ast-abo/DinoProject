local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local GuiEnums = require(game.ReplicatedStorage.Data.Enums.GuiEnums)
local GuiTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local TweenService = game:GetService("TweenService")

local ED = setmetatable({}, BaseState)
ED.__index = ED

local DefaultTextSize = 23

local function CalculateSuitableTextSize(mainObject: ScrollingFrame)
	-- Set max size to default text size
	local Size = DefaultTextSize

	-- Loop through each object
	for _, object in pairs(mainObject:GetDescendants()) do
		local Success, Error, MS = pcall(function()
			if not object["TextSize"] then return end
			local AbsoluteSize = mainObject.Size.X.Scale * workspace.Camera.ViewportSize.X

			object.TextSize = DefaultTextSize * AbsoluteSize / 200
		end)
	end
end

local UpdateTeamCount = game.ReplicatedStorage.Remotes.Menu.UpdateTeamCount

function ED.new(Parent, Dependencies, Shared)
	-- nil is enum
	local self: GuiTypes.State = BaseState.new(GuiEnums.States.SelectED, Parent, Dependencies, Shared)
	setmetatable(self, ED)

	self.ContinueDebounce = self.Dependencies.DebounceService.new(self.Dependencies.Config.TransitionButtonCooldown)
	self.WarningTimer = self.Dependencies.TimerService.new(self.Dependencies.Config.WarningCooldown)
	
	self.BackMouseEnter, self.BackMouseLeave = self.Dependencies.MouseEvents.new(self.Dependencies.DinosaurSelection.Back)
	self.ContinueMouseEnter, self.ContinueMouseLeave = self.Dependencies.MouseEvents.new(self.Dependencies.DinosaurSelection.Continue)
	self.ForwardMouseEnter, self.ForwardMouseLeave = self.Dependencies.MouseEvents.new(self.Dependencies.DinosaurSelection.Forward)
	self.WarningMouseEnter, self.WarningMouseLeave = self.Dependencies.MouseEvents.new(self.Dependencies.DinosaurSelection.Warning.ImageButton)
	
	UpdateTeamCount.OnClientEvent:Connect(function(TeamData)
		for Index, Data in TeamData do
			if self.Dependencies.DinosaurSelection.Herbivores.ScrollingFrame:FindFirstChild(Index) then
				self.Dependencies.DinosaurSelection.Herbivores.ScrollingFrame[Data.Id].Count.Text = Data.Count.."/"..Data.MaxCount

			elseif self.Dependencies.DinosaurSelection.Carnivores.ScrollingFrame:FindFirstChild(Index) then
				self.Dependencies.DinosaurSelection.Carnivores.ScrollingFrame[Data.Id].Count.Text = Data.Count.."/"..Data.MaxCount
			end
		end
		
		self.TeamData = TeamData
	end)
	
	return self
end

function ED:HandleInput(Input: string | InputObject | Enum.HumanoidStateType)
	local self: GuiTypes.State = self
end

function ED:Update(DeltaTime: number)
	local self: GuiTypes.State = self

	CalculateSuitableTextSize(self.Dependencies.DinosaurSelection.Herbivores.ScrollingFrame)

	CalculateSuitableTextSize(self.Dependencies.DinosaurSelection.Carnivores.ScrollingFrame)
end

function ED:Enter(OldState: GuiTypes.State)
	local self: GuiTypes.State = self

	self.Dependencies.DinosaurSelection.Parent = self.Dependencies.LocalPlayer.PlayerGui

	CalculateSuitableTextSize(self.Dependencies.DinosaurSelection.Herbivores.ScrollingFrame)

	CalculateSuitableTextSize(self.Dependencies.DinosaurSelection.Carnivores.ScrollingFrame)

	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToTransparent.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToTransparent.PropertyTable)
	TransitionTween:Play()

	task.wait(self.Dependencies.Config.ConnectionDelayTime)

	local function ConnectButtonEvents(ButtonFrame)
		self.Janitor:Add(ButtonFrame.Label.Activated:Connect(function()
			if not self.Shared.PlayerData.Dinosaurs[ButtonFrame.Name] then
				-- checking if player owns dinosaur
				return
			end
			
			if self.Shared.DinoConfig and ButtonFrame.Name ~= self.Shared.DinoConfig.Id then
				if self.Dependencies.DinosaurSelection.Herbivores.ScrollingFrame:FindFirstChild(self.Shared.DinoConfig.Id) then
					self.TeamData[self.Shared.DinoConfig.Id].Count -= 1
					self.Dependencies.DinosaurSelection.Herbivores.ScrollingFrame[self.Shared.DinoConfig.Id].Count.Text = self.TeamData[self.Shared.DinoConfig.Id].Count.."/"..self.TeamData[self.Shared.DinoConfig.Id].MaxCount

				elseif self.Dependencies.DinosaurSelection.Carnivores.ScrollingFrame:FindFirstChild(self.Shared.DinoConfig.Id) then
					self.TeamData[self.Shared.DinoConfig.Id].Count -= 1
					self.Dependencies.DinosaurSelection.Carnivores.ScrollingFrame[self.Shared.DinoConfig.Id].Count.Text = self.TeamData[self.Shared.DinoConfig.Id].Count.."/"..self.TeamData[self.Shared.DinoConfig.Id].MaxCount
				end
			end
			
			if self.Shared.DinoConfig and ButtonFrame.Name == self.Shared.DinoConfig.Id then
				return
			end
			
			if self.TeamData[ButtonFrame.Name].Count == self.TeamData[ButtonFrame.Name].MaxCount then
				return
			end
			
			self.Shared.DinoConfig = require(self.Dependencies.DinoConfigs[ButtonFrame.Name])
			
			if self.Shared.DinoConfig.IsGamepass then
				for _, GuiObject in self.Dependencies.DinosaurSelection.Selection.Gamepass:GetChildren() do
					GuiObject.Visible = true
				end
			else
				for _, GuiObject in self.Dependencies.DinosaurSelection.Selection.Gamepass:GetChildren() do
					GuiObject.Visible = false
				end
			end

			for _, GuiObject in self.Dependencies.DinosaurSelection.Selection.New:GetChildren() do
				if self.Shared.DinoConfig.IsNew then
					GuiObject.Visible = true
				else
					GuiObject.Visible = false
				end
			end

			for _, GuiObject in self.Dependencies.DinosaurSelection.Warning:GetChildren() do
				GuiObject.Visible = false
			end

			UpdateTeamCount:FireServer(self.Shared.DinoConfig.Id)
			
			if self.Dependencies.DinosaurSelection.Herbivores.ScrollingFrame:FindFirstChild(self.Shared.DinoConfig.Id) then
				self.TeamData[ButtonFrame.Name].Count += 1
				self.Dependencies.DinosaurSelection.Herbivores.ScrollingFrame[self.Shared.DinoConfig.Id].Count.Text = self.TeamData[ButtonFrame.Name].Count.."/"..self.TeamData[ButtonFrame.Name].MaxCount

			elseif self.Dependencies.DinosaurSelection.Carnivores.ScrollingFrame:FindFirstChild(self.Shared.DinoConfig.Id) then
				self.TeamData[ButtonFrame.Name].Count += 1
				self.Dependencies.DinosaurSelection.Carnivores.ScrollingFrame[self.Shared.DinoConfig.Id].Count.Text = self.TeamData[ButtonFrame.Name].Count.."/"..self.TeamData[ButtonFrame.Name].MaxCount
			end

			self.Dependencies.MainMenuSounds.Button_Confirm:Play()
			
			-- Didnt use Tweenhelper here because this isnt a commonly used tween
			local DinosaurIconShrink = TweenService:Create(ButtonFrame.Label.Highlight, self.Dependencies.Config.Tweens.DinosaurIconShrink.TweenInformation,
				self.Dependencies.Config.Tweens.DinosaurIconShrink.PropertyTable)
			DinosaurIconShrink:Play()
			
			self.Dependencies.TweenHelper:TextUnhighlight(ButtonFrame.Label)

			self.Dependencies.DinosaurSelection.Selection.DinoName.Text = "Name : "..self.Shared.DinoConfig.Id.."//"
			self.Dependencies.DinosaurSelection.Selection.Skin.Text = "Skin : "..self.Shared.DinoConfig.Skins[1].Id
			self.Dependencies.DinosaurSelection.Selection.Illustration.Image = self.Shared.DinoConfig.Skins[1].Image
			self.Dependencies.DinosaurSelection.Selection.Class.Text = "Class // "..self.Shared.DinoConfig.Class
			self.Dependencies.DinosaurSelection.Selection.Description.Text = self.Shared.DinoConfig.Description

			self.Shared.Dinosaur = ButtonFrame.Name
			self.Shared.Skin = self.Shared.DinoConfig.Skins[1]
		end))
		
		
		local Enter, Leave = self.Dependencies.MouseEvents.new(ButtonFrame)

		self.Janitor:Add(Enter:Connect(function()
			game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
			
			-- Didnt use Tweenhelper here because this isnt a commonly used tween
			local DinosaurIconExpand = TweenService:Create(ButtonFrame.Label.Highlight, self.Dependencies.Config.Tweens.DinosaurIconExpand.TweenInformation,
				self.Dependencies.Config.Tweens.DinosaurIconExpand.PropertyTable)
			DinosaurIconExpand:Play()
			
			self.Dependencies.TweenHelper:TextHighlight(ButtonFrame.Label)
			self.Dependencies.TweenHelper:TextHighlight(ButtonFrame.Count)
		end))

		self.Janitor:Add(Leave:Connect(function()
			-- Didnt use Tweenhelper here because this isnt a commonly used tween
			local DinosaurIconShrink = TweenService:Create(ButtonFrame.Label.Highlight, self.Dependencies.Config.Tweens.DinosaurIconShrink.TweenInformation,
				self.Dependencies.Config.Tweens.DinosaurIconShrink.PropertyTable)
			DinosaurIconShrink:Play()

			self.Dependencies.TweenHelper:TextUnhighlight(ButtonFrame.Label)
			self.Dependencies.TweenHelper:TextUnhighlight(ButtonFrame.Count)
		end))
	end

	for _, Child in self.Dependencies.DinosaurSelection.Carnivores.ScrollingFrame:GetChildren() do
		if not Child:IsA("Frame") then
			continue
		end

		ConnectButtonEvents(Child)
	end

	for _, Child in self.Dependencies.DinosaurSelection.Herbivores.ScrollingFrame:GetChildren() do
		if not Child:IsA("Frame") then
			continue
		end

		ConnectButtonEvents(Child)
	end

	self.Janitor:Add(self.BackMouseEnter:Connect(function()
		self.Dependencies.MainMenuSounds.Button_Hover:Play()
		self.Dependencies.TweenHelper:TransitionButtonEnter(self.Dependencies.DinosaurSelection.Back)
	end), "Disconnect")

	self.Janitor:Add(self.BackMouseLeave:Connect(function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.DinosaurSelection.Back)
	end), "Disconnect")

	self.Janitor:Add(self.Dependencies.DinosaurSelection.Back.Activated:Connect(function()
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
		
		self.Dependencies.TweenHelper:TransitionButtonActivated(self.Dependencies.DinosaurSelection.Back)

		self.Parent:SetState(GuiEnums.States.SelectTeam)
	end), "Disconnect")

	self.Janitor:Add(self.ContinueMouseEnter:Connect(function()
		game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
		
		self.Dependencies.TweenHelper:TransitionButtonEnter(self.Dependencies.DinosaurSelection.Continue)
	end), "Disconnect")

	self.Janitor:Add(self.ContinueMouseLeave:Connect(function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.DinosaurSelection.Continue)
	end), "Disconnect")
	
	self.Janitor:Add(self.Dependencies.DinosaurSelection.Continue.Activated:Connect(function()
		if self.ContinueDebounce:IsActive() then
			return
		end
		self.ContinueDebounce:Start()

		self.Dependencies.TweenHelper:TransitionButtonActivated(self.Dependencies.DinosaurSelection.Continue)

		if not self.Shared.DinoConfig then
			for _, v in self.Dependencies.DinosaurSelection.Warning:GetChildren() do
				v.Visible = true
			end


			self.Dependencies.MainMenuSounds.Button_Reject:Play()
			return
		end

		self.Parent:SetState(GuiEnums.States.StartED)
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
	end), "Disconnect")

	self.Janitor:Add(self.BackwardsMouseEnter:Connect(function()
		game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
	end), "Disconnect")
	
	self.Janitor:Add(self.Dependencies.DinosaurSelection.Skin.Backwards.Activated:Connect(function()
		if not self.Shared.DinoConfig then
			self.Dependencies.MainMenuSounds.Button_Reject:Play()
			return
		end
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()

		local Index = table.find(self.Shared.DinoConfig.Skins, self.Shared.Skin)

		if Index > 1 then
			self.Shared.Skin = self.Shared.DinoConfig.Skins[Index - 1]
			self.Dependencies.DinosaurSelection.Selection.Skin.Text = "Skin : "..self.Shared.Skin.Id
			self.Dependencies.DinosaurSelection.Selection.Illustration.Image = self.Shared.Skin.Image
		end
	end), "Disconnect")

	self.Janitor:Add(self.ForwardsMouseEnter:Connect(function()
		game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
	end), "Disconnect")

	self.Janitor:Add(self.Dependencies.DinosaurSelection.Skin.Forwards.Activated:Connect(function()
		if not self.Shared.DinoConfig then
			self.Dependencies.MainMenuSounds.Button_Reject:Play()
			return
		end
		self.Dependencies.MainMenuSounds.Button_Confirm:Play()

		local Index = table.find(self.Shared.DinoConfig.Skins, self.Shared.Skin)

		if Index < #self.Shared.DinoConfig.Skins then
			self.Shared.Skin = self.Shared.DinoConfig.Skins[Index + 1]
			self.Dependencies.DinosaurSelection.Selection.Skin.Text = "Skin : "..self.Shared.Skin.Id
			self.Dependencies.DinosaurSelection.Selection.Illustration.Image = self.Shared.Skin.Image
		end

	end), "Disconnect")

	self.Janitor:Add(self.Dependencies.DinosaurSelection.Warning.ButtonBackground.Activated:Connect(function()
		
		for _, v in self.Dependencies.DinosaurSelection.Warning:GetChildren() do
			v.Visible = false
		end

		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
		
		local WarningButtonActivated = TweenService:Create(self.Dependencies.DinosaurSelection.Warning.ButtonBackground, self.Dependencies.Config.Tweens.WarningButtonActivated.TweenInformation,
			self.Dependencies.Config.Tweens.WarningButtonActivated.PropertyTable)
		WarningButtonActivated:Play()

		local WarningButtonTextActivated = TweenService:Create(self.Dependencies.DinosaurSelection.Warning.ButtonBackground.Label, self.Dependencies.Config.Tweens.WarningButtonTextActivated.TweenInformation,
			self.Dependencies.Config.Tweens.WarningButtonTextActivated.PropertyTable)
		WarningButtonTextActivated:Play()
	end), "Disconnect")
	
	self.Janitor:Add(self.WarningMouseEnter:Connect(function()
		game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
		
		--Didnt use TweenHelper here because this isnt used very often
		local WarningButtonExpand = TweenService:Create(self.Dependencies.DinosaurSelection.Warning.ButtonBackground, self.Dependencies.Config.Tweens.WarningButtonExpand.TweenInformation,
			self.Dependencies.Config.Tweens.WarningButtonExpand.PropertyTable)
		WarningButtonExpand:Play()

		self.Dependencies.TweenHelper:TextHighlight(self.Dependencies.DinosaurSelection.Warning.ButtonBackground.Label)
	end), "Disconnect")
	
	self.Janitor:Add(self.WarningMouseLeave:Connect(function()
		--Didnt use TweenHelper here because this isnt used very often
		local WarningButtonShrink = TweenService:Create(self.Dependencies.DinosaurSelection.Warning.ButtonBackground, self.Dependencies.Config.Tweens.WarningButtonShrink.TweenInformation,
			self.Dependencies.Config.Tweens.WarningButtonShrink.PropertyTable)
		WarningButtonShrink:Play()

		self.Dependencies.TweenHelper:TextUnhighlight(self.Dependencies.DinosaurSelection.Warning.ButtonBackground.Label)
		
	end), "Disconnect")
	
	return true
end

function ED:Exit(NewState: GuiTypes.State)
	local self: GuiTypes.State = self

	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToOpaque.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToOpaque.PropertyTable)
	TransitionTween:Play()

	self.Janitor:Cleanup()
	
	task.delay(self.Dependencies.Config.TransitionButtonResetDelay, function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.DinosaurSelection.Continue)
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.DinosaurSelection.Back)
	end)

	TransitionTween:Play()
	TransitionTween.Completed:Wait()
	
	self.Dependencies.DinosaurSelection.Parent = game.ReplicatedStorage.Assets.Gui.MainMenu
	return true
end

return ED
