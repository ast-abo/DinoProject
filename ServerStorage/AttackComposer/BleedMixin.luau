local StatusService = require(game.ReplicatedStorage.AuxiliaryModules.StatusService)

return function (Attack)
	task.spawn(function()
		local Damage = Attack.BleedDamage
		
		for i = 0, Attack.BleedTime, Attack.BleedIntervals do
			Attack.TargetHumanoid:TakeDamage(Damage)
			if Attack.TargetCharacter:HasTag("Dinosaur") then
				continue
			end
			
			local TargetPlayer = game.Players:GetPlayerFromCharacter(Attack.TargetCharacter)
			local TargetStatusService = StatusService.get(TargetPlayer)
			if TargetStatusService.IsSitting then
				Damage -= 1
			end
			
			task.wait(Attack.BleedIntervals)
		end
	end)
end
