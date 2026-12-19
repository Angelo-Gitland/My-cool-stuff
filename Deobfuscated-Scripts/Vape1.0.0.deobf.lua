-- This file was Deobfuscated & Cleaned using SigmaBot V5 | .gg/Zame2JAGDr
--[[
   SSSSSSSSSSSSSSS BBBBBBBBBBBBBBBBB   555555555555555555
  SS:::::::::::::::SB::::::::::::::::B  5::::::::::::::::5
 S:::::SSSSSS::::::SB::::::BBBBBB:::::B 5::::::::::::::::5
 S:::::S     SSSSSSSBB:::::B     B:::::B5:::::555555555555
 S:::::S              B::::B     B:::::B5:::::5
 S:::::S              B::::B     B:::::B5:::::5
  S::::SSSS           B::::BBBBBB:::::B 5:::::5555555555
   SS::::::SSSSS      B:::::::::::::BB  5:::::::::::::::5
     SSS::::::::SS    B::::BBBBBB:::::B 555555555555:::::5
        SSSSSS::::S   B::::B     B:::::B            5:::::5
             S:::::S  B::::B     B:::::B            5:::::5
             S:::::S  B::::B     B:::::B5555555     5:::::5
 SSSSSSS     S:::::SBB:::::BBBBBB::::::B5::::::55555::::::5
 S::::::SSSSSS:::::SB:::::::::::::::::B  55:::::::::::::55
 S:::::::::::::::SS B::::::::::::::::B     55:::::::::55
  SSSSSSSSSSSSSSS   BBBBBBBBBBBBBBBBB        555555555
]]

local players = game:GetService("Players")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")

local window = loadstring(game:HttpGet("https://sirius.menu/gen2"))():CreateWindow({
name = "[🚬] // VAPE V1.0.0 // TamNguyen", subtitle = "love.him.exe", sidebarLayout = true, theme = "rose", })

local tab = window:CreateTab({ name = "🔨 Panel", icon = panel })

tab:CreateSlider({
name = "Field of view", range = { 70, 120 }, increment = 1, value = 90, suffix = "°", callback = function(fieldOfView) workspace.CurrentCamera.FieldOfView = fieldOfView end, })

tab:CreateSlider({
name = "Speed", range = { 16, 200 }, increment = 1, value = 16, suffix = "", callback = function(walkSpeed)
    local character = players.LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.WalkSpeed = walkSpeed
    end
end, })

tab:CreateSlider({
name = "Jump Power", range = { 50, 200 }, increment = 1, value = 50, suffix = "", callback = function(jumpPower)
    local character2 = players.LocalPlayer.Character
    local humanoid2 = character2 and character2:FindFirstChildOfClass("Humanoid")

    if humanoid2 then
        humanoid2.UseJumpPower = true
        humanoid2.JumpPower = jumpPower
    end
end, })

local localPlayer = players.LocalPlayer
local v1 = false
tab:CreateToggle({ name = "Infinite Jump", value = false, callback = function(p1) v1 = p1 end })

userInputService.JumpRequest:Connect(function()
    if not v1 then
        return
    else
        local character3 = localPlayer.Character
        local humanoid3 = character3 and character3:FindFirstChildOfClass("Humanoid")

        if humanoid3 then
            humanoid3:ChangeState(Enum.HumanoidStateType.Jumping)
        end

    return
end
end)

local localPlayer2 = players.LocalPlayer
local v2 = false
local v3 = {}

local function f1(key)
    if v3[key] then
        v3[key]:Destroy()
        v3[key] = nil
    end
end

local function makeHighlight(value)
    if value == localPlayer2 then
        return
    else
        f1(value)
        local character4 = value.Character

        if not character4 then
            return
        else
            local esp = Instance.new("Highlight")
            esp.Name = "ESP"
            esp.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            esp.FillTransparency = 0.5
            esp.OutlineTransparency = 0
            esp.Adornee = character4
            esp.Parent = character4

            v3[value] = esp
            return
        end
end
end

local function f2(value2)
    value2.CharacterAdded:Connect(function()
        if v2 then
            task.wait(0.1)
            makeHighlight(value2)
        end
end)
end

for index, value3 in ipairs(players:GetPlayers()) do
    f2(value3)
end

players.PlayerAdded:Connect(f2)
players.PlayerRemoving:Connect(f1)

runService.RenderStepped:Connect(function()
    if not v2 then
        return
    else
        local color = Color3.fromHSV(tick() % 5 / 5, 1, 1)

        for key2, value4 in pairs(v3) do
            value4.FillColor = color
            value4.OutlineColor = color
        end

    return
end
end)

