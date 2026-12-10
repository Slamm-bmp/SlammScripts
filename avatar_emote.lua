local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local minimized = false
local activeTab = "Avatar"
local currentAnimTrack = nil

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local MinBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local TabAvatarBtn = Instance.new("TextButton")
local TabEmoteBtn = Instance.new("TextButton")
local AvatarPage = Instance.new("Frame")
local EmotePage = Instance.new("Frame")
local StatusLabel = Instance.new("TextLabel")
local Watermark = Instance.new("TextLabel")

pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "SlammAvatarEmote"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.08, 0, 0.20, 0)
MainFrame.Size = UDim2.new(0, 235, 0, 315)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 26)
Title.Font = Enum.Font.GothamBold
Title.Text = "  Avatar Copier & Emotes"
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

TabAvatarBtn.Parent = MainFrame
TabAvatarBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 75)
TabAvatarBtn.BorderSizePixel = 0
TabAvatarBtn.Position = UDim2.new(0.05, 0, 0.10, 0)
TabAvatarBtn.Size = UDim2.new(0.43, 0, 0, 24)
TabAvatarBtn.Font = Enum.Font.GothamBold
TabAvatarBtn.Text = "Copy Avatar"
TabAvatarBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TabAvatarBtn.TextSize = 11

TabEmoteBtn.Parent = MainFrame
TabEmoteBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
TabEmoteBtn.BorderSizePixel = 0
TabEmoteBtn.Position = UDim2.new(0.52, 0, 0.10, 0)
TabEmoteBtn.Size = UDim2.new(0.43, 0, 0, 24)
TabEmoteBtn.Font = Enum.Font.GothamBold
TabEmoteBtn.Text = "Semua Emote"
TabEmoteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TabEmoteBtn.TextSize = 11

AvatarPage.Parent = MainFrame
AvatarPage.BackgroundTransparency = 1
AvatarPage.Position = UDim2.new(0.05, 0, 0.19, 0)
AvatarPage.Size = UDim2.new(0.90, 0, 0.67, 0)

EmotePage.Parent = MainFrame
EmotePage.BackgroundTransparency = 1
EmotePage.Position = UDim2.new(0.05, 0, 0.19, 0)
EmotePage.Size = UDim2.new(0.90, 0, 0.67, 0)
EmotePage.Visible = false

StatusLabel.Parent = MainFrame
StatusLabel.BackgroundTransparency = 1
StatusLabel.Position = UDim2.new(0.05, 0, 0.87, 0)
StatusLabel.Size = UDim2.new(0.90, 0, 0, 16)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Text = "Siap digunakan!"
StatusLabel.TextColor3 = Color3.fromRGB(180, 230, 180)
StatusLabel.TextSize = 10

Watermark.Parent = MainFrame
Watermark.BackgroundTransparency = 1
Watermark.Position = UDim2.new(0, 0, 0.925, 0)
Watermark.Size = UDim2.new(1, 0, 0, 18)
Watermark.Font = Enum.Font.GothamSemibold
Watermark.Text = "By: Slamm"
Watermark.TextColor3 = Color3.fromRGB(150, 150, 165)
Watermark.TextSize = 11

local AvSearchBox = Instance.new("TextBox")
AvSearchBox.Parent = AvatarPage
AvSearchBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
AvSearchBox.BorderSizePixel = 0
AvSearchBox.Size = UDim2.new(0.65, 0, 0, 26)
AvSearchBox.Font = Enum.Font.GothamSemibold
AvSearchBox.PlaceholderText = "Cari / Ketik Username..."
AvSearchBox.Text = ""
AvSearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
AvSearchBox.TextSize = 11

local AvCopyBtn = Instance.new("TextButton")
AvCopyBtn.Parent = AvatarPage
AvCopyBtn.BackgroundColor3 = Color3.fromRGB(50, 120, 190)
AvCopyBtn.BorderSizePixel = 0
AvCopyBtn.Position = UDim2.new(0.68, 0, 0, 0)
AvCopyBtn.Size = UDim2.new(0.32, 0, 0, 26)
AvCopyBtn.Font = Enum.Font.GothamBold
AvCopyBtn.Text = "Copy"
AvCopyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AvCopyBtn.TextSize = 11

local AvResetBtn = Instance.new("TextButton")
AvResetBtn.Parent = AvatarPage
AvResetBtn.BackgroundColor3 = Color3.fromRGB(160, 70, 40)
AvResetBtn.BorderSizePixel = 0
AvResetBtn.Position = UDim2.new(0, 0, 0.14, 0)
AvResetBtn.Size = UDim2.new(1, 0, 0, 22)
AvResetBtn.Font = Enum.Font.GothamSemibold
AvResetBtn.Text = "Reset ke Avatar Asli"
AvResetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AvResetBtn.TextSize = 10

