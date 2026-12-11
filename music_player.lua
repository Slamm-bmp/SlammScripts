local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer

local currentSound = Instance.new("Sound")
currentSound.Name = "SlammMusicPlayerSound"
currentSound.Volume = 1
currentSound.Looped = false
currentSound.Parent = SoundService

local presetSongs = {
    {name = "Raining Tacos", id = "142376088"},
    {name = "Crab Rave", id = "5410086218"},
    {name = "Megalovania", id = "6847858046"},
    {name = "Faded - Alan Walker", id = "1837879082"},
    {name = "Spectre - Alan Walker", id = "1846088038"},
    {name = "Rick Roll", id = "6441347468"},
    {name = "Coffin Dance", id = "5131340575"},
    {name = "Tokyo Drift", id = "1845554017"},
    {name = "Giorno Theme", id = "3935933725"},
    {name = "Phonk Murder In My Mind", id = "9045766377"},
    {name = "Phonk Metamorphosis", id = "9046862941"},
    {name = "Relaxing Lo-Fi Chill", id = "1843404009"},
    {name = "Epic Battle Music", id = "1842908121"},
    {name = "Sad Piano Violin", id = "1838627722"}
}

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local MinBtn = Instance.new("TextButton")
local CloseBtn = Instance.new("TextButton")
local SearchBox = Instance.new("TextBox")
local SearchBtn = Instance.new("TextButton")
local ResultScroll = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")
local NowPlaying = Instance.new("TextLabel")
local PlayPauseBtn = Instance.new("TextButton")
local StopBtn = Instance.new("TextButton")
local LoopBtn = Instance.new("TextButton")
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
MainFrame.Position = UDim2.new(0.3, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 260, 0, 290)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 28)
Title.Font = Enum.Font.GothamBold
Title.Text = "  Slamm Music Player"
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
SearchBox.Position = UDim2.new(0.04, 0, 0.12, 0)
SearchBox.Size = UDim2.new(0.65, 0, 0, 28)
SearchBox.Font = Enum.Font.Gotham
SearchBox.PlaceholderText = "Ketik judul lagu atau ID..."
SearchBox.Text = ""
SearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBox.TextSize = 11

SearchBtn.Parent = MainFrame
SearchBtn.BackgroundColor3 = Color3.fromRGB(46, 150, 80)
SearchBtn.BorderSizePixel = 0
SearchBtn.Position = UDim2.new(0.71, 0, 0.12, 0)
SearchBtn.Size = UDim2.new(0.25, 0, 0, 28)
SearchBtn.Font = Enum.Font.GothamBold
SearchBtn.Text = "Cari"
SearchBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBtn.TextSize = 11

ResultScroll.Parent = MainFrame
ResultScroll.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
ResultScroll.BorderSizePixel = 0
ResultScroll.Position = UDim2.new(0.04, 0, 0.24, 0)
ResultScroll.Size = UDim2.new(0.92, 0, 0, 125)
ResultScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
ResultScroll.ScrollBarThickness = 4

UIListLayout.Parent = ResultScroll
UIListLayout.Padding = UDim.new(0, 4)

NowPlaying.Parent = MainFrame
NowPlaying.BackgroundTransparency = 1
NowPlaying.Position = UDim2.new(0.04, 0, 0.69, 0)
NowPlaying.Size = UDim2.new(0.92, 0, 0, 20)
NowPlaying.Font = Enum.Font.GothamSemibold
NowPlaying.Text = "Siap memutar lagu..."
NowPlaying.TextColor3 = Color3.fromRGB(160, 230, 180)
NowPlaying.TextSize = 10
NowPlaying.TextTruncate = Enum.TextTruncate.AtEnd

PlayPauseBtn.Parent = MainFrame
PlayPauseBtn.BackgroundColor3 = Color3.fromRGB(50, 120, 190)
PlayPauseBtn.BorderSizePixel = 0
PlayPauseBtn.Position = UDim2.new(0.04, 0, 0.78, 0)
PlayPauseBtn.Size = UDim2.new(0.28, 0, 0, 26)
PlayPauseBtn.Font = Enum.Font.GothamBold
PlayPauseBtn.Text = "Pause"
PlayPauseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
PlayPauseBtn.TextSize = 10

StopBtn.Parent = MainFrame
StopBtn.BackgroundColor3 = Color3.fromRGB(170, 55, 55)
StopBtn.BorderSizePixel = 0
StopBtn.Position = UDim2.new(0.34, 0, 0.78, 0)
StopBtn.Size = UDim2.new(0.20, 0, 0, 26)
StopBtn.Font = Enum.Font.GothamBold
StopBtn.Text = "Stop"
StopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
StopBtn.TextSize = 10

LoopBtn.Parent = MainFrame
LoopBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 85)
LoopBtn.BorderSizePixel = 0
LoopBtn.Position = UDim2.new(0.56, 0, 0.78, 0)
LoopBtn.Size = UDim2.new(0.20, 0, 0, 26)
LoopBtn.Font = Enum.Font.GothamBold
LoopBtn.Text = "Loop: OFF"
LoopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoopBtn.TextSize = 9

VolDownBtn.Parent = MainFrame
VolDownBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
VolDownBtn.BorderSizePixel = 0
VolDownBtn.Position = UDim2.new(0.78, 0, 0.78, 0)
VolDownBtn.Size = UDim2.new(0.08, 0, 0, 26)
VolDownBtn.Font = Enum.Font.GothamBold
VolDownBtn.Text = "-"
VolDownBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
VolDownBtn.TextSize = 12

