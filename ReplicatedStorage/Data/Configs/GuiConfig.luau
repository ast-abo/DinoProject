local Runservice = game:GetService("RunService")

const GuiEnums = require("../Enums/GuiEnums")
const TransitionButtonTime = 0.15
const HighlightTime = 0.1
const TransitionTime = 1

const GuiConfig = {
	Skip = {
		-- Skip transition time between each state
		Transitions = false,
		
		-- Allow gui init to transition states automatically
		States = true
	},
	
	-- Time it takes for transition fade animations to play
	TransitionTime = TransitionTime,
	
	-- Time it takes for highlight animations to play
	HighlightTime = HighlightTime,
	
	-- Time it takes for transition button animations to play when activated
	TransitionButtonTime = TransitionButtonTime,

	ConnectionDelayTime = 0.2,
	TransitionDelayTime = 0.005,
	TransitionButtonResetDelay = 0.4,

	TransitionButtonCooldown = 1,
	WarningCooldown = 3,

	Tweens = {
		TextHighlight = {
			TweenInformation =  TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {TextColor3 = Color3.fromRGB(0, 255, 255)},
		},
		TextUnhighlight = {
			TweenInformation =  TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {TextColor3 = Color3.fromRGB(0, 120, 120)},
		},
		RedTextHighlight = {
			TweenInformation =  TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {TextColor3 = Color3.fromRGB(255, 0, 0)},
		},
		RedTextUnhighlight = {
			TweenInformation =  TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {TextColor3 = Color3.fromRGB(120, 0, 0)},
		},
		GreenTextHighlight = {
			TweenInformation =  TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {TextColor3 = Color3.fromRGB(0, 255, 0)},
		},
		GreenTextUnhighlight = {
			TweenInformation =  TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {TextColor3 = Color3.fromRGB(0, 120, 0)},
		},
		YellowTextHighlight = {
			TweenInformation =  TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {TextColor3 = Color3.fromRGB(255, 255, 0)},
		},
		YellowTextUnhighlight = {
			TweenInformation =  TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {TextColor3 = Color3.fromRGB(120, 120, 0)},
		},
		ImageHighlight = {
			TweenInformation =  TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {ImageColor3 = Color3.fromRGB(0, 255, 255)},
		},
		ImageUnhighlight = {
			TweenInformation =  TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {ImageColor3 = Color3.fromRGB(120, 120, 120)},
		},
		IconExpand = {
			TweenInformation =  TweenInfo.new(HighlightTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {Size = UDim2.new(0.005, 0, 0.012, 0)}
		},
		IconShrink = {
			TweenInformation =  TweenInfo.new(HighlightTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {Size = UDim2.new(0.005, 0, 0, 0)}
		},
		DinosaurIconExpand = {
			TweenInformation =  TweenInfo.new(HighlightTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {Size = UDim2.new(0.029, 0, 0.19, 0)}
		},
		DinosaurIconShrink = {
			TweenInformation =  TweenInfo.new(HighlightTime, Enum.EasingStyle.Sine, Enum.EasingDirection.In),
			PropertyTable = {Size = UDim2.new(0.029, 0, 0, 0)}
		},
		FadeToOpaque = {
			TweenInformation = TweenInfo.new(TransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
			PropertyTable = {BackgroundTransparency = 0},
		},
		FadeToTransparent = {
			TweenInformation = TweenInfo.new(TransitionTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
			PropertyTable = {BackgroundTransparency = 1},
		},
		TransitionButtonActivated = {
			TweenInformation = TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true),
			PropertyTable = {Size = UDim2.new(0.1, 0, 0.1, 0)},
		},
		TransitionButtonTextActivated = {
			TweenInformation = TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true),
			PropertyTable = {TextColor3 = Color3.fromRGB(0, 153, 153)},
		},
		TransitionButtonExpand = {
			TweenInformation = TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
			PropertyTable = {Size = UDim2.new(0.11, 0, 0.11, 0)},
		},
		TransitionButtonShrink = {
			TweenInformation = TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
			PropertyTable = {Size = UDim2.new(0.096, 0, 0.083, 0)},
		},
		WarningButtonActivated = {
			TweenInformation = TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true),
			PropertyTable = {Size = UDim2.new(0.1, 0, 0.1, 0)},
		},
		WarningButtonTextActivated = {
			TweenInformation = TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true),
			PropertyTable = {TextColor3 = Color3.fromRGB(0, 153, 153)},
		},
		WarningButtonExpand = {
			TweenInformation = TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
			PropertyTable = {Size = UDim2.new(0.1, 0, 0.048, 0)},
		},
		WarningButtonShrink = {
			TweenInformation = TweenInfo.new(TransitionButtonTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
			PropertyTable = {Size = UDim2.new(0.09, 0, 0.038, 0)},
		},
		MouseMediumSizeTween = {
			TweenInformation = TweenInfo.new(0.05, Enum.EasingStyle.Back, Enum.EasingDirection.InOut),
			PropertyTable = {Size = UDim2.new(0, 30, 0, 30)}
		},
		MouseLargeSizeTween = {
			TweenInformation = TweenInfo.new(0.05, Enum.EasingStyle.Back, Enum.EasingDirection.InOut),
			PropertyTable = {Size = UDim2.new(0, 45, 0, 45)}
		},
		MouseActivated = {
			TweenInformation = TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, true),
			PropertyTable = {Size = UDim2.new(0, 20, 0, 20)}
		},
		TextSlidingTween = {
			IsForwards = true,
			SlidingSpeed = 0.1
		}
	},
}

if GuiConfig.Skip.Transitions and Runservice:IsStudio() then
	GuiConfig.TransitionTime = 0.1
end

return table.freeze(GuiConfig)