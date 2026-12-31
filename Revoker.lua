---====== Prevent from spawning at door 50 or 100 ======---
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameData = ReplicatedStorage:FindFirstChild("GameData")
local LatestRoom = GameData and GameData:FindFirstChild("LatestRoom") :: IntValue?

if not LatestRoom or (LatestRoom.Value ~= 50 and LatestRoom.Value ~= 100) then

	---====== Load spawner ======---
	local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()

	---====== Create entity ======---
	local EntityConfig = {
		Model = "rbxassetid://14101276513",
		CustomName = "Revoker",
		Speed = 70,
		DelayTime = 5,
		HeightOffset = 1,
		BackwardsMovement = true,
		Rebounding = {
			Enabled = false,
			Min = 1,
			Max = 1,
			Delay = 0,
		},
		FlickerLights = { false, 0 },
		BreakLights = true,
		CamShake = { true, { 1.5, 20, 0.1, 1 }, 100 },
		CanKill = true,
		KillRange = 40,
		Jumpscare = {
			true,
			{
				Image1 = "rbxassetid://0",
				Image2 = "rbxassetid://14101161259",
				Sound1 = { "0", { Volume = 1 } },
				Sound2 = { "18459521002", { Volume = 2 } },
				Tease = { false, Min = 0, Max = 0 },
				Flashing = { true, Color3.fromRGB(0, 0, 255) },
				Shake = true,
			},
		},
		CustomDialog = {
			"You died to who you call Revoker",
			"When the lights turn blue...",
			"Hide immediately!",
			"Good luck"
		},
	}

	---====== Safe check ======---
	local entity = Spawner.createEntity(EntityConfig)
	if not entity then
		warn("Failed to create entity")
		return
	end

	---====== Debug ======---
	local TweenService = game:GetService("TweenService")
	local Lighting = game:GetService("Lighting")

	entity.Debug.OnEntitySpawned = function()
		local cue = Instance.new("Sound")
		cue.Parent = workspace
		cue.SoundId = "rbxassetid://4288784832"
		cue.Volume = 4
		cue.PlaybackSpeed = 1
		cue:Play()
		cue.Ended:Connect(function()
			cue:Destroy()
		end)

		local mainCC = Lighting:FindFirstChild("MainColorCorrection") :: ColorCorrectionEffect?
		if mainCC then
			mainCC.TintColor = Color3.fromRGB(255, 255, 255)
			mainCC.Contrast = 0.3
			TweenService:Create(mainCC, TweenInfo.new(2.5), { Contrast = 0 }):Play()
			TweenService:Create(mainCC, TweenInfo.new(5), { TintColor = Color3.fromRGB(3, 98, 252) }):Play()
		end
	end

	entity.Debug.OnEntityStartMoving = function()
		print("Entity has started moving!")
	end

	entity.Debug.OnEntityEnteredRoom = function(room)
		print("Entity has entered room!")
	end

	entity.Debug.OnEntityFinishedRebound = function()
		print("Entity has finished rebound!")
	end

	entity.Debug.OnLookAtEntity = function()
		print("Player has looked at entity!")
	end

	entity.Debug.OnDeath = function()
		print("Player has died to entity!")
	end

	entity.Debug.OnEntityDespawned = function()
		print("Entity has despawned")
		local mainCC = Lighting:FindFirstChild("MainColorCorrection") :: ColorCorrectionEffect?
		if mainCC then
			TweenService:Create(mainCC, TweenInfo.new(3), { TintColor = Color3.fromRGB(255, 255, 255) }):Play()
		end
	end

	---====== Run entity ======---
	Spawner.runEntity(entity)
end
