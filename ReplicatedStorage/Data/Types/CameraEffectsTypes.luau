export type CameraEffects = {
	Subject: BasePart?,
	Connections: {
		TiltToMouse: RBXScriptConnection?,
	},

	SetSubject: (self: CameraEffects, Subject: BasePart) -> (),
	EnableTiltToMouse: (self: CameraEffects) -> (),
	DisableTiltToMouse: (self: CameraEffects) -> (),
	SetCameraToCharacter: (self: CameraEffects) -> (),
}

return {}