tab:CreateToggle({
name = "ESP", value = false, callback = function(p2)
    v2 = p2

    if p2 then
        for index2, value5 in ipairs(players:GetPlayers()) do
            makeHighlight(value5)
        end
else
    for key3 in pairs(v3) do
        f1(key3)
    end
end
end, })

local currentCamera = workspace.CurrentCamera
local localPlayer3 = players.LocalPlayer
local v4 = false
local v5 = 0.2

local function f3()
    local v6 = 250
    local vector = Vector2.new(currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y / 2)
    local v7

    for index3, value6 in ipairs(players:GetPlayers()) do
        if value6 ~= localPlayer3 and value6.Character then
            local humanoid4 = value6.Character:FindFirstChildOfClass("Humanoid")
            local head = value6.Character:FindFirstChild("Head")

            if humanoid4 and humanoid4.Health > 0 and head then
                local v8, v9 = currentCamera:WorldToViewportPoint(head.Position)

                if v9 then
                    local magnitude = (Vector2.new(v8.X, v8.Y) - vector).Magnitude

                    if magnitude < v6 then
                        v6 = magnitude
                        v7 = head
                    end
            end
    end
end
end

return v7
end

runService.RenderStepped:Connect(function()
    if not v4 then
        return
    else
        local v10 = f3()

        if v10 then
            local cframe = CFrame.lookAt(currentCamera.CFrame.Position, v10.Position)
            currentCamera.CFrame = currentCamera.CFrame:Lerp(cframe, v5)
        end

    return
end
end)

tab:CreateToggle({ name = "Aim Player", value = false, callback = function(p3) v4 = p3 end })

tab:CreateSlider({
name = "Aim Smoothness", range = { 1, 100 }, increment = 1, value = 20, suffix = "%", callback = function(p4) v5 = p4 / 100 end, })

tab:CreateButton({
name = "Free Cam", callback = function()
    local currentCamera2 = workspace.CurrentCamera
    local localPlayer4 = players.LocalPlayer

    if getgenv then
        local v11 = getgenv()

        if v11.FreeCamStop then
            v11.FreeCamStop()
            v11.FreeCamStop = nil
            return
        end
end

local v12 = 0
local v13 = 0
local getControls = nil

pcall(function()
    getControls = require(localPlayer4.PlayerScripts:WaitForChild("PlayerModule")):GetControls()
end)

if getControls then
    getControls:Disable()
end

local v14
v13, v14 = currentCamera2.CFrame:ToOrientation()
v12 = v14
currentCamera2.CameraType = Enum.CameraType.Scriptable
local v15 = nil

local connect = runService.RenderStepped:Connect(function(delta)
    if userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        userInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
        local getMouseDelta = userInputService:GetMouseDelta()
        v12 = v12 - getMouseDelta.X * 0.003
        v13 = math.clamp(v13 - getMouseDelta.Y * 0.003, -1.5, 1.5)
    else
        userInputService.MouseBehavior = Enum.MouseBehavior.Default
    end

local cframe2 = CFrame.fromOrientation(v13, v12, 0)
local zero = Vector3.zero

if userInputService:IsKeyDown(Enum.KeyCode.W) then
    zero = zero + Vector3.new(0, 0, -1)
end

if userInputService:IsKeyDown(Enum.KeyCode.S) then
    zero = zero + Vector3.new(0, 0, 1)
end

if userInputService:IsKeyDown(Enum.KeyCode.A) then
    zero = zero + Vector3.new(-1, 0, 0)
end

if userInputService:IsKeyDown(Enum.KeyCode.D) then
    zero = zero + Vector3.new(1, 0, 0)
end

if userInputService:IsKeyDown(Enum.KeyCode.E) then
    zero = zero + Vector3.new(0, 1, 0)
end

if userInputService:IsKeyDown(Enum.KeyCode.Q) then
    zero = zero + Vector3.new(0, -1, 0)
end

local v16 = 50

if userInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
    v16 = 150
end

local vectorToWorldSpace = cframe2:VectorToWorldSpace(zero)

currentCamera2.CFrame = CFrame.new(currentCamera2.CFrame.Position
+ vectorToWorldSpace * v16 * delta)
* cframe2
end)

local freeCamStop

function freeCamStop()
    v15:Disconnect()
    userInputService.MouseBehavior = Enum.MouseBehavior.Default
    currentCamera2.CameraType = Enum.CameraType.Custom
    local character5 = localPlayer4.Character
    local humanoid5 = character5 and character5:FindFirstChildOfClass("Humanoid")

    if humanoid5 then
        currentCamera2.CameraSubject = humanoid5
    end

if getControls then
    getControls:Enable()
end
end

v15 = connect

if getgenv then
    getgenv().FreeCamStop = freeCamStop
end
end, })

