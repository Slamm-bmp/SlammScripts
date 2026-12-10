if not hookmetamethod or not getnamecallmethod then
    warn("Executor tidak mendukung hookmetamethod")
    return
end

local logs = {}
local MAX = 60
local skip = {"Replica", "Cmdr", "Analytics", "FastFlags", "ABTests", "Charm"}

local function hex(s)
    return (s:gsub(".", function(c) return string.format("%02x", c:byte()) end))
end

local function ser(v, d)
    d = d or 0
    local t = typeof(v)
    if t == "buffer" then
        return "buffer(" .. buffer.len(v) .. ")=" .. hex(buffer.tostring(v))
    elseif t == "Instance" then
        return "Inst:" .. v:GetFullName()
    elseif t == "table" then
        if d > 2 then return "{...}" end
        local p = {}
        for k, x in pairs(v) do
            table.insert(p, tostring(k) .. "=" .. ser(x, d + 1))
            if #p >= 8 then break end
        end
        return "{" .. table.concat(p, ",") .. "}"
    end
    return t .. ":" .. tostring(v)
end

local function skipped(name)
    for _, k in ipairs(skip) do
        if string.find(name, k, 1, true) then return true end
    end
    return false
end

local old
local hook = function(self, ...)
    local m = getnamecallmethod()
    if (m == "FireServer" or m == "InvokeServer") and typeof(self) == "Instance" then
        pcall(function()
            local name = self:GetFullName()
            if not skipped(name) then
                local args = table.pack(...)
                local parts = {}
                for i = 1, args.n do parts[i] = ser(args[i]) end
                if #logs >= MAX then table.remove(logs, 1) end
                table.insert(logs, os.date("%H:%M:%S") .. " " .. name .. " " .. m .. " | " .. table.concat(parts, " ; "))
            end
        end)
    end
    return old(self, ...)
end
old = hookmetamethod(game, "__namecall", newcclosure and newcclosure(hook) or hook)

local gui = Instance.new("ScreenGui")
gui.Name = "GAG2Logger"
gui.ResetOnSpawn = false
gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

local function btn(text, y, color, fn)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 170, 0, 40)
    b.Position = UDim2.new(1, -190, 0.3, y)
    b.BackgroundColor3 = color
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = text
    b.Active = true
    b.Draggable = true
    b.Parent = gui
    b.MouseButton1Click:Connect(function() fn(b) end)
    return b
end

local copyBtn
copyBtn = btn("Salin Log (0)", 0, Color3.fromRGB(40, 150, 60), function(b)
    local ok = setclipboard and pcall(setclipboard, table.concat(logs, "\n"))
    b.Text = ok and ("Tersalin " .. #logs .. " baris") or "Gagal salin"
end)

btn("Hapus Log", 48, Color3.fromRGB(170, 40, 40), function()
    logs = {}
    copyBtn.Text = "Salin Log (0)"
end)

task.spawn(function()
    while gui.Parent do
        task.wait(1)
        if not string.find(copyBtn.Text, "Tersalin", 1, true) then
            copyBtn.Text = "Salin Log (" .. #logs .. ")"
        end
    end
end)
