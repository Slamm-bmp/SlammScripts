local Players = game:GetService("Players")
local VU = game:GetService("VirtualUser")
local lp = Players.LocalPlayer

local autoCollect = false
local RANGE = 25
local keys = {"harvest", "collect", "pick", "panen", "ambil"}

lp.Idled:Connect(function()
    VU:CaptureController()
    VU:ClickButton2(Vector2.new())
end)

local gui = Instance.new("ScreenGui")
gui.Name = "GAG2Hub"
gui.ResetOnSpawn = false
gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 160, 0, 40)
btn.Position = UDim2.new(0, 20, 0.4, 0)
btn.BackgroundColor3 = Color3.fromRGB(170, 40, 40)
btn.TextColor3 = Color3.new(1, 1, 1)
btn.Text = "Auto Collect: OFF"
btn.Active = true
btn.Draggable = true
btn.Parent = gui

btn.MouseButton1Click:Connect(function()
    autoCollect = not autoCollect
    btn.Text = "Auto Collect: " .. (autoCollect and "ON" or "OFF")
    btn.BackgroundColor3 = autoCollect and Color3.fromRGB(40, 150, 60) or Color3.fromRGB(170, 40, 40)
end)

local function match(t)
    t = string.lower(t or "")
    for _, k in ipairs(keys) do
        if string.find(t, k, 1, true) then return true end
    end
    return false
end

task.spawn(function()
    while gui.Parent do
        task.wait(0.4)
        if autoCollect then
            local char = lp.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp and fireproximityprompt then
                for _, p in ipairs(workspace:GetDescendants()) do
                    if p:IsA("ProximityPrompt") and p.Enabled and match(p.ActionText) then
                        local part = p.Parent
                        if part and part:IsA("BasePart") and (part.Position - hrp.Position).Magnitude <= RANGE then
                            fireproximityprompt(p)
                        end
                    end
                end
            end
        end
    end
end)
