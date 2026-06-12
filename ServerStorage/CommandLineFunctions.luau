-- Reparent with same position
function ReparentGuiElement()
	local Parent = game:GetService("StarterGui").TeamScreen.Back
	local Guis = {
		game:GetService("StarterGui").TeamScreen.Back.Deco3,

	}

	for _, Gui in Guis do
		local ParentAbsPos = Parent.AbsolutePosition
		local ParentAbsSize = Parent.AbsoluteSize

		local camera = workspace.CurrentCamera
		-- Get the current screen resolution in pixels
		local screenWidth = camera.ViewportSize.X
		local screenHeight = camera.ViewportSize.Y


		local OldAPos = Gui.AbsolutePosition
		local OldASize = Gui.AbsoluteSize
		local OldPos = Gui.Position
		local OldSize = Gui.Size

		Gui.Parent = Parent


		local DesiredSize = OldASize/ParentAbsSize

		Gui.Size = UDim2.new(DesiredSize.X, 0, DesiredSize.Y, 0)

		local DesiredPos = (OldAPos - ParentAbsPos)/ParentAbsSize

		Gui.Position = UDim2.new(DesiredPos.X, 0, DesiredPos.Y, 0)
	end
end

function NegativeToPositiveSizeAndPosition(Target: GuiObject)
	local Camera = Workspace.CurrentCamera

	local ScreenSize = Camera.ViewportSize
	local ScreenWidth = ScreenSize.X
	local ScreenHeight = ScreenSize.Y
	
	local SizeOffsetX = Target.Size.X.Scale * ScreenWidth
	local SizeOffsetY = Target.Size.Y.Scale * ScreenHeight
	local PositionOffsetX = Target.Position.X.Scale * ScreenWidth
	local PositionOffsetY = Target.Position.Y.Scale * ScreenHeight
	
	if PositionOffsetX > 0 and PositionOffsetY > 0  then
		local NewPositionScaleX = (PositionOffsetX + SizeOffsetX)/ScreenWidth
		local NewPositionScaleY = (PositionOffsetY + SizeOffsetY)/ScreenHeight
		local NewSizeScaleX = math.abs(SizeOffsetX/ScreenWidth)
		local NewSizeScaleY = math.abs(SizeOffsetY/ScreenHeight)
		
		local NewSize = UDim2.fromScale(NewSizeScaleX, NewSizeScaleY)
		local NewPosition = UDim2.fromScale(NewPositionScaleX, NewPositionScaleY)
		
		Target.Position = NewPosition
		Target.Size = NewSize
	end
end

NegativeToPositiveSizeAndPosition(game.StarterGui.SettingsScreen.Settings.Music.Background)

return {}


---

