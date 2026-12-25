local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "ForestRGBGui"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 224, 0, 138)
frame.Position = UDim2.new(0, 16, 0.5, -69)
frame.BackgroundColor3 = Color3.fromRGB(18, 22, 20)
frame.BorderSizePixel = 0
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local stroke = Instance.new("UIStroke")
stroke.Thickness = 2.5
stroke.Parent = frame

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 90)),
ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 170)),
ColorSequenceKeypoint.new(0.66, Color3.fromRGB(0, 160, 255)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 90)),
})
gradient.Parent = stroke

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -16, 0, 26)
title.Position = UDim2.new(0, 8, 0, 6)
title.BackgroundTransparency = 1
title.Text = "99 NIGHTS HUD"
title.TextColor3 = Color3.fromRGB(240, 245, 242)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -16, 0, 32)
btn.Position = UDim2.new(0, 8, 0, 38)
btn.BackgroundColor3 = Color3.fromRGB(32, 40, 36)
btn.Text = "Night Vision: OFF"
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Font = Enum.Font.GothamSemibold
btn.TextSize = 13
btn.Parent = frame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = btn

local farmBtn = Instance.new("TextButton")
farmBtn.Size = UDim2.new(1, -16, 0, 32)
farmBtn.Position = UDim2.new(0, 8, 0, 78)
farmBtn.BackgroundColor3 = Color3.fromRGB(32, 40, 36)
farmBtn.Text = "Auto Farm Helper: OFF"
farmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
farmBtn.Font = Enum.Font.GothamSemibold
farmBtn.TextSize = 13
farmBtn.Parent = frame

local farmCorner = Instance.new("UICorner")
farmCorner.CornerRadius = UDim.new(0, 8)
farmCorner.Parent = farmBtn

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -16, 0, 18)
statusLabel.Position = UDim2.new(0, 8, 0, 114)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Idle"
statusLabel.TextColor3 = Color3.fromRGB(185, 198, 192)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 11
statusLabel.Parent = frame

local nightVision = false
local oldAmbient = Lighting.Ambient
local oldBrightness = Lighting.Brightness

btn.MouseButton1Click:Connect(function()
nightVision = not nightVision
if nightVision then
oldAmbient = Lighting.Ambient
oldBrightness = Lighting.Brightness
Lighting.Ambient = Color3.fromRGB(110, 140, 120)
Lighting.Brightness = 2.2
btn.Text = "Night Vision: ON"
else
Lighting.Ambient = oldAmbient
Lighting.Brightness = oldBrightness
btn.Text = "Night Vision: OFF"
end
end)

local autoFarm = false
local farmAccumulator = 0

local function findNearestPrompt(rootPos)
local closestPrompt, closestDist = nil, 65
for _, desc in ipairs(Workspace:GetDescendants()) do
if desc:IsA("ProximityPrompt") and desc.Enabled then
local parent = desc.Parent
local pos
if parent and parent:IsA("BasePart") then
pos = parent.Position
elseif parent and parent:IsA("Model") and parent.PrimaryPart then
pos = parent.PrimaryPart.Position
end
if pos then
local dist = (pos - rootPos).Magnitude
if dist < closestDist then
closestDist = dist
closestPrompt = desc
end
end
end
end
return closestPrompt, closestDist
end

farmBtn.MouseButton1Click:Connect(function()
autoFarm = not autoFarm
farmBtn.Text = autoFarm and "Auto Farm Helper: ON" or "Auto Farm Helper: OFF"
statusLabel.Text = autoFarm and "Scanning nearby prompts..." or "Idle"
end)

local hue = 0
RunService.RenderStepped:Connect(function(dt)
hue = (hue + dt * 0.25) % 1
gradient.Rotation = (gradient.Rotation + dt * 90) % 360
title.TextColor3 = Color3.fromHSV(hue, 0.75, 1)

if autoFarm then
farmAccumulator += dt
if farmAccumulator >= 0.6 then
farmAccumulator = 0
local char = player.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local humanoid = char and char:FindFirstChildOfClass("Humanoid")
if root and humanoid then
local prompt, dist = findNearestPrompt(root.Position)
if prompt then
local parent = prompt.Parent
local targetPos = parent:IsA("BasePart") and parent.Position or parent.PrimaryPart.Position
statusLabel.Text = string.format("Target: %s (%.0fm)", prompt.ActionText ~= "" and prompt.ActionText or prompt.Name, dist)
if dist > (prompt.MaxActivationDistance - 1) then
humanoid:MoveTo(targetPos)
else
pcall(function()
fireproximityprompt(prompt)
end)
end
else
statusLabel.Text = "No prompt in range"
end
end
end
end
end)
