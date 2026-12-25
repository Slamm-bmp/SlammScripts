local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

player.Idled:Connect(function()
pcall(function()
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
end)
end)

local gui = Instance.new("ScreenGui")
gui.Name = "ForestRGBGui"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 238, 0, 286)
frame.Position = UDim2.new(0, 16, 0.5, -143)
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
title.Text = "99 NIGHTS AFK HUD"
title.TextColor3 = Color3.fromRGB(240, 245, 242)
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

local function makeButton(text, yPos)
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, -16, 0, 30)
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

local nvBtn = makeButton("Night Vision: OFF", 36)
local afkBtn = makeButton("AFK All-In-One: OFF", 72)
local chopBtn = makeButton("Auto Chop / Hunt: OFF", 108)
local lootBtn = makeButton("Auto Bag / Collect: OFF", 144)
local eatBtn = makeButton("Auto Eat: OFF", 180)
local scanBtn = makeButton("Scan Map & Tools (Console)", 216)

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -16, 0, 32)
statusLabel.Position = UDim2.new(0, 8, 0, 250)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Idle (Anti-AFK aktif)"
statusLabel.TextWrapped = true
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

local afkAll, autoChop, autoLoot, autoEat = false, false, false, false
local anchorPos = nil

local function syncButtons()
afkBtn.Text = afkAll and "AFK All-In-One: ON" or "AFK All-In-One: OFF"
chopBtn.Text = (autoChop or afkAll) and "Auto Chop / Hunt: ON" or "Auto Chop / Hunt: OFF"
lootBtn.Text = (autoLoot or afkAll) and "Auto Bag / Collect: ON" or "Auto Bag / Collect: OFF"
eatBtn.Text = (autoEat or afkAll) and "Auto Eat: ON" or "Auto Eat: OFF"
end

afkBtn.MouseButton1Click:Connect(function()
afkAll = not afkAll
if afkAll then
local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
anchorPos = root and root.Position or anchorPos
end
syncButtons()
end)

chopBtn.MouseButton1Click:Connect(function() autoChop = not autoChop; syncButtons() end)
lootBtn.MouseButton1Click:Connect(function() autoLoot = not autoLoot; syncButtons() end)
eatBtn.MouseButton1Click:Connect(function() autoEat = not autoEat; syncButtons() end)

