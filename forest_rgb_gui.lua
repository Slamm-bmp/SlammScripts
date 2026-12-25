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
frame.Size = UDim2.new(0, 224, 0, 214)
frame.Position = UDim2.new(0, 16, 0.5, -107)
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
title.Text = "99 NIGHTS AUTO HUD"
title.TextColor3 = Color3.fromRGB(240, 245, 242)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

local function makeButton(text, yPos)
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, -16, 0, 32)
b.Position = UDim2.new(0, 8, 0, yPos)
b.BackgroundColor3 = Color3.fromRGB(32, 40, 36)
b.Text = text
b.TextColor3 = Color3.fromRGB(255, 255, 255)
b.Font = Enum.Font.GothamSemibold
b.TextSize = 12
b.Parent = frame
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, 8)
c.Parent = b
return b
end

local nvBtn = makeButton("Night Vision: OFF", 38)
local farmBtn = makeButton("Auto Farm Prompt: OFF", 76)
local eatBtn = makeButton("Auto Eat: OFF", 114)
local walkBtn = makeButton("Auto Walk Patrol: OFF", 152)

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -16, 0, 18)
statusLabel.Position = UDim2.new(0, 8, 0, 190)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Idle"
statusLabel.TextColor3 = Color3.fromRGB(185, 198, 192)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 11
statusLabel.Parent = frame

local nightVision = false
local oldAmbient = Lighting.Ambient
local oldBrightness = Lighting.Brightness

nvBtn.MouseButton1Click:Connect(function()
nightVision = not nightVision
if nightVision then
oldAmbient = Lighting.Ambient
oldBrightness = Lighting.Brightness
Lighting.Ambient = Color3.fromRGB(110, 140, 120)
Lighting.Brightness = 2.2
nvBtn.Text = "Night Vision: ON"
else
Lighting.Ambient = oldAmbient
Lighting.Brightness = oldBrightness
nvBtn.Text = "Night Vision: OFF"
end
end)

local autoFarm = false
local autoEat = false
local autoWalk = false
local homePos = nil

farmBtn.MouseButton1Click:Connect(function()
autoFarm = not autoFarm
farmBtn.Text = autoFarm and "Auto Farm Prompt: ON" or "Auto Farm Prompt: OFF"
statusLabel.Text = autoFarm and "Scanning prompts..." or "Idle"
end)

eatBtn.MouseButton1Click:Connect(function()
autoEat = not autoEat
eatBtn.Text = autoEat and "Auto Eat: ON" or "Auto Eat: OFF"
end)

walkBtn.MouseButton1Click:Connect(function()
autoWalk = not autoWalk
if autoWalk then
local char = player.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
homePos = root and root.Position or nil
end
walkBtn.Text = autoWalk and "Auto Walk Patrol: ON" or "Auto Walk Patrol: OFF"
end)

local function findNearestPrompt(rootPos)
local closestPrompt, closestDist = nil, 70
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

local function tryAutoEat(char, humanoid)
local backpack = player:FindFirstChild("Backpack")
if not backpack then return end
local keywords = {"berry", "meat", "fish", "food", "stew", "carrot", "apple", "bread", "cook"}
for _, item in ipairs(backpack:GetChildren()) do
if item:IsA("Tool") then
local n = string.lower(item.Name)
for _, kw in ipairs(keywords) do
if string.find(n, kw) then
humanoid:EquipTool(item)
task.wait(0.15)
pcall(function()
item:Activate()
end)
statusLabel.Text = "Auto Eat: " .. item.Name
return
end
end
end
end
end

local hue = 0
local farmTimer = 0
local eatTimer = 0
local walkTimer = 0
local walkAngle = 0

RunService.RenderStepped:Connect(function(dt)
hue = (hue + dt * 0.25) % 1
gradient.Rotation = (gradient.Rotation + dt * 90) % 360
title.TextColor3 = Color3.fromHSV(hue, 0.75, 1)

local char = player.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local humanoid = char and char:FindFirstChildOfClass("Humanoid")
if not root or not humanoid or humanoid.Health <= 0 then return end

if autoFarm then
farmTimer += dt
if farmTimer >= 0.6 then
farmTimer = 0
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

if autoEat then
eatTimer += dt
if eatTimer >= 8 then
eatTimer = 0
tryAutoEat(char, humanoid)
end
end

if autoWalk and homePos then
walkTimer += dt
if walkTimer >= 2.5 then
walkTimer = 0
walkAngle = (walkAngle + 1.2) % (math.pi * 2)
local offset = Vector3.new(math.cos(walkAngle) * 14, 0, math.sin(walkAngle) * 14)
humanoid:MoveTo(homePos + offset)
end
end
end)
