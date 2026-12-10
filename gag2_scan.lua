local RS = game:GetService("ReplicatedStorage")
local out = {"=== REMOTE ==="}

for _, d in ipairs(RS:GetDescendants()) do
    if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
        table.insert(out, d.ClassName .. " | " .. d:GetFullName())
    end
end

table.insert(out, "=== PROMPT ===")
local seen, count = {}, 0
for _, p in ipairs(workspace:GetDescendants()) do
    if p:IsA("ProximityPrompt") then
        local key = p.ActionText .. "|" .. p.ObjectText .. "|" .. p.Parent.Name
        if not seen[key] and count < 150 then
            seen[key] = true
            count = count + 1
            table.insert(out, "Prompt | " .. key)
        end
    end
end

local text = table.concat(out, "\n")
print(text)

local copied = false
if setclipboard then
    copied = pcall(setclipboard, text)
end

local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Parent = (gethui and gethui()) or game:GetService("CoreGui")
local lbl = Instance.new("TextLabel")
lbl.Size = UDim2.new(0, 260, 0, 50)
lbl.Position = UDim2.new(0.5, -130, 0.05, 0)
lbl.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
lbl.TextColor3 = Color3.new(1, 1, 1)
lbl.TextWrapped = true
lbl.Text = copied and ("Tersalin ke clipboard: " .. #out .. " baris. Tempel ke chat.") or "Gagal salin. Cek tab Console di Delta."
lbl.Parent = gui
task.delay(8, function() gui:Destroy() end)
