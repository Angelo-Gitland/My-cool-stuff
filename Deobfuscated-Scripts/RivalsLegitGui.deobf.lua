local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Settings = settings()
local Camera = workspace.CurrentCamera
local Gui = (gethui and gethui()) or CoreGui
local LocalPlayer = Players.LocalPlayer
local MouseMove = mousemoverel or (Input and Input.MouseMove)
local MouseClick = mouse1click or (Input and Input.MouseClick)

local Config = {
    ESP_Enabled = false,
    ESP_Bind = nil,
    Aimbot_Enabled = false,
    Aimbot_Bind = nil,
    AimPart = "Head",
    Fov_Radius = 100,
    Show_Fov = true,
    Trigger_Enabled = false,
    Trigger_Bind = nil,
    Hitbox_Enabled = false,
    Hitbox_Size = 10,
    Hitbox_Bind = nil,
    Fly_Enabled = false,
    Fly_Speed = 50,
    Fly_Bind = nil,
    Bhop_Enabled = false,
    Bhop_Bind = nil,
    Spin_Enabled = false,
    Spin_Speed = 50,
    Spin_Bind = nil,
    FakeLag_Enabled = false,
    FakeLag_Value = 0,
    FakeLag_Bind = nil,
    CameraFOV_Enabled = false,
    CameraFOV_Value = 70,
    CameraFOV_Bind = nil,
    ThirdPerson_Enabled = false,
    ThirdPerson_Distance = 10,
    ThirdPerson_Bind = nil
}

local NotificationGui = Instance.new("ScreenGui", Gui)
NotificationGui.Name = "Notifications"
NotificationGui.DisplayOrder = 999

local Notifications = {}

local function CreateNotification(text)
    local frame = Instance.new("Frame", NotificationGui)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    frame.BorderSizePixel = 0
    frame.Size = UDim2.new(0, 220, 0, 40)
    frame.Position = UDim2.new(1, -50, 0.85, -(#Notifications * 50))
    
    Instance.new("UICorner", frame)
    
    local stroke = Instance.new("UIStroke", frame)
    stroke.Color = Color3.fromRGB(255, 105, 180)
    stroke.Thickness = 2
    
    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    
    table.insert(Notifications, frame)
    
    TweenService:Create(frame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(1, -(#Notifications * 50), 0.85, -((#Notifications - 1) * 50))
    }):Play()
    
    task.delay(2.5, function()
        local tween = TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Position = UDim2.new(1, 500, 0.85, frame.Position.Y.Offset)
        })
        tween:Play()
        tween.Completed:Connect(function()
            for i, v in ipairs(Notifications) do
                if v == frame then
                    table.remove(Notifications, i)
                    break
                end
            end
            frame:Destroy()
            for i, v in ipairs(Notifications) do
                TweenService:Create(v, TweenInfo.new(0.3), {
                    Position = UDim2.new(1, -((i) * 50), 0.85, -((i - 1) * 50))
                }):Play()
            end
        end)
    end)
end

local function CreateBindButton(parent, configKey, callback)
    local button = Instance.new("TextButton", parent)
    button.Size = UDim2.new(1, -20, 0, 25)
    button.Position = UDim2.new(0, 10, 0, 35)
    button.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    button.Text = "Bind: " .. ((Config[configKey] and Config[configKey].Name) or "[None]")
    button.Font = Enum.Font.Gotham
    button.TextSize = 13
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Instance.new("UICorner", button)
    
    local binding = false
    
    button.MouseButton1Click:Connect(function()
        binding = true
        button.Text = "..."
    end)
    
    UserInputService.InputBegan:Connect(function(input, processed)
        if binding then
            if input.UserInputType == Enum.UserInputType.Keyboard then
                Config[configKey] = input.KeyCode
                button.Text = "Bind: " .. input.KeyCode.Name
                task.delay(0.5, function()
                    binding = false
                end)
            end
        elseif not processed and Config[configKey] and input.KeyCode == Config[configKey] then
            callback()
        end
    end)
end

local function IsEnemy(player)
    if player.Team then
        return player.Team.Name
    end
    if player:GetAttribute("Team") then
        return tostring(player:GetAttribute("Team"))
    end
    return nil
end

local function IsTargetValid(player)
    if not player or player == LocalPlayer then
        return false
    end
    
    local myTeam = IsEnemy(LocalPlayer)
    local theirTeam = IsEnemy(player)
    
    if myTeam and theirTeam and myTeam ~= theirTeam then
        return true
    end
    
    return true
end

local MainGui = Instance.new("ScreenGui", Gui)
MainGui.Name = "RivalsHub"
MainGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", MainGui)
MainFrame.Size = UDim2.new(0, 500, 0, 380)
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -190)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
MainFrame.BorderSizePixel = 0
Instance.new("UICorner", MainFrame)
Instance.new("UIStroke", MainFrame).Color = Color3.fromRGB(40, 40, 50)

