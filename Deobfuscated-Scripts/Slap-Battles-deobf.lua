-- Deobfuscated | Lua Land Hub Bot .gg/Zame2JAGDr
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Debris = game:GetService("Debris")

local LocalPlayer = Players.LocalPlayer
local state = {
    active = false,
    locked = false,
    soundEnabled = false,
    target = nil,
    gui = nil
}

local function getCharacter()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function getHumanoid(character)
    return character and character:FindFirstChildOfClass("Humanoid")
end

local function getRoot(character)
    return character and character:FindFirstChild("HumanoidRootPart")
end

local function playSound(parent, soundId, volume, speed)
    local sound = Instance.new("Sound")
    sound.SoundId = soundId
    sound.Volume = volume or 1
    sound.PlaybackSpeed = speed or 1
    sound.Parent = parent
    sound:Play()
    Debris:AddItem(sound, 10)
    return sound
end

local function notify(text)
    if state.gui then
        state.gui:Destroy()
    end

    local gui = Instance.new("ScreenGui")
    gui.Name = "SansModeGui"
    gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    state.gui = gui

    local label = Instance.new("TextLabel")
    label.Parent = gui
    label.Size = UDim2.new(1, 0, 0, 50)
    label.Position = UDim2.new(0, 0, 0.05, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(0, 170, 255)
    label.Font = Enum.Font.Arcade
    label.TextSize = 20
end

local function getNearestTarget()
    local character = getCharacter()
    local root = getRoot(character)
    if not root then
        return nil
    end

    local nearest
    local nearestDistance = math.huge

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local targetRoot = getRoot(player.Character)
            local targetHumanoid = getHumanoid(player.Character)
            if targetRoot and targetHumanoid and targetHumanoid.Health > 0 then
                local distance = (targetRoot.Position - root.Position).Magnitude
                if distance < nearestDistance then
                    nearestDistance = distance
                    nearest = player
                end
            end
        end
    end

    return nearest
end

local function useAbility(remoteName, ...)
    local remote = ReplicatedStorage:FindFirstChild(remoteName, true)
    if remote and remote:IsA("RemoteEvent") then
        remote:FireServer(...)
    end
end

local function onAttack()
    if state.locked then
        return
    end

    state.locked = true

    local targetPlayer = getNearestTarget()
    if targetPlayer and targetPlayer.Character then
        local targetRoot = getRoot(targetPlayer.Character)
        if targetRoot then
            useAbility("DetonatorHit", targetRoot)
            if state.soundEnabled then
                useAbility("Fart")
            end
        end
    end

    task.wait(1.2)
    state.locked = false
end

local function createGui()
    local gui = Instance.new("ScreenGui")
    gui.Name = "SansModeGui"
    gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 220, 0, 120)
    frame.Position = UDim2.new(1, 10, 1, -130)
    frame.BackgroundColor3 = Color3.fromRGB(0, 70, 0)
    frame.BorderSizePixel = 0
    frame.Parent = gui

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 25)
    title.BackgroundColor3 = Color3.fromRGB(0, 110, 0)
    title.BorderSizePixel = 0
    title.Text = "SANS MODE : COMEBACK"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 18
    title.Font = Enum.Font.Arcade
    title.Parent = frame

    local body = Instance.new("Frame")
    body.Size = UDim2.new(1, 0, 1, -30)
    body.Position = UDim2.new(0, 0, 0, 30)
    body.BackgroundTransparency = 1
    body.Parent = frame

    local function addButton(text, position, callback)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(0, 50, 0, 35)
        button.Position = position
        button.BackgroundColor3 = Color3.fromRGB(0, 110, 0)
        button.Text = text
        button.TextSize = 20
        button.Font = Enum.Font.Arcade
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
        button.Parent = body
        button.MouseButton1Click:Connect(callback)
    end

    addButton("1", UDim2.new(0, 5, 0, 5), function()
        state.soundEnabled = not state.soundEnabled
    end)

    addButton("2", UDim2.new(0, 60, 0, 5), function()
        onAttack()
    end)

    addButton("3", UDim2.new(0, 115, 0, 5), function()
        notify("Tap on your victim...")
    end)

    addButton("4", UDim2.new(0, 170, 0, 5), function()
        frame.Visible = not frame.Visible
    end)

    state.gui = gui
end

local character = getCharacter()
local humanoid = getHumanoid(character)
local root = getRoot(character)

if humanoid and root then
    createGui()
    playSound(character, "rbxassetid://1650267851", 2)
end

LocalPlayer.CharacterAdded:Connect(function(newCharacter)
    local newHumanoid = getHumanoid(newCharacter)
    if newHumanoid then
        state.active = true
    end
end)

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then
        return
    end
    if input.KeyCode == Enum.KeyCode.One then
        state.soundEnabled = not state.soundEnabled
    elseif input.KeyCode == Enum.KeyCode.Two then
        onAttack()
    end
end)

RunService.RenderStepped:Connect(function()
    if state.active and LocalPlayer.Character and getHumanoid(LocalPlayer.Character) then
        local currentRoot = getRoot(LocalPlayer.Character)
        if currentRoot then
            currentRoot.CFrame = currentRoot.CFrame
        end
    end
end)
