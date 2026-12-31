---===== Play the chase music ======---
local url = "https://github.com/thelostw3r/ScriptsForMyModes/raw/refs/heads/main/TormentNew.mp3"
local fileName = "SpookyChase" .. tostring(math.random(1, 1000000)) .. ".mp3"
local ok, err = pcall(function()
writefile(fileName, game:HttpGet(url))
end)
if not ok then
warn("Download failed:", err)
return
end
local getAsset = getcustomasset or getsynasset
if not getAsset then
warn("getcustomasset/getsynasset not available")
return
end
local assetOk, assetId = pcall(getAsset, fileName)
if not assetOk then
warn("Asset conversion failed:", assetId)
return
end
local SpookyChase = Instance.new("Sound")
SpookyChase.SoundId = assetId
SpookyChase.Volume = 6
SpookyChase.Looped = true
SpookyChase.Parent = workspace
SpookyChase:Play()
print("Playing: https://github.com/thelostw3r/ScriptsForMyModes/raw/refs/heads/main/TormentNew.mp3")

---====== Prevent at spawning at door 100 or 50 ======---
local LatestRoom = game:GetService("ReplicatedStorage").GameData.LatestRoom
if LatestRoom.Value ~= 50 and LatestRoom.Value ~= 100 then

---====== load spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()
---====== Create entity ======---
local EntityConfig = {
Model = "rbxassetid://14019230123",
CustomName = "Torment",
Speed = 25,
DelayTime = 1,
HeightOffset = 1,
BackwardsMovement = false,
Rebounding = {
Enabled = false,
Min = 1,
Max = 1,
Delay = 0,
},
FlickerLights = { true, 45 },
BreakLights = true,
CamShake = { false, { 2.5, 8.7, 0.1, 1 }, 105 },
CanKill = true,
KillRange = 70,
Jumpscare = {
true,
{
Image1 = "rbxassetid://0",
Image2 = "rbxassetid://132219569139802",
Sound1 = { "0", { Volume = 0 } },
Sound2 = { "18459521002", { Volume = 2 } },
Tease = { false, Min = 0, Max = 0 },
Flashing = { true, Color3.fromRGB(255, 255, 255) },
Shake = true,
},
},
CustomDialog = {
"You died to who you call Torment", "It is slower than Rush..", "Don't look back and Run!", "Good luck..."
},
}
---====== Safe check ======---
local entity = Spawner.createEntity(EntityConfig)
if not entity then
warn("Failed to create entity")
return
end
---====== Debug ======---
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
print("Entity has finished rebound!")
end
entity.Debug.OnLookAtEntity = function()
print("Player has looked at entity!")
end
entity.Debug.OnDeath = function()
print("Player has died to entity!")
end
entity.Debug.OnEntityDespawned = function()
-- one time lock
if workspace:GetAttribute("TormentAchievementExecuted") then
    return
end

workspace:SetAttribute("TormentAchievementExecuted", true)
-- load giver
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
-- display achievement
achievementGiver({
Title = "Stalking game",
Desc = "I'm watching you",
Reason = "Encounter Torment",
Image = "rbxassetid://73207762917342"
})

-- stop the chase music
SpookyChase:Stop()
SpookyChase:Destroy()

end
---====== Run entity ======---
Spawner.runEntity(entity)
end