local Header = Instance.new("Frame", MainFrame)
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Instance.new("UICorner", Header)

local Title = Instance.new("TextLabel", Header)
Title.Text = "Rivals\nHub"
Title.Size = UDim2.new(1, 0, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 10)
Title.TextColor3 = Color3.fromRGB(255, 105, 180)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.BackgroundTransparency = 1

local TabContainer = Instance.new("Frame", MainFrame)
TabContainer.Size = UDim2.new(1, -40, 0, 30)
TabContainer.Position = UDim2.new(0, 20, 0, 45)
TabContainer.BackgroundTransparency = 1

local Tabs = {}
local TabButtons = {}

local function CreateTab(name, visible)
    local frame = Instance.new("ScrollingFrame", TabContainer)
    frame.Size = UDim2.new(1, 0, 0, 320)
    frame.Position = UDim2.new(0, 0, 0, 35)
    frame.BackgroundTransparency = 1
    frame.Visible = visible
    frame.ScrollBarThickness = 4
    frame.BorderSizePixel = 0
    Instance.new("UIListLayout", frame).Padding = UDim.new(0, 10)
    
    local button = Instance.new("TextButton", Header)
    button.Size = UDim2.new(0, 80, 0, 25)
    button.Position = UDim2.new(0, 10 + (#Tabs * 90), 0, 10)
    button.Text = name
    button.BackgroundColor3 = visible and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(30, 30, 40)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 12
    Instance.new("UICorner", button)
    
    button.MouseButton1Click:Connect(function()
        for i, tab in pairs(Tabs) do
            tab.Visible = false
            TabButtons[i].BackgroundColor3 = Color3.fromRGB(30, 30, 40)
        end
        frame.Visible = true
        button.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    end)
    
    table.insert(Tabs, frame)
    table.insert(TabButtons, button)
    return frame
end

local function CreateSlider(parent, label, configKey, min, max, decimal)
    local frame = Instance.new("Frame", parent)
    frame.Size = UDim2.new(1, -20, 0, 35)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    frame.ClipsDescendants = true
    Instance.new("UICorner", frame)
    
    local button = Instance.new("TextButton", frame)
    button.Size = UDim2.new(1, 0, 0, 35)
    button.BackgroundTransparency = 1
    button.Text = label .. ": " .. Config[configKey]
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 13
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    
    local sliderFrame = Instance.new("Frame", frame)
    sliderFrame.Size = UDim2.new(1, -20, 0, 35)
    sliderFrame.Position = UDim2.new(0, 10, 0, 35)
    sliderFrame.BackgroundTransparency = 1
    
    local function updateSlider(value)
        Config[configKey] = decimal and math.floor((value) * 10) / 10 or math.floor(value)
        button.Text = label .. ": " .. Config[configKey]
    end
    
    local slider = Instance.new("TextButton", sliderFrame)
    slider.Size = UDim2.new(1, 0, 0, 25)
    slider.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    Instance.new("UICorner", slider)
    
    local fill = Instance.new("Frame", slider)
    fill.Size = UDim2.new((Config[configKey] - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    Instance.new("UICorner", fill)
    
    local dragging = false
    local dragStart, startValue
    
    slider.MouseButton1Down:Connect(function()
        dragging = true
        dragStart = UserInputService:GetMouseLocation()
        startValue = Config[configKey]
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = (input.Position.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X
            local value = min + ((max - min) * math.clamp(delta, 0, 1))
            updateSlider(value)
            fill.Size = UDim2.new((Config[configKey] - min) / (max - min), 0, 1, 0)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    button.MouseButton2Click:Connect(function()
        local isOpen = frame.Size.Y.Offset == 35
        TweenService:Create(frame, TweenInfo.new(0.3), {
            Size = UDim2.new(1, -20, 0, isOpen and 70 or 35)
        }):Play()
    end)
end

local CombatTab = CreateTab("Combat", true)
local VisualTab = CreateTab("Visual", false)
local MiscTab = CreateTab("Misc", false)

-- Combat Tab
local AimbotFrame = Instance.new("Frame", CombatTab)
AimbotFrame.Size = UDim2.new(1, -20, 0, 35)
AimbotFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
AimbotFrame.ClipsDescendants = true
Instance.new("UICorner", AimbotFrame)

local AimbotButton = Instance.new("TextButton", AimbotFrame)
AimbotButton.Size = UDim2.new(1, 0, 0, 35)
AimbotButton.BackgroundTransparency = 1
AimbotButton.Text = "AimBOT: OFF"
AimbotButton.Font = Enum.Font.GothamSemibold
AimbotButton.TextSize = 13
AimbotButton.TextColor3 = Color3.fromRGB(255, 255, 255)

local AimbotSlider = Instance.new("Frame", AimbotFrame)
AimbotSlider.Size = UDim2.new(1, -20, 0, 35)
AimbotSlider.Position = UDim2.new(0, 10, 0, 35)
AimbotSlider.BackgroundTransparency = 1

CreateSlider(AimbotSlider, "FOV", "Fov_Radius", 10, 500, false)
CreateBindButton(AimbotSlider, "Aimbot_Bind", function()
    Config.Aimbot_Enabled = not Config.Aimbot_Enabled
    AimbotButton.Text = "AimBOT: " .. (Config.Aimbot_Enabled and "ON" or "OFF")
    AimbotButton.TextColor3 = Config.Aimbot_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("AimBOT " .. (Config.Aimbot_Enabled and "Enabled" or "Disabled"))
end)

AimbotButton.MouseButton1Click:Connect(AimbotButton.MouseButton1Click and function() end or function()
    Config.Aimbot_Enabled = not Config.Aimbot_Enabled
    AimbotButton.Text = "AimBOT: " .. (Config.Aimbot_Enabled and "ON" or "OFF")
    AimbotButton.TextColor3 = Config.Aimbot_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("AimBOT " .. (Config.Aimbot_Enabled and "Enabled" or "Disabled"))
end)

AimbotButton.MouseButton2Click:Connect(function()
    local isOpen = AimbotFrame.Size.Y.Offset == 35
    TweenService:Create(AimbotFrame, TweenInfo.new(0.3), {
        Size = UDim2.new(1, -20, 0, isOpen and 70 or 35)
    }):Play()
end)

local TriggerFrame = Instance.new("Frame", CombatTab)
TriggerFrame.Size = UDim2.new(1, -20, 0, 35)
TriggerFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
TriggerFrame.ClipsDescendants = true
Instance.new("UICorner", TriggerFrame)

local TriggerButton = Instance.new("TextButton", TriggerFrame)
TriggerButton.Size = UDim2.new(1, 0, 0, 35)
TriggerButton.BackgroundTransparency = 1
TriggerButton.Text = "TriggerBot: OFF"
TriggerButton.Font = Enum.Font.GothamSemibold
TriggerButton.TextSize = 13
TriggerButton.TextColor3 = Color3.fromRGB(255, 255, 255)

local TriggerSlider = Instance.new("Frame", TriggerFrame)
TriggerSlider.Size = UDim2.new(1, -20, 0, 35)
TriggerSlider.Position = UDim2.new(0, 10, 0, 35)
TriggerSlider.BackgroundTransparency = 1

CreateBindButton(TriggerSlider, "Trigger_Bind", function()
    Config.Trigger_Enabled = not Config.Trigger_Enabled
    TriggerButton.Text = "TriggerBot: " .. (Config.Trigger_Enabled and "ON" or "OFF")
    TriggerButton.TextColor3 = Config.Trigger_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("TriggerBot " .. (Config.Trigger_Enabled and "Enabled" or "Disabled"))
end)

TriggerButton.MouseButton1Click:Connect(TriggerButton.MouseButton1Click and function() end or function()
    Config.Trigger_Enabled = not Config.Trigger_Enabled
    TriggerButton.Text = "TriggerBot: " .. (Config.Trigger_Enabled and "ON" or "OFF")
    TriggerButton.TextColor3 = Config.Trigger_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("TriggerBot " .. (Config.Trigger_Enabled and "Enabled" or "Disabled"))
end)

TriggerButton.MouseButton2Click:Connect(function()
    local isOpen = TriggerFrame.Size.Y.Offset == 35
    TweenService:Create(TriggerFrame, TweenInfo.new(0.3), {
        Size = UDim2.new(1, -20, 0, isOpen and 70 or 35)
    }):Play()
end)

-- Visual Tab
local ESPFrame = Instance.new("Frame", VisualTab)
ESPFrame.Size = UDim2.new(1, -20, 0, 35)
ESPFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
ESPFrame.ClipsDescendants = true
Instance.new("UICorner", ESPFrame)

local ESPButton = Instance.new("TextButton", ESPFrame)
ESPButton.Size = UDim2.new(1, 0, 0, 35)
ESPButton.BackgroundTransparency = 1
ESPButton.Text = "Player ESP: OFF"
ESPButton.Font = Enum.Font.GothamSemibold
ESPButton.TextSize = 13
ESPButton.TextColor3 = Color3.fromRGB(255, 255, 255)

ESPButton.MouseButton1Click:Connect(function()
    Config.ESP_Enabled = not Config.ESP_Enabled
    ESPButton.Text = "Player ESP: " .. (Config.ESP_Enabled and "ON" or "OFF")
    ESPButton.TextColor3 = Config.ESP_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("Player ESP " .. (Config.ESP_Enabled and "Enabled" or "Disabled"))
end)

local FOVFrame = Instance.new("Frame", VisualTab)
FOVFrame.Size = UDim2.new(1, -20, 0, 35)
FOVFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
FOVFrame.ClipsDescendants = true
Instance.new("UICorner", FOVFrame)

local FOVButton = Instance.new("TextButton", FOVFrame)
FOVButton.Size = UDim2.new(1, 0, 0, 35)
FOVButton.BackgroundTransparency = 1
FOVButton.Text = "Field of View: OFF"
FOVButton.Font = Enum.Font.GothamSemibold
FOVButton.TextSize = 13
FOVButton.TextColor3 = Color3.fromRGB(255, 255, 255)

local FOVSlider = Instance.new("Frame", FOVFrame)
FOVSlider.Size = UDim2.new(1, -20, 0, 35)
FOVSlider.Position = UDim2.new(0, 10, 0, 35)
FOVSlider.BackgroundTransparency = 1

CreateSlider(FOVSlider, "Value", "CameraFOV_Value", 20, 120, false)
CreateBindButton(FOVSlider, "CameraFOV_Bind", function()
    Config.CameraFOV_Enabled = not Config.CameraFOV_Enabled
    FOVButton.Text = "Field of View: " .. (Config.CameraFOV_Enabled and "ON" or "OFF")
    FOVButton.TextColor3 = Config.CameraFOV_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    if not Config.CameraFOV_Enabled then
        Camera.FieldOfView = 70
    end
    CreateNotification("FOV Changer " .. (Config.CameraFOV_Enabled and "Enabled" or "Disabled"))
end)

FOVButton.MouseButton1Click:Connect(FOVButton.MouseButton1Click and function() end or function()
    Config.CameraFOV_Enabled = not Config.CameraFOV_Enabled
    FOVButton.Text = "Field of View: " .. (Config.CameraFOV_Enabled and "ON" or "OFF")
    FOVButton.TextColor3 = Config.CameraFOV_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    if not Config.CameraFOV_Enabled then
        Camera.FieldOfView = 70
    end
    CreateNotification("FOV Changer " .. (Config.CameraFOV_Enabled and "Enabled" or "Disabled"))
end)

FOVButton.MouseButton2Click:Connect(function()
    local isOpen = FOVFrame.Size.Y.Offset == 35
    TweenService:Create(FOVFrame, TweenInfo.new(0.3), {
        Size = UDim2.new(1, -20, 0, isOpen and 70 or 35)
    }):Play()
end)

local ThirdPersonFrame = Instance.new("Frame", VisualTab)
ThirdPersonFrame.Size = UDim2.new(1, -20, 0, 35)
ThirdPersonFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
ThirdPersonFrame.ClipsDescendants = true
Instance.new("UICorner", ThirdPersonFrame)

local ThirdPersonButton = Instance.new("TextButton", ThirdPersonFrame)
ThirdPersonButton.Size = UDim2.new(1, 0, 0, 35)
ThirdPersonButton.BackgroundTransparency = 1
ThirdPersonButton.Text = "Third Person: OFF"
ThirdPersonButton.Font = Enum.Font.GothamSemibold
ThirdPersonButton.TextSize = 13
ThirdPersonButton.TextColor3 = Color3.fromRGB(255, 255, 255)

local ThirdPersonSlider = Instance.new("Frame", ThirdPersonFrame)
ThirdPersonSlider.Size = UDim2.new(1, -20, 0, 35)
ThirdPersonSlider.Position = UDim2.new(0, 10, 0, 35)
ThirdPersonSlider.BackgroundTransparency = 1

CreateSlider(ThirdPersonSlider, "Distance", "ThirdPerson_Distance", 5, 40, false)
CreateBindButton(ThirdPersonSlider, "ThirdPerson_Bind", function()
    Config.ThirdPerson_Enabled = not Config.ThirdPerson_Enabled
    ThirdPersonButton.Text = "Third Person: " .. (Config.ThirdPerson_Enabled and "ON" or "OFF")
    ThirdPersonButton.TextColor3 = Config.ThirdPerson_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    
    if not Config.ThirdPerson_Enabled then
        LocalPlayer.CameraMinZoomDistance = 0.5
        LocalPlayer.CameraMaxZoomDistance = 0.5
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.CameraOffset = Vector3.zero
        end
    else
        LocalPlayer.CameraMode = Enum.CameraMode.Classic
    end
    CreateNotification("Third Person " .. (Config.ThirdPerson_Enabled and "Enabled" or "Disabled"))
end)

ThirdPersonButton.MouseButton1Click:Connect(ThirdPersonButton.MouseButton1Click and function() end or function()
    Config.ThirdPerson_Enabled = not Config.ThirdPerson_Enabled
    ThirdPersonButton.Text = "Third Person: " .. (Config.ThirdPerson_Enabled and "ON" or "OFF")
    ThirdPersonButton.TextColor3 = Config.ThirdPerson_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    
    if not Config.ThirdPerson_Enabled then
        LocalPlayer.CameraMinZoomDistance = 0.5
        LocalPlayer.CameraMaxZoomDistance = 0.5
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.CameraOffset = Vector3.zero
        end
    else
        LocalPlayer.CameraMode = Enum.CameraMode.Classic
    end
    CreateNotification("Third Person " .. (Config.ThirdPerson_Enabled and "Enabled" or "Disabled"))
end)

ThirdPersonButton.MouseButton2Click:Connect(function()
    local isOpen = ThirdPersonFrame.Size.Y.Offset == 35
    TweenService:Create(ThirdPersonFrame, TweenInfo.new(0.3), {
        Size = UDim2.new(1, -20, 0, isOpen and 70 or 35)
    }):Play()
end)

-- Misc Tab
local FlyFrame = Instance.new("Frame", MiscTab)
FlyFrame.Size = UDim2.new(1, -20, 0, 35)
FlyFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
FlyFrame.ClipsDescendants = true
Instance.new("UICorner", FlyFrame)

local FlyButton = Instance.new("TextButton", FlyFrame)
FlyButton.Size = UDim2.new(1, 0, 0, 35)
FlyButton.BackgroundTransparency = 1
FlyButton.Text = "Fly: OFF"
FlyButton.Font = Enum.Font.GothamSemibold
FlyButton.TextSize = 13
FlyButton.TextColor3 = Color3.fromRGB(255, 255, 255)

local FlySlider = Instance.new("Frame", FlyFrame)
FlySlider.Size = UDim2.new(1, -20, 0, 35)
FlySlider.Position = UDim2.new(0, 10, 0, 35)
FlySlider.BackgroundTransparency = 1

CreateSlider(FlySlider, "Speed", "Fly_Speed", 10, 200, false)
CreateBindButton(FlySlider, "Fly_Bind", function()
    Config.Fly_Enabled = not Config.Fly_Enabled
    FlyButton.Text = "Fly: " .. (Config.Fly_Enabled and "ON" or "OFF")
    FlyButton.TextColor3 = Config.Fly_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("Fly " .. (Config.Fly_Enabled and "Enabled" or "Disabled"))
end)

FlyButton.MouseButton1Click:Connect(FlyButton.MouseButton1Click and function() end or function()
    Config.Fly_Enabled = not Config.Fly_Enabled
    FlyButton.Text = "Fly: " .. (Config.Fly_Enabled and "ON" or "OFF")
    FlyButton.TextColor3 = Config.Fly_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("Fly " .. (Config.Fly_Enabled and "Enabled" or "Disabled"))
end)

FlyButton.MouseButton2Click:Connect(function()
    local isOpen = FlyFrame.Size.Y.Offset == 35
    TweenService:Create(FlyFrame, TweenInfo.new(0.3), {
        Size = UDim2.new(1, -20, 0, isOpen and 70 or 35)
    }):Play()
end)

local HitboxFrame = Instance.new("Frame", MiscTab)
HitboxFrame.Size = UDim2.new(1, -20, 0, 35)
HitboxFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
HitboxFrame.ClipsDescendants = true
Instance.new("UICorner", HitboxFrame)

local HitboxButton = Instance.new("TextButton", HitboxFrame)
HitboxButton.Size = UDim2.new(1, 0, 0, 35)
HitboxButton.BackgroundTransparency = 1
HitboxButton.Text = "Hitbox: OFF"
HitboxButton.Font = Enum.Font.GothamSemibold
HitboxButton.TextSize = 13
HitboxButton.TextColor3 = Color3.fromRGB(255, 255, 255)

local HitboxSlider = Instance.new("Frame", HitboxFrame)
HitboxSlider.Size = UDim2.new(1, -20, 0, 35)
HitboxSlider.Position = UDim2.new(0, 10, 0, 35)
HitboxSlider.BackgroundTransparency = 1

CreateSlider(HitboxSlider, "Size", "Hitbox_Size", 2, 25, false)
CreateBindButton(HitboxSlider, "Hitbox_Bind", function()
    Config.Hitbox_Enabled = not Config.Hitbox_Enabled
    HitboxButton.Text = "Hitbox: " .. (Config.Hitbox_Enabled and "ON" or "OFF")
    HitboxButton.TextColor3 = Config.Hitbox_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("Hitbox " .. (Config.Hitbox_Enabled and "Enabled" or "Disabled"))
end)

HitboxButton.MouseButton1Click:Connect(HitboxButton.MouseButton1Click and function() end or function()
    Config.Hitbox_Enabled = not Config.Hitbox_Enabled
    HitboxButton.Text = "Hitbox: " .. (Config.Hitbox_Enabled and "ON" or "OFF")
    HitboxButton.TextColor3 = Config.Hitbox_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("Hitbox " .. (Config.Hitbox_Enabled and "Enabled" or "Disabled"))
end)

HitboxButton.MouseButton2Click:Connect(function()
    local isOpen = HitboxFrame.Size.Y.Offset == 35
    TweenService:Create(HitboxFrame, TweenInfo.new(0.3), {
        Size = UDim2.new(1, -20, 0, isOpen and 70 or 35)
    }):Play()
end)

local SpinFrame = Instance.new("Frame", MiscTab)
SpinFrame.Size = UDim2.new(1, -20, 0, 35)
SpinFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
SpinFrame.ClipsDescendants = true
Instance.new("UICorner", SpinFrame)

local SpinButton = Instance.new("TextButton", SpinFrame)
SpinButton.Size = UDim2.new(1, 0, 0, 35)
SpinButton.BackgroundTransparency = 1
SpinButton.Text = "SpinBot: OFF"
SpinButton.Font = Enum.Font.GothamSemibold
SpinButton.TextSize = 13
SpinButton.TextColor3 = Color3.fromRGB(255, 255, 255)

local SpinSlider = Instance.new("Frame", SpinFrame)
SpinSlider.Size = UDim2.new(1, -20, 0, 35)
SpinSlider.Position = UDim2.new(0, 10, 0, 35)
SpinSlider.BackgroundTransparency = 1

CreateSlider(SpinSlider, "Speed", "Spin_Speed", 10, 100, false)
CreateBindButton(SpinSlider, "Spin_Bind", function()
    Config.Spin_Enabled = not Config.Spin_Enabled
    SpinButton.Text = "SpinBot: " .. (Config.Spin_Enabled and "ON" or "OFF")
    SpinButton.TextColor3 = Config.Spin_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("SpinBot " .. (Config.Spin_Enabled and "Enabled" or "Disabled"))
end)

SpinButton.MouseButton1Click:Connect(SpinButton.MouseButton1Click and function() end or function()
    Config.Spin_Enabled = not Config.Spin_Enabled
    SpinButton.Text = "SpinBot: " .. (Config.Spin_Enabled and "ON" or "OFF")
    SpinButton.TextColor3 = Config.Spin_Enabled and Color3.fromRGB(255, 105, 180) or Color3.fromRGB(255, 255, 255)
    CreateNotification("SpinBot " .. (Config.Spin_Enabled and "Enabled" or "Disabled"))
end)

SpinButton.MouseButton2Click:Connect(function()
    local isOpen = SpinFrame.Size.Y.Offset == 35
    TweenService:Create(SpinFrame, TweenInfo.new(0.3), {
        Size = UDim2.new(1, -20, 0, isOpen and 70 or 35)
    }):Play()
end)

local DiscordFrame = Instance.new("Frame", MiscTab)
DiscordFrame.Size = UDim2.new(1, -20, 0, 35)
DiscordFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
Instance.new("UICorner", DiscordFrame)

local DiscordButton = Instance.new("TextButton", DiscordFrame)
DiscordButton.Size = UDim2.new(1, 0, 0, 35)
DiscordButton.BackgroundTransparency = 1
DiscordButton.Text = "Join Discord Server"
DiscordButton.Font = Enum.Font.GothamBold
DiscordButton.TextSize = 14
DiscordButton.TextColor3 = Color3.fromRGB(255, 105, 180)

DiscordButton.MouseButton1Click:Connect(function()
    local url = "https://discord.gg/MqtrquMU"
    if setclipboard then
        setclipboard(url)
    end
    
    local request = (syn and syn.request) or http_request or request or (fluxus and fluxus.request)
    if request then
        request({
            Url = "http://127.0.0.1:6463/rpc?v=1",
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json",
                Origin = "https://discord.com"
            },
            Body = game:GetService("HttpService"):JSONEncode({
                cmd = "INVITE_BROWSER",
                args = {code = "MqtrquMU"},
                nonce = game:GetService("HttpService"):GenerateGUID(false)
            })
        })
    end
    CreateNotification("Discord link copied to clipboard!")
end)

-- FOV Circle
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 1.5
FOVCircle.Color = Color3.fromRGB(255, 105, 180)
FOVCircle.Filled = false
FOVCircle.Transparency = 0.7

-- Main Loop
RunService.RenderStepped:Connect(function()
    pcall(function()
        FOVCircle.Visible = Config.Show_Fov and Config.Aimbot_Enabled and MainFrame.Visible
        FOVCircle.Radius = Config.Fov_Radius
        FOVCircle.Position = UserInputService:GetMouseLocation()
        
        if Config.CameraFOV_Enabled then
            Camera.FieldOfView = Config.CameraFOV_Value
        end
        
        if Config.FakeLag_Enabled then
            Settings.Network.IncomingReplicationLag = Config.FakeLag_Value
        end
        
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            local humanoid = LocalPlayer.Character.Humanoid
            
            if Config.ThirdPerson_Enabled then
                LocalPlayer.CameraMaxZoomDistance = Config.ThirdPerson_Distance
                LocalPlayer.CameraMinZoomDistance = Config.ThirdPerson_Distance
                humanoid.CameraOffset = Vector3.new(0, 2, Config.ThirdPerson_Distance / 10)
            end
        end
        
        if Config.Fly_Enabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local root = LocalPlayer.Character.HumanoidRootPart
            local moveDir = LocalPlayer.Character.Humanoid.MoveDirection
            root.Velocity = (moveDir * Config.Fly_Speed) + Vector3.new(0,
                (UserInputService:IsKeyDown(Enum.KeyCode.Space) and Config.Fly_Speed) or 0 +
                (UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) and -Config.Fly_Speed) or 0,
            0)
        end
        
        if Config.Trigger_Enabled then
            local target = LocalPlayer:GetMouse().Target
            if target and target.Parent:FindFirstChild("Humanoid") then
                local player = Players:GetPlayerFromCharacter(target.Parent)
                if player and IsTargetValid(player) then
                    MouseClick()
                end
            end
        end
        
        if Config.Aimbot_Enabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            local targetPos, bestDist = nil, Config.Fov_Radius
            
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild(Config.AimPart) and IsTargetValid(player) then
                    local pos, onScreen = Camera:WorldToViewportPoint(player.Character[Config.AimPart].Position)
                    if onScreen then
                        local dist = (Vector2.new(pos.X, pos.Y) - UserInputService:GetMouseLocation()).Magnitude
                        if dist < bestDist then
                            bestDist = dist
                            targetPos = pos
                        end
                    end
                end
            end
            
            if targetPos and MouseMove then
                MouseMove(targetPos.X - UserInputService:GetMouseLocation().X, targetPos.Y - UserInputService:GetMouseLocation().Y)
            end
        end
        
        -- ESP and Hitbox
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character then
                if player.Character:FindFirstChild("Head") then
                    if Config.Hitbox_Enabled and IsTargetValid(player) then
                        player.Character.Head.Size = Vector3.new(Config.Hitbox_Size, Config.Hitbox_Size, Config.Hitbox_Size)
                        player.Character.Head.Transparency = 0.6
                        player.Character.Head.CanCollide = false
                    else
                        player.Character.Head.Size = Vector3.new(1.2, 1.2, 1.2)
                        player.Character.Head.Transparency = 0
                    end
                end
                
                local highlight = player.Character:FindFirstChild("ESP")
                if Config.ESP_Enabled then
                    if not highlight then
                        highlight = Instance.new("Highlight", player.Character)
                        highlight.Name = "ESP"
                    end
                    highlight.FillColor = IsTargetValid(player) and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(0, 255, 0)
                    highlight.FillTransparency = 0.5
                    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                elseif highlight then
                    highlight:Destroy()
                end
            end
        end
        
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local root = LocalPlayer.Character.HumanoidRootPart
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            
            if Config.Spin_Enabled then
                root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(Config.Spin_Speed), 0)
            end
        end
    end)
end)

-- Dragging
local isDragging = false
local dragStart, dragPosition

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        isDragging = true
        dragStart = input.Position
        dragPosition = MainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if isDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            dragPosition.X.Scale,
            dragPosition.X.Offset + delta.X,
            dragPosition.Y.Scale,
            dragPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        isDragging = false
    end
end)

UserInputService.InputBegan:Connect(function(input, processed)
    if input.KeyCode == Enum.KeyCode.Insert or input.KeyCode == Enum.KeyCode.RightShift then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

CreateNotification("Rivals Hub Loaded!")
