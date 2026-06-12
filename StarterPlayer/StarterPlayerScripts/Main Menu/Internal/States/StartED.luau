local BaseState = require(game.ReplicatedStorage.Modules.StateMachineService.BaseState)
local GuiEnums = require(game.ReplicatedStorage.Data.Enums.GuiEnums)
local GuiTypes = require(game.ReplicatedStorage.Data.Types.GuiTypes)

local TweenService = game:GetService("TweenService")

local Start = setmetatable({}, BaseState)
Start.__index = Start

function Start.new(Parent, Dependencies, Shared)
	-- nil is enum
	local self: GuiTypes.State = BaseState.new(GuiEnums.States.StartED, Parent, Dependencies, Shared)
	setmetatable(self, Start)
	
	self.Dependencies.DinosaurSpawn.Locations.Player.Text = (self.Dependencies.LocalPlayer.Name:gsub("^%l", string.upper))
	
	return self
end

function Start:HandleInput(Input: string | InputObject | Enum.HumanoidStateType)

end

function Start:Update(DeltaTime: number)

end

function Start:Enter(OldState: GuiTypes.State)
	local self: GuiTypes.State = self
	self.Dependencies.DinosaurSpawn.Parent = self.Dependencies.LocalPlayer.PlayerGui
	
	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToTransparent.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToTransparent.PropertyTable)
	TransitionTween:Play()
	
	local SpawnMouseEnter, SpawnMouseLeave = self.Dependencies.MouseEvents.new(self.Dependencies.DinosaurSpawn.Spawn)

	self.Janitor:Add(SpawnMouseEnter:Connect(function()
		game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)

		self.Dependencies.TweenHelper:TransitionButtonEnter(self.Dependencies.DinosaurSpawn.Spawn)
	end), "Disconnect")

	self.Janitor:Add(SpawnMouseLeave:Connect(function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.DinosaurSpawn.Spawn)
	end), "Disconnect")
	
	self.Janitor:Add(self.Dependencies.DinosaurSpawn.Spawn.Activated:Connect(function()
		if not self.Shared.Spawn then
			for _, GuiObject in self.Dependencies.DinosaurSpawn.Warning:GetChildren() do
				GuiObject.Visible = true
			end

			self.Dependencies.MainMenuSounds.Button_Reject:Play()

			task.wait(3)

			for _, GuiObject in self.Dependencies.DinosaurSpawn.Warning:GetChildren() do
				GuiObject.Visible = false
			end

			return
		end

		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
		self.Parent:SetState(GuiEnums.States.Inactive)
		self.Dependencies.DinosaurSpawn.Parent = game.ReplicatedStorage.Assets.Gui.MainMenu

		self.Dependencies.TweenHelper:TransitionButtonActivated(self.Dependencies.DinosaurSpawn.Spawn)

		self.Dependencies.Transition:FireServer(self.Shared.DinoConfig.Id)
	end), "Disconnect")
	
	local BackMouseEnter, BackMouseLeave = self.Dependencies.MouseEvents.new(self.Dependencies.DinosaurSpawn.Back)

	self.Janitor:Add(BackMouseEnter:Connect(function()
		game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
		
		self.Dependencies.TweenHelper:TransitionButtonEnter(self.Dependencies.DinosaurSpawn.Back)
	end), "Disconnect")

	self.Janitor:Add(BackMouseLeave:Connect(function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.DinosaurSpawn.Back)
	end), "Disconnect")

	
	self.Janitor:Add(self.Dependencies.DinosaurSpawn.Back.Activated:Connect(function()
		self.Parent:SetState(GuiEnums.States.SelectED)

		self.Dependencies.MainMenuSounds.Button_Confirm:Play()

		self.Dependencies.TweenHelper:TransitionButtonActivated(self.Dependencies.DinosaurSpawn.Back)
	end), "Disconnect")

	self.Janitor:Add(self.Dependencies.DinosaurSpawn.Warning.ImageButton.Activated:Connect(function()
		for _, v in self.Dependencies.DinosaurSpawn.Warning:GetChildren() do
			v.Visible = false
		end

		self.Dependencies.MainMenuSounds.Button_Confirm:Play()
	end), "Disconnect")

	for _, GuiObject in self.Dependencies.DinosaurSpawn.Locations:GetChildren() do
		if not GuiObject:IsA("ImageButton") then
			continue
		end

		self.Janitor:Add(GuiObject.Activated:Connect(function()
			self.Shared.Spawn = GuiObject.Name
			self.Dependencies.DinosaurSpawn.Locations.Spawn.Text = "Spawn: "..GuiObject.Name

			self.Dependencies.MainMenuSounds.Button_Confirm:Play()

			for _, v in self.Dependencies.DinosaurSpawn.Warning:GetChildren() do
				v.Visible = false
			end
		end), "Disconnect")
		
		local MouseEnter, MouseLeave = self.Dependencies.MouseEvents.new(GuiObject)
		
		self.Janitor:Add(MouseEnter:Connect(function()
			game:GetService("SoundService"):PlayLocalSound(self.Dependencies.MainMenuSounds.Button_Hover)
			
			--local LocationButtonExpand = TweenService:Create(GuiObject, self.Dependencies.Config.Tweens.LocationButtonExpand.TweenInformation,
			--	self.Dependencies.Config.Tweens.LocationButtonExpand.PropertyTable)
			--LocationButtonExpand:Play()

			self.Dependencies.TweenHelper:TextHighlight(GuiObject.ButtonLabel)
		end), "Disconnect")
		
		self.Janitor:Add(MouseLeave:Connect(function()
			--local LocationButtonExpand = TweenService:Create(GuiObject, self.Dependencies.Config.Tweens.LocationButtonExpand.TweenInformation,
			--	self.Dependencies.Config.Tweens.LocationButtonExpand.PropertyTable)
			--LocationButtonExpand:Play()


			self.Dependencies.TweenHelper:TextUnhighlight(GuiObject.ButtonLabel)
		end), "Disconnect")
	end
	
	self.Dependencies.DinosaurSpawn.Locations.DinoName.Text = "Name: "..self.Shared.DinoConfig.Id
	self.Dependencies.DinosaurSpawn.Locations.Skin.Text = "Skin: "..self.Shared.DinoConfig.Skins[1].Id
	self.Dependencies.DinosaurSpawn.Locations.Class.Text = "Class: "..self.Shared.DinoConfig.Class
	return true
end

function Start:Exit(NewState: GuiTypes.State)
	local self: GuiTypes.State = self
	
	local TransitionTween = TweenService:Create(self.Dependencies.BlackScreen.Frame, self.Dependencies.Config.Tweens.FadeToOpaque.TweenInformation, 
		self.Dependencies.Config.Tweens.FadeToOpaque.PropertyTable)
	
	self.Janitor:Cleanup()

	TransitionTween:Play()
	
	task.delay(self.Dependencies.Config.TransitionButtonResetDelay, function()
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.DinosaurSpawn.Spawn)
		self.Dependencies.TweenHelper:TransitionButtonLeave(self.Dependencies.DinosaurSpawn.Back)
	end)
	
	TransitionTween.Completed:Wait()
	self.Dependencies.DinosaurSpawn.Parent = game.ReplicatedStorage.Assets.Gui.MainMenu
	return true
end

return Start
