---====== Prevent from spawning at door 50 or 100 ======---
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GameData = ReplicatedStorage:FindFirstChild("GameData")
local LatestRoom = GameData and GameData:FindFirstChild("LatestRoom") :: IntValue?

if not LatestRoom or (LatestRoom.Value ~= 50 and LatestRoom.Value ~= 100) then

---====== Load Spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()

---====== Create Entity ======---
local EntityConfig = {
	Model = "rbxassetid://14306732361",
	CustomName = "Daunt",
	Speed = 90,
	DelayTime = 5,
	HeightOffset = 1,
	BackwardsMovement = true,

	Rebounding = {
		Enabled = false,
		Min = 1,
		Max = 1,
		Delay = 0,
	},

	FlickerLights = { false, 1 },
	BreakLights = true,
	CamShake = { true, { 3.5, 20, 0.1, 1 }, 200 },

	CanKill = true,
	KillRange = 50,
	DieOnLook = false,
	NoHiding = false,

	Jumpscare = {
		true,
		{
			Image1 = "rbxassetid://0",
			Image2 = "rbxassetid://0",
			Sound1 = { "0", { Volume = 1 } },
			Sound2 = { "0", { Volume = 2 } },
			Tease = { false, Min = 1, Max = 3 },
			Flashing = { true, Color3.fromRGB(255, 255, 255) },
			Shake = false,
		},
	},

	CustomDialog = {
		"You died to who you call Daunt",
		"He doesn't flicker or give any cues when he is about to arrive",
        "But you will feel the shake!",
        "If you feel the shake, hide!",
        "Good luck!"
	},
}

---====== Safe Check ======---
local entity = Spawner.createEntity(EntityConfig)
if not entity then
	warn("Failed to create entity")
	return
end

---====== Debug Callbacks ======---
entity.Debug.OnEntitySpawned = function()
	print("Entity has spawned!")
end

entity.Debug.OnEntityStartMoving = function()
	print("Entity has started moving!")
end

entity.Debug.OnEntityEnteredRoom = function(room)
	print("Entity has entered room!")
end

entity.Debug.OnEntityFinishedRebound = function()
	print("Entity has finished rebounding!")
end

entity.Debug.OnLookAtEntity = function()
	print("Player has looked at entity!")
end

entity.Debug.OnDeath = function()
	print("Entity has kiiled the player!")
end

entity.Debug.OnEntityDespawned = function()
	print("Entity has despawned")
end

---====== Run Entity ======---
task.spawn(Spawner.runEntity, entity)
end
