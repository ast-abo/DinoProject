-- Services --
local RunService = game:GetService("RunService")

local LocalPlayer = game.Players.LocalPlayer

local LocalCamera = workspace.CurrentCamera
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart: Part = Character:WaitForChild("HumanoidRootPart")
local Anims = require(game.ReplicatedStorage.Modules.Anims)


-- Modifiers -- 
local Debounce = false

-- Auxillary --

-- Main Functions

--------------------------------------------------------------------------
-- HeadMovement --

Anims.LookUp:Play(0.4, 0, 1)
Anims.LookDown:Play(0.4, 0, 1)
Anims.LookLeft:Play(0.4, 0, 1)
Anims.LookRight:Play(0.4, 0, 1)

local function Adjust()
	local RootCF = HumanoidRootPart.CFrame
	local LookP = RootCF:ToObjectSpace(LocalCamera.CFrame).LookVector
	
	local Right = math.abs((LookP.X+1)/2)--*1.1
	local Left = (1 - Right)--*1.1
	local Up = math.abs((LookP.Y+1)/2)--*1.1
	local Down = (1 - Up)--*1.1
	if Left >= 0.5 then
		Left += 0.1
		Right -= 0.1
	else	
		Left -= 0.1
		Right += 0.1
	end
	if Up >= 0.5 then
		Up += 0.1
		Down -= 0.1
	else	
		Up -= 0.1
		Down += 0.1
	end

	Anims.LookUp:Play(0.1, Up, 2)
	Anims.LookDown:Play(0.1, Down, 2)
	Anims.LookLeft:Play(0.1, Left, 2)
	Anims.LookRight:Play(0.1, Right, 2)
end

RunService.Heartbeat:Connect(function()
	Adjust()
end)


LocalPlayer.CharacterAdded:Connect(function(Character)
	LocalCamera = workspace.CurrentCamera
	
	Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
	HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
	
	Anims.LookUp:Play(0.4, 0, 1)
	Anims.LookDown:Play(0.4, 0, 1)
	Anims.LookLeft:Play(0.4, 0, 1)
	Anims.LookRight:Play(0.4, 0, 1)
end)