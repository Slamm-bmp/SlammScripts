local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer

local espEnabled = false
local fullbrightEnabled = false
local speedEnabled = false
local noclipEnabled = false
local minimized = false

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local MinBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local Container = Instance.new("Frame")
local UIListLayout = Instance.new("UIListLayout")
local Watermark = Instance.new("TextLabel")

pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "IFGuiFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.08, 0, 0.25, 0)
MainFrame.Size = UDim2.new(0, 195, 0, 200)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 26)
Title.Font = Enum.Font.GothamBold
Title.Text = "  Identity Fraud"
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

Container.Parent = MainFrame
Container.BackgroundTransparency = 1
Container.Position = UDim2.new(0.08, 0, 0.16, 0)
Container.Size = UDim2.new(0.84, 0, 0.72, 0)

UIListLayout.Parent = Container
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 6)

Watermark.Parent = MainFrame
Watermark.BackgroundTransparency = 1
Watermark.Position = UDim2.new(0, 0, 0.89, 0)
Watermark.Size = UDim2.new(1, 0, 0, 20)
Watermark.Font = Enum.Font.GothamSemibold
Watermark.Text = "By: Slamm"
Watermark.TextColor3 = Color3.fromRGB(150, 150, 165)
Watermark.TextSize = 11

local function createToggle(text, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = Container
    btn.BackgroundColor3 = Color3.fromRGB(42, 42, 52)
    btn.BorderSizePixel = 0
    btn.Size = UDim2.new(1, 0, 0, 30)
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
end

local function updateESP()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") and obj ~= LocalPlayer.Character then
            local isPlayer = Players:GetPlayerFromCharacter(obj)
            local hl = obj:FindFirstChild("SlammIFESP")
            if espEnabled then
                if not hl then
                    hl = Instance.new("Highlight")
                    hl.Name = "SlammIFESP"
                    hl.FillTransparency = 0.45
                    hl.Parent = obj
                end
                hl.FillColor = isPlayer and Color3.fromRGB(40, 220, 100) or Color3.fromRGB(255, 35, 35)
            elseif hl then hl:Destroy() end
        end
    end
end

local origAmbient, origBrightness, origFogEnd = Lighting.Ambient, Lighting.Brightness, Lighting.FogEnd
createToggle("Monster & Player ESP", function(s) espEnabled = s if not s then updateESP() end end)
createToggle("Fullbright (Terang)", function(s) fullbrightEnabled = s if not s then Lighting.Ambient, Lighting.Brightness, Lighting.FogEnd = origAmbient, origBrightness, origFogEnd end end)
createToggle("Speed Boost (28)", function(s) speedEnabled = s if not s and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then LocalPlayer.Character:FindFirstChildOfClass("Humanoid").WalkSpeed = 16 end end)
createToggle("Noclip (Tembus Dinding)", function(s) noclipEnabled = s end)

RunService.RenderStepped:Connect(function()
    if espEnabled then updateESP() end
    if fullbrightEnabled then Lighting.Ambient = Color3.fromRGB(255,255,255) Lighting.Brightness = 2 Lighting.FogEnd = 100000 end
    if speedEnabled and LocalPlayer.Character then local h = LocalPlayer.Character:FindFirstChildOfClass("Humanoid") if h and h.WalkSpeed < 28 then h.WalkSpeed = 28 end end
end)

RunService.Stepped:Connect(function()
    if noclipEnabled and LocalPlayer.Character then for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end end end
end)

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Container.Visible = not minimized
    Watermark.Visible = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 195, 0, 26) or UDim2.new(0, 195, 0, 200)
    MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
    espEnabled, fullbrightEnabled, speedEnabled, noclipEnabled = false, false, false, false
    updateESP()
    Lighting.Ambient, Lighting.Brightness, Lighting.FogEnd = origAmbient, origBrightness, origFogEnd
    ScreenGui:Destroy()
end)
