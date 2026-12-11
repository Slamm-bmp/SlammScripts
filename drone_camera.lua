-- Slamm Drone Camera / Freecam (Mobile & PC)
-- By: Slamm

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

for _, v in ipairs(CoreGui:GetChildren()) do
    if v.Name == "SlammDrone_GUI" then
        v:Destroy()
    end
end

local DroneActive = false
local DroneSpeed = 1.5
local CamCFrame = Camera.CFrame
local SavedWalkSpeed = 16
local SavedJumpPower = 50
local SavedAnchored = false

local MoveFlags = {
    Forward = false,
    Backward = false,
    Left = false,
    Right = false,
    Up = false,
    Down = false
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SlammDrone_GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- Panel Utama (Atas)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 240, 0, 165)
MainFrame.Position = UDim2.new(0.5, -120, 0.08, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 32)
TitleBar.BackgroundColor3 = Color3.fromRGB(32, 35, 44)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 8)

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(1, -65, 1, 0)
TitleText.Position = UDim2.new(0, 10, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "Slamm - Drone Camera"
TitleText.TextColor3 = Color3.fromRGB(240, 240, 240)
TitleText.TextSize = 13
TitleText.Font = Enum.Font.GothamSemibold
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 24, 0, 24)
MinBtn.Position = UDim2.new(1, -54, 0, 4)
MinBtn.BackgroundColor3 = Color3.fromRGB(55, 60, 75)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 15
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Parent = TitleBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 5)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -27, 0, 4)
CloseBtn.BackgroundColor3 = Color3.fromRGB(190, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 12
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Parent = TitleBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -16, 1, -38)
Content.Position = UDim2.new(0, 8, 0, 36)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(1, 0, 0, 32)
ToggleBtn.Position = UDim2.new(0, 0, 0, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(36, 40, 50)
ToggleBtn.Text = "Mode Drone: OFF"
ToggleBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
ToggleBtn.TextSize = 13
ToggleBtn.Font = Enum.Font.GothamSemibold
ToggleBtn.Parent = Content
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 6)

-- Kontrol Kecepatan
local SpeedRow = Instance.new("Frame")
SpeedRow.Size = UDim2.new(1, 0, 0, 28)
SpeedRow.Position = UDim2.new(0, 0, 0, 38)
SpeedRow.BackgroundTransparency = 1
SpeedRow.Parent = Content

local SpeedDown = Instance.new("TextButton")
SpeedDown.Size = UDim2.new(0.28, 0, 1, 0)
SpeedDown.BackgroundColor3 = Color3.fromRGB(45, 50, 62)
SpeedDown.Text = "- Speed"
SpeedDown.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedDown.TextSize = 12
SpeedDown.Font = Enum.Font.GothamBold
SpeedDown.Parent = SpeedRow
Instance.new("UICorner", SpeedDown).CornerRadius = UDim.new(0, 5)

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(0.44, 0, 1, 0)
SpeedLabel.Position = UDim2.new(0.28, 0, 0, 0)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "Speed: 1.5"
SpeedLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
SpeedLabel.TextSize = 12
SpeedLabel.Font = Enum.Font.GothamSemibold
SpeedLabel.Parent = SpeedRow

local SpeedUp = Instance.new("TextButton")
SpeedUp.Size = UDim2.new(0.28, 0, 1, 0)
SpeedUp.Position = UDim2.new(0.72, 0, 0, 0)
SpeedUp.BackgroundColor3 = Color3.fromRGB(45, 50, 62)
SpeedUp.Text = "+ Speed"
SpeedUp.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedUp.TextSize = 12
SpeedUp.Font = Enum.Font.GothamBold
SpeedUp.Parent = SpeedRow
Instance.new("UICorner", SpeedUp).CornerRadius = UDim.new(0, 5)

-- Tombol Teleport ke Posisi Kamera
local TpBtn = Instance.new("TextButton")
TpBtn.Size = UDim2.new(1, 0, 0, 30)
TpBtn.Position = UDim2.new(0, 0, 0, 72)
TpBtn.BackgroundColor3 = Color3.fromRGB(45, 95, 175)
TpBtn.Text = "Teleport ke Posisi Drone"
TpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TpBtn.TextSize = 12
TpBtn.Font = Enum.Font.GothamSemibold
TpBtn.Parent = Content
Instance.new("UICorner", TpBtn).CornerRadius = UDim.new(0, 6)

local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, 0, 0, 16)
Footer.Position = UDim2.new(0, 0, 0, 106)
Footer.BackgroundTransparency = 1
Footer.Text = "Geser layar untuk arah | By: Slamm"
Footer.TextColor3 = Color3.fromRGB(130, 135, 150)
Footer.TextSize = 10
Footer.Font = Enum.Font.Gotham
Footer.Parent = Content

-- Panel Navigasi Terbang Sentuh (Bawah - Muncul saat Drone ON)
local NavFrame = Instance.new("Frame")
NavFrame.Size = UDim2.new(0, 290, 0, 115)
NavFrame.Position = UDim2.new(0.5, -145, 1, -135)
NavFrame.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
NavFrame.BackgroundTransparency = 0.25
NavFrame.BorderSizePixel = 0
NavFrame.Visible = false
NavFrame.Parent = ScreenGui
Instance.new("UICorner", NavFrame).CornerRadius = UDim.new(0, 10)

