return function (Attack)
	if not Attack.TargetCharacter:GetAttribute("CanFling") then
		return
	end
	
	local KnockBack: LinearVelocity = Attack.TargetCharacter.HumanoidRootPart.KnockBack

	KnockBack.MaxAxesForce = Vector3.new(6000, 6000, 6000)
	KnockBack.VectorVelocity = (Attack.AttackerCharacter.PrimaryPart.CFrame.LookVector * 100) + Vector3.new(0, 100, 0)
	
	-- setting to zero insteand of destroying it, so that it can be reused. Also smooths out the deccelleration.
	task.delay(0.4, function()
		KnockBack.VectorVelocity = Vector3.zero
		KnockBack.MaxAxesForce = Vector3.zero
	end)
end
