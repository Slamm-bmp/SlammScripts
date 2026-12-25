local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local LOGO_ASSET_ID = "rbxassetid://ASSET_ID_LOGO_KAMU"
local MAX_MATCH_MINUTES_TO_STAY = 5
local HOP_COOLDOWN = 8
local MIN_WAIT_AFTER_JOIN = 10

local gui = Instance.new("ScreenGui")
gui.Name = "AutoFarmVdSlammGui"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local miniBtn = Instance.new("ImageButton")
miniBtn.Name = "MinimizeLogo"
miniBtn.Size = UDim2.new(0, 54, 0, 54)
miniBtn.Position = UDim2.new(0, 16, 0.5, -27)
miniBtn.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
miniBtn.Image = LOGO_ASSET_ID
miniBtn.Visible = false
miniBtn.Parent = gui
Instance.new("UICorner", miniBtn).CornerRadius = UDim.new(1, 0)

local miniStroke = Instance.new("UIStroke")
miniStroke.Thickness = 2.5
miniStroke.Parent = miniBtn

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.new(0, 246, 0, 168)
frame.Position = UDim2.new(0, 16, 0.5, -84)
frame.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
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

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -48, 0, 28)
title.Position = UDim2.new(0, 10, 0, 6)
title.BackgroundTransparency = 1
title.Text = "Auto Farm Vd Slamm"
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 14
title.Parent = frame

local hideBtn = Instance.new("TextButton")
hideBtn.Size = UDim2.new(0, 30, 0, 26)
hideBtn.Position = UDim2.new(1, -38, 0, 7)
hideBtn.BackgroundColor3 = Color3.fromRGB(30, 34, 42)
hideBtn.Text = "-"
hideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
hideBtn.Font = Enum.Font.GothamBold
hideBtn.TextSize = 16
hideBtn.Parent = frame
Instance.new("UICorner", hideBtn).CornerRadius = UDim.new(0, 7)

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(1, -20, 0, 36)
toggleBtn.Position = UDim2.new(0, 10, 0, 44)
toggleBtn.BackgroundColor3 = Color3.fromRGB(28, 34, 40)
toggleBtn.Text = "Auto Farm VD: OFF"
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamSemibold
toggleBtn.TextSize = 13
toggleBtn.Parent = frame
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 8)

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -20, 0, 66)
statusLbl.Position = UDim2.new(0, 10, 0, 88)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = "Status: Idle"
statusLbl.TextWrapped = true
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextYAlignment = Enum.TextYAlignment.Top
statusLbl.TextColor3 = Color3.fromRGB(200, 210, 220)
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 11
statusLbl.Parent = frame

local enabled = false
local joinTime = os.clock()
local lastHopTime = 0
local hopping = false

hideBtn.MouseButton1Click:Connect(function()
frame.Visible = false
miniBtn.Visible = true
end)

miniBtn.MouseButton1Click:Connect(function()
miniBtn.Visible = false
frame.Visible = true
end)

toggleBtn.MouseButton1Click:Connect(function()
enabled = not enabled
toggleBtn.Text = enabled and "Auto Farm VD: ON" or "Auto Farm VD: OFF"
statusLbl.Text = enabled and "Status: Memantau role & timer..." or "Status: Idle"
end)

local function detectRole()
local roleAttr = player:GetAttribute("Role") or player:GetAttribute("Team")
if typeof(roleAttr) == "string" then
local r = string.lower(roleAttr)
if string.find(r, "kill") or string.find(r, "hunt") or string.find(r, "slash") then
return "killer"
end
if string.find(r, "surv") then
return "survivor"
end
end
if player.Team then
local tn = string.lower(player.Team.Name)
if string.find(tn, "kill") or string.find(tn, "hunt") or string.find(tn, "slash") then
return "killer"
end
if string.find(tn, "surv") then
return "survivor"
end
end
return "unknown"
end

local function parseMinutesFromText(txt)
local m, s = string.match(txt or "", "(%d+)%s*:%s*(%d+)")
if m and s then
return tonumber(m) + (tonumber(s) / 60)
end
local mins = string.match(txt or "", "(%d+)%s*m")
return mins and tonumber(mins) or nil
end

local function getMatchState()
local inMatch = false
local minutesElapsed = nil

for _, g in ipairs(playerGui:GetDescendants()) do
if g:IsA("TextLabel") and g.Visible then
local t = string.lower(g.Text)
if string.find(t, "match") or string.find(t, "round") or string.find(t, "time") or string.match(t, "^%d+:%d+$") then
local parsed = parseMinutesFromText(t)
if parsed then
inMatch = true
minutesElapsed = parsed
break
end
end
end
end

local gatePart = nil
for _, obj in ipairs(Workspace:GetDescendants()) do
if obj:IsA("BasePart") then
local n = string.lower(obj.Name)
if string.find(n, "exit") or string.find(n, "gate") or string.find(n, "escape") then
gatePart = obj
break
end
end
end

return inMatch, minutesElapsed, gatePart
end

local function serverHop()
if hopping or (os.clock() - lastHopTime) < HOP_COOLDOWN then return end
hopping = true
lastHopTime = os.clock()
statusLbl.Text = "Status: Server hop..."

local ok, servers = pcall(function()
local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
return HttpService:JSONDecode(game:HttpGet(url))
end)

if ok and servers and servers.data then
for _, srv in ipairs(servers.data) do
if tostring(srv.id) ~= tostring(game.JobId) and (srv.playing or 0) < (srv.maxPlayers or 1) then
local tpOk = pcall(function()
TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, player)
end)
if tpOk then return end
end
end
end

pcall(function()
TeleportService:Teleport(game.PlaceId, player)
end)
task.delay(6, function() hopping = false end)
end

local tickAccum = 0
RunService.RenderStepped:Connect(function(dt)
local hue = (tick() * 0.25) % 1
gradient.Rotation = (gradient.Rotation + dt * 90) % 360
miniGrad.Rotation = gradient.Rotation
title.TextColor3 = Color3.fromHSV(hue, 0.75, 1)

if not enabled or hopping then return end
tickAccum += dt
if tickAccum < 1.2 then return end
tickAccum = 0

local char = player.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
local role = detectRole()
local inMatch, minutesElapsed, gatePart = getMatchState()

if role == "killer" then
statusLbl.Text = "Status: Role Killer -> Server hop"
serverHop()
return
end

if (os.clock() - joinTime) < MIN_WAIT_AFTER_JOIN then
statusLbl.Text = string.format("Status: Cek server baru (%s)...", role)
return
end

if inMatch and minutesElapsed then
if minutesElapsed >= MAX_MATCH_MINUTES_TO_STAY then
statusLbl.Text = string.format("Status: Menit %.1f (>=5) -> Hop", minutesElapsed)
serverHop()
return
else
statusLbl.Text = string.format("Status: Menit %.1f (<5) -> Tunggu", minutesElapsed)
end
end

if root and gatePart then
statusLbl.Text = string.format("Status: TP ke %s", gatePart.Name)
root.CFrame = gatePart.CFrame + Vector3.new(0, 3, 0)
else
statusLbl.Text = string.format("Status: Role %s | Menunggu gate/lobby", role)
end
end)
