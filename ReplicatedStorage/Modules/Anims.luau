local LocalPlayer = game.Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")::Humanoid
local Animator: Animator = Humanoid:WaitForChild("Animator")

local Configuration = require(game.ReplicatedStorage.Data.Configs.Dinosaurs[Character:GetAttribute("Id")])

--local Configuration: ConfigurationType.self = require(game.ReplicatedStorage.DinosaurAssets[character:GetAttribute("Id")].Configuration)

local AnimationService = {}

AnimationService.IdleAnim = Animator:LoadAnimation(Configuration.Animations["Idle"]) :: AnimationTrack

AnimationService.WalkAnim = Animator:LoadAnimation(Configuration.Animations["Walk"]) :: AnimationTrack

AnimationService.WalkBackAnim = Animator:LoadAnimation(Configuration.Animations["WalkBack"]) :: AnimationTrack

AnimationService.SwimIdle = Animator:LoadAnimation(Configuration.Animations["Swim Idle"]) :: AnimationTrack
AnimationService.SwimMove = Animator:LoadAnimation(Configuration.Animations["Swim Move"]) :: AnimationTrack

AnimationService.CrouchIdle = Animator:LoadAnimation(Configuration.Animations["Crouch Idle"]) :: AnimationTrack
AnimationService.CrouchWalk = Animator:LoadAnimation(Configuration.Animations["Crouch Walk"]) :: AnimationTrack

AnimationService.SitStart = Animator:LoadAnimation(Configuration.Animations["SitStart"]) :: AnimationTrack
AnimationService.SitIdle = Animator:LoadAnimation(Configuration.Animations["SitIdle"]) :: AnimationTrack
AnimationService.SitEnd = Animator:LoadAnimation(Configuration.Animations["SitEnd"]) :: AnimationTrack

AnimationService.RunAnim = Animator:LoadAnimation(Configuration.Animations["Run"]) :: AnimationTrack

AnimationService.LeftTurn = Animator:LoadAnimation(Configuration.Animations["LeftTurn"]) :: AnimationTrack
AnimationService.RightTurn = Animator:LoadAnimation(Configuration.Animations["RightTurn"]) :: AnimationTrack

AnimationService.StrafeLeftAnim = Animator:LoadAnimation(Configuration.Animations["StrafeLeft"]) :: AnimationTrack
AnimationService.StrafeRightAnim = Animator:LoadAnimation(Configuration.Animations["StrafeRight"]) :: AnimationTrack

AnimationService.LookLeft = Animator:LoadAnimation(Configuration.Animations["LookLeft"]) :: AnimationTrack
AnimationService.LookRight = Animator:LoadAnimation(Configuration.Animations["LookRight"]) :: AnimationTrack
AnimationService.LookUp = Animator:LoadAnimation(Configuration.Animations["LookUp"]) :: AnimationTrack
AnimationService.LookDown = Animator:LoadAnimation(Configuration.Animations["LookDown"]) :: AnimationTrack

function AnimationService:ReloadAnimations()
	Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
	Humanoid = Character:WaitForChild("Humanoid")::Humanoid
	Animator = Humanoid:WaitForChild("Animator")

	AnimationService.IdleAnim = Animator:LoadAnimation(Configuration.Animations["Idle"]) :: AnimationTrack

	AnimationService.WalkAnim = Animator:LoadAnimation(Configuration.Animations["Walk"]) :: AnimationTrack

	AnimationService.WalkBackAnim = Animator:LoadAnimation(Configuration.Animations["WalkBack"]) :: AnimationTrack

	AnimationService.SwimIdle = Animator:LoadAnimation(Configuration.Animations["Swim Idle"]) :: AnimationTrack
	AnimationService.SwimMove = Animator:LoadAnimation(Configuration.Animations["Swim Move"]) :: AnimationTrack

	AnimationService.CrouchIdle = Animator:LoadAnimation(Configuration.Animations["Crouch Idle"]) :: AnimationTrack
	AnimationService.CrouchWalk = Animator:LoadAnimation(Configuration.Animations["Crouch Walk"]) :: AnimationTrack

	AnimationService.SitStart = Animator:LoadAnimation(Configuration.Animations["SitStart"]) :: AnimationTrack
	AnimationService.SitIdle = Animator:LoadAnimation(Configuration.Animations["SitIdle"]) :: AnimationTrack
	AnimationService.SitEnd = Animator:LoadAnimation(Configuration.Animations["SitEnd"]) :: AnimationTrack

	AnimationService.RunAnim = Animator:LoadAnimation(Configuration.Animations["Run"]) :: AnimationTrack

	AnimationService.LeftTurn = Animator:LoadAnimation(Configuration.Animations["LeftTurn"]) :: AnimationTrack
	AnimationService.RightTurn = Animator:LoadAnimation(Configuration.Animations["RightTurn"]) :: AnimationTrack

	AnimationService.StrafeLeftAnim = Animator:LoadAnimation(Configuration.Animations["StrafeLeft"]) :: AnimationTrack
	AnimationService.StrafeRightAnim = Animator:LoadAnimation(Configuration.Animations["StrafeRight"]) :: AnimationTrack
	
	AnimationService.LookLeft = Animator:LoadAnimation(Configuration.Animations["LookLeft"]) :: AnimationTrack
	AnimationService.LookRight = Animator:LoadAnimation(Configuration.Animations["LookRight"]) :: AnimationTrack
	AnimationService.LookUp = Animator:LoadAnimation(Configuration.Animations["LookUp"]) :: AnimationTrack
	AnimationService.LookDown = Animator:LoadAnimation(Configuration.Animations["LookDown"]) :: AnimationTrack
end

return AnimationService
