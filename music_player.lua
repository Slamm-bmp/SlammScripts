local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer

local currentSound = Instance.new("Sound")
currentSound.Name = "SlammMusicPlayerSound"
currentSound.Volume = 1
currentSound.Looped = false
currentSound.Parent = SoundService

local presetSongs = {
    {name = "Phonk - Murder In My Mind", id = "9045766377"},
    {name = "Phonk - Metamorphosis", id = "9046862941"},
    {name = "Phonk - Close Eyes", id = "9047105533"},
    {name = "Phonk - Rave", id = "9046863253"},
    {name = "Faded - Alan Walker", id = "1837879082"},
    {name = "Spectre - Alan Walker", id = "1846088038"},
    {name = "Alone - Marshmello", id = "1837849285"},
    {name = "Crab Rave", id = "5410086218"},
    {name = "Raining Tacos", id = "142376088"},
    {name = "Megalovania", id = "6847858046"},
    {name = "Giorno Theme", id = "3935933725"},
    {name = "Tokyo Drift", id = "1845554017"},
    {name = "Coffin Dance", id = "5131340575"},
    {name = "Rick Roll", id = "6441347468"},
    {name = "Lo-Fi Chill Beats", id = "1843404009"},
    {name = "Chill Synthwave", id = "1839246711"},
    {name = "Epic Anime Battle", id = "1842908121"},
    {name = "Sad Emotional Piano", id = "1838627722"},
    {name = "Brookhaven Theme", id = "1837879082"},
    {name = "Elevator Jazz", id = "1846368080"}
}

local capturedIds = {}
local lastPlayedId = ""
local minimized = false

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local MinBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local SearchBox = Instance.new("TextBox")
local FilterBtn = Instance.new("TextButton")
local ScanMapBtn = Instance.new("TextButton")
local PresetBtn = Instance.new("TextButton")
local ResultScroll = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")
local NowPlaying = Instance.new("TextLabel")
local PlayPauseBtn = Instance.new("TextButton")
local StopBtn = Instance.new("TextButton")
local LoopBtn = Instance.new("TextButton")
local CopyIdBtn = Instance.new("TextButton")
local VolDownBtn = Instance.new("TextButton")
local VolUpBtn = Instance.new("TextButton")
local Watermark = Instance.new("TextLabel")

pcall(function() ScreenGui.Parent = game:GetService("CoreGui") end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
ScreenGui.ResetOnSpawn = false

MainFrame.Name = "SlammMusicPlayer"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.28, 0, 0.18, 0)
MainFrame.Size = UDim2.new(0, 275, 0, 320)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 28)
Title.Font = Enum.Font.GothamBold
Title.Text = "  Slamm Music & ID Finder"
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 12

MinBtn.Parent = MainFrame
MinBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
MinBtn.BorderSizePixel = 0
MinBtn.Position = UDim2.new(1, -56, 0, 0)
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 16

CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(185, 50, 50)
CloseBtn.BorderSizePixel = 0
CloseBtn.Position = UDim2.new(1, -28, 0, 0)
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14

SearchBox.Parent = MainFrame
SearchBox.BackgroundColor3 = Color3.fromRGB(38, 38, 46)
SearchBox.BorderSizePixel = 0
SearchBox.Position = UDim2.new(0.04, 0, 0.11, 0)
SearchBox.Size = UDim2.new(0.65, 0, 0, 26)
SearchBox.Font = Enum.Font.Gotham
SearchBox.PlaceholderText = "Filter nama atau tempel ID..."
SearchBox.Text = ""
SearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBox.TextSize = 11

FilterBtn.Parent = MainFrame
FilterBtn.BackgroundColor3 = Color3.fromRGB(46, 150, 80)
FilterBtn.BorderSizePixel = 0
FilterBtn.Position = UDim2.new(0.71, 0, 0.11, 0)
FilterBtn.Size = UDim2.new(0.25, 0, 0, 26)
FilterBtn.Font = Enum.Font.GothamBold
FilterBtn.Text = "Play/Cari"
FilterBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FilterBtn.TextSize = 10

