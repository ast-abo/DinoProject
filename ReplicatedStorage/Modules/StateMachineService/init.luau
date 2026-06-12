--[[
Can Add Janitor for cleanup. Pass Janitor module through in dependency table
]]

local RunService = game:GetService("RunService")

local Janitor = require("../Modules/Janitor")
local Types = require("../Data/Types/StateMachineTypes")

local DebugClient = true
local DebugServer = true
local DebugStateMachines = {
	--"CombatStateMachine",
	--"MovementStateMachine",
	"MainMenu",
	"TeamStateMachine",
	--"Inventory"
}

type StateMachineService = {
	new: (
		Context: {
			Id: string,
			Initial: string,
			StateFolder: Folder,
			Dependencies: {},
			Shared: {}
		}
	) -> (StateMachine),
}
type StateMachine = Types.StateMachine
type State = Types.State

local StateMachineService: StateMachineService = {}
StateMachineService.__index = StateMachineService

function StateMachineService.new(Config)
	local self: StateMachine = setmetatable({}, StateMachineService)
	-- Keep dependencies because without it child states could not get access to dependencies
	self.Dependencies = Config.Dependencies
	self.CurrentState = Config.Initial
	self.StateFolder = Config.StateFolder
	self.Shared = Config.Shared
	self.Parent = Config.Parent
	self.Id = Config.Id

	self.States = {}
	
	self._IsProcessingQueue = false
	self._StateQueue = {}
	
	self.Dependencies.Janitor = Janitor.new()
	
	return self
end

function StateMachineService:Init(): never
	local RequiredStates = {}

	for _, State: ModuleScript in self.StateFolder:GetChildren() do
		if not State:IsA("ModuleScript") then
			continue
		end
		
		local Success, Error = pcall(function()
			local RequiredState = require(State).new(self, self.Dependencies, self.Shared)
			
			RequiredStates[RequiredState.Enum] = RequiredState
		end)
		
		if not Success then
			warn(`❌ Failed to require state {State.Name}: {Error}`)
			continue
		end
	end

	self.States = RequiredStates
	
	local Success, Error = pcall(function()
		self.CurrentState = self.States[self.CurrentState]
		self.CurrentState:Enter()
	end)
	
	if not Success then
		warn(`❌ Failed To Enter Inital State: {Error}`)
	end
	
	if DebugClient and RunService:IsClient() and table.find(DebugStateMachines, self.Id) then
		print(`✅ {self.Id} initalized`)
	elseif DebugServer and RunService:IsServer() and table.find(DebugStateMachines, self.Id) then
		print(`✅ {self.Id} initalized for {self.Shared.Name}`)
	end
end


function StateMachineService:_Queue()
	if self._IsProcessingQueue then return end
	self._IsProcessingQueue = true

	while #self._StateQueue > 0 do
		local NextStateEnum = table.remove(self._StateQueue, 1)
		self:_Transition(NextStateEnum)
	end

	self._IsProcessingQueue = false
end

function StateMachineService:SetState(StateEnum: string): never
	if not self.States[StateEnum] then
		return --warn("Invalid state requested: " .. StateEnum)
	end

	table.insert(self._StateQueue, StateEnum)
	task.spawn(function()
		self:_Queue()
	end)
end

function StateMachineService:_Transition(StateEnum: string): never
	local NewState: State = self.States[StateEnum]
	local OldState: State = self.CurrentState

	if not NewState or NewState == OldState then
		return
	end

	-- Exit old state
	if not self.CurrentState:Exit(NewState) then
		return
	end

	-- Enter new state
	if not NewState:Enter(OldState) then
		return
	end

	if DebugClient and RunService:IsClient() and table.find(DebugStateMachines, self.Id) then
		print(`Entered {NewState.Enum}`)
	elseif DebugServer and RunService:IsServer() and table.find(DebugStateMachines, self.Id) then
		print(`{self.Shared.Character.Name} entered {string.lower(NewState.Enum)}`)
	end

	self.CurrentState = NewState
end

function StateMachineService:GetState()
	return self.CurrentState.Enum
end

function StateMachineService:HandleInput(Input: InputObject | Enum.HumanoidStateType | string): never
	if not self.CurrentState then
		return warn("No Current State")
	end
	
	if type(self.CurrentState) == "string" then
		return warn("Not initialized")
	end
	
	local NewStateEnum = self.CurrentState:HandleInput(Input)

	self:SetState(NewStateEnum)
end

function StateMachineService:Update(DeltaTime: number): never
	local self: StateMachine = self

	if not self.CurrentState then
		--warn("No Current State")
		return
	end
	
	if typeof(self.CurrentState) == "string" then
		--warn("Current State Is A String!")
		return
	end

	self.CurrentState:Update(DeltaTime)
end

return StateMachineService
