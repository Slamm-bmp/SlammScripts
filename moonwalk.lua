local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local root = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")
local camera = workspace.CurrentCamera

local isMoonwalking = false
local moonwalkSpeed = 26
local strafeFrequency = 14
local strafeWidth = 4.5

local function getMoveDirection()
local forward = camera.CFrame.LookVector
local right = camera.CFrame.RightVector
forward = Vector3.new(forward.X, 0, forward.Z).Unit
right = Vector3.new(right.X, 0, right.Z).Unit

local moveDir = Vector3.zero
if UserInputService:IsKeyDown(Enum.KeyCode.S) then
moveDir = moveDir - forward
end
if UserInputService:IsKeyDown(Enum.KeyCode.A) then
moveDir = moveDir - right
end
if UserInputService:IsKeyDown(Enum.KeyCode.D) then
moveDir = moveDir + right
end

if moveDir.Magnitude > 0 then
return moveDir.Unit
end
return Vector3.zero
end

player.CharacterAdded:Connect(function(char)
character = char
root = char:WaitForChild("HumanoidRootPart")
humanoid = char:WaitForChild("Humanoid")
end)

UserInputService.InputBegan:Connect(function(input, processed)
if processed then return end
if input.KeyCode == Enum.KeyCode.S then
isMoonwalking = true
humanoid.AutoRotate = false
end
end)

UserInputService.InputEnded:Connect(function(input)
if input.KeyCode == Enum.KeyCode.S then
if not UserInputService:IsKeyDown(Enum.KeyCode.S) then
isMoonwalking = false
humanoid.AutoRotate = true
end
end
end)

RunService.Heartbeat:Connect(function()
if not root or not humanoid or humanoid.Health <= 0 then return end

if isMoonwalking and UserInputService:IsKeyDown(Enum.KeyCode.S) then
local camLook = camera.CFrame.LookVector
local lookFlat = Vector3.new(camLook.X, 0, camLook.Z).Unit

root.CFrame = CFrame.new(root.Position, root.Position + lookFlat)

local baseDir = getMoveDirection()
if baseDir.Magnitude > 0 then
local t = tick()
local wave = math.sin(t * strafeFrequency) * strafeWidth
local rightVector = camera.CFrame.RightVector
local sideOffset = Vector3.new(rightVector.X, 0, rightVector.Z).Unit * wave

local finalVelocity = (baseDir * moonwalkSpeed) + (sideOffset * (moonwalkSpeed * 0.35))
root.AssemblyLinearVelocity = Vector3.new(finalVelocity.X, root.AssemblyLinearVelocity.Y, finalVelocity.Z)
end
end
end)
