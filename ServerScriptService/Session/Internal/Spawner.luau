local GigantosaurusConfig = require("@game/ReplicatedStorage/Data/Configs/CharacterConfigs/Gigantosaurus")
local TestConfig = require("@game/ReplicatedStorage/Data/Configs/CharacterConfigs/Test")
local PlayerState = require(game.ReplicatedStorage.Modules.PlayerState.PlayerStateServer)
local CharacterEnums = require(game.ReplicatedStorage.Data.Enums.CharacterEnums)

local CharacterConfigs = game.ReplicatedStorage.Data.Configs.CharacterConfigs

local CharacterSelections = {}

local Spawner = {}

function Spawner:SpawnCharacter(Player, CharacterId)
	if CharacterConfigs[CharacterId] then
		local Model = require(CharacterConfigs[CharacterId]).Model:Clone()
		
		local Humanoid = Instance.new("Humanoid")
		local Animator = Instance.new("Animator")

		Humanoid.HipHeight = 10.05
		Humanoid.BreakJointsOnDeath = false
		Model.Name = Player.Name
		Animator.Parent = Humanoid
		Humanoid.Parent = Model
		Player.Character = Model

		Model.Parent = workspace
		Player:SetAttribute("IsSpawned", true)
		--Humanoid.Died:Connect(function()
		--	UpdateDinosaurAmount.Remove(ModelName,Player.Name)
		--	ReturnToMenuEvent:FireClient(Player,"DinosaurSelection")
		--end)
	elseif CharacterId == "Human" then

		local Character = game.ReplicatedStorage.Assets.Models.Characters.Humans.StarterCharacter
		Character.Name = Player.Name
		Player.Character = Character

		Character.Parent = workspace
	end	
end

function Spawner:OnPlayerAdded(Player)
	Player.CharacterAdded:Connect(function(character) -- obv in a playeradded event
		for _, part in pairs(character:GetChildren()) do
			if part:IsA("MeshPart") then part:SetNetworkOwner(Player) end
		end
	end)
	CharacterSelections[Player] = nil

	Player:SetAttribute("IsSpawned", false)
end

function Spawner:OnPlayerRemoved(Player)
	Player.CharacterAdded:Connect(function(character) -- obv in a playeradded event
		for _, part in pairs(character:GetChildren()) do
			if part:IsA("MeshPart") then part:SetNetworkOwner(Player) end
		end
	end)
	
	if CharacterSelections[Player] then
		local NewCount = PlayerState.GetSharedPath("Characters."..CharacterSelections[Player]..".Count") - 1
		PlayerState.SetSharedPath("Characters."..CharacterSelections[Player]..".Count", NewCount)
	end
end

function Spawner:UpdateCharacterCount(Player, CharacterId)
	if not PlayerState.Get(Player, "Characters")[CharacterId] then
		return
	end
	
	if PlayerState.GetSharedPath("Characters."..CharacterId..".Count") == require(CharacterConfigs[CharacterId]).MaxCount then
		return
	end
	
	-- If player has a selected dinosaur then we need to subtract the from previous one
	if CharacterSelections[Player] then
		local CurrentCount = PlayerState.GetSharedPath("Characters."..CharacterSelections[Player]..".Count")
		PlayerState.SetSharedPath("Characters."..CharacterSelections[Player]..".Count", CurrentCount - 1)
	end
	
	local NewCount = PlayerState.GetSharedPath("Characters")[CharacterId].Count + 1
	PlayerState.SetSharedPath("Characters."..CharacterId..".Count", NewCount)
	
	CharacterSelections[Player] = CharacterId
end

return Spawner
