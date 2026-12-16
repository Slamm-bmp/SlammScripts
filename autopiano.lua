-- Auto Play Piano (sheet Virtual Piano 61 key)
local VIM = game:GetService("VirtualInputManager")

-- Tambah lagu sendiri di sini: {"Judul", "sheet"}
local SONGS = {
    {"Twinkle Twinkle", "ttooppo.iiuuyyt.ooiiuuy.ooiiuuy.ttooppo.iiuuyyt."},
    {"Ode to Joy", "u.u.i.o.o.i.u.y.t.t.y.u.u..yy...u.u.i.o.o.i.u.y.t.t.y.u.y..tt..."},
    {"Jingle Bells", "u.u.u...u.u.u...u.o.t..yu.......i.i.i..ii.u.u.uuu.y.y.u.y...o..."},
    {"Happy Birthday", "o.op.o.s.a...o.op.o.d.s...o.oh.f.s.a.p...g.gf.s.d.s..."},
    {"Frere Jacques", "t.y.u.t.t.y.u.t.u.i.o...u.i.o...opoiu.t.opoiu.t.t.w.t...t.w.t..."},
    {"Mary Had a Little Lamb", "u.y.t.y.u.u.u...y.y.y...u.o.o...u.y.t.y.u.u.u.u.y.y.u.y.t......."},
    {"Fur Elise", "fDfDfadsp..tupa..uOas..ufDfDfadsp..tupa..usap..."},
    {"Canon in D (tema)", "G...f...d...S...a...p...a...S..."},
}

local DIGITS = {["1"]="One",["2"]="Two",["3"]="Three",["4"]="Four",["5"]="Five",
    ["6"]="Six",["7"]="Seven",["8"]="Eight",["9"]="Nine",["0"]="Zero"}
local SYMBOLS = {["!"]="1",["@"]="2",["$"]="4",["%"]="5",["^"]="6",["*"]="8",["("]="9"}

local function press(char)
    local shift = false
    if SYMBOLS[char] then
        char, shift = SYMBOLS[char], true
    elseif char:match("%u") then
        char, shift = char:lower(), true
    end
    local name = DIGITS[char] or (char:match("%l") and char:upper())
    if not name then return end
    local key = Enum.KeyCode[name]
    if shift then VIM:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game) end
    VIM:SendKeyEvent(true, key, false, game)
    if shift then VIM:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game) end
    task.delay(0.05, function() VIM:SendKeyEvent(false, key, false, game) end)
end

-- Ubah teks sheet jadi daftar langkah
local function parse(sheet)
    local steps, i = {}, 1
    while i <= #sheet do
        local c = sheet:sub(i, i)
        if c == "[" then
            local close = sheet:find("]", i, true) or #sheet + 1
            table.insert(steps, {notes = sheet:sub(i + 1, close - 1), len = 1})
            i = close
        elseif c == "|" then
            table.insert(steps, {notes = "", len = 2})
        elseif c == "." then
            table.insert(steps, {notes = "", len = 1})
        elseif c == " " or c == "-" or c == "\n" then
            table.insert(steps, {notes = "", len = 0.5})
        elseif c ~= "\r" then
            table.insert(steps, {notes = c, len = 1})
        end
        i += 1
    end
    return steps
end

-- GUI
local parent = (gethui and gethui()) or game:GetService("CoreGui")
local old = parent:FindFirstChild("AutoPiano")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "AutoPiano"
gui.ResetOnSpawn = false
gui.Parent = parent

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(280, 230)
frame.Position = UDim2.new(0.55, 0, 0.05, 0)
frame.BackgroundColor3 = Color3.fromRGB(25, 27, 33)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local function make(class, text, x, y, w, h, color)
    local o = Instance.new(class)
    o.Position = UDim2.fromOffset(x, y)
    o.Size = UDim2.fromOffset(w, h)
    o.BackgroundColor3 = color or Color3.fromRGB(40, 44, 54)
    o.TextColor3 = Color3.new(1, 1, 1)
    o.Font = Enum.Font.GothamMedium
    o.TextSize = 13
    o.Text = text
    o.Parent = frame
    return o
end

make("TextLabel", "Auto Play Piano", 8, 6, 230, 26)
local close = make("TextButton", "X", 244, 6, 28, 26, Color3.fromRGB(185, 50, 50))
local songBtn = make("TextButton", "Pilih lagu >", 8, 38, 264, 28)
local box = make("TextBox", "", 8, 72, 264, 56)
box.PlaceholderText = "Tempel sheet di sini..."
box.ClearTextOnFocus = false
box.MultiLine = true
box.TextWrapped = true
box.ClipsDescendants = true
local status = make("TextLabel", "Siap", 8, 132, 264, 20)
local play = make("TextButton", "Play", 8, 156, 84, 32, Color3.fromRGB(38, 145, 80))
local pause = make("TextButton", "Pause", 98, 156, 84, 32, Color3.fromRGB(185, 132, 35))
local stop = make("TextButton", "Stop", 188, 156, 84, 32, Color3.fromRGB(185, 50, 50))
local minus = make("TextButton", "- Tempo", 8, 194, 84, 28)
local bpmLabel = make("TextLabel", "BPM: 240", 98, 194, 84, 28)
local plus = make("TextButton", "+ Tempo", 188, 194, 84, 28)

local bpm, session, playing, paused, index = 240, 0, false, false, 0

local function halt(msg)
    session += 1
    playing, paused = false, false
    pause.Text = "Pause"
    status.Text = msg
end

songBtn.Activated:Connect(function()
    halt("Siap")
    index = index % #SONGS + 1
    songBtn.Text = SONGS[index][1]
    box.Text = SONGS[index][2]
end)

play.Activated:Connect(function()
    if playing then return end
    local steps = parse(box.Text)
    if #steps == 0 then status.Text = "Sheet masih kosong" return end
    box:ReleaseFocus()
    session += 1
    local mine = session
    playing = true
    task.spawn(function()
        task.wait(0.3)
        for n, step in ipairs(steps) do
            while paused and mine == session do task.wait(0.1) end
            if mine ~= session then return end
            status.Text = "Main: " .. n .. "/" .. #steps
            for char in step.notes:gmatch("%S") do press(char) end
            task.wait(60 / bpm * step.len)
        end
        halt("Selesai")
    end)
end)

pause.Activated:Connect(function()
    if not playing then return end
    paused = not paused
    pause.Text = paused and "Lanjut" or "Pause"
end)

stop.Activated:Connect(function() halt("Berhenti") end)

local function setBpm(v)
    bpm = math.clamp(v, 40, 800)
    bpmLabel.Text = "BPM: " .. bpm
end
minus.Activated:Connect(function() setBpm(bpm - 20) end)
plus.Activated:Connect(function() setBpm(bpm + 20) end)

close.Activated:Connect(function()
    halt("")
    gui:Destroy()
end)
