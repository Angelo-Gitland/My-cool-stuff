-- This file was formatted and cleaned using SigmaBot gg/Zame2JAGDr | Stylua

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Debris = game:GetService("Debris")
local LocalPlayer = Players.LocalPlayer

local SlideActive = false
local PhysicsTables = {}
local UpdateConnection = nil
local CharacterContainer = nil

local PhysicalProperties = {
    "Friction",
    "AirStrafeAcceleration",
    "JumpHeight",
    "RunDeaccel",
    "JumpSpeedMultiplier",
    "JumpCap",
    "SprintCap",
    "WalkSpeedMultiplier",
    "BhopEnabled",
    "Speed",
    "AirAcceleration",
    "RunAccel",
    "SprintAcceleration"
}

local function IsPhysicsTable(target)
    if type(target) ~= "table" then return false end
    for _, prop in ipairs(PhysicalProperties) do
        if rawget(target, prop) == nil then
            return false
        end
    end
    return true
end

local function ApplyFriction(value)
    for _, tbl in ipairs(PhysicsTables) do
        pcall(function()
            tbl.Friction = value
        end)
    end
end

local function LocateCharacter()
    local gameWorld = workspace:FindFirstChild("Game")
    local playerContainer = gameWorld and gameWorld:FindFirstChild("Players")
    if playerContainer then
        CharacterContainer = playerContainer:FindFirstChild(LocalPlayer.Name)
    end
end

local function RunLogic()
    if not SlideActive then
        ApplyFriction(5)
        return
    end

    if not CharacterContainer or not CharacterContainer.Parent then
        LocateCharacter()
    end

    if not CharacterContainer then
        ApplyFriction(5)
        return
    end

    local state = CharacterContainer:GetAttribute("State")
    if state == "Slide" then
        CharacterContainer:SetAttribute("State", "EmotingSlide")
    elseif state == "EmotingSlide" then
        ApplyFriction(-10)
    else
        ApplyFriction(5)
    end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "InfinitySlideGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 240, 0, 60)
MainFrame.Position = UDim2.new(0.5, 0, 0.4, 0)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0.4, 0)
Title.Text = "Infinity Slide"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 18
Title.TextColor3 = Color3.fromRGB(0, 255, 170)
Title.BackgroundTransparency = 1
Title.Parent = MainFrame

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0.8, 0, 0.5, 0)
ToggleBtn.Position = UDim2.new(0.1, 0, 0.45, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ToggleBtn.TextColor3 = Color3.fromRGB(0, 255, 170)
ToggleBtn.TextSize = 16
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "OFF"
ToggleBtn.Parent = MainFrame

Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 8)

ToggleBtn.MouseButton1Click:Connect(function()
    SlideActive = not SlideActive
    
    local Sound = Instance.new("Sound")
    Sound.SoundId = "rbxassetid://6042053626"
    Sound.Volume = 0.5
    Sound.Parent = MainFrame
    Sound:Play()
    Debris:AddItem(Sound, 2)

    if SlideActive then
        ToggleBtn.Text = "ON"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 170)
        ToggleBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
        
        LocateCharacter()
        PhysicsTables = {}
        for _, v in pairs(getgc(true)) do
            if IsPhysicsTable(v) then
                table.insert(PhysicsTables, v)
            end
        end

        if #PhysicsTables == 0 then
            SlideActive = false
            ToggleBtn.Text = "OFF"
            ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            ToggleBtn.TextColor3 = Color3.fromRGB(0, 255, 170)
            return
        end

        if UpdateConnection then UpdateConnection:Disconnect() end
        UpdateConnection = RunService.Heartbeat:Connect(RunLogic)
    else
        ToggleBtn.Text = "OFF"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        ToggleBtn.TextColor3 = Color3.fromRGB(0, 255, 170)
        ApplyFriction(5)
        if UpdateConnection then
            UpdateConnection:Disconnect()
            UpdateConnection = nil
        end
    end
end)