local localPlayer5 = players.LocalPlayer
local connect2 = nil

local function f4()
    if connect2 then
        connect2:Disconnect()
        connect2 = nil
    end
end

local cframe3 = nil
local v17 = 150
local v18 = 40

local function f5()
    connect2 = runService.Stepped:Connect(function()
        for index4, value7 in ipairs(players:GetPlayers()) do
            if value7 ~= localPlayer5 and value7.Character then
                for index5, value8 in ipairs(value7.Character:GetDescendants()) do
                    if value8:IsA("BasePart") and value8.CanCollide then
                        value8.CanCollide = false
                    end
            end
    end
end

local character6 = localPlayer5.Character

local humanoidRootPart = character6
humanoidRootPart = character6 and character6:FindFirstChild("HumanoidRootPart")

local humanoid6 = character6
humanoid6 = character6 and character6:FindFirstChildOfClass("Humanoid")

if not (humanoidRootPart and humanoid6) or humanoid6.Health <= 0 then
    return
else
    local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity

    if Vector3.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z).Magnitude
    > math.max(v17, humanoid6.WalkSpeed * 3)
    or humanoidRootPart.AssemblyAngularVelocity.Magnitude > v18 then
    humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
    humanoidRootPart.AssemblyAngularVelocity = Vector3.zero

    if cframe3 then
        humanoidRootPart.CFrame = cframe3
    end
else
    cframe3 = humanoidRootPart.CFrame
end

return
end
end)
end

tab:CreateToggle({
name = "Anti Fling", value = false, callback = function(p5)
    if p5 then
        f5()
    else
        f4()
    end
end, })

local localPlayer6 = players.LocalPlayer
local v19 = false
local floatVelocity = nil
local f6
local connect3

local function makeBodyVelocity()
    f6()
    local character7 = localPlayer6.Character
    local humanoidRootPart2 = character7 and character7:FindFirstChild("HumanoidRootPart")

    if not (humanoidRootPart2 and character7 and character7:FindFirstChildOfClass("Humanoid")) then
        return
    end

floatVelocity = Instance.new("BodyVelocity")
floatVelocity.Name = "FloatVelocity"
floatVelocity.MaxForce = Vector3.new(0, math.huge, 0)
floatVelocity.Velocity = Vector3.zero
floatVelocity.Parent = humanoidRootPart2

connect3 = runService.RenderStepped:Connect(function()
    if not (floatVelocity and floatVelocity.Parent) then
        return
    else
        local isKeyDown = userInputService:IsKeyDown(Enum.KeyCode.E)
        or userInputService:IsKeyDown(Enum.KeyCode.Space)

        local isKeyDown2 = userInputService:IsKeyDown(Enum.KeyCode.Q)
        or userInputService:IsKeyDown(Enum.KeyCode.LeftControl)

        if isKeyDown then
            floatVelocity.Velocity = Vector3.new(0, 25, 0)
        elseif isKeyDown2 then
            floatVelocity.Velocity = Vector3.new(0, -25, 0)
        else
            floatVelocity.Velocity = Vector3.zero
        end

    return
end
end)
end

function f6()
    if connect3 then
        connect3:Disconnect()
        connect3 = nil
    end

if floatVelocity then
    floatVelocity:Destroy()
    floatVelocity = nil
end
end

localPlayer6.CharacterAdded:Connect(function()
    if v19 then
        task.wait(0.5)
        makeBodyVelocity()
    end
end)

tab:CreateToggle({
name = "Float", value = false, callback = function(p6)
    v19 = p6

    if p6 then
        makeBodyVelocity()
    else
        f6()
    end
end, })

local localPlayer7 = players.LocalPlayer
local v20 = false
local v21 = 10
local v22 = {}

local function f7(key4)
    local v23 = v22[key4]

    if v23 and key4.Parent then
        key4.Size = v23.Size
        key4.Transparency = v23.Transparency
        key4.CanCollide = v23.CanCollide
    end

v22[key4] = nil
end

local function f8()
    for key5 in pairs(v22) do
        f7(key5)
    end
end

