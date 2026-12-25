local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "ForestRGBGui"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 210, 0, 96)
frame.Position = UDim2.new(0, 16, 0.5, -48)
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
btn.Size = UDim2.new(1, -16, 0, 34)
btn.Position = UDim2.new(0, 8, 0, 44)
btn.BackgroundColor3 = Color3.fromRGB(32, 40, 36)
btn.Text = "Night Vision: OFF"
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Font = Enum.Font.GothamSemibold
btn.TextSize = 13
btn.Parent = frame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = btn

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

local hue = 0
RunService.RenderStepped:Connect(function(dt)
hue = (hue + dt * 0.25) % 1
gradient.Rotation = (gradient.Rotation + dt * 90) % 360
title.TextColor3 = Color3.fromHSV(hue, 0.75, 1)
end)