PresetBtn.Parent = MainFrame
PresetBtn.BackgroundColor3 = Color3.fromRGB(55, 95, 160)
PresetBtn.BorderSizePixel = 0
PresetBtn.Position = UDim2.new(0.04, 0, 0.21, 0)
PresetBtn.Size = UDim2.new(0.44, 0, 0, 24)
PresetBtn.Font = Enum.Font.GothamBold
PresetBtn.Text = "Daftar Lagu"
PresetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
PresetBtn.TextSize = 10

ScanMapBtn.Parent = MainFrame
ScanMapBtn.BackgroundColor3 = Color3.fromRGB(165, 90, 35)
ScanMapBtn.BorderSizePixel = 0
ScanMapBtn.Position = UDim2.new(0.52, 0, 0.21, 0)
ScanMapBtn.Size = UDim2.new(0.44, 0, 0, 24)
ScanMapBtn.Font = Enum.Font.GothamBold
ScanMapBtn.Text = "Scan ID di Map"
ScanMapBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ScanMapBtn.TextSize = 10

ResultScroll.Parent = MainFrame
ResultScroll.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
ResultScroll.BorderSizePixel = 0
ResultScroll.Position = UDim2.new(0.04, 0, 0.30, 0)
ResultScroll.Size = UDim2.new(0.92, 0, 0, 125)
ResultScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
ResultScroll.ScrollBarThickness = 4

UIListLayout.Parent = ResultScroll
UIListLayout.Padding = UDim.new(0, 4)

NowPlaying.Parent = MainFrame
NowPlaying.BackgroundTransparency = 1
NowPlaying.Position = UDim2.new(0.04, 0, 0.71, 0)
NowPlaying.Size = UDim2.new(0.92, 0, 0, 18)
NowPlaying.Font = Enum.Font.GothamSemibold
NowPlaying.Text = "Siap memutar atau scan ID..."
NowPlaying.TextColor3 = Color3.fromRGB(160, 230, 180)
NowPlaying.TextSize = 10
NowPlaying.TextTruncate = Enum.TextTruncate.AtEnd

PlayPauseBtn.Parent = MainFrame
PlayPauseBtn.BackgroundColor3 = Color3.fromRGB(50, 120, 190)
PlayPauseBtn.BorderSizePixel = 0
PlayPauseBtn.Position = UDim2.new(0.04, 0, 0.78, 0)
PlayPauseBtn.Size = UDim2.new(0.22, 0, 0, 24)
PlayPauseBtn.Font = Enum.Font.GothamBold
PlayPauseBtn.Text = "Pause"
PlayPauseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
PlayPauseBtn.TextSize = 10

StopBtn.Parent = MainFrame
StopBtn.BackgroundColor3 = Color3.fromRGB(170, 55, 55)
StopBtn.BorderSizePixel = 0
StopBtn.Position = UDim2.new(0.28, 0, 0.78, 0)
StopBtn.Size = UDim2.new(0.18, 0, 0, 24)
StopBtn.Font = Enum.Font.GothamBold
StopBtn.Text = "Stop"
StopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
StopBtn.TextSize = 10

LoopBtn.Parent = MainFrame
LoopBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 85)
LoopBtn.BorderSizePixel = 0
LoopBtn.Position = UDim2.new(0.48, 0, 0.78, 0)
LoopBtn.Size = UDim2.new(0.26, 0, 0, 24)
LoopBtn.Font = Enum.Font.GothamBold
LoopBtn.Text = "Loop: OFF"
LoopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoopBtn.TextSize = 9

VolDownBtn.Parent = MainFrame
VolDownBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
VolDownBtn.BorderSizePixel = 0
VolDownBtn.Position = UDim2.new(0.76, 0, 0.78, 0)
VolDownBtn.Size = UDim2.new(0.09, 0, 0, 24)
VolDownBtn.Font = Enum.Font.GothamBold
VolDownBtn.Text = "-"
VolDownBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
VolDownBtn.TextSize = 12