local AvList = Instance.new("ScrollingFrame")
AvList.Parent = AvatarPage
AvList.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
AvList.BorderSizePixel = 0
AvList.Position = UDim2.new(0, 0, 0.27, 0)
AvList.Size = UDim2.new(1, 0, 0.73, 0)
AvList.ScrollBarThickness = 3

local AvLayout = Instance.new("UIListLayout")
AvLayout.Parent = AvList
AvLayout.Padding = UDim.new(0, 4)

local function applyAvatarByUserId(userId, labelName)
    StatusLabel.Text = "Memuat avatar " .. labelName .. "..."
    task.spawn(function()
        local ok, desc = pcall(function()
            return Players:GetHumanoidDescriptionFromUserId(userId)
        end)
        if ok and desc and LocalPlayer.Character then
            local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then
                for _, acc in ipairs(LocalPlayer.Character:GetChildren()) do
                    if acc:IsA("Accessory") or acc:IsA("Shirt") or acc:IsA("Pants") or acc:IsA("ShirtGraphic") then
                        acc:Destroy()
                    end
                end
                pcall(function() hum:ApplyDescriptionClientServer(desc) end)
                pcall(function() hum:ApplyDescription(desc) end)
                StatusLabel.Text = "Berhasil copy: " .. labelName
            end
        else
            StatusLabel.Text = "Gagal! Username tidak ditemukan."
        end
    end)
end

local function refreshPlayerList(filter)
    for _, c in ipairs(AvList:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    filter = string.lower(filter or "")
    local count = 0
    for _, plr in ipairs(Players:GetPlayers()) do
        if filter == "" or string.find(string.lower(plr.Name), filter) or string.find(string.lower(plr.DisplayName), filter) then
            count = count + 1
            local b = Instance.new("TextButton")
            b.Parent = AvList
            b.BackgroundColor3 = Color3.fromRGB(38, 38, 46)
            b.BorderSizePixel = 0
            b.Size = UDim2.new(1, -4, 0, 24)
            b.Font = Enum.Font.GothamSemibold
            b.Text = "  " .. plr.DisplayName .. " (@" .. plr.Name .. ")"
            b.TextXAlignment = Enum.TextXAlignment.Left
            b.TextColor3 = Color3.fromRGB(240, 240, 240)
            b.TextSize = 10
            b.MouseButton1Click:Connect(function()
                applyAvatarByUserId(plr.UserId, plr.Name)
            end)
        end
    end
    AvList.CanvasSize = UDim2.new(0, 0, 0, count * 28)
end

AvSearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    refreshPlayerList(AvSearchBox.Text)
end)

AvCopyBtn.MouseButton1Click:Connect(function()
    local target = AvSearchBox.Text:match("^%s*(.-)%s*$")
    if target == "" then return end
    if tonumber(target) then
        applyAvatarByUserId(tonumber(target), target)
    else
        local ok, uid = pcall(function() return Players:GetUserIdFromNameAsync(target) end)
        if ok and uid then
            applyAvatarByUserId(uid, target)
        else
            StatusLabel.Text = "Akun '" .. target .. "' tidak ada!"
        end
    end
end)

AvResetBtn.MouseButton1Click:Connect(function()
    applyAvatarByUserId(LocalPlayer.UserId, LocalPlayer.Name)
end)
refreshPlayerList("")

local emotesData = {
    {name = "Floss Dance", id = "5917459365"},
    {name = "Default Dance (Fortnite)", id = "3333499508"},
    {name = "Take The L", id = "3333136415"},
    {name = "Orange Justice", id = "3262592866"},
    {name = "Hype Dance", id = "3695333486"},
    {name = "Boogie Down", id = "3333432454"},
    {name = "Slick / Smooth", id = "3695300085"},
    {name = "Shuffle Dance", id = "4349242221"},
    {name = "Robot Dance", id = "3338025566"},
    {name = "Crab Rave", id = "5915648917"},
    {name = "Macarena", id = "5918726674"},
    {name = "Gangnam Style", id = "5917570207"},
    {name = "Breakdance / B-Boy", id = "5915693819"},
    {name = "Backflip / Salto", id = "5917459365"},
    {name = "T-Pose", id = "3338010159"},
    {name = "Zombie Walk", id = "616163682"},
    {name = "Ninja Run", id = "656118852"},
    {name = "Levitate / Melayang", id = "616006778"},
    {name = "Salute / Hormat", id = "3360689775"},
    {name = "Wave / Melambai", id = "507770239"},
    {name = "Point / Menunjuk", id = "507770453"},
    {name = "Laugh / Tertawa", id = "507770818"},
    {name = "Cheer / Sorak", id = "507770677"},
    {name = "Stadium / Selebrasi", id = "3360686498"},
    {name = "Tilt / Miring", id = "3360692915"},
    {name = "Shrug / Angkat Bahu", id = "3360695831"},
    {name = "Hero Landing", id = "5104344710"},
    {name = "Dab", id = "183412246"}
}

