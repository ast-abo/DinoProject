local TweenHelper = require("../Internal/TweenHelper")

local GuiAPI = {}

function GuiAPI:_Init(Shared, Dependencies)
	self.Shared = Shared
	self.Dependencies = Dependencies
	
	self.StateMachine = self.Dependencies.StateMachineService.new(
		"GuiStateMachine",
		"Bootup",
		Dependencies.StateFolder,
		Dependencies,
		Shared,
		self
	)
	self.Dependencies.TweenHelper = TweenHelper
end

function GuiAPI:SetState(StateEnum)
	self.StateMachine:SetState(StateEnum)
end

function GuiAPI:Update(DeltaTime)
	self.StateMachine:Update(DeltaTime)
end


function GuiAPI:DisableMenuCam()
	--self.MenuCam:Disconnect()
end


function GuiAPI:RequestSpawn()
	
end

function GuiAPI:UpdateTeamCount()
	
end

return GuiAPI