VolUpBtn.Parent = MainFrame
VolUpBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
VolUpBtn.BorderSizePixel = 0
VolUpBtn.Position = UDim2.new(0.87, 0, 0.78, 0)
VolUpBtn.Size = UDim2.new(0.09, 0, 0, 24)
VolUpBtn.Font = Enum.Font.GothamBold
VolUpBtn.Text = "+"
VolUpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
VolUpBtn.TextSize = 12

CopyIdBtn.Parent = MainFrame
CopyIdBtn.BackgroundColor3 = Color3.fromRGB(80, 65, 140)
CopyIdBtn.BorderSizePixel = 0
CopyIdBtn.Position = UDim2.new(0.04, 0, 0.87, 0)
CopyIdBtn.Size = UDim2.new(0.46, 0, 0, 22)
CopyIdBtn.Font = Enum.Font.GothamBold
CopyIdBtn.Text = "Salin ID Aktif"
CopyIdBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyIdBtn.TextSize = 10

Watermark.Parent = MainFrame
Watermark.BackgroundTransparency = 1
Watermark.Position = UDim2.new(0.52, 0, 0.87, 0)
Watermark.Size = UDim2.new(0.44, 0, 0, 22)
Watermark.Font = Enum.Font.GothamSemibold
Watermark.Text = "By: Slamm"
Watermark.TextXAlignment = Enum.TextXAlignment.Right
Watermark.TextColor3 = Color3.fromRGB(150, 150, 165)
Watermark.TextSize = 10
local function playSong(title, assetId)
    local cleanId = tostring(assetId):match("%d+")
    if not cleanId then
        NowPlaying.Text = "ID lagu tidak valid!"
        return
    end
    lastPlayedId = cleanId
    currentSound:Stop()
    currentSound.SoundId = "rbxassetid://" .. cleanId
    NowPlaying.Text = "Memutar: " .. title .. " (" .. cleanId .. ")"
    PlayPauseBtn.Text = "Pause"
    pcall(function()
        currentSound:Play()
    end)
end

local function clearResults()
    for _, child in ipairs(ResultScroll:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    ResultScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
end

local function addSongItem(title, assetId)
    local itemBtn = Instance.new("TextButton")
    itemBtn.Parent = ResultScroll
    itemBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 56)
    itemBtn.BorderSizePixel = 0
    itemBtn.Size = UDim2.new(1, -6, 0, 26)
    itemBtn.Font = Enum.Font.Gotham
    itemBtn.Text = "  " .. title .. " [" .. assetId .. "]"
    itemBtn.TextXAlignment = Enum.TextXAlignment.Left
    itemBtn.TextColor3 = Color3.fromRGB(240, 240, 245)
    itemBtn.TextSize = 10
    itemBtn.TextTruncate = Enum.TextTruncate.AtEnd

    itemBtn.MouseButton1Click:Connect(function()
        playSong(title, assetId)
    end)

    ResultScroll.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 6)
end

local function showPresetSongs(keyword)
    clearResults()
    local q = string.lower((keyword or ""):match("^%s*(.-)%s*$"))
    if q:match("^%d+$") then
        addSongItem("Custom ID", q)
        playSong("Custom Audio", q)
        return
    end
    local count = 0
    for _, s in ipairs(presetSongs) do
        if q == "" or string.find(string.lower(s.name), q, 1, true) then
            addSongItem(s.name, s.id)
            count = count + 1
        end
    end
    NowPlaying.Text = count > 0 and ("Menampilkan " .. count .. " lagu") or "Tidak ditemukan di daftar."
end

local function scanMapAudios()
    clearResults()
    local seen = {}
    local found = 0

    local function checkContainer(container)
        for _, obj in ipairs(container:GetDescendants()) do
            if obj:IsA("Sound") and obj ~= currentSound then
                local id = tostring(obj.SoundId):match("%d+")
                if id and #id >= 5 and not seen[id] then
                    seen[id] = true
                    found = found + 1
                    local label = obj.Name
                    if obj.Parent and obj.Parent ~= workspace and obj.Parent ~= SoundService then
                        label = obj.Parent.Name .. " - " .. obj.Name
                    end
                    addSongItem(label, id)
                end
            end
        end
    end

    checkContainer(workspace)
    checkContainer(SoundService)
    checkContainer(game:GetService("ReplicatedStorage"))

    for id, label in pairs(capturedIds) do
        if not seen[id] then
            seen[id] = true
            found = found + 1
            addSongItem(label, id)
        end
    end

    NowPlaying.Text = found > 0 and ("Terdeteksi " .. found .. " ID audio di map!") or "Belum ada audio aktif di map."
