-- [[ SlammScripts | Grow a Garden 2 (GAG2) Auto Farm ]] --
-- Compatible with Delta Executor (Mobile/Android)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

-- Pengaturan Fitur
local Config = {
    AutoHarvest = false,
    AutoPlant = false,
    AutoSell = false,
    AntiAFK = true,
    ScanRadius = 60
}

-- Anti-AFK Bawaan
LocalPlayer.Idled:Connect(function()
    if Config.AntiAFK then
        VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
        task.wait(1)
        VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    end
end)

-- Fungsi Cari Plot / Garden Milik Sendiri
local function GetMyGarden()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("StringValue") or obj:IsA("ObjectValue") then
            if tostring(obj.Value) == LocalPlayer.Name or obj.Value == LocalPlayer then
                if obj.Parent and (obj.Parent.Name:lower():find("plot") or obj.Parent.Name:lower():find("garden") or obj.Parent.Name:lower():find("farm")) then
                    return obj.Parent
                end
            end
        end
    end
    return workspace
end

-- Fungsi Auto Harvest (Panen Otomatis)
local function DoHarvest()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    local garden = GetMyGarden()
    for _, prompt in ipairs(garden:GetDescendants()) do
        if not Config.AutoHarvest then break end
        if prompt:IsA("ProximityPrompt") and prompt.Enabled then
            local action = (prompt.ActionText .. prompt.ObjectText):lower()
            if action:find("harvest") or action:find("collect") or action:find("pick") or action:find("panen") then
                local part = prompt.Parent:IsA("BasePart") and prompt.Parent or prompt.Parent:FindFirstChildWhichIsA("BasePart")
                if part and (part.Position - root.Position).Magnitude <= Config.ScanRadius then
                    fireproximityprompt(prompt)
                    task.wait(0.15)
                end
            end
        end
    end
end

-- Fungsi Auto Plant (Tanam Benih yang Sedang Dipegang)
local function DoPlant()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    -- Pastikan memegang Seed di tangan
    local tool = char:FindFirstChildWhichIsA("Tool")
    if not tool then
        for _, item in ipairs(LocalPlayer.Backpack:GetChildren()) do
            if item:IsA("Tool") and item.Name:lower():find("seed") then
                char.Humanoid:EquipTool(item)
                tool = item
                task.wait(0.2)
                break
            end
        end
    end

    if tool and tool.Name:lower():find("seed") then
        local garden = GetMyGarden()
        for _, prompt in ipairs(garden:GetDescendants()) do
            if not Config.AutoPlant then break end
            if prompt:IsA("ProximityPrompt") and prompt.Enabled then
                local action = (prompt.ActionText .. prompt.ObjectText):lower()
                if action:find("plant") or action:find("tanam") or action:find("soil") then
                    local part = prompt.Parent:IsA("BasePart") and prompt.Parent or prompt.Parent:FindFirstChildWhichIsA("BasePart")
                    if part and (part.Position - root.Position).Magnitude <= Config.ScanRadius then
                        fireproximityprompt(prompt)
                        task.wait(0.2)
                    end
                end
            end
        end
    end
end

-- Fungsi Auto Sell (Jual Otomatis)
local function DoSell()
    for _, remote in ipairs(ReplicatedStorage:GetDescendants()) do
        if remote:IsA("RemoteEvent") then
            local name = remote.Name:lower()
            if name:find("sellall") or name:find("sell_all") or (name:find("sell") and not name:find("buy")) then
                pcall(function()
                    remote:FireServer()
                    remote:FireServer("All")
                end)
            end
        end
    end
end

-- Loop Utama
task.spawn(function()
    while task.wait(0.8) do
        if Config.AutoHarvest then pcall(DoHarvest) end
        if Config.AutoPlant then pcall(DoPlant) end
    end
end)

task.spawn(function()
    while task.wait(5) do
        if Config.AutoSell then pcall(DoSell) end
    end
end)

-- [[ GUI Minimalis Draggable ]] --
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SlammGAG2GUI"
ScreenGui.ResetOnSpawn = false
pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 220, 0, 200)
MainFrame.Position = UDim2.new(0.5, -110, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 28, 34)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true

local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 34)
Title.BackgroundColor3 = Color3.fromRGB(34, 139, 87)
Title.Text = "SlammScripts | GAG 2"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 8)

local function CreateToggle(text, yPos, configKey)
    local Btn = Instance.new("TextButton", MainFrame)
    Btn.Size = UDim2.new(0.9, 0, 0, 34)
    Btn.Position = UDim2.new(0.05, 0, 0, yPos)
    Btn.BackgroundColor3 = Color3.fromRGB(45, 50, 60)
    Btn.Text = text .. ": OFF"
    Btn.TextColor3 = Color3.fromRGB(230, 230, 230)
    Btn.Font = Enum.Font.GothamSemibold
    Btn.TextSize = 13
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    Btn.MouseButton1Click:Connect(function()
        Config[configKey] = not Config[configKey]
        Btn.Text = text .. (Config[configKey] and ": ON" or ": OFF")
        Btn.BackgroundColor3 = Config[configKey] and Color3.fromRGB(46, 160, 67) or Color3.fromRGB(45, 50, 60)
    end)
end

CreateToggle("Auto Harvest", 44, "AutoHarvest")
CreateToggle("Auto Plant Seed", 86, "AutoPlant")
CreateToggle("Auto Sell All", 128, "AutoSell")

local CloseBtn = Instance.new("TextButton", MainFrame)
CloseBtn.Size = UDim2.new(0.9, 0, 0, 24)
CloseBtn.Position = UDim2.new(0.05, 0, 0, 168)
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
CloseBtn.Text = "Tutup GUI"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.Gotham
CloseBtn.TextSize = 12
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)
