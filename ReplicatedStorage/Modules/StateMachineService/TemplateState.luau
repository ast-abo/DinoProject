local BaseState = require("./BaseState")

local TemplateState = setmetatable({}, BaseState)
TemplateState.__index = TemplateState

function TemplateState.new(Parent, Dependencies, Shared)
	-- nil is enum
	local self = BaseState.new(nil, Parent, Dependencies, Shared)
	setmetatable(self, TemplateState)

	return self
end

function TemplateState:HandleInput(Input: string | InputObject | Enum.HumanoidStateType)

end

function TemplateState:Update(DeltaTime: number)
	
end

function TemplateState:Enter(OldState)

	return true
end

function TemplateState:Exit(NewState)

	return true
end

return TemplateState
