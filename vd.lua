local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local autoParryEnabled = false
local veilAimEnabled = false
local hitboxEnabled = false
local espPlayerEnabled = false
local espGenEnabled = false
local fullbrightEnabled = false
local noclipEnabled = false
local speedBoostEnabled = false
local minimized = false

local isChargingSpear = false
local lastParryTime = 0

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local MinBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local ScrollFrame = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")
local Watermark = Instance.new("TextLabel")

pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "VDGuiFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.08, 0, 0.22, 0)
MainFrame.Size = UDim2.new(0, 210, 0, 275)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 26)
Title.Font = Enum.Font.GothamBold
Title.Text = "  VD Hub | Veil & Parry"
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 12

MinBtn.Parent = MainFrame
MinBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
MinBtn.BorderSizePixel = 0
MinBtn.Position = UDim2.new(1, -52, 0, 0)
MinBtn.Size = UDim2.new(0, 26, 0, 26)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 16

CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(185, 50, 50)
CloseBtn.BorderSizePixel = 0
CloseBtn.Position = UDim2.new(1, -26, 0, 0)
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14

ScrollFrame.Parent = MainFrame
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.Position = UDim2.new(0.06, 0, 0.12, 0)
ScrollFrame.Size = UDim2.new(0.88, 0, 0.79, 0)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 290)
ScrollFrame.ScrollBarThickness = 3

UIListLayout.Parent = ScrollFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 5)



local function createToggle(text, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = ScrollFrame
    btn.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
    btn.BorderSizePixel = 0
    btn.Size = UDim2.new(1, -4, 0, 30)
    btn.Font = Enum.Font.GothamSemibold
    btn.Text = text .. ": OFF"
    btn.TextColor3 = Color3.fromRGB(235, 235, 235)
    btn.TextSize = 11

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.Text = text .. (state and ": ON" or ": OFF")
        btn.BackgroundColor3 = state and Color3.fromRGB(46, 160, 75) or Color3.fromRGB(42, 42, 52)
        callback(state)
    end)
    return btn
end

Watermark.Parent = MainFrame
Watermark.BackgroundTransparency = 1
Watermark.Position = UDim2.new(0, 0, 0.915, 0)
Watermark.Size = UDim2.new(1, 0, 0, 20)
Watermark.Font = Enum.Font.GothamSemibold
Watermark.Text = "By: Slamm"
Watermark.TextColor3 = Color3.fromRGB(150, 150, 165)
Watermark.TextSize = 11

local function getNearestPlayer(maxDist)
    local myChar = LocalPlayer.Character
    if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return nil end
    local myPos = myChar.HumanoidRootPart.Position
    local nearest, shortest = nil, maxDist or math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local dist = (hrp.Position - myPos).Magnitude
                if dist < shortest then
                    shortest = dist
                    nearest = plr.Character
                end
            end
        end
    end
    return nearest, shortest
end

createToggle("Auto Parry (Dagger)", function(state) autoParryEnabled = state end)
createToggle("Veil Spear Aimlock", function(state) veilAimEnabled = state end)
createToggle("Killer Hitbox (All)", function(state)
    hitboxEnabled = state
    if not state then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                plr.Character.HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                plr.Character.HumanoidRootPart.Transparency = 1
            end
        end
    end
end)

local function updatePlayerESP()
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hl = plr.Character:FindFirstChild("SlammPlayerESP")
            if espPlayerEnabled then
                if not hl then
                    hl = Instance.new("Highlight")
                    hl.Name = "SlammPlayerESP"
                    hl.FillTransparency = 0.5
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.Parent = plr.Character
                end
                local hasWeapon = plr.Character:FindFirstChildOfClass("Tool")
                hl.FillColor = hasWeapon and Color3.fromRGB(255, 40, 40) or Color3.fromRGB(40, 220, 100)
            elseif hl then hl:Destroy() end
        end
    end
end

createToggle("Player & Killer ESP", function(state) espPlayerEnabled = state if not state then updatePlayerESP() end end)