local function createHoldBtn(text, pos, size, flagName)
    local btn = Instance.new("TextButton")
    btn.Size = size
    btn.Position = pos
    btn.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamBold
    btn.Parent = NavFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseButton1Down:Connect(function()
        MoveFlags[flagName] = true
        btn.BackgroundColor3 = Color3.fromRGB(38, 135, 75)
    end)
    btn.MouseButton1Up:Connect(function()
        MoveFlags[flagName] = false
        btn.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
    end)
    btn.MouseLeave:Connect(function()
        MoveFlags[flagName] = false
        btn.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
    end)
    return btn
end

-- Tombol Kiri (Maju, Mundur, Kiri, Kanan)
createHoldBtn("Maju", UDim2.new(0, 62, 0, 10), UDim2.new(0, 52, 0, 44), "Forward")
createHoldBtn("Mundur", UDim2.new(0, 62, 0, 60), UDim2.new(0, 52, 0, 44), "Backward")
createHoldBtn("Kiri", UDim2.new(0, 6, 0, 60), UDim2.new(0, 52, 0, 44), "Left")
createHoldBtn("Kanan", UDim2.new(0, 118, 0, 60), UDim2.new(0, 52, 0, 44), "Right")

-- Tombol Kanan (Naik & Turun)
createHoldBtn("Naik", UDim2.new(1, -96, 0, 10), UDim2.new(0, 86, 0, 44), "Up")
createHoldBtn("Turun", UDim2.new(1, -96, 0, 60), UDim2.new(0, 86, 0, 44), "Down")

-- Fungsi Aktifkan / Matikan Drone
local function setDroneState(state)
    DroneActive = state
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")

    if DroneActive then
        CamCFrame = Camera.CFrame
        if hum then
            SavedWalkSpeed = hum.WalkSpeed
            SavedJumpPower = hum.JumpPower
            hum.WalkSpeed = 0
            hum.JumpPower = 0
        end
        if root then
            SavedAnchored = root.Anchored
            root.Anchored = true
        end
        ToggleBtn.Text = "Mode Drone: ON"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(38, 135, 75)
        NavFrame.Visible = true
    else
        if hum then
            hum.WalkSpeed = SavedWalkSpeed
            hum.JumpPower = SavedJumpPower
        end
        if root then
            root.Anchored = SavedAnchored
        end
        Camera.CameraType = Enum.CameraType.Custom
        ToggleBtn.Text = "Mode Drone: OFF"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(36, 40, 50)
        NavFrame.Visible = false
        for k in pairs(MoveFlags) do
            MoveFlags[k] = false
        end
    end
end

ToggleBtn.MouseButton1Click:Connect(function()
    setDroneState(not DroneActive)
end)

SpeedDown.MouseButton1Click:Connect(function()
    DroneSpeed = math.max(0.2, math.floor((DroneSpeed - 0.3) * 10 + 0.5) / 10)
    SpeedLabel.Text = "Speed: " .. tostring(DroneSpeed)
end)

SpeedUp.MouseButton1Click:Connect(function()
    DroneSpeed = math.min(10, math.floor((DroneSpeed + 0.3) * 10 + 0.5) / 10)
    SpeedLabel.Text = "Speed: " .. tostring(DroneSpeed)
end)

TpBtn.MouseButton1Click:Connect(function()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root and DroneActive then
        local wasAnchored = root.Anchored
        root.Anchored = false
        root.CFrame = CFrame.new(CamCFrame.Position)
        task.wait(0.05)
        if DroneActive then
            root.Anchored = wasAnchored
        end
    end
end)

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Content.Visible = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 240, 0, 32) or UDim2.new(0, 240, 0, 165)
    MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
    if DroneActive then
        setDroneState(false)
    end
    ScreenGui:Destroy()
end)

-- Loop Pergerakan Kamera Drone
RunService:BindToRenderStep("SlammDroneStep", Enum.RenderPriority.Camera.Value + 1, function()
    if not DroneActive or not ScreenGui or not ScreenGui.Parent then
        return
    end

    -- Ambil rotasi terbaru dari geseran layar / mouse kamera Roblox
    local lookRot = Camera.CFrame - Camera.CFrame.Position
    local pos = CamCFrame.Position

    local moveVec = Vector3.new(0, 0, 0)

    -- Input Tombol Layar HP
    if MoveFlags.Forward then moveVec = moveVec + lookRot.LookVector end
    if MoveFlags.Backward then moveVec = moveVec - lookRot.LookVector end
    if MoveFlags.Right then moveVec = moveVec + lookRot.RightVector end
    if MoveFlags.Left then moveVec = moveVec - lookRot.RightVector end
    if MoveFlags.Up then moveVec = moveVec + Vector3.new(0, 1, 0) end
    if MoveFlags.Down then moveVec = moveVec - Vector3.new(0, 1, 0) end

    -- Input Keyboard (jika pakai keyboard)
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveVec = moveVec + lookRot.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveVec = moveVec - lookRot.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveVec = moveVec + lookRot.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveVec = moveVec - lookRot.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.E) or UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveVec = moveVec + Vector3.new(0, 1, 0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.Q) or UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveVec = moveVec - Vector3.new(0, 1, 0) end

    if moveVec.Magnitude > 0 then
        pos = pos + (moveVec.Unit * DroneSpeed)
    end

    CamCFrame = CFrame.new(pos) * lookRot
    Camera.CFrame = CamCFrame
end)
