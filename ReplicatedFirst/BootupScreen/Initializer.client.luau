local BootupScreen = script.Parent

local Players = game.Players
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer.PlayerGui

script.Parent.Video.TimePosition = 0
BootupScreen.Parent = PlayerGui
