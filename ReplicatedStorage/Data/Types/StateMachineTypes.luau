export type StateModule = {
	new: () -> (State),
}

export type State = {
	Enum: string,
	Parent: StateMachine
}

export type StateMachine = {
	HandleInput: (self: {}, Input: State | InputObject) -> (never),
	SetState: (self: {}, State: string) -> (never),
	GetState: (self: {}) -> (State),
	Init: (self: {}) -> (never),
	Update: (self: {}, DeltaTime: number) -> (never),
	Id: string,
	Parent: Instance,
	States: {
		[string]: State
	}
}

return {}
