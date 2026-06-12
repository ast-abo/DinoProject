--[[
    Usage:
        local Tween = TweenService(Initial, Target, Speed)

        -- Call Update in a loop or hearbeat function
        Rotation = Tween:Update(DeltaTime)
]]

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

type self = {
	Update: (self: {}, DeltaTime: number) -> (never),
	SetSpeed: (self: {}, NewSpeed: number) -> (never),
	SetTarget: (self: {}, NewTarget: number | CFrame) -> (never),
	Target: number | CFrame,
	Initial: number | CFrame,
	Value: number | CFrame,
	Speed: number,
	Id: string
}

type CustomTweenService = {
	new: (Id: string, Speed: number, Initial: number, Target: number) -> (self),
	get: (Id: string) -> (self)
}

local TweenService: CustomTweenService = {}
TweenService.__index = TweenService

local Cache = {}

function TweenService.new(Id: string, Speed: number, Initial: number, Target: number): self
	assert(typeof(Id) == "string", "Invalid Id")
	assert(typeof(Speed) == "number", "Invalid Speed")
	assert(Target, "Invalid Target")
	assert(Initial, "Invalid Initial")
	local self: self = {}
	
	self.Id = Id
	self.Target = Target
	self.Initial = Initial
	self.Speed = Speed
	self.Value = Initial
	self._TweenFunction = require(game.ReplicatedStorage.Modules.TweenServiceComponents[typeof(self.Initial).."Tween"]).new(self)
	
	Cache[Id] = self
	
	return setmetatable(self, TweenService)
end

function TweenService.get(Id: string): self
	while not Cache[Id] do
		task.wait(0.1)
		warn("Tween Not Found")
	end

	return Cache[Id]
end

function TweenService:Update(DeltaTime : number): any
	local self: self = self
	
	assert(DeltaTime ~= nil and typeof(DeltaTime) == "number", "Invalid DeltaTime")

	self._TweenFunction:Update(DeltaTime)
	return self.Value
end

function TweenService:SetSpeed(NewSpeed: number): never
	local self: self = self
	assert(typeof(NewSpeed) == "number" and NewSpeed ~= nil, "Invalid Speed")
	
	self.Speed = NewSpeed
end

function TweenService:SetTarget(NewTarget : number | CFrame): never
	local self: self = self
	assert(NewTarget ~= nil, "Invalid Target")
	
	self.Target = NewTarget
end

return TweenService

