local GuiConfig = require(game.ReplicatedStorage.Data.Configs.GuiConfig)
local TweenService = game:GetService("TweenService")

local TweenHelper = {}

function TweenHelper:TransitionButtonEnter(Target)
	local TransitionButtonExpand = TweenService:Create(Target, GuiConfig.Tweens.TransitionButtonExpand.TweenInformation,
		GuiConfig.Tweens.TransitionButtonExpand.PropertyTable)
	TransitionButtonExpand:Play()

	local TextHighlight = TweenService:Create(Target.Label, GuiConfig.Tweens.TextHighlight.TweenInformation,
		GuiConfig.Tweens.TextHighlight.PropertyTable)
	TextHighlight:Play()
end

function TweenHelper:TransitionButtonLeave(Target)
	local TransitionButtonShrink = TweenService:Create(Target, GuiConfig.Tweens.TransitionButtonShrink.TweenInformation,
		GuiConfig.Tweens.TransitionButtonShrink.PropertyTable)
	TransitionButtonShrink:Play()

	local TextUnhighlight = TweenService:Create(Target.Label, GuiConfig.Tweens.TextUnhighlight.TweenInformation,
		GuiConfig.Tweens.TextUnhighlight.PropertyTable)
	TextUnhighlight:Play()
end

function TweenHelper:TextHighlight(Target)
	local TextHighlight = TweenService:Create(Target, GuiConfig.Tweens.TextHighlight.TweenInformation,
		GuiConfig.Tweens.TextHighlight.PropertyTable)
	TextHighlight:Play()
end

function TweenHelper:TextUnhighlight(Target)
	local TextHighlight = TweenService:Create(Target, GuiConfig.Tweens.TextUnhighlight.TweenInformation,
		GuiConfig.Tweens.TextUnhighlight.PropertyTable)
	TextHighlight:Play()
end

function TweenHelper:IconShrink(Target, PropertyTable: {}?)
	local PropertyTable = PropertyTable or GuiConfig.Tweens.IconShrink.PropertyTable
	local IconShrink = TweenService:Create(Target, GuiConfig.Tweens.IconShrink.TweenInformation,
		PropertyTable)
	IconShrink:Play()
end

function TweenHelper:IconExpand(Target, PropertyTable: {}?)
	local PropertyTable = PropertyTable or GuiConfig.Tweens.IconExpand.PropertyTable
	local IconShrink = TweenService:Create(Target, GuiConfig.Tweens.IconExpand.TweenInformation,
		PropertyTable)
	IconShrink:Play()
end

function TweenHelper:TransitionButtonActivated(Target)
	local TransitionButtonActivated = TweenService:Create(Target, GuiConfig.Tweens.TransitionButtonActivated.TweenInformation,
		GuiConfig.Tweens.TransitionButtonActivated.PropertyTable)
	TransitionButtonActivated:Play()
	
	local TransitionButtonTextActivated = TweenService:Create(Target.Label, GuiConfig.Tweens.TransitionButtonTextActivated.TweenInformation,
		GuiConfig.Tweens.TransitionButtonTextActivated.PropertyTable)
	TransitionButtonTextActivated:Play()
end

return TweenHelper
