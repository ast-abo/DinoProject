local RunService = game:GetService("RunService")

local Debounce = {}
Debounce.__index = Debounce
local Cache = {}

function Debounce.new(Time: number, Id: string?)
	local self = setmetatable({}, Debounce)
	
	self.Time = Time
	self.RemainingTime = self.Time
	self.Active = false
	
	Cache[self] = self
	return self
end

function Debounce.get(Id)
	return Cache[Id]
end

function Debounce:SetTime(Time: number)
	self.RemainingTime = Time
end

function Debounce:AddTime(Time: number)
	self.RemainingTime += Time
end

function Debounce:RemoveTime(Time: number)
	self.RemainingTime -= Time
end

function Debounce:IsActive()
	return self.Active
end

function Debounce:Start()
	self.RemainingTime = self.Time
	self.Active = true
end

RunService.Heartbeat:Connect(function(DeltaTime)
	for _, Debounce in Cache do
		if not Debounce.Active then
			return
		end
		
		Debounce.RemainingTime -= DeltaTime
		
		if Debounce.RemainingTime > 0 then
			return
		end
		
		Debounce.Active = false
		Debounce.RemainingTime = 0
	end
end)

return Debounce