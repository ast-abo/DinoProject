local BaseState = {}
BaseState.__index = BaseState

function BaseState.new(EnumValue, Parent, Dependencies, Shared)
	local self = setmetatable({}, BaseState)

	self.Enum = EnumValue
	self.Parent = Parent
	self.Dependencies = Dependencies
	self.Shared = Shared

	return self
end

function BaseState:Enter()
	-- Override in child state
	print("Missing Enter Function")
end

function BaseState:Exit()
	-- Override in child state
	
	print("Missing Exit Function")
	return true
end

function BaseState:Update(dt)
	-- Override in child state
	
	print("Missing Update Function")
end

return BaseState
