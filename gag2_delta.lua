local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local VU = game:GetService("VirtualUser")
local lp = Players.LocalPlayer

local state = {collect = false, sell = false, plant = false}
local RANGE = 25
local collectKeys = {"harvest", "collect", "pick", "panen", "ambil"}
local sellKeys = {"sell", "jual"}
local plantKeys = {"plant", "tanam"}
local seedKeys = {"seed", "bibit"}

lp.Idled:Connect(function()
    VU:CaptureController()
    VU:ClickButton2(Vector2.new())
end)

local function has(text, keys)
    text = string.lower(text or "")
    for _, k in ipairs(keys) do
        if string.find(text, k, 1, true) then return true end
    end
    return false
end

local function findRemote(keys)
    for _, d in ipairs(RS:GetDescendants()) do
        if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and has(d.Name, keys) then
            return d
        end
    end
end

local function fire(r, ...)
    if not r then return false end
    if r:IsA("RemoteEvent") then return pcall(r.FireServer, r, ...) end
    return pcall(r.InvokeServer, r, ...)
end

local function getHRP()
    local c = lp.Character
    return c and c:FindFirstChild("HumanoidRootPart"), c
end

local function firePrompts(keys, range)
    if not fireproximityprompt then return 0 end
    local hrp = getHRP()
    if not hrp then return 0 end
    local n = 0
    for _, p in ipairs(workspace:GetDescendants()) do
        if p:IsA("ProximityPrompt") and p.Enabled and has(p.ActionText, keys) then
            local part = p.Parent
            if part and part:IsA("BasePart") then
                if not range or (part.Position - hrp.Position).Magnitude <= range then
                    fireproximityprompt(p)
                    n = n + 1
                end
            end
        end
    end
    return n
end

local function findSeed()
    local c = lp.Character
    local places = {lp:FindFirstChild("Backpack"), c}
    for _, place in ipairs(places) do
        if place then
            for _, t in ipairs(place:GetChildren()) do
                if t:IsA("Tool") and has(t.Name, seedKeys) then return t end
            end
        end
    end
end

local function cleanSeedName(n)
    n = n:gsub("%s*%[.-%]", "")
    n = n:gsub("%s*[Ss]eed", "")
    return (n:gsub("^%s+", ""):gsub("%s+$", ""))
end

local gui = Instance.new("ScreenGui")
gui.Name = "GAG2Hub"
gui.ResetOnSpawn = false
gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

local function makeBtn(text, y, onClick)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 170, 0, 36)
    b.Position = UDim2.new(0, 20, 0.25, y)
    b.BackgroundColor3 = Color3.fromRGB(170, 40, 40)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = text
    b.Active = true
    b.Draggable = true
    b.Parent = gui
    b.MouseButton1Click:Connect(function() onClick(b) end)
    return b
end

local function toggle(label, key, y)
    makeBtn(label .. ": OFF", y, function(b)
        state[key] = not state[key]
        b.Text = label .. ": " .. (state[key] and "ON" or "OFF")
        b.BackgroundColor3 = state[key] and Color3.fromRGB(40, 150, 60) or Color3.fromRGB(170, 40, 40)
    end)
end

toggle("Auto Collect", "collect", 0)
toggle("Auto Sell", "sell", 44)
toggle("Auto Plant", "plant", 88)

makeBtn("Scan Remote (F9)", 132, function()
    print("=== REMOTE LIST ===")
    for _, d in ipairs(RS:GetDescendants()) do
        if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
            print(d.ClassName, d:GetFullName())
        end
    end
    print("=== PROMPT LIST ===")
    for _, p in ipairs(workspace:GetDescendants()) do
        if p:IsA("ProximityPrompt") then
            print("Prompt:", p.ActionText, "|", p.ObjectText, "|", p:GetFullName())
        end
    end
end).BackgroundColor3 = Color3.fromRGB(50, 90, 170)

task.spawn(function()
    while gui.Parent do
        task.wait(0.4)
        if state.collect then firePrompts(collectKeys, RANGE) end
    end
end)

task.spawn(function()
    while gui.Parent do
        task.wait(3)
        if state.sell then
            local n = firePrompts(sellKeys, nil)
            if n == 0 then fire(findRemote(sellKeys)) end
        end
    end
end)

task.spawn(function()
    while gui.Parent do
        task.wait(1.5)
        if state.plant then
            local hrp, char = getHRP()
            local seed = findSeed()
            if hrp and char and seed then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum and seed.Parent ~= char then hum:EquipTool(seed) end
                local pos = hrp.Position + Vector3.new(math.random(-8, 8), -2.5, math.random(-8, 8))
                local ok = fire(findRemote(plantKeys), pos, cleanSeedName(seed.Name))
                if not ok then pcall(function() seed:Activate() end) end
                firePrompts(plantKeys, RANGE)
            end
        end
    end
end)
