local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local mouse = player:GetMouse()

local LOGO_ASSET_ID = "rbxassetid://ASSET_ID_LOGO_KAMU"

player.Idled:Connect(function()
pcall(function()
VirtualUser:CaptureController()
VirtualUser:ClickButton2(Vector2.new())
end)
end)

local gui = Instance.new("ScreenGui")
gui.Name = "NdsSlammUtility"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local miniBtn = Instance.new("ImageButton")
miniBtn.Name = "MiniLogo"
miniBtn.Size = UDim2.new(0, 56, 0, 56)
miniBtn.Position = UDim2.new(1, -74, 1, -74)
miniBtn.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
miniBtn.Image = LOGO_ASSET_ID
miniBtn.Visible = false
miniBtn.Active = true
miniBtn.Draggable = true
miniBtn.Parent = gui
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(1, 0)

local miniStroke = Instance.new("UIStroke")
miniStroke.Thickness = 2.5
miniStroke.Parent = miniBtn

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.new(0, 390, 0, 268)
frame.Position = UDim2.new(0.5, -195, 0.5, -134)
frame.BackgroundColor3 = Color3.fromRGB(15, 17, 21)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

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

local miniGrad = gradient:Clone()
miniGrad.Parent = miniStroke

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 38)
header.BackgroundTransparency = 1
header.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -90, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "NDS SLAMM UTILITY"
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = header

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 30, 0, 26)
minBtn.Position = UDim2.new(1, -72, 0, 6)
minBtn.BackgroundColor3 = Color3.fromRGB(28, 32, 40)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.Parent = header
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 7)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 26)
closeBtn.Position = UDim2.new(1, -36, 0, 6)
closeBtn.BackgroundColor3 = Color3.fromRGB(58, 26, 32)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 7)

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 118, 1, -48)
sidebar.Position = UDim2.new(0, 10, 0, 40)
sidebar.BackgroundColor3 = Color3.fromRGB(21, 24, 30)
sidebar.BorderSizePixel = 0
sidebar.Parent = frame
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 9)

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -144, 1, -48)
content.Position = UDim2.new(0, 136, 0, 40)
content.BackgroundColor3 = Color3.fromRGB(21, 24, 30)
content.BorderSizePixel = 0
content.Parent = frame
Instance.new("UICorner", content).CornerRadius = UDim.new(0, 9)

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -16, 0, 24)
statusLbl.Position = UDim2.new(0, 8, 1, -28)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = "Status: Siap"
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextColor3 = Color3.fromRGB(185, 198, 210)
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 11
statusLbl.Parent = content

local pages = {}
local tabBtns = {}

local function createPage(name, yOrder)
local page = Instance.new("ScrollingFrame")
page.Name = name
page.Size = UDim2.new(1, -12, 1, -38)
page.Position = UDim2.new(0, 6, 0, 6)
page.BackgroundTransparency = 1
page.ScrollBarThickness = 3
page.CanvasSize = UDim2.new(0, 0, 0, 0)
page.Visible = false
page.Parent = content

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = page

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
end)

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, -12, 0, 34)
btn.Position = UDim2.new(0, 6, 0, 6 + (yOrder - 1) * 40)
btn.BackgroundColor3 = Color3.fromRGB(30, 34, 42)
btn.Text = name
btn.TextColor3 = Color3.fromRGB(220, 226, 234)
btn.Font = Enum.Font.GothamSemibold
btn.TextSize = 11
btn.Parent = sidebar
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)

btn.MouseButton1Click:Connect(function()
for k, p in pairs(pages) do p.Visible = (k == name) end
for k, b in pairs(tabBtns) do
b.BackgroundColor3 = (k == name) and Color3.fromRGB(48, 60, 76) or Color3.fromRGB(30, 34, 42)
end
end)

pages[name] = page
tabBtns[name] = btn
return page
end

local function addToggle(page, label, defaultState, cb)
local state = defaultState or false
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, -4, 0, 34)
b.BackgroundColor3 = Color3.fromRGB(32, 37, 46)
b.Text = label .. (state and ": ON" or ": OFF")
b.TextColor3 = Color3.fromRGB(255, 255, 255)
b.Font = Enum.Font.GothamSemibold
b.TextSize = 12
b.Parent = page
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
b.MouseButton1Click:Connect(function()
state = not state
b.Text = label .. (state and ": ON" or ": OFF")
cb(state)
end)
end

local function addAction(page, label, cb)
local b = Instance.new("TextButton")
b.Size = UDim2.new(1, -4, 0, 34)
b.BackgroundColor3 = Color3.fromRGB(38, 46, 58)
b.Text = label
b.TextColor3 = Color3.fromRGB(255, 255, 255)
b.Font = Enum.Font.GothamSemibold
b.TextSize = 12
b.Parent = page
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
b.MouseButton1Click:Connect(cb)
end

local survPage = createPage("SURVIVAL", 1)
local funPage = createPage("FUN / PHYSICS", 2)
local visPage = createPage("VISUALS", 3)
local srvPage = createPage("SERVER", 4)

pages["SURVIVAL"].Visible = true
tabBtns["SURVIVAL"].BackgroundColor3 = Color3.fromRGB(48, 60, 76)

local autoReturnLobby = false
local radarOn = false
local hitboxOn = false
local touchPushOn = false
local antiRagdoll = false
local espOn = false
local nvOn = false
local oldAmbient = Lighting.Ambient
local oldBrightness = Lighting.Brightness
local lobbySpawnCFrame = nil

local function findTowerSpawn()
for _, obj in ipairs(Workspace:GetDescendants()) do
if obj:IsA("SpawnLocation") then
return obj.CFrame + Vector3.new(0, 4, 0)
end
end
return nil
end

