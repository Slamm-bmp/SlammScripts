-- Slamm Violence District Script (Delta Executor)
-- By: Slamm

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer

for _, v in ipairs(CoreGui:GetChildren()) do
    if v.Name == "SlammVD_GUI" then
        v:Destroy()
    end
end

local Settings = {
    EspPlayers = false,
    EspGenerators = false,
    EspPallets = false,
    AutoSkillCheck = false,
    Fullbright = false,
    CustomSpeed = false,
    WalkSpeedValue = 22
}

local OrigAmbient = Lighting.Ambient
local OrigOutdoor = Lighting.OutdoorAmbient
local OrigBrightness = Lighting.Brightness
local OrigFogEnd = Lighting.FogEnd

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SlammVD_GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 260, 0, 310)
MainFrame.Position = UDim2.new(0.5, -130, 0.25, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 34)
TitleBar.BackgroundColor3 = Color3.fromRGB(32, 35, 44)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleBar

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(1, -70, 1, 0)
TitleText.Position = UDim2.new(0, 10, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "Slamm - Violence District"
TitleText.TextColor3 = Color3.fromRGB(240, 240, 240)
TitleText.TextSize = 14
TitleText.Font = Enum.Font.GothamSemibold
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 26, 0, 26)
MinBtn.Position = UDim2.new(1, -58, 0, 4)
MinBtn.BackgroundColor3 = Color3.fromRGB(55, 60, 75)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 16
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Parent = TitleBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 5)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Position = UDim2.new(1, -29, 0, 4)
CloseBtn.BackgroundColor3 = Color3.fromRGB(190, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 13
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TitleBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -20, 1, -44)
Content.Position = UDim2.new(0, 10, 0, 40)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 7)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Parent = Content

local function createToggle(text, settingKey, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 32)
    Btn.BackgroundColor3 = Color3.fromRGB(36, 40, 50)
    Btn.Text = text .. ": OFF"
    Btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    Btn.TextSize = 13
    Btn.Font = Enum.Font.GothamMedium
    Btn.Parent = Content
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    Btn.MouseButton1Click:Connect(function()
        Settings[settingKey] = not Settings[settingKey]
        if Settings[settingKey] then
            Btn.Text = text .. ": ON"
            Btn.BackgroundColor3 = Color3.fromRGB(38, 135, 75)
            Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            Btn.Text = text .. ": OFF"
            Btn.BackgroundColor3 = Color3.fromRGB(36, 40, 50)
            Btn.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
        if callback then
            callback(Settings[settingKey])
        end
    end)
    return Btn
end

local function applyHighlight(obj, nameTag, color, textLabel)
    if not obj or not obj.Parent then return end
    local hl = obj:FindFirstChild(nameTag)
    if not hl then
        hl = Instance.new("Highlight")
        hl.Name = nameTag
        hl.FillColor = color
        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
        hl.FillTransparency = 0.55
        hl.OutlineTransparency = 0.1
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = obj
    end

    if textLabel then
        local bg = obj:FindFirstChild(nameTag .. "_Billboard")
        if not bg then
            bg = Instance.new("BillboardGui")
            bg.Name = nameTag .. "_Billboard"
            bg.Size = UDim2.new(0, 120, 0, 30)
            bg.StudsOffset = Vector3.new(0, 3, 0)
            bg.AlwaysOnTop = true
            bg.Parent = obj

            local lbl = Instance.new("TextLabel")
            lbl.Name = "Label"
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.TextColor3 = color
            lbl.TextStrokeTransparency = 0.2
            lbl.TextSize = 12
            lbl.Font = Enum.Font.GothamBold
            lbl.Text = textLabel
            lbl.Parent = bg
        else
            local lbl = bg:FindFirstChild("Label")
            if lbl then
                lbl.Text = textLabel
            end
        end
    end
end

local function clearHighlights(nameTag)
    for _, desc in ipairs(workspace:GetDescendants()) do
        if desc.Name == nameTag or desc.Name == (nameTag .. "_Billboard") then
            desc:Destroy()
        end
    end