VolUpBtn.Parent = MainFrame
VolUpBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
VolUpBtn.BorderSizePixel = 0
VolUpBtn.Position = UDim2.new(0.88, 0, 0.78, 0)
VolUpBtn.Size = UDim2.new(0.08, 0, 0, 26)
VolUpBtn.Font = Enum.Font.GothamBold
VolUpBtn.Text = "+"
VolUpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
VolUpBtn.TextSize = 12

Watermark.Parent = MainFrame
Watermark.BackgroundTransparency = 1
Watermark.Position = UDim2.new(0, 0, 0.90, 0)
Watermark.Size = UDim2.new(1, 0, 0, 20)
Watermark.Font = Enum.Font.GothamSemibold
Watermark.Text = "By: Slamm"
Watermark.TextColor3 = Color3.fromRGB(150, 150, 165)
Watermark.TextSize = 10
local minimized = false

local function playSong(title, assetId)
    local cleanId = tostring(assetId):match("%d+")
    if not cleanId then
        NowPlaying.Text = "ID lagu tidak valid!"
        return
    end
    currentSound:Stop()
    currentSound.SoundId = "rbxassetid://" .. cleanId
    NowPlaying.Text = "Memuat: " .. title .. "..."
    task.spawn(function()
        local ok = pcall(function()
            currentSound:Play()
        end)
        if ok then
            NowPlaying.Text = "Memutar: " .. title
            PlayPauseBtn.Text = "Pause"
        else
            NowPlaying.Text = "Gagal memutar lagu!"
        end
    end)
end

local function clearResults()
    for _, child in ipairs(ResultScroll:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
end

local function addSongItem(title, assetId)
    local itemBtn = Instance.new("TextButton")
    itemBtn.Parent = ResultScroll
    itemBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 56)
    itemBtn.BorderSizePixel = 0
    itemBtn.Size = UDim2.new(1, -6, 0, 26)
    itemBtn.Font = Enum.Font.Gotham
    itemBtn.Text = "  " .. title
    itemBtn.TextXAlignment = Enum.TextXAlignment.Left
    itemBtn.TextColor3 = Color3.fromRGB(240, 240, 245)
    itemBtn.TextSize = 11
    itemBtn.TextTruncate = Enum.TextTruncate.AtEnd

    itemBtn.MouseButton1Click:Connect(function()
        playSong(title, assetId)
    end)

    ResultScroll.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 6)
end

local function searchSongs(keyword)
    clearResults()
    keyword = keyword:match("^%s*(.-)%s*$")
    if keyword == "" then
        for _, s in ipairs(presetSongs) do
            addSongItem(s.name, s.id)
        end
        return
    end

    if keyword:match("^%d+$") then
        addSongItem("Custom Audio ID: " .. keyword, keyword)
        playSong("Audio #" .. keyword, keyword)
        return
    end

    NowPlaying.Text = "Mencari '" .. keyword .. "'..."
    local foundCount = 0

    -- Cari dari daftar bawaan terlebih dahulu
    local lowKey = string.lower(keyword)
    for _, s in ipairs(presetSongs) do
        if string.find(string.lower(s.name), lowKey, 1, true) then
            addSongItem(s.name, s.id)
            foundCount = foundCount + 1
        end
    end

    -- Cari secara online dari katalog audio Roblox lewat HTTP request Delta
    task.spawn(function()
        local encoded = HttpService:UrlEncode(keyword)
        local url = "https://search.roblox." .. "com/catalog/json?CatalogContext=2&Category=9&Keyword=" .. encoded
        local ok, raw = pcall(function()
            if request then
                local r = request({Url = url, Method = "GET"})
                return r and r.Body
            elseif http_request then
                local r = http_request({Url = url, Method = "GET"})
                return r and r.Body
            else
                return game:HttpGet(url)
            end
        end)

        if ok and raw then
            local decodedOk, data = pcall(function()
                return HttpService:JSONDecode(raw)
            end)
            if decodedOk and type(data) == "table" then
                for _, item in ipairs(data) do
                    if item.Name and item.AssetId then
                        addSongItem(item.Name, tostring(item.AssetId))
                        foundCount = foundCount + 1
                    end
                end
            end
        end

        if foundCount > 0 then
            NowPlaying.Text = "Ditemukan " .. foundCount .. " lagu. Klik untuk play!"
        else
            NowPlaying.Text = "Lagu tidak ditemukan, coba kata kunci lain."
        end
    end)
end

-- Tampilkan daftar lagu bawaan saat GUI pertama kali dibuka
searchSongs("")

SearchBtn.MouseButton1Click:Connect(function()
    searchSongs(SearchBox.Text)
end)

SearchBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        searchSongs(SearchBox.Text)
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
        NowPlaying.Text = "Melanjutkan lagu..."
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
    SearchBtn.Visible = not minimized
    ResultScroll.Visible = not minimized
    NowPlaying.Visible = not minimized
    PlayPauseBtn.Visible = not minimized
    StopBtn.Visible = not minimized
    LoopBtn.Visible = not minimized
    VolDownBtn.Visible = not minimized
    VolUpBtn.Visible = not minimized
    Watermark.Visible = not minimized
    MainFrame.Size = minimized and UDim2.new(0, 260, 0, 28) or UDim2.new(0, 260, 0, 290)
    MinBtn.Text = minimized and "+" or "-"
end)

CloseBtn.MouseButton1Click:Connect(function()
    currentSound:Stop()
    currentSound:Destroy()
    ScreenGui:Destroy()
end)