end

-- Tangkap otomatis setiap lagu baru yang diputar oleh pemain/boombox di map
workspace.DescendantAdded:Connect(function(obj)
    if obj:IsA("Sound") and obj ~= currentSound then
        task.wait(0.1)
        local id = tostring(obj.SoundId):match("%d+")
        if id and #id >= 5 then
            local ownerName = obj.Parent and obj.Parent.Name or "Map"
            capturedIds[id] = ownerName .. " - " .. obj.Name
        end
    end
end)

showPresetSongs("")

FilterBtn.MouseButton1Click:Connect(function()
    showPresetSongs(SearchBox.Text)
end)

SearchBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        showPresetSongs(SearchBox.Text)
    end
end)

PresetBtn.MouseButton1Click:Connect(function()
    showPresetSongs(SearchBox.Text)
end)

ScanMapBtn.MouseButton1Click:Connect(function()
    scanMapAudios()
end)

CopyIdBtn.MouseButton1Click:Connect(function()
    if lastPlayedId ~= "" then
        if setclipboard then
            setclipboard(lastPlayedId)
            NowPlaying.Text = "ID disalin: " .. lastPlayedId
        else
            NowPlaying.Text = "ID aktif: " .. lastPlayedId
        end
    else
        NowPlaying.Text = "Putar lagu dulu untuk salin ID!"
    end
end)

PlayPauseBtn.MouseButton1Click:Connect(function()
    if currentSound.IsPlaying then
        currentSound:Pause()
        PlayPauseBtn.Text = "Play"
        NowPlaying.Text = "Dijeda"
    elseif currentSound.SoundId ~= "" then
        currentSound:Resume()
        PlayPauseBtn.Text = "Pause"
        NowPlaying.Text = "Melanjutkan (" .. lastPlayedId .. ")"
    end
end)

StopBtn.MouseButton1Click:Connect(function()
    currentSound:Stop()
    PlayPauseBtn.Text = "Pause"
    NowPlaying.Text = "Lagu dihentikan"
end)

LoopBtn.MouseButton1Click:Connect(function()
    currentSound.Looped = not currentSound.Looped
    LoopBtn.Text = currentSound.Looped and "Loop: ON" or "Loop: OFF"
    LoopBtn.BackgroundColor3 = currentSound.Looped and Color3.fromRGB(46, 150, 80) or Color3.fromRGB(70, 70, 85)
end)

VolDownBtn.MouseButton1Click:Connect(function()
    currentSound.Volume = math.max(0, math.floor((currentSound.Volume - 0.2) * 10 + 0.5) / 10)
    NowPlaying.Text = "Volume: " .. math.floor(currentSound.Volume * 100) .. "%"
end)

VolUpBtn.MouseButton1Click:Connect(function()
    currentSound.Volume = math.min(5, math.floor((currentSound.Volume + 0.2) * 10 + 0.5) / 10)
    NowPlaying.Text = "Volume: " .. math.floor(currentSound.Volume * 100) .. "%"
end)

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    SearchBox.Visible = not minimized
    FilterBtn.Visible = not minimized
    PresetBtn.Visible = not minimized
    ScanMapBtn.Visible = not minimized
    ResultScroll.Visible = not minimized
    NowPlaying.Visible = not minimized
    PlayPauseBtn.Visible = not minimized
    StopBtn.Visible = not minimized
    LoopBtn.Visible = not minimized
    VolDownBtn.Visible = not minimized
    VolUpBtn.Visible = not minimized
    CopyIdBtn.Visible = not minimized
    Watermark.Visible = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 275, 0, 28) or UDim2.new(0, 275, 0, 320)
    MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
    currentSound:Stop()
    currentSound:Destroy()
    ScreenGui:Destroy()
end)
