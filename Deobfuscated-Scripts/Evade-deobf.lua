-- This file was cracked by SigmaBot .gg/Zame2JAGDr
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer
local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/refs/heads/main/dist/main.lua"))()

local Settings = {
    RunSpeed = 1500,
    BhopSpeed = 187,
    BhopActive = false,
    InfSlideActive = false,
    CurrentTag = nil
}

local BhopKey = Enum.KeyCode.Z
local SlideKey = Enum.KeyCode.X

local EmoteTarget = table.create(12, "")
local EmoteSelect = table.create(12, "")
local EmoteActive = table.create(12, false)
local Shortcuts = {}

local MovementModule = require(ReplicatedStorage.Modules.Character.CharacterTable.CharacterController.Local.Movement.returnValues)
local getStats = MovementModule.getStats
local LocalCharacter

MovementModule.getStats = function(self, ...)
    local stats = getStats(self, ...)
    stats.Speed = Settings.RunSpeed
    stats.AirAcceleration = Settings.BhopSpeed
    stats.AirStrafeAcceleration = Settings.BhopSpeed

    if Settings.InfSlideActive and LocalCharacter then
        local state = LocalCharacter:GetAttribute("State")
        if state == "Sliding" or state == "EmotingSlide" then
            stats.Friction = -2
            stats.RunDeaccel = 0
            return stats
        end
    end

    stats.Friction = 5
    stats.RunDeaccel = 5
    return stats
end

local function CreateShortcut(id, title, position, settingKey)
    if Shortcuts[id] then
        Shortcuts[id]:Destroy()
    end

    local screenGui = Instance.new("ScreenGui", LocalPlayer.PlayerGui)
    screenGui.Name = id .. "Shortcut"
    screenGui.ResetOnSpawn = false

    local frame = Instance.new("Frame", screenGui)
    frame.Size = UDim2.new(0, 140, 0, 45)
    frame.Position = position
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    frame.Active = true

    local stroke = Instance.new("UIStroke", frame)
    stroke.Thickness = 2
    stroke.Color = Settings[settingKey] and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(60, 60, 60)

    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)
    Instance.new("UIDragDetector", frame)

    local button = Instance.new("TextButton", frame)
    button.Size = UDim2.new(1, 0, 1, 0)
    button.BackgroundTransparency = 1
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Text = title .. "\n" .. (Settings[settingKey] and "ON" or "OFF")
    button.TextColor3 = Settings[settingKey] and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(255, 255, 255)

    button.MouseButton1Click:Connect(function()
        Settings[settingKey] = not Settings[settingKey]
        button.Text = title .. "\n" .. (Settings[settingKey] and "ON" or "OFF")
        button.TextColor3 = Settings[settingKey] and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(255, 255, 255)
        stroke.Color = Settings[settingKey] and Color3.fromRGB(0, 255, 120) or Color3.fromRGB(60, 60, 60)
    end)

    Shortcuts[id] = screenGui
end

local Window = WindUI:CreateWindow({
    Title = "Evade Script",
    Author = "https://discord.gg/jwjZC3qB",
    Icon = "wind",
    Size = UDim2.fromOffset(620, 480)
})

local MovementTab = Window:Tab({ Title = "Movement", Icon = "flame" })
local EmotesTab = Window:Tab({ Title = "Emotes", Icon = "smile" })

Window:SelectTab(MovementTab)

MovementTab:Input({
    Title = "Run Speed",
    Callback = function(value)
        Settings.RunSpeed = tonumber(value) or 1500
    end
})

MovementTab:Slider({
    Title = "Bhop Speed",
    Value = { Min = 187, Max = 1000, Default = 187 },
    Callback = function(value)
        Settings.BhopSpeed = value
    end
})

local BhopToggle = MovementTab:Toggle({
    Title = "Bhop Toggle",
    Value = false,
    Callback = function(value)
        Settings.BhopActive = value
    end
})

local bhopConnection
local function UpdateBhopKeybind()
    if bhopConnection then bhopConnection:Disconnect() end
    bhopConnection = UserInputService.InputBegan:Connect(function(input, processed)
        if processed or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if input.KeyCode == BhopKey then
            Settings.BhopActive = not Settings.BhopActive
            BhopToggle:Set(Settings.BhopActive)
            WindUI:Notify({
                Title = "Bhop",
                Content = "Bhop " .. (Settings.BhopActive and "ENABLED" or "DISABLED"),
                Duration = 2
            })
        end
    end)
end

MovementTab:Keybind({
    Title = "Bhop Key",
    Value = BhopKey.Name,
    Callback = function(key)
        BhopKey = Enum.KeyCode[key]
        UpdateBhopKeybind()
    end
})

UpdateBhopKeybind()

MovementTab:Toggle({
    Title = "Bhop Shortcut",
    Callback = function(value)
        if value then
            CreateShortcut("Bhop", "BHOP", UDim2.new(0.8, 0, 0.2, 0), "BhopActive")
        else
            if Shortcuts.Bhop then Shortcuts.Bhop:Destroy() end
        end
    end
})

