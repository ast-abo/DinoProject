--local Giga = game.ReplicatedStorage.Assets.Dinosaurs.Giga
--local AllSounds = Giga.Model.HumanoidRootPart.AllSounds
local Animations = game.ReplicatedStorage.Assets.Animations.Gigantosaurus

return {
	MaxCount = 2,
	Animations = Animations,
	MaxSlope = 40,
	IsSpawned = false,
	
	DefaultWalkSpeed = 14,
	MinimumWalkSpeed = 0,
	RunWalkSpeed = 32,
	CrouchWalkSpeed = 6,
	BackWalkSpeed = 6,
	BackCrouchWalkSpeed = 4,

	WalkAnimationSpeed = 1.1,
	RunAnimationSpeed = 1,

	WalkAnimFadeIn = 1,
	IdleAnimFadeIn = 1,
	RunAnimFadeIn = 1,
	MaxFadeOut = 1,
	MinFadeOut = 0.5,

	WalkMaxTilt = math.rad(7),
	CrouchMaxTilt = math.rad(5),
	RunMaxTilt = math.rad(10),
	WalkSpeedTweenSpeed = 30,

	WideAngularSpeed = 50,--1.3,
	NarrowAngularSpeed = 90,
	StrafeAngularSpeed = 30,
	
	XRotationSpeed = 70,
	YRotationSpeed = 10,
	ZRotationSpeed = 70,

	CameraMaxZoomDistance = 60,
	CameraMinZoomDistance = 10,

	StaminaRecoveryRate = 1,
	MaxStamina = 100,
	MaxHunger = 100,
	MaxThirst = 100,

	JumpAllowed = false,

	-- Dynamic Variables --
	CurrentWalkSpeed = 0,
	CurrentAngularSpeed = 0,

	XRotation = CFrame.fromOrientation(0, 0, 0),
	YRotation = CFrame.fromOrientation(0, 0, 0),
	ZRotation = CFrame.fromOrientation(0, 0, 0),
	
	Id = "Gigantosaurus",
	Class = "S",
	Description = "A colossal and fearsome terrestrial predator, the Giganotosaurus dominates vast open plains. Longer than the Tyrannosaurus, it relies on its power, speed, and endurance to bring down large prey. Its mere presence is enough to impose the law of the strongest across its territory.",
	
	Skins = {
		-- Rewrite this so that id is the index... [Default] = {Image = rbxId}
		{
			Id = "Default",
			Image = "rbxassetid://97656749127505"
		},
		{
			Id = "Test",
			Image = ""
		}
	},
	
	IsGamepass = false,
	IsNew = false,

	AbilityConfigurations = {
		["Ability1"] = {
			Module = "AttackComposer",
			Name = "Head Butt",
			Mixins = {
				"KnockBackMixin",
				"DamageMixin"
			},
			Size = Vector3.new(10, 15, 10),
			Offset = Vector3.new(0, -5, 0),
			Position = "Mouth",
			--Animation = Animations["Head Butt"],
			--Audio = AllSounds.Bite1SFX,
			VFX = "",
			KeyCode = Enum.KeyCode.Q,
			Damage = 5
		},
		["Ability2"] = {
			Module = "AttackComposer",
			Name = "Bite",
			Mixins = {
				"DamageMixin",
				"BleedMixin"
			},
			Size = Vector3.new(10, 15, 10),
			Offset = Vector3.new(0, -5, 0),
			Position = "Mouth",
			--Animation = Animations["Bite1"],
			--Audio = AllSounds.Bite2SFX,
			VFX = "",
			KeyCode = Enum.KeyCode.E,
			Damage = 30,
			BleedDamage = 5,
			BleedIntervals = 1,
			BleedTime = 10
		},
		["Ability3"] = {
			Module = "AttackComposer",
			Name = "TailSwipe",
			Mixins = {
				"DamageMixin",
				"BleedMixin"
			},
			Size = Vector3.new(10, 15, 10),
			Offset = Vector3.new(0, -5, 0),
			Position = "Mouth",
			--Animation = Animations["Bite1"],
			--Audio = AllSounds.Bite2SFX,
			VFX = "",
			KeyCode = Enum.KeyCode.Y,
		},
		["Ability4"] = {
			Module = "RoarComposer",
			Name = "Roar1",
			--Animation = Animations["Roar 1"],
			SoundId = "rbxassetid://111614296099831",
			KeyCode = Enum.KeyCode.R,
		},
		["Ability5"] = {
			Module = "RoarComposer",
			Name = "Roar2",
			--Animation = Animations["Roar 2"],
			SoundId = "rbxassetid://109841415526465",
			KeyCode = Enum.KeyCode.F,
		}
	}
}
