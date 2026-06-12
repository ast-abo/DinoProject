local UserInputService = game:GetService("UserInputService")


local function SitInputComponent(State, Input: InputObject | Enum.HumanoidStateType)
	if Input.KeyCode == Enum.KeyCode.V
		and Input.UserInputState == Enum.UserInputState.Begin
		and State.Shared.Configuration.CurrentWalkSpeed == 0
	then
		return State.Parent.States.Sit
	end
end

return SitInputComponent