end

createToggle("ESP Killer & Survivor", "EspPlayers", function(state)
    if not state then
        clearHighlights("SlammPlayerESP")
    end
end)

createToggle("ESP Generator & Gate", "EspGenerators", function(state)
    if not state then
        clearHighlights("SlammGenESP")
    end
end)

createToggle("ESP Pallet / Papan", "EspPallets", function(state)
    if not state then
        clearHighlights("SlammPalletESP")
    end
end)

createToggle("Auto Skill Check", "AutoSkillCheck")

createToggle("Map Terang (Fullbright)", "Fullbright", function(state)
    if not state then
        Lighting.Ambient = OrigAmbient
        Lighting.OutdoorAmbient = OrigOutdoor
        Lighting.Brightness = OrigBrightness
        Lighting.FogEnd = OrigFogEnd
    end
end)

createToggle("Lari Cepat (Speed 22)", "CustomSpeed", function(state)
    if not state and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = 16
    end
end)

local SpeedRow = Instance.new("Frame")
SpeedRow.Size = UDim2.new(1, 0, 0, 28)
SpeedRow.BackgroundTransparency = 1
SpeedRow.Parent = Content

local SpeedDown = Instance.new("TextButton")
SpeedDown.Size = UDim2.new(0.25, -3, 1, 0)
SpeedDown.BackgroundColor3 = Color3.fromRGB(45, 50, 62)
SpeedDown.Text = "- Speed"
SpeedDown.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedDown.TextSize = 12
SpeedDown.Font = Enum.Font.GothamBold
SpeedDown.Parent = SpeedRow
Instance.new("UICorner", SpeedDown).CornerRadius = UDim.new(0, 5)

local SpeedDisplay = Instance.new("TextLabel")
SpeedDisplay.Size = UDim2.new(0.5, 0, 1, 0)
SpeedDisplay.Position = UDim2.new(0.25, 0, 0, 0)
SpeedDisplay.BackgroundTransparency = 1
SpeedDisplay.Text = "Speed: 22"
SpeedDisplay.TextColor3 = Color3.fromRGB(220, 220, 220)
SpeedDisplay.TextSize = 12
SpeedDisplay.Font = Enum.Font.GothamSemibold
SpeedDisplay.Parent = SpeedRow

local SpeedUp = Instance.new("TextButton")
SpeedUp.Size = UDim2.new(0.25, -3, 1, 0)
SpeedUp.Position = UDim2.new(0.75, 3, 0, 0)
SpeedUp.BackgroundColor3 = Color3.fromRGB(45, 50, 62)
SpeedUp.Text = "+ Speed"
SpeedUp.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedUp.TextSize = 12
SpeedUp.Font = Enum.Font.GothamBold
SpeedUp.Parent = SpeedRow
Instance.new("UICorner", SpeedUp).CornerRadius = UDim.new(0, 5)

SpeedDown.MouseButton1Click:Connect(function()
    Settings.WalkSpeedValue = math.max(16, Settings.WalkSpeedValue - 2)
    SpeedDisplay.Text = "Speed: " .. tostring(Settings.WalkSpeedValue)
end)

SpeedUp.MouseButton1Click:Connect(function()
    Settings.WalkSpeedValue = math.min(60, Settings.WalkSpeedValue + 2)
    SpeedDisplay.Text = "Speed: " .. tostring(Settings.WalkSpeedValue)
end)

local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, 0, 0, 18)
Footer.BackgroundTransparency = 1
Footer.Text = "By: Slamm | Violence District"
Footer.TextColor3 = Color3.fromRGB(130, 135, 150)
Footer.TextSize = 11
Footer.Font = Enum.Font.Gotham
Footer.Parent = Content

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Content.Visible = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 260, 0, 34) or UDim2.new(0, 260, 0, 310)
    MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
    clearHighlights("SlammPlayerESP")
    clearHighlights("SlammGenESP")
    clearHighlights("SlammPalletESP")
    Lighting.Ambient = OrigAmbient
    Lighting.OutdoorAmbient = OrigOutdoor
    Lighting.Brightness = OrigBrightness
    Lighting.FogEnd = OrigFogEnd
    ScreenGui:Destroy()
