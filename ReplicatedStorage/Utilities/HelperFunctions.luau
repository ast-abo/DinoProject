local UserInputService = game:GetService("UserInputService")

local HelperFunctions = {}

local MovementKeys = {
	Enum.KeyCode.W,
	Enum.KeyCode.A,
	Enum.KeyCode.S,
	Enum.KeyCode.D,
}

function HelperFunctions:AnyWASDKeyDown()
	return UserInputService:IsKeyDown(Enum.KeyCode.W) 
		or UserInputService:IsKeyDown(Enum.KeyCode.A)
		or UserInputService:IsKeyDown(Enum.KeyCode.S)
		or UserInputService:IsKeyDown(Enum.KeyCode.D)
end

function HelperFunctions:IsWASD(Key)
	return table.find(MovementKeys, Key)
end

return HelperFunctions
