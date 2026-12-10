-- Fly GUI Mobile & PC Compatible
-- Author: Slamm

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Pengaturan Awal
local flying = false
local minimized = false
local minimized = false
local speed = 50
local bodyGyro, bodyVelocity

-- Membuat Elemen GUI
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local MinBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local MinBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local ToggleBtn = Instance.new("TextButton")
local SpeedLabel = Instance.new("TextLabel")
local PlusBtn = Instance.new("TextButton")
local MinusBtn = Instance.new("TextButton")
local Watermark = Instance.new("TextLabel")

-- Memasang GUI ke CoreGui atau PlayerGui
pcall(function()
    ScreenGui.Parent = game:GetService("CoreGui")
end)
if not ScreenGui.Parent then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end
ScreenGui.ResetOnSpawn = false

-- Desain Kotak Utama (Draggable)
MainFrame.Name = "FlyGuiFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.1, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 170, 0, 132)
MainFrame.Active = true
MainFrame.Draggable = true

-- Judul GUI
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 25)
Title.Font = Enum.Font.GothamBold
Title.Text = "  Fly GUI"
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 14

-- Tombol Minimize (-)
MinBtn.Name = "MinBtn"
MinBtn.Parent = MainFrame
MinBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
MinBtn.BorderSizePixel = 0
MinBtn.Position = UDim2.new(1, -50, 0, 0)
MinBtn.Size = UDim2.new(0, 25, 0, 25)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 16

-- Tombol Close (X)
CloseBtn.Name = "CloseBtn"
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
CloseBtn.BorderSizePixel = 0
CloseBtn.Position = UDim2.new(1, -25, 0, 0)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14

-- Tombol ON / OFF
ToggleBtn.Parent = MainFrame
ToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Position = UDim2.new(0.1, 0, 0.25, 0)
ToggleBtn.Size = UDim2.new(0.8, 0, 0, 32)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "Fly: OFF"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 14

-- Tombol Kurangi Kecepatan (-)
MinusBtn.Parent = MainFrame
MinusBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
MinusBtn.BorderSizePixel = 0
MinusBtn.Position = UDim2.new(0.1, 0, 0.55, 0)
MinusBtn.Size = UDim2.new(0.22, 0, 0, 28)
MinusBtn.Font = Enum.Font.GothamBold
MinusBtn.Text = "-"
MinusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinusBtn.TextSize = 16

-- Teks Indikator Kecepatan
SpeedLabel.Parent = MainFrame
SpeedLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
SpeedLabel.BorderSizePixel = 0
SpeedLabel.Position = UDim2.new(0.35, 0, 0.55, 0)
SpeedLabel.Size = UDim2.new(0.3, 0, 0, 28)
SpeedLabel.Font = Enum.Font.Gotham
SpeedLabel.Text = tostring(speed)
SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedLabel.TextSize = 14

-- Tombol Tambah Kecepatan (+)
PlusBtn.Parent = MainFrame
PlusBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
PlusBtn.BorderSizePixel = 0
PlusBtn.Position = UDim2.new(0.68, 0, 0.55, 0)
PlusBtn.Size = UDim2.new(0.22, 0, 0, 28)
PlusBtn.Font = Enum.Font.GothamBold
PlusBtn.Text = "+"
PlusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
PlusBtn.TextSize = 16

-- Watermark Author
Watermark.Name = "Watermark"
Watermark.Parent = MainFrame
Watermark.BackgroundTransparency = 1
Watermark.Position = UDim2.new(0, 0, 0.81, 0)
Watermark.Size = UDim2.new(1, 0, 0, 20)
Watermark.Font = Enum.Font.GothamSemibold
Watermark.Text = "By: Slamm"
Watermark.TextColor3 = Color3.fromRGB(160, 160, 175)
Watermark.TextSize = 11

-- Logika Utama Terbang
local function startFly()
    local character = LocalPlayer.Character
    if not character then return end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not rootPart then return end

    flying = true
    ToggleBtn.Text = "Fly: ON"
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 170, 80)
    humanoid.PlatformStand = true

    bodyGyro = Instance.new("BodyGyro")
    bodyGyro.P = 9e4
    bodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)
    bodyGyro.CFrame = rootPart.CFrame
    bodyGyro.Parent = rootPart

    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    bodyVelocity.Parent = rootPart

    task.spawn(function()
        while flying and character and rootPart.Parent do
            RunService.RenderStepped:Wait()
            local cam = workspace.CurrentCamera
            local moveDir = humanoid.MoveDirection
            
            if moveDir.Magnitude > 0 then
                local camForward = cam.CFrame.LookVector
                local camRight = cam.CFrame.RightVector
                local flatForward = Vector3.new(camForward.X, 0, camForward.Z).Unit
                local flatRight = Vector3.new(camRight.X, 0, camRight.Z).Unit
                
                local forwardAmount = moveDir:Dot(flatForward)
                local rightAmount = moveDir:Dot(flatRight)
                
                local flyDirection = (camForward * forwardAmount) + (camRight * rightAmount)
                if flyDirection.Magnitude > 0 then
                    bodyVelocity.Velocity = flyDirection.Unit * speed
                else
                    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
                end
            else
                bodyVelocity.Velocity = Vector3.new(0, 0, 0)
            end
            
            bodyGyro.CFrame = cam.CFrame
        end
    end)
end

local function stopFly()
    flying = false
    ToggleBtn.Text = "Fly: OFF"
    ToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
    
    local character = LocalPlayer.Character
    if character then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.PlatformStand = false
        end
    end
    
    if bodyGyro then bodyGyro:Destroy() bodyGyro = nil end
    if bodyVelocity then bodyVelocity:Destroy() bodyVelocity = nil end
end

-- Event Klik Tombol Utama
ToggleBtn.MouseButton1Click:Connect(function()
    if flying then
        stopFly()
    else
        startFly()
    end
end)

PlusBtn.MouseButton1Click:Connect(function()
    speed = speed + 10
    SpeedLabel.Text = tostring(speed)
end)

MinusBtn.MouseButton1Click:Connect(function()
    if speed > 10 then
        speed = speed - 10
        SpeedLabel.Text = tostring(speed)
    end
end)

-- Event Minimize (-) dan Close (X)
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        ToggleBtn.Visible = false
        MinusBtn.Visible = false
        SpeedLabel.Visible = false
        PlusBtn.Visible = false
        Watermark.Visible = false
        MainFrame.Size = UDim2.new(0, 170, 0, 25)
        MinBtn.Text = "+"
    else
        ToggleBtn.Visible = true
        MinusBtn.Visible = true
        SpeedLabel.Visible = true
        PlusBtn.Visible = true
        Watermark.Visible = true
        MainFrame.Size = UDim2.new(0, 170, 0, 132)
        MinBtn.Text = "-"
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    if flying then
        stopFly()
    end
    ScreenGui:Destroy()
end)

-- Reset otomatis jika karakter mati / respawn
LocalPlayer.CharacterAdded:Connect(function()
    if flying then
        stopFly()
    end
end)

MinBtn.MouseButton1Click:Connect(function() minimized = not minimized ToggleBtn.Visible = not minimized MinusBtn.Visible = not minimized SpeedLabel.Visible = not minimized PlusBtn.Visible = not minimized Watermark.Visible = not minimized MainFrame.Size = minimized and UDim2.new(0,170,0,25) or UDim2.new(0,170,0,132) MinBtn.Text = minimized and "+" or "-" end)
CloseBtn.MouseButton1Click:Connect(function() if flying then stopFly() end ScreenGui:Destroy() end)