end)

task.spawn(function()
    while ScreenGui and ScreenGui.Parent do
        if Settings.EspGenerators or Settings.EspPallets then
            local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("Model") or obj:IsA("BasePart") then
                    local lowerName = obj.Name:lower()
                    if Settings.EspGenerators and (lowerName:find("generator") or lowerName:find("gen_") or lowerName:find("exitgate") or lowerName:find("gate")) then
                        local pos = obj:IsA("Model") and (obj.PrimaryPart and obj.PrimaryPart.Position or obj:GetPivot().Position) or obj.Position
                        local dist = myRoot and math.floor((myRoot.Position - pos).Magnitude) or 0
                        local isGate = lowerName:find("gate")
                        local col = isGate and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(0, 210, 255)
                        local tag = isGate and ("Gate [" .. dist .. "m]") or ("Gen [" .. dist .. "m]")
                        applyHighlight(obj, "SlammGenESP", col, tag)
                    elseif Settings.EspPallets and lowerName:find("pallet") then
                        applyHighlight(obj, "SlammPalletESP", Color3.fromRGB(255, 215, 0), nil)
                    end
                end
            end
        end
        task.wait(2)
    end
end)

RunService.RenderStepped:Connect(function()
    if not ScreenGui or not ScreenGui.Parent then return end

    if Settings.Fullbright then
        Lighting.Ambient = Color3.fromRGB(220, 220, 220)
        Lighting.OutdoorAmbient = Color3.fromRGB(220, 220, 220)
        Lighting.Brightness = 2
        Lighting.FogEnd = 100000
    end

    if Settings.CustomSpeed and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum and hum.WalkSpeed ~= Settings.WalkSpeedValue then
            hum.WalkSpeed = Settings.WalkSpeedValue
        end
    end

    if Settings.EspPlayers then
        local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local root = plr.Character:FindFirstChild("HumanoidRootPart")
                if root then
                    local dist = myRoot and math.floor((myRoot.Position - root.Position).Magnitude) or 0
                    local isKiller = false
                    if plr.Team and plr.Team.Name:lower():find("killer") then
                        isKiller = true
                    elseif plr.Character:GetAttribute("IsKiller") == true or plr.Character:GetAttribute("Killer") == true then
                        isKiller = true
                    else
                        for _, item in ipairs(plr.Character:GetChildren()) do
                            if item:IsA("Tool") or item.Name:lower():find("weapon") or item.Name:lower():find("knife") or item.Name:lower():find("machete") then
                                isKiller = true
                                break
                            end
                        end
                    end

                    local color = isKiller and Color3.fromRGB(255, 45, 45) or Color3.fromRGB(50, 235, 90)
                    local role = isKiller and "[KILLER]" or "[SURVIVOR]"
                    applyHighlight(plr.Character, "SlammPlayerESP", color, role .. " " .. plr.Name .. " (" .. dist .. "m)")
                end
            end
        end
    end

    if Settings.AutoSkillCheck then
        local pGui = LocalPlayer:FindFirstChild("PlayerGui")
        if pGui then
            for _, gui in ipairs(pGui:GetDescendants()) do
                if gui:IsA("GuiObject") and gui.Visible and (gui.Name:lower():find("skillcheck") or gui.Name:lower():find("needle") or gui.Name:lower():find("pointer")) then
                    local parent = gui.Parent
                    if parent then
                        local target = parent:FindFirstChild("Target") or parent:FindFirstChild("Zone") or parent:FindFirstChild("Success") or parent:FindFirstChild("SafeZone")
                        if target and target:IsA("GuiObject") then
                            local rotDiff = math.abs((gui.Rotation % 360) - (target.Rotation % 360))
                            if rotDiff <= 14 or rotDiff >= 346 then
                                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                                task.wait(0.03)
                                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
                            end
                        end
                    end
                end
            end
        end
    end
end)
