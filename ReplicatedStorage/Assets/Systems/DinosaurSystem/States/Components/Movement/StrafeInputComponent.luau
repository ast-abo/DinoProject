local UserInputService = game:GetService("UserInputService")

local HelperFunctions = require(game.ReplicatedStorage.Utilities.HelperFunctions)

local function StrafeInputComponent(State, Input: InputObject | Enum.HumanoidStateType)
	if Input.KeyCode == Enum.KeyCode.X 
		and Input.UserInputState == Enum.UserInputState.Begin
		and not UserInputService:IsKeyDown(Enum.KeyCode.W)
		and HelperFunctions:AnyWASDKeyDown() then
		return State.Parent.States.Strafe

	elseif UserInputService:IsKeyDown(Enum.KeyCode.X) 
		and HelperFunctions:IsWASD(Input.KeyCode)
		and Input.UserInputState == Enum.UserInputState.Begin
		and Input.KeyCode ~= Enum.KeyCode.W then
		return State.Parent.States.Strafe
	end
end

return StrafeInputComponent