local EmSearchBox = Instance.new("TextBox")
EmSearchBox.Parent = EmotePage
EmSearchBox.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
EmSearchBox.BorderSizePixel = 0
EmSearchBox.Size = UDim2.new(0.68, 0, 0, 26)
EmSearchBox.Font = Enum.Font.GothamSemibold
EmSearchBox.PlaceholderText = "Cari nama emote..."
EmSearchBox.Text = ""
EmSearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
EmSearchBox.TextSize = 11

local EmStopBtn = Instance.new("TextButton")
EmStopBtn.Parent = EmotePage
EmStopBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
EmStopBtn.BorderSizePixel = 0
EmStopBtn.Position = UDim2.new(0.71, 0, 0, 0)
EmStopBtn.Size = UDim2.new(0.29, 0, 0, 26)
EmStopBtn.Font = Enum.Font.GothamBold
EmStopBtn.Text = "Stop"
EmStopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
EmStopBtn.TextSize = 11

local EmList = Instance.new("ScrollingFrame")
EmList.Parent = EmotePage
EmList.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
EmList.BorderSizePixel = 0
EmList.Position = UDim2.new(0, 0, 0.16, 0)
EmList.Size = UDim2.new(1, 0, 0.84, 0)
EmList.ScrollBarThickness = 3

local EmLayout = Instance.new("UIListLayout")
EmLayout.Parent = EmList
EmLayout.Padding = UDim.new(0, 4)

local function stopEmote()
    if currentAnimTrack then
        currentAnimTrack:Stop()
        currentAnimTrack = nil
    end
end

local function playEmote(id, name)
    stopEmote()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://" .. id
    local ok, track = pcall(function() return hum:LoadAnimation(anim) end)
    if ok and track then
        track.Priority = Enum.AnimationPriority.Action
        track.Looped = true
        track:Play()
        currentAnimTrack = track
        StatusLabel.Text = "Emote: " .. name
    else
        StatusLabel.Text = "Emote tidak didukung rig ini"
    end
end

local function refreshEmotes(filter)
    for _, c in ipairs(EmList:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    filter = string.lower(filter or "")
    local count = 0
    for _, em in ipairs(emotesData) do
        if filter == "" or string.find(string.lower(em.name), filter) then
            count = count + 1
            local b = Instance.new("TextButton")
            b.Parent = EmList
            b.BackgroundColor3 = Color3.fromRGB(38, 38, 46)
            b.BorderSizePixel = 0
            b.Size = UDim2.new(1, -4, 0, 24)
            b.Font = Enum.Font.GothamSemibold
            b.Text = "  " .. em.name
            b.TextXAlignment = Enum.TextXAlignment.Left
            b.TextColor3 = Color3.fromRGB(240, 240, 240)
            b.TextSize = 11
            b.MouseButton1Click:Connect(function()
                playEmote(em.id, em.name)
            end)
        end
    end
    EmList.CanvasSize = UDim2.new(0, 0, 0, count * 28)
end

EmSearchBox:GetPropertyChangedSignal("Text"):Connect(function() refreshEmotes(EmSearchBox.Text) end)
EmStopBtn.MouseButton1Click:Connect(function() stopEmote() StatusLabel.Text = "Emote dihentikan" end)
refreshEmotes("")

TabAvatarBtn.MouseButton1Click:Connect(function()
    AvatarPage.Visible = true
    EmotePage.Visible = false
    TabAvatarBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 75)
    TabEmoteBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
end)

TabEmoteBtn.MouseButton1Click:Connect(function()
    AvatarPage.Visible = false
    EmotePage.Visible = true
    TabEmoteBtn.BackgroundColor3 = Color3.fromRGB(46, 160, 75)
    TabAvatarBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
end)

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    TabAvatarBtn.Visible = not minimized
    TabEmoteBtn.Visible = not minimized
    AvatarPage.Visible = not minimized and AvatarPage.Visible
    EmotePage.Visible = not minimized and EmotePage.Visible
    StatusLabel.Visible = not minimized
    Watermark.Visible = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 235, 0, 26) or UDim2.new(0, 235, 0, 315)
    MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
    stopEmote()
    ScreenGui:Destroy()
end)

Eof