scanBtn.MouseButton1Click:Connect(function()
local backpack = player:FindFirstChild("Backpack")
local char = player.Character
local names = {}
for _, list in ipairs({backpack and backpack:GetChildren() or {}, char and char:GetChildren() or {}}) do
for _, item in ipairs(list) do
if item:IsA("Tool") then table.insert(names, item.Name) end
end
end
local promptCount = 0
for _, desc in ipairs(Workspace:GetDescendants()) do
if desc:IsA("ProximityPrompt") and desc.Enabled then promptCount += 1 end
end
print("[99Nights Scan] Tools:", table.concat(names, ", "))
print("[99Nights Scan] Enabled ProximityPrompts:", promptCount)
statusLabel.Text = string.format("Tools: %d | Prompts: %d (cek console)", #names, promptCount)
end)

local function getPartPos(obj)
if not obj then return nil end
if obj:IsA("BasePart") then return obj.Position end
if obj:IsA("Model") then
if obj.PrimaryPart then return obj.PrimaryPart.Position end
local p = obj:FindFirstChildWhichIsA("BasePart", true)
return p and p.Position or nil
end
return nil
end

local function equipMatchingTool(keywords)
local char = player.Character
local humanoid = char and char:FindFirstChildOfClass("Humanoid")
local backpack = player:FindFirstChild("Backpack")
if not char or not humanoid or not backpack then return nil end

for _, t in ipairs(char:GetChildren()) do
if t:IsA("Tool") then
local n = string.lower(t.Name)
for _, kw in ipairs(keywords) do
if string.find(n, kw) then return t end
end
end
end

for _, t in ipairs(backpack:GetChildren()) do
if t:IsA("Tool") then
local n = string.lower(t.Name)
for _, kw in ipairs(keywords) do
if string.find(n, kw) then
humanoid:EquipTool(t)
return t
end
end
end
end

local firstTool = backpack:FindFirstChildOfClass("Tool")
if firstTool then
humanoid:EquipTool(firstTool)
return firstTool
end
return nil
end

local function triggerSwing(tool)
local ok = false
if tool then
ok = pcall(function() tool:Activate() end)
end
if type(mouse1click) == "function" then
pcall(mouse1click)
ok = true
else
pcall(function()
VirtualUser:CaptureController()
VirtualUser:ClickButton1(Vector2.new())
end)
end
return ok
end

local function faceTarget(root, targetPos)
local flatTarget = Vector3.new(targetPos.X, root.Position.Y, targetPos.Z)
if (flatTarget - root.Position).Magnitude > 0.2 then
root.CFrame = CFrame.lookAt(root.Position, flatTarget)
end
end

local function findNearestTarget(rootPos, mode)
local bestObj, bestPos, bestDist = nil, nil, 85
for _, desc in ipairs(Workspace:GetDescendants()) do
if mode == "loot" then
if desc:IsA("ProximityPrompt") and desc.Enabled then
local p = getPartPos(desc.Parent)
if p then
local d = (p - rootPos).Magnitude
if d < bestDist then bestDist, bestObj, bestPos = d, desc, p end
end
end
elseif mode == "chop" then
local n = string.lower(desc.Name)
if desc:IsA("Model") and desc ~= player.Character then
local hum = desc:FindFirstChildOfClass("Humanoid")
local isEnemy = hum and hum.Health > 0
local isTree = string.find(n, "tree") or string.find(n, "log") or string.find(n, "wood")
if isEnemy or isTree then
local p = getPartPos(desc)
if p then
local d = (p - rootPos).Magnitude
if d < bestDist then bestDist, bestObj, bestPos = d, desc, p end
end
end
end
end
end
return bestObj, bestPos, bestDist
end

local function tryAutoEat(humanoid)
local backpack = player:FindFirstChild("Backpack")
local char = player.Character
if not backpack or not char then return end
local keywords = {"berry", "meat", "fish", "food", "stew", "carrot", "apple", "bread", "cook", "steak", "morsel", "ribs"}
for _, container in ipairs({char, backpack}) do
for _, item in ipairs(container:GetChildren()) do
if item:IsA("Tool") then
local n = string.lower(item.Name)
for _, kw in ipairs(keywords) do
if string.find(n, kw) then
if item.Parent ~= char then
humanoid:EquipTool(item)
task.wait(0.15)
end
pcall(function() item:Activate() end)
statusLabel.Text = "Coba makan: " .. item.Name
return
end
end
end
end
end
statusLabel.Text = "Auto Eat: tidak ada tool makanan"
end

local chopTimer, lootTimer, eatTimer, patrolAngle = 0, 0, 0, 0

RunService.RenderStepped:Connect(function(dt)
local hue = (tick() * 0.25) % 1
gradient.Rotation = (gradient.Rotation + dt * 90) % 360
title.TextColor3 = Color3.fromHSV(hue, 0.75, 1)

local char = player.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local humanoid = char and char:FindFirstChildOfClass("Humanoid")
if not root or not humanoid or humanoid.Health <= 0 then return end
if not anchorPos then anchorPos = root.Position end

local useChop = autoChop or afkAll
local useLoot = autoLoot or afkAll
local useEat = autoEat or afkAll

if useLoot then
lootTimer += dt
if lootTimer >= 0.7 then
lootTimer = 0
local prompt, pos, dist = findNearestTarget(root.Position, "loot")
if prompt and pos then
statusLabel.Text = string.format("Ambil/Tas: %s (%.0fm)", prompt.Name, dist)
if dist > (prompt.MaxActivationDistance - 1) then
humanoid:MoveTo(pos)
else
pcall(function() fireproximityprompt(prompt) end)
end
end
end
end

if useChop then
chopTimer += dt
if chopTimer >= 0.45 then
chopTimer = 0
local target, pos, dist = findNearestTarget(root.Position, "chop")
if target and pos then
local isEnemy = target:FindFirstChildOfClass("Humanoid") ~= nil
local tool = equipMatchingTool(isEnemy and {"sword", "axe", "spear", "bow", "knife", "club"} or {"axe", "hatchet", "saw"})
if dist > 9 then
humanoid:MoveTo(pos)
statusLabel.Text = string.format("Jalan ke %s (%.0fm)", target.Name, dist)
else
faceTarget(root, pos)
local ok = triggerSwing(tool)
statusLabel.Text = string.format("%s %s (%.0fm) [%s]", isEnemy and "Hit" or "Nebang", target.Name, dist, ok and "OK" or "WAIT")
end
elseif afkAll then
patrolAngle = (patrolAngle + 0.9) % (math.pi * 2)
humanoid:MoveTo(anchorPos + Vector3.new(math.cos(patrolAngle) * 16, 0, math.sin(patrolAngle) * 16))
statusLabel.Text = "Patroli sekitar base..."
end
end
end

if useEat then
eatTimer += dt
if eatTimer >= 8 then
eatTimer = 0
tryAutoEat(humanoid)
end
end
end)