addToggle(survPage, "Auto Return Lobby", false, function(s) autoReturnLobby = s end)
addToggle(survPage, "Disaster Radar", false, function(s) radarOn = s end)
addAction(survPage, "TP ke Tower / Lobby", function()
local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
local cf = lobbySpawnCFrame or findTowerSpawn()
if root and cf then
root.CFrame = cf
statusLbl.Text = "Status: TP ke Tower/Lobby"
else
statusLbl.Text = "Status: Spawn lobby belum ketemu"
end
end)

local function refreshHitboxes()
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= player and plr.Character then
local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
if hrp then
local box = hrp:FindFirstChild("SlammHitbox")
if hitboxOn then
if not box then
box = Instance.new("SelectionBox")
box.Name = "SlammHitbox"
box.Adornee = hrp
box.LineThickness = 0.06
box.Color3 = Color3.fromRGB(0, 255, 170)
box.Parent = hrp
end
hrp.Size = Vector3.new(6, 6, 6)
hrp.Transparency = 0.75
else
if box then box:Destroy() end
hrp.Size = Vector3.new(2, 2, 1)
hrp.Transparency = 1
end
end
end
end
end

local function pushPlayerLocal(plr)
local char = plr and plr.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
if hrp and myRoot then
local dir = (hrp.Position - myRoot.Position).Unit
pcall(function()
hrp.AssemblyLinearVelocity = (dir * 135) + Vector3.new(0, 105, 0)
end)
statusLbl.Text = "Status: Push lokal " .. plr.Name
end
end

addToggle(funPage, "Troll Hitbox (Click)", false, function(s)
hitboxOn = s
refreshHitboxes()
end)
addToggle(funPage, "Touch Push (Lokal)", false, function(s) touchPushOn = s end)
addToggle(funPage, "Anti-Ragdoll", false, function(s) antiRagdoll = s end)

local function refreshESP()
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= player and plr.Character then
local hl = plr.Character:FindFirstChild("SlammESP")
if espOn then
if not hl then
hl = Instance.new("Highlight")
hl.Name = "SlammESP"
hl.FillTransparency = 0.7
hl.OutlineTransparency = 0
hl.Parent = plr.Character
end
else
if hl then hl:Destroy() end
end
end
end
end

addToggle(visPage, "Player ESP", false, function(s)
espOn = s
refreshESP()
end)
addToggle(visPage, "Night Vision", false, function(s)
nvOn = s
if s then
oldAmbient = Lighting.Ambient
oldBrightness = Lighting.Brightness
Lighting.Ambient = Color3.fromRGB(130, 145, 160)
Lighting.Brightness = 2.2
else
Lighting.Ambient = oldAmbient
Lighting.Brightness = oldBrightness
end
end)

addAction(srvPage, "Rejoin Server", function()
pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
end)
addAction(srvPage, "Server Hop", function()
statusLbl.Text = "Status: Mencari server..."
local ok, res = pcall(function()
local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
return HttpService:JSONDecode(game:HttpGet(url))
end)
if ok and res and res.data then
for _, srv in ipairs(res.data) do
if tostring(srv.id) ~= tostring(game.JobId) and (srv.playing or 0) < (srv.maxPlayers or 1) then
pcall(function()
TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, player)
end)
return
end
end
end
pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
end)

minBtn.MouseButton1Click:Connect(function()
frame.Visible = false
miniBtn.Visible = true
end)

miniBtn.MouseButton1Click:Connect(function()
miniBtn.Visible = false
frame.Visible = true
end)

closeBtn.MouseButton1Click:Connect(function()
gui:Destroy()
end)

mouse.Button1Down:Connect(function()
if not hitboxOn then return end
local target = mouse.Target
if not target then return end
local model = target:FindFirstAncestorOfClass("Model")
local plr = model and Players:GetPlayerFromCharacter(model)
if plr and plr ~= player then
pushPlayerLocal(plr)
end
end)

local function detectDisaster()
for _, g in ipairs(playerGui:GetDescendants()) do
if g:IsA("TextLabel") and g.Visible then
local t = g.Text
local low = string.lower(t)
if string.find(low, "tornado") or string.find(low, "tsunami") or string.find(low, "quake") or string.find(low, "meteor") or string.find(low, "volcano") or string.find(low, "storm") or string.find(low, "blizzard") or string.find(low, "acid") then
return t
end
end
end
return "Aman / Menunggu"
end

local acc = 0
RunService.RenderStepped:Connect(function(dt)
gradient.Rotation = (gradient.Rotation + dt * 90) % 360
miniGrad.Rotation = gradient.Rotation
title.TextColor3 = Color3.fromHSV((tick() * 0.25) % 1, 0.75, 1)

local char = player.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
local root = char and char:FindFirstChild("HumanoidRootPart")

if antiRagdoll and hum then
hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
end

if touchPushOn and root then
for _, plr in ipairs(Players:GetPlayers()) do
if plr ~= player and plr.Character then
local pRoot = plr.Character:FindFirstChild("HumanoidRootPart")
if pRoot and (pRoot.Position - root.Position).Magnitude < 7 then
pushPlayerLocal(plr)
end
end
end
end

acc += dt
if acc >= 1.5 then
acc = 0
if not lobbySpawnCFrame then
lobbySpawnCFrame = findTowerSpawn()
end
if hitboxOn then refreshHitboxes() end
if espOn then refreshESP() end
if radarOn then
statusLbl.Text = "Radar: " .. detectDisaster()
end
if autoReturnLobby and hum and hum.Health <= 0 and lobbySpawnCFrame and root then
root.CFrame = lobbySpawnCFrame
end
end
end)
