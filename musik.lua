local SoundService = game:GetService("SoundService")
local parent = (gethui and gethui()) or game:GetService("CoreGui")

for _, o in ipairs({parent:FindFirstChild("SlammMusik"), SoundService:FindFirstChild("SlammSound")}) do
    o:Destroy()
end

local sound = Instance.new("Sound")
sound.Name = "SlammSound"
sound.Looped = true
sound.Volume = 1
sound.Parent = SoundService

local gui = Instance.new("ScreenGui")
gui.Name = "SlammMusik"
gui.ResetOnSpawn = false
gui.Parent = parent

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260, 150)
frame.Position = UDim2.new(0.5, -130, 0.1, 0)
frame.BackgroundColor3 = Color3.fromRGB(25, 27, 33)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local function make(class, text, x, y, w, h)
    local o = Instance.new(class)
    o.Position = UDim2.fromOffset(x, y)
    o.Size = UDim2.fromOffset(w, h)
    o.BackgroundColor3 = Color3.fromRGB(40, 44, 54)
    o.TextColor3 = Color3.new(1, 1, 1)
    o.TextSize = 13
    o.Text = text
    o.Parent = frame
    return o
end

make("TextLabel", "Slamm Music Player", 8, 6, 210, 26)
local close = make("TextButton", "X", 224, 6, 28, 26)
local box = make("TextBox", "", 8, 38, 244, 30)
box.PlaceholderText = "ID audio atau nama.mp3"
box.ClearTextOnFocus = false
local play = make("TextButton", "Play", 8, 74, 78, 30)
local pause = make("TextButton", "Pause", 91, 74, 78, 30)
local stop = make("TextButton", "Stop", 174, 74, 78, 30)
local minus = make("TextButton", "Vol -", 8, 110, 78, 30)
local status = make("TextLabel", "Siap", 91, 110, 78, 30)
local plus = make("TextButton", "Vol +", 174, 110, 78, 30)

play.Activated:Connect(function()
    local text = box.Text:match("^%s*(.-)%s*$")
    if text:match("^%d+$") then
        sound.SoundId = "rbxassetid://" .. text
    elseif isfile and getcustomasset and isfile(text) then
        sound.SoundId = getcustomasset(text)
    else
        status.Text = "Tidak ada"
        return
    end
    sound:Play()
    status.Text = "Main"
end)

pause.Activated:Connect(function()
    if sound.IsPlaying then
        sound:Pause()
        status.Text = "Pause"
    elseif sound.TimePosition > 0 then
        sound:Resume()
        status.Text = "Main"
    end
end)

stop.Activated:Connect(function()
    sound:Stop()
    status.Text = "Stop"
end)

local function volume(step)
    sound.Volume = math.clamp(sound.Volume + step, 0, 3)
    status.Text = "Vol " .. string.format("%.1f", sound.Volume)
end
minus.Activated:Connect(function() volume(-0.2) end)
plus.Activated:Connect(function() volume(0.2) end)

close.Activated:Connect(function()
    sound:Destroy()
    gui:Destroy()
end)
