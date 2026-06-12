local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local CollectionService = game:GetService("CollectionService")
local ContentProvider = game:GetService("ContentProvider")

local GuiAPI = require("./Public/GuiAPI")
local CameraEffectsService = require("@game/ReplicatedStorage/Modules/CameraEffectsService")
local Janitor = require("@game/ReplicatedStorage/Modules/Janitor")
local StateMachineService = require(game.ReplicatedStorage.Modules.StateMachineService)
local GuiConfig = require(game.ReplicatedStorage.Data.Configs.GuiConfig)
local MouseEvents = require("@game/ReplicatedStorage/Modules/MouseEvents")
local DebounceService = require("@game/ReplicatedStorage/Modules/DebounceService")
local TimerService = require("@game/ReplicatedStorage/Modules/TimerService")

local Players = game.Players
local LocalPlayer = Players.LocalPlayer
local camera = workspace.CurrentCamera

local GuiEnums = require("@game/ReplicatedStorage/Data/Enums/GuiEnums")

local BootupScreen = LocalPlayer.PlayerGui.BootupScreen
local LoadingScreen = game.ReplicatedStorage.Assets.Gui.MainMenu.LoadingScreen
local HomeScreen = game.ReplicatedStorage.Assets.Gui.MainMenu.HomeScreen
local BlackScreen = game.ReplicatedStorage.Assets.Gui.MainMenu.BlackScreen
local TeamScreen = game.ReplicatedStorage.Assets.Gui.MainMenu.TeamScreen
local SettingsScreen = game.ReplicatedStorage.Assets.Gui.MainMenu.SettingsScreen
local ShopScreen = game.ReplicatedStorage.Assets.Gui.MainMenu.ShopScreen
local DinosaurSelection = game.ReplicatedStorage.Assets.Gui.MainMenu.DinosaurSelection
local DinosaurSpawn = game.ReplicatedStorage.Assets.Gui.MainMenu.DinosaurSpawn
local DinoConfigs = game.ReplicatedStorage.Data.Configs.Dinosaurs
local MainMenuSounds = game.ReplicatedStorage.Assets.Sounds.MainMenu

local Transition = game.ReplicatedStorage.Remotes.Menu.Transition
local UpdatePlayerData = game.ReplicatedStorage.Remotes.Data.UpdatePlayerData

local StateFolder = LocalPlayer.PlayerScripts["Main Menu"].Internal.States
local StarterGui = game:GetService("StarterGui")

-- Disable default health bar and backpack
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)

-- FIX BINDABLE BUILD UP ISSUE/REFACTOR MOUSE EVENTS

local Shared = {
	AssetCount = #CollectionService:GetTagged("Preload"),
	AssetsLoaded = 0,
	Assets = CollectionService:GetTagged("Preload"),
}

local Dependencies = {
	LocalPlayer = LocalPlayer,
	
	BootupScreen = BootupScreen,
	LoadingScreen = LoadingScreen,
	HomeScreen = HomeScreen,
	BlackScreen = BlackScreen,
	TeamScreen = TeamScreen,
	SettingsScreen = SettingsScreen,
	ShopScreen = ShopScreen,
	DinosaurSelection = DinosaurSelection,
	DinosaurSpawn = DinosaurSpawn,
	DinoConfigs = DinoConfigs,
	
	Config = GuiConfig,
	
	TweenService = TweenService,
	StateMachineService = StateMachineService,
	CameraEffects = CameraEffectsService.new(
		camera,
		LocalPlayer,
		workspace:WaitForChild("Ambiance Menu"):WaitForChild("CameraPosition")
	),
	MouseEvents = MouseEvents,
	DebounceService = DebounceService,
	TimerService = TimerService,
	
	Janitor = Janitor,
	
	ContentProvider = ContentProvider,
	StateFolder = StateFolder,
	MainMenuSounds = MainMenuSounds,
	
	Transition = Transition,
	UpdatePlayerData = UpdatePlayerData
}

GuiAPI:_Init(Shared, Dependencies)
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)

RunService.Heartbeat:Connect(function(DeltaTime)
	GuiAPI:Update(DeltaTime)
end)

if GuiConfig.Skip.States then
	task.wait(0.6)
	GuiAPI:SetState(GuiEnums.States.Home)
end
