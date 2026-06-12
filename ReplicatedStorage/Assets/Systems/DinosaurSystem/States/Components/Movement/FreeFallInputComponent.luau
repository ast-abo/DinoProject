local UserInputService = game:GetService("UserInputService")

local function FreeFallInputComponent(State, Input: InputObject | Enum.HumanoidStateType)
	if Input == Enum.HumanoidStateType.FreeFall then
		return State.Parent.States.FreeFall
	end
end

return FreeFallInputComponent