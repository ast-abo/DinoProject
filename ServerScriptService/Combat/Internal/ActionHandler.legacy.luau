local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local StatusService = require(game.ReplicatedStorage.AuxiliaryModules.StatusService)

local AttackComposer = game.ReplicatedStorage.AbilityComposers.AttackComposer
local UpdateStatsEvent = game.ReplicatedStorage.Remotes.UpdateStatsEvent
local SitEvent = game.ReplicatedStorage.Remotes.SitEvent
local ReplicateEvent = game.ReplicatedStorage.Remotes.ReplicateEvent
local AttackEvent = game.ReplicatedStorage.Remotes.AttackEvent

local HitPlayers = {}

type AttackArgs = {
	TargetCharacter: Model,
	TargetHumanoid: Humanoid,
	AttackerCharacter: Model,
	Action: string
}

-- Dinosaur Combat --
AttackEvent.OnServerEvent:Connect(function(Player: Player, Attack: AttackArgs): never
	Attack.AttackerCharacter = Player.Character
	
	-- Add distance safeguard later
	
	if HitPlayers[Attack.TargetCharacter] then
		return
	end

	HitPlayers[Attack.TargetCharacter] = Attack.TargetCharacter

	task.delay(1, function()
		HitPlayers[Attack.TargetCharacter] = nil
	end)

	for _, Mixin in Attack.Mixins do
		require(AttackComposer[Mixin])(Attack)
	end
end)
-- Dinosaur Combat --

-- Status
UpdateStatsEvent.OnServerEvent:Connect(function(player, Args)
	if Args.Hunger <= 0 or Args.Thirst <= 0 then
		Args.Humanoid:TakeDamage(1)
	end
end)

SitEvent.OnServerEvent:Connect(function(Player, State)
	local StatusService = StatusService.get(Player)
	local Humanoid = Player.Character.Humanoid

	if State == "Begin" then
		StatusService.IsSitting = true
		task.spawn(function()
			while StatusService.IsSitting do
				if StatusService.InCombat then
					continue
				end

				Humanoid.Health += 1
				task.wait(1)
			end
		end)
	elseif State == "End" then
		StatusService.IsSitting = false
	end
end)

-- Replication --
ReplicateEvent.OnServerEvent:Connect(function(Player, Args)
	ReplicateEvent:FireAllClients(Args)
end)
-- Replication --