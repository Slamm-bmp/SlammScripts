local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local StarterGui = game:GetService("StarterGui")

local function boostFPS()
pcall(function()
settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
end)

Lighting.GlobalShadows = false
Lighting.FogEnd = 9e9
Lighting.Brightness = 1

for _, v in ipairs(Lighting:GetChildren()) do
if v:IsA("PostEffect") or v:IsA("Atmosphere") then
v:Destroy()
end
end

for _, obj in ipairs(Workspace:GetDescendants()) do
if obj:IsA("BasePart") then
obj.Material = Enum.Material.SmoothPlastic
obj.Reflectance = 0
elseif obj:IsA("Decal") or obj:IsA("Texture") then
obj:Destroy()
elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
obj.Enabled = false
end
end

pcall(function()
StarterGui:SetCore("SendNotification", {
Title = "FPS Booster",
Text = "Mode ringan aktif (tanpa GUI).",
Duration = 3
})
end)
end

boostFPS()