local function updateGenESP()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") or obj:IsA("BasePart") then
            local nameLower = string.lower(obj.Name)
            if string.find(nameLower, "gen") or string.find(nameLower, "exit") or string.find(nameLower, "gate") then
                local hl = obj:FindFirstChild("SlammObjESP")
                if espGenEnabled then
                    if not hl and (obj:IsA("Model") and obj.PrimaryPart or obj:IsA("BasePart")) then
                        hl = Instance.new("Highlight")
                        hl.Name = "SlammObjESP"
                        hl.FillColor = string.find(nameLower, "gen") and Color3.fromRGB(0, 170, 255) or Color3.fromRGB(255, 200, 0)
                        hl.FillTransparency = 0.4
                        hl.Parent = obj
                    end
                elseif hl then hl:Destroy() end
            end
        end
    end
end

createToggle("Generator & Gate ESP", function(state) espGenEnabled = state updateGenESP() end)


local origAmbient, origBrightness, origFogEnd = Lighting.Ambient, Lighting.Brightness, Lighting.FogEnd
createToggle("Fullbright", function(state)
    fullbrightEnabled = state
    if not state then
        Lighting.Ambient, Lighting.Brightness, Lighting.FogEnd = origAmbient, origBrightness, origFogEnd
    end
end)

createToggle("Speed Boost (26)", function(state)
    speedBoostEnabled = state
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        char:FindFirstChildOfClass("Humanoid").WalkSpeed = state and 26 or 16
    end
end)

createToggle("Noclip", function(state) noclipEnabled = state end)

local function triggerAutoParry()
    if tick() - lastParryTime < 1.2 then return end
    local myChar = LocalPlayer.Character
    if not myChar then return end
    local dagger = myChar:FindFirstChildOfClass("Tool")
    if not dagger or not string.find(string.lower(dagger.Name), "dagger") then
        for _, item in ipairs(LocalPlayer.Backpack:GetChildren()) do
            if item:IsA("Tool") and string.find(string.lower(item.Name), "dagger") then
                dagger = item
                myChar:FindFirstChildOfClass("Humanoid"):EquipTool(dagger)
                break
            end
        end
    end
    if dagger and string.find(string.lower(dagger.Name), "dagger") then
        lastParryTime = tick()
        dagger:Activate()
    end
end

UserInputService.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isChargingSpear = true
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isChargingSpear = false
    end
end)


RunService.RenderStepped:Connect(function()
    if autoParryEnabled then
        local targetChar, dist = getNearestPlayer(14)
        if targetChar and dist <= 13.5 then
            local hum = targetChar:FindFirstChildOfClass("Humanoid")
            if hum and (#hum:GetPlayingAnimationTracks() > 0 or dist <= 10.5) then
                triggerAutoParry()
            end
        end
    end
    if veilAimEnabled and isChargingSpear then
        local targetChar = getNearestPlayer(150)
        if targetChar then
            local aimPart = targetChar:FindFirstChild("Head") or targetChar:FindFirstChild("HumanoidRootPart")
            local hrp = targetChar:FindFirstChild("HumanoidRootPart")
            if aimPart and hrp then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, aimPart.Position + (hrp.AssemblyLinearVelocity * 0.14))
            end
        end
    end
    if hitboxEnabled then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local hrp = plr.Character.HumanoidRootPart
                hrp.Size = Vector3.new(10, 10, 10)
                hrp.Transparency = 0.85
                hrp.CanCollide = false
            end
        end
    end
    if espPlayerEnabled then updatePlayerESP() end
    if fullbrightEnabled then
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.Brightness = 2
        Lighting.FogEnd = 100000
    end
    if speedBoostEnabled and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum and hum.WalkSpeed < 26 then hum.WalkSpeed = 26 end
    end
end)

RunService.Stepped:Connect(function()
    if noclipEnabled and LocalPlayer.Character then
        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then part.CanCollide = false end
        end
    end
end)

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    ScrollFrame.Visible = not minimized
    Watermark.Visible = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 210, 0, 26) or UDim2.new(0, 210, 0, 275)
    MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
    autoParryEnabled, veilAimEnabled, hitboxEnabled, espPlayerEnabled, espGenEnabled, fullbrightEnabled, noclipEnabled, speedBoostEnabled = false, false, false, false, false, false, false, false
    updatePlayerESP()
    updateGenESP()
    Lighting.Ambient, Lighting.Brightness, Lighting.FogEnd = origAmbient, origBrightness, origFogEnd
    ScreenGui:Destroy()
end)