MovementTab:Divider()

local SlideToggle = MovementTab:Toggle({
    Title = "Inf Slide Toggle",
    Value = false,
    Callback = function(value)
        Settings.InfSlideActive = value
    end
})

local slideConnection
local function UpdateSlideKeybind()
    if slideConnection then slideConnection:Disconnect() end
    slideConnection = UserInputService.InputBegan:Connect(function(input, processed)
        if processed or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if input.KeyCode == SlideKey then
            Settings.InfSlideActive = not Settings.InfSlideActive
            SlideToggle:Set(Settings.InfSlideActive)
            WindUI:Notify({
                Title = "Infinite Slide",
                Content = "Inf Slide " .. (Settings.InfSlideActive and "ENABLED" or "DISABLED"),
                Duration = 2
            })
        end
    end)
end

MovementTab:Keybind({
    Title = "Slide Key",
    Value = SlideKey.Name,
    Callback = function(key)
        SlideKey = Enum.KeyCode[key]
        UpdateSlideKeybind()
    end
})

UpdateSlideKeybind()

MovementTab:Toggle({
    Title = "Slide Shortcut",
    Callback = function(value)
        if value then
            CreateShortcut("Slide", "INF SLIDE", UDim2.new(0.8, 0, 0.3, 0), "InfSlideActive")
        else
            if Shortcuts.Slide then Shortcuts.Slide:Destroy() end
        end
    end
})

EmotesTab:Section({ Title = "Target Emotes" })
for i = 1, 12 do
    EmotesTab:Input({
        Title = "Slot " .. i,
        Callback = function(value)
            EmoteTarget[i] = value:match("^%s*(.-)%s*$")
        end
    })
end

EmotesTab:Divider()
EmotesTab:Section({ Title = "What you want" })
for i = 1, 12 do
    EmotesTab:Input({
        Title = "Target Slot " .. i,
        Callback = function(value)
            EmoteSelect[i] = value:match("^%s*(.-)%s*$")
        end
    })
end

local function ValidateEmote(name)
    if name == "" then return false, "" end
    name = name:lower()
    local emotesFolder = ReplicatedStorage:FindFirstChild("Items")
    if emotesFolder then
        emotesFolder = emotesFolder:FindFirstChild("Emotes")
        if emotesFolder then
            for _, emote in ipairs(emotesFolder:GetChildren()) do
                if emote:IsA("ModuleScript") and emote.Name:lower() == name then
                    return true, emote.Name
                end
            end
        end
    end
    return false, ""
end

EmotesTab:Button({
    Title = "Apply Emotes",
    Callback = function()
        local hasInput = false
        for i = 1, 12 do
            if EmoteTarget[i] ~= "" or EmoteSelect[i] ~= "" then
                hasInput = true
            end
        end

        if not hasInput then
            WindUI:Notify({ Title = "Emote Changer", Content = "Please enter your emote", Duration = 3 })
            return
        end

        for i = 1, 12 do
            local isValidTarget = ValidateEmote(EmoteTarget[i])
            local isValidSelect = ValidateEmote(EmoteSelect[i])
            if isValidTarget and isValidSelect then
                EmoteActive[i] = true
            else
                EmoteActive[i] = false
            end
        end
        
        WindUI:Notify({ Title = "Emote Changer", Content = "Emote update processed.", Duration = 8 })
    end
})

RunService.Heartbeat:Connect(function()
    local playersFolder = workspace:FindFirstChild("Game") and workspace.Game:FindFirstChild("Players")
    LocalCharacter = playersFolder and playersFolder:FindFirstChild(LocalPlayer.Name)

    if LocalCharacter then
        local tag = LocalCharacter:GetAttribute("Tag")
        if tag then
            Settings.CurrentTag = tonumber(tag)
        end

        if Settings.InfSlideActive and LocalCharacter:GetAttribute("State") == "Sliding" then
            LocalCharacter:SetAttribute("State", "EmotingSlide")
        end

        if Settings.BhopActive and LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.MoveDirection.Magnitude > 0 then
                local state = humanoid:GetState()
                if state ~= Enum.HumanoidStateType.Jumping and state ~= Enum.HumanoidStateType.Freefall then
                    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end
        end
    end
end)

local EmoteEvent = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Character"):WaitForChild("Emote")
local PassCharacterInfo = ReplicatedStorage.Events.Character.PassCharacterInfo.OnClientEvent

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local args = {...}
    if getnamecallmethod() == "FireServer" and self == EmoteEvent then
        for i = 1, 12 do
            if EmoteActive[i] and args[1] == EmoteTarget[i] then
                task.spawn(function()
                    local buf = buffer.create(2)
                    buffer.writeu8(buf, 0, Settings.CurrentTag or 0)
                    buffer.writeu8(buf, 1, 17)
                    firesignal(PassCharacterInfo, buf, { EmoteSelect[i] })
                end)
                return nil
            end
        end
    end
    return oldNamecall(self, ...)
end)