runService.RenderStepped:Connect(function()
    if not v20 then
        return
    end

for index6, value9 in ipairs(players:GetPlayers()) do
    if value9 ~= localPlayer7 and value9.Character then
        local humanoidRootPart3 = value9.Character:FindFirstChild("HumanoidRootPart")
        local humanoid7 = value9.Character:FindFirstChildOfClass("Humanoid")

        if humanoidRootPart3 and humanoid7 and humanoid7.Health > 0 then
            if not v22[humanoidRootPart3] then
                v22[humanoidRootPart3] = {
                Size = humanoidRootPart3.Size, Transparency = humanoidRootPart3.Transparency, CanCollide = humanoidRootPart3.CanCollide, }
            end

        humanoidRootPart3.Size = Vector3.new(v21, v21, v21)
        humanoidRootPart3.Transparency = 0.7
        humanoidRootPart3.CanCollide = false
        humanoidRootPart3.Massless = true
    end
end
end
end)

players.PlayerRemoving:Connect(function(player)
    if player.Character then
        local humanoidRootPart4 = player.Character:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart4 then
            v22[humanoidRootPart4] = nil
        end
end
end)

tab:CreateToggle({
name = "HitBox", value = false, callback = function(p7)
    v20 = p7

    if not p7 then
        f8()
    end
end, })

tab:CreateSlider({
name = "HitBox Size", range = { 2, 50 }, increment = 1, value = 10, suffix = "", callback = function(p8) v21 = p8 end, })

tab:CreateInput({
name = "Teleport To Player", numeric = false, value = "", placeholder = "Username", callback = function(p9)
    if p9 == "" then
        return
    else
        local localPlayer8 = players.LocalPlayer
        local lower = p9:lower()
        local v24 = nil

        for index7, value10 in ipairs(players:GetPlayers()) do
            if value10 ~= localPlayer8 then
                local lower2 = value10.Name:lower()
                local lower3 = value10.DisplayName:lower()

                if lower2:sub(1, #lower) == lower or lower3:sub(1, #lower) == lower then
                    v24 = value10
                    break
                end
        end
end

if not v24 then
    warn("Not Found player" .. p9)
    return
else
    local character8 = localPlayer8.Character

    local humanoidRootPart5 = character8
    humanoidRootPart5 = character8 and character8:FindFirstChild("HumanoidRootPart")

    local character9 = v24.Character

    local humanoidRootPart6 = character9
    humanoidRootPart6 = character9 and v24.Character:FindFirstChild("HumanoidRootPart")

    if humanoidRootPart5 and humanoidRootPart6 then
        humanoidRootPart5.CFrame = humanoidRootPart6.CFrame * CFrame.new(0, 0, 3)
    else
        warn("Player not loaded")
    end

return
end
end
end, })

local localPlayer9 = players.LocalPlayer
local v25 = false
local connect4, f9

local function f10()
    if connect4 then
        connect4:Disconnect()
        connect4 = nil
    end

local character10 = localPlayer9.Character

if character10 then
    f9(character10, false)
end
end

function f9(p10, p11)
    for index8, value11 in ipairs(p10:GetDescendants()) do
        if value11:IsA("BasePart") and value11.Name ~= "HumanoidRootPart" then
            value11.LocalTransparencyModifier = p11 and 1 or 0
        elseif value11:IsA("Decal") or value11:IsA("Texture") then
            value11.Transparency = p11 and 1 or 0
        end
end
end

local function f11()
    if connect4 then
        connect4:Disconnect()
    end

connect4 = runService.RenderStepped:Connect(function()
    local character11 = localPlayer9.Character

    if character11 then
        f9(character11, true)
    end
end)
end

localPlayer9.CharacterAdded:Connect(function()
    if v25 then
        task.wait(0.5)
        f11()
    end
end)

tab:CreateButton({
name = "Invisible", callback = function()
    v25 = not v25

    if v25 then
        f11()
    else
        f10()
    end
end, })

local tab2 = window:CreateTab({ name = "💽 Main", icon = sword })

tab2:CreateButton({
name = "Telekinesis v6", callback = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/randomstring0/Qwerty/refs/heads/main/qwerty1.lua"))()
end, })

tab2:CreateButton({
name = "Avatar steal", callback = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Zenscious/AVC/refs/heads/main/AvaClip.lua"))()
end, })

tab2:CreateButton({
name = "Shader-Rtx", callback = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/randomstring0/pshade-ultimate/refs/heads/main/src/cd.lua"))()
end, })

window:CreateTab({ name = "🔎 Executor", icon = sword }):CreateInput({
name = "Run Code", numeric = false, value = "", placeholder = "Enter lua", callback = function(p12)
    if p12 == "" then
        return
    else
        local v26, v27 = loadstring(p12)

        if not v26 then
            warn("Error: " .. tostring(v27))
            return
        else
            local v28, v29 = pcall(v26)

            if not v28 then
                warn("Run Error: " .. tostring(v29))
            end

        return
    end
end
end, })
