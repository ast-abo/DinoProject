local RunService = game:GetService("RunService")

local Timer = {}
Timer.__index = Timer
local Cache = {}

function Timer.new(Time: number, Id: string?)
	local self = setmetatable({}, Timer)

	self.Time = Time
	self.RemainingTime = self.Time
	self.Active = false

	Cache[self] = self
	return self
end

function Timer.get(Id)
	return Cache[Id]
end

function Timer:SetTime(Time: number)
	self.RemainingTime = Time
end

function Timer:AddTime(Time: number)
	self.RemainingTime += Time
end

function Timer:RemoveTime(Time: number)
	self.RemainingTime -= Time
end

function Timer:IsActive()
	return self.Active
end

function Timer:Start()
	self.Active = true
	while self.RemainingTime > 0 do
		task.wait(0.05)
	end
end

RunService.Heartbeat:Connect(function(DeltaTime)
	for _, Timer in Cache do
		if not Timer.Active then
			return
		end

		Timer.RemainingTime -= DeltaTime

		if Timer.Time > 0 then
			return
		end

		Timer.Active = false
		Timer.Time = 0
	end
end)

return Timer