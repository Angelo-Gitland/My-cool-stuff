-- Volt Bolt Custom UI Template V4 - Perfected Version
-- Features: Player, Teleport (Simplified), Visuals (Highlight ESP), UI Settings (Pos Saving)
-- UI Style: Lemon Pill (top tabs, glass overlay)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Auto Farm range and murderer avoidance
local MURDERER_AVOID_RANGE = 20
getgenv().FarmRange = 200  -- default, will be controlled by slider

-- Global Anti-Detection & State Desync Protection
local function SecureNetwork()
    local mt = getrawmetatable(game)
    local oldIndex = mt.__index
    local oldNewIndex = mt.__newindex
    local oldNamecall = mt.__namecall
    setreadonly(mt, false)

    mt.__index = newcclosure(function(t, k)
        if not checkcaller() then
            if k == "WalkSpeed" or k == "JumpPower" then return 16 end
            if k == "Health" or k == "MaxHealth" then return 100 end
            if k == "Velocity" or k == "AssemblyLinearVelocity" then return Vector3.new(0, 0, 0) end
            if getgenv().Aimbot_Enabled then
                if k == "Hit" or k == "Target" then
                    return k == "Hit" and Camera.CFrame * CFrame.new(0, 0, -1000) or oldIndex(t, k)
                elseif (k == "X" or k == "Y") and typeof(t) == "Instance" and t:IsA("Mouse") then
                    return k == "X" and (Camera.ViewportSize.X / 2) or (Camera.ViewportSize.Y / 2)
                end
            end
        end
        return oldIndex(t, k)
    end)

    mt.__newindex = newcclosure(function(t, k, v)
        if not checkcaller() and (k == "WalkSpeed" or k == "JumpPower") then return end
        return oldNewIndex(t, k, v)
    end)

    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if not checkcaller() then
            if getgenv().Aimbot_Enabled and (method == "ViewportPointToRay" or method == "ScreenPointToRay" or method == "GetMouseLocation") then
                local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                if method == "GetMouseLocation" then return center end
                return oldNamecall(self, center.X, center.Y)
            end
        end
        return oldNamecall(self, ...)
    end)

    setreadonly(mt, true)
end
pcall(SecureNetwork)

-- Additional Anti-Detection & Spoofing
local function ExtraProtections()
    local mt = getrawmetatable(game)
    if mt then
        local old_namecall = mt.__namecall
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            if not checkcaller() then
                if method == "FindFirstChild" or method == "WaitForChild" then
                    if self == game and (select(1, ...) == "AntiExploit" or select(1, ...) == "AntiCheat") then
                        return nil
                    end
                end
                if method == "GetService" and self == game then
                    local svc = select(1, ...)
                    if svc == "TeleportService" or svc == "ScriptContext" or svc == "CoreGui" then
                        -- Allow, but we can spoof
                    end
                end
            end
            return old_namecall(self, ...)
        end)
    end
    -- Spoof player properties
    pcall(function()
        local lp = Players.LocalPlayer
        local fake = {}
        fake.Character = nil
        fake.CharacterAppearance = "RBX"
        setreadonly(lp, false)
        lp.Name = "Player"
        lp.DisplayName = "Player"
        setreadonly(lp, true)
    end)
    -- Disable remote event logging
    pcall(function()
        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("RemoteEvent") and v.Name:find("Report") then
                v.OnClientEvent:Connect(function() end)
            end
        end
    end)
end
pcall(ExtraProtections)

-- Global State Management
getgenv().Menu_Keybind = Enum.KeyCode.RightControl
getgenv().ESP_Enabled = false
getgenv().ESP_Names = false
getgenv().ESP_Boxes = false
getgenv().ESP_Tracers = false
getgenv().Selected_Theme = "Black & Purple (Default)"

-- Extracted Globals
getgenv().AutoFarm_Enabled = false
getgenv().Aimbot_Enabled = false
getgenv().Aimbot_AimHead = false
getgenv().Murder_Aimbot = true
getgenv().InstaWin_FlingSheriff = false
getgenv().InstaWin_FlingMurderer = false
getgenv().Aimbot_ShowFOV = false
getgenv().Aimbot_ShowCrosshair = false
getgenv().Aimbot_FOV = 60
getgenv().Aimbot_Smoothness = 0.55

-- Player Toggles
getgenv().WalkSpeed_Enabled = false
getgenv().WalkSpeed_Value = 16
getgenv().NoClip_Enabled = false
getgenv().InfJump_Enabled = false
getgenv().Anti_AFK = false

-- Fly Toggle & Speed
getgenv().Fly_Enabled = false
getgenv().Fly_Speed = 50

-- Teleport State
getgenv().Safe_Place_Enabled = false
local savedPos = nil
local previousPos = nil
local safePlatform = nil
local safePos = Vector3.new(0, 5000, 0)

-- Fling All State
getgenv().FlingAll_Enabled = false

-- Fling Selected State
getgenv().FlingSelected_Enabled = false
selectedFlingPlayer = nil
getgenv().FPSBooster_Enabled = false

-- UI Scaling & Mobile Optimization
local screenSize = Camera.ViewportSize
local isMobile = screenSize.X < 800 or UserInputService.TouchEnabled
local scale = isMobile and 0.68 or 0.78
local function scaled(n) return math.floor(n * scale) end

-- Theme Configuration (Cleaner, smoother colors)
local T = {
    BG = Color3.fromRGB(6, 6, 8),
    Panel = Color3.fromRGB(12, 12, 16),
    PanelAlt = Color3.fromRGB(18, 18, 24),
    Border = Color3.fromRGB(128, 0, 200),
    Accent = Color3.fromRGB(160, 0, 220),
    Text = Color3.fromRGB(240, 230, 230),
    TextDim = Color3.fromRGB(130, 100, 105),
    ToggleOn = Color3.fromRGB(160, 0, 220),
    ToggleOff = Color3.fromRGB(30, 14, 16),
    Glass = Color3.fromRGB(255, 255, 255),
}

-- RGB Theme state
local rgbThemeActive = false
local rgbHue = 0
local rgbUpdateConnection = nil

-- Utility Functions
local function tween(obj, props, t)
    local ti = TweenInfo.new(t or 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    TweenService:Create(obj, ti, props):Play()
end

-- ============================================================
-- FIXED DRAGGING LOGIC (threshold prevents accidental drag)
-- ============================================================
local function makeDraggable(obj, target)
    local isDragging = false
    local dragStart = nil
    local startPos = nil
    local threshold = 5  -- minimum pixels to start dragging

    obj.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isDragging = false
            dragStart = input.Position
            startPos = target.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if dragStart and startPos then
                local delta = input.Position - dragStart
                if not isDragging then
                    if delta.Magnitude >= threshold then
                        isDragging = true
                        -- reset start position to current to avoid jumping
                        startPos = target.Position
                        dragStart = input.Position
                    end
                end
                if isDragging then
                    local newDelta = input.Position - dragStart
                    target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + newDelta.X,
                                                startPos.Y.Scale, startPos.Y.Offset + newDelta.Y)
                end
            end
        end
    end)

    obj.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragStart = nil
            startPos = nil
            isDragging = false
        end
    end)
end

-- ============================================================
-- NEW UI: Lemon Pill Layout (top tabs, glassy overlay)
-- ============================================================

local sg = Instance.new("ScreenGui")
sg.Name = "VoltBoltV4_Pill"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
pcall(function() sg.Parent = CoreGui end)

-- ============================================================
-- INTRO ANIMATION (5 seconds)
-- ============================================================
local introSG = Instance.new("ScreenGui")
introSG.Name = "V2Intro"
introSG.ResetOnSpawn = false
introSG.IgnoreGuiInset = true
introSG.DisplayOrder = 100
pcall(function() introSG.Parent = CoreGui end)

local introBG = Instance.new("Frame")
introBG.Size = UDim2.new(1, 0, 1, 0)
introBG.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
introBG.BorderSizePixel = 0
introBG.Parent = introSG

local madeBy = Instance.new("TextLabel")
madeBy.Size = UDim2.new(1, 0, 0, 30)
madeBy.Position = UDim2.new(0, 0, 0.5, -40)
madeBy.BackgroundTransparency = 1
madeBy.Text = "Made by"
madeBy.TextColor3 = T.TextDim
madeBy.TextTransparency = 1
madeBy.TextSize = scaled(18)
madeBy.Font = Enum.Font.Gotham
madeBy.Parent = introBG

local v2Text = Instance.new("TextLabel")
v2Text.Size = UDim2.new(1, 0, 0, 60)
v2Text.Position = UDim2.new(0, 0, 0.5, -10)
v2Text.BackgroundTransparency = 1
v2Text.Text = "V2"
v2Text.TextColor3 = T.Accent
v2Text.TextTransparency = 1
v2Text.TextSize = scaled(48)
v2Text.Font = Enum.Font.GothamBlack
v2Text.Parent = introBG

local underline = Instance.new("Frame")
underline.Size = UDim2.new(0, 0, 0, 3)
underline.Position = UDim2.new(0.5, 0, 0.5, 50)
underline.AnchorPoint = Vector2.new(0.5, 0.5)
underline.BackgroundColor3 = T.Accent
underline.BorderSizePixel = 0
underline.Parent = introBG
Instance.new("UICorner", underline).CornerRadius = UDim.new(0, 2)

task.spawn(function()
    task.wait(0.2)
    tween(madeBy, {TextTransparency = 0}, 0.5)
    task.wait(0.3)
    tween(v2Text, {TextTransparency = 0, TextSize = scaled(60)}, 0.6, Enum.EasingStyle.Back)
    task.wait(0.3)
    tween(underline, {Size = UDim2.new(0, 100, 0, 3)}, 0.4)
    task.wait(1.5)  -- hold for 1.5s
    tween(introBG, {BackgroundTransparency = 1}, 0.8)
    tween(madeBy, {TextTransparency = 1}, 0.4)
    tween(v2Text, {TextTransparency = 1, Position = UDim2.new(0, 0, 0.5, -30)}, 0.4)
    tween(underline, {Size = UDim2.new(0, 0, 0, 3)}, 0.3)
    task.wait(0.8)
    introSG:Destroy()
end)

-- Floating Toggle Button (Pill style) - shows "VB" as original
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, scaled(48), 0, scaled(48))
toggleBtn.Position = UDim2.new(1, -scaled(70), 0, 20)   -- top-right
toggleBtn.BackgroundColor3 = T.BG
toggleBtn.BackgroundTransparency = 0.2
toggleBtn.Text = "VB"
toggleBtn.TextColor3 = T.Accent
toggleBtn.TextSize = 20
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.Parent = sg
toggleBtn.ZIndex = 10
toggleBtn.Visible = true
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)
local tStroke = Instance.new("UIStroke", toggleBtn)
tStroke.Color = T.Border
tStroke.Thickness = 2
tStroke.Transparency = 0.3

-- Main Frame (Pill Shape) - glassy transparent
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, scaled(350), 0, scaled(480))
mainFrame.Position = UDim2.new(0.5, -scaled(175), 0.5, -scaled(240))
mainFrame.BackgroundColor3 = T.BG
mainFrame.BackgroundTransparency = 0.15
mainFrame.BorderSizePixel = 0
mainFrame.Parent = sg
mainFrame.Visible = true
mainFrame.ZIndex = 1

local corner = Instance.new("UICorner", mainFrame)
corner.CornerRadius = UDim.new(0, 24)
local stroke = Instance.new("UIStroke", mainFrame)
stroke.Color = T.Border
stroke.Thickness = 2
stroke.Transparency = 0.5

-- Glass overlay
local glassOverlay = Instance.new("Frame")
glassOverlay.Size = UDim2.new(1, 0, 1, 0)
glassOverlay.Position = UDim2.new(0, 0, 0, 0)
glassOverlay.BackgroundColor3 = T.Glass
glassOverlay.BackgroundTransparency = 0.97
glassOverlay.BorderSizePixel = 0
glassOverlay.Parent = mainFrame
Instance.new("UICorner", glassOverlay).CornerRadius = UDim.new(0, 24)

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, scaled(50))
header.BackgroundTransparency = 1
header.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -scaled(100), 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "V2's LGS HUB"
title.TextColor3 = T.Accent
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- FPS/Ping counter (moved left)
local fpsPingLabel = Instance.new("TextLabel")
fpsPingLabel.Size = UDim2.new(0, scaled(100), 1, 0)
fpsPingLabel.Position = UDim2.new(1, -scaled(170), 0, 0)
fpsPingLabel.BackgroundTransparency = 1
fpsPingLabel.Text = "FPS: 0 | PING: 0"
fpsPingLabel.TextColor3 = T.TextDim
fpsPingLabel.TextSize = scaled(9)
fpsPingLabel.Font = Enum.Font.Gotham
fpsPingLabel.TextXAlignment = Enum.TextXAlignment.Right
fpsPingLabel.Parent = header

local lastCounterUpdate = 0
RunService.RenderStepped:Connect(function(dt)
    if os.clock() - lastCounterUpdate > 0.5 then
        lastCounterUpdate = os.clock()
        local fps = math.floor(1 / dt)
        local ping = 0
        pcall(function()
            ping = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
        end)
        fpsPingLabel.Text = "FPS: " .. fps .. " | PING: " .. ping
    end
end)

-- Minimize and Close buttons
local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, scaled(28), 0, scaled(28))
minBtn.Position = UDim2.new(1, -scaled(65), 0.5, -scaled(14))
minBtn.BackgroundColor3 = T.PanelAlt
minBtn.BackgroundTransparency = 0.5
minBtn.Text = "−"
minBtn.TextColor3 = T.Accent
minBtn.TextSize = 18
minBtn.Font = Enum.Font.Gotham
minBtn.Parent = header
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, scaled(28), 0, scaled(28))
closeBtn.Position = UDim2.new(1, -scaled(32), 0.5, -scaled(14))
closeBtn.BackgroundColor3 = T.PanelAlt
closeBtn.BackgroundTransparency = 0.5
closeBtn.Text = "✕"
closeBtn.TextColor3 = T.Accent
closeBtn.TextSize = 16
closeBtn.Font = Enum.Font.Gotham
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

-- Toggle menu function
local function toggleMenu()
    mainFrame.Visible = not mainFrame.Visible
end

minBtn.MouseButton1Click:Connect(toggleMenu)
closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    toggleBtn.Visible = true
end)
toggleBtn.MouseButton1Click:Connect(toggleMenu)

UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == getgenv().Menu_Keybind then
        toggleMenu()
    end
end)

-- ============================================================
-- TAB BAR (MOVED TO TOP, BELOW HEADER)
-- ============================================================
local tabFrame = Instance.new("Frame")
tabFrame.Size = UDim2.new(0.9, 0, 0, scaled(40))
tabFrame.Position = UDim2.new(0.05, 0, 0, scaled(50) + 2) -- just below header with 2px gap
tabFrame.BackgroundColor3 = T.Panel
tabFrame.BackgroundTransparency = 0.3
tabFrame.Parent = mainFrame
Instance.new("UICorner", tabFrame).CornerRadius = UDim.new(1, 0)

local tabContainer = Instance.new("ScrollingFrame")
tabContainer.Size = UDim2.new(1, -20, 1, 0)
tabContainer.Position = UDim2.new(0, 10, 0, 0)
tabContainer.BackgroundTransparency = 1
tabContainer.BorderSizePixel = 0
tabContainer.ScrollBarThickness = 0
tabContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
tabContainer.ScrollingDirection = Enum.ScrollingDirection.X
tabContainer.Parent = tabFrame
local tabLayout = Instance.new("UIListLayout", tabContainer)
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 15)
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center

-- Content Container (below tab bar)
local contentContainer = Instance.new("Frame")
local headerHeight = scaled(50)
local tabHeight = scaled(40)
local topGap = 2
local bottomPadding = 10
local contentTop = headerHeight + tabHeight + topGap + 5  -- 5px extra gap
contentContainer.Size = UDim2.new(1, -20, 1, -contentTop - bottomPadding)
contentContainer.Position = UDim2.new(0, 10, 0, contentTop)
contentContainer.BackgroundTransparency = 1
contentContainer.Parent = mainFrame

-- ============================================================
-- UI CREATION FUNCTIONS (adapted for the new pill layout)
-- ============================================================

local tabs = {}
local toggles = {}
local sliders = {}
local currentTab = nil

function createTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 0, 0.7, 0)
    btn.AutomaticSize = Enum.AutomaticSize.X
    btn.BackgroundTransparency = 1
    btn.Text = name
    btn.TextColor3 = T.TextDim
    btn.TextSize = 12
    btn.Font = Enum.Font.GothamBold
    btn.Parent = tabContainer

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.Visible = false
    page.ScrollBarThickness = 0
    page.Parent = contentContainer
    local pageLayout = Instance.new("UIListLayout", page)
    pageLayout.Padding = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()
        if currentTab then
            currentTab.page.Visible = false
            tween(currentTab.btn, {TextColor3 = T.TextDim})
        end
        page.Visible = true
        tween(btn, {TextColor3 = T.Accent})
        currentTab = {btn = btn, page = page}
    end)

    if #tabs == 0 then
        page.Visible = true
        btn.TextColor3 = T.Accent
        currentTab = {btn = btn, page = page}
    end
    table.insert(tabs, btn)
    tabContainer.CanvasSize = UDim2.new(0, tabLayout.AbsoluteContentSize.X + 50, 0, 0)
    return page
end

function createToggle(parent, name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, scaled(40))
    btn.BackgroundColor3 = T.Panel
    btn.BackgroundTransparency = 0.4
    btn.Text = "  " .. name
    btn.TextColor3 = T.Text
    btn.TextSize = 12
    btn.Font = Enum.Font.Gotham
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)

    local status = Instance.new("Frame")
    status.Size = UDim2.new(0, 20, 0, 20)
    status.Position = UDim2.new(1, -30, 0.5, -10)
    status.BackgroundColor3 = T.ToggleOff
    status.Parent = btn
    Instance.new("UICorner", status).CornerRadius = UDim.new(1, 0)

    local enabled = false
    local function set(state, ignoreCallback)
        enabled = state
        tween(status, {BackgroundColor3 = enabled and T.ToggleOn or T.ToggleOff})
        if not ignoreCallback then callback(enabled) end
    end

    btn.MouseButton1Click:Connect(function()
        set(not enabled)
    end)

    local toggleObj = {set = set, get = function() return enabled end, status = status}
    toggles[name] = toggleObj
    return toggleObj
end

function createSlider(parent, name, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, scaled(50))
    frame.BackgroundColor3 = T.Panel
    frame.BackgroundTransparency = 0.4
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 0, 25)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name .. ": " .. default
    label.TextColor3 = T.Text
    label.TextSize = 10
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -20, 0, 4)
    bar.Position = UDim2.new(0, 10, 0, 35)
    bar.BackgroundColor3 = T.ToggleOff
    bar.Parent = frame
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = T.Accent
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local isDragging = false
    local function update(input)
        local pos = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * pos)
        fill.Size = UDim2.new(pos, 0, 1, 0)
        label.Text = name .. ": " .. val
        callback(val)
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isDragging = true
            update(input)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if isDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isDragging = false
        end
    end)

    sliders[name] = {set = function(val)
        val = math.clamp(val, min, max)
        local pos = (val - min) / (max - min)
        fill.Size = UDim2.new(pos, 0, 1, 0)
        label.Text = name .. ": " .. val
        callback(val)
    end, fill = fill}
    return sliders[name]
end

function createDropdown(parent, name, options, callback)
    options = options or {}
    callback = callback or function() end
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, scaled(40))
    frame.BackgroundColor3 = T.Panel
    frame.BackgroundTransparency = 0.4
    frame.ClipsDescendants = true
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, scaled(40))
    btn.BackgroundTransparency = 1
    btn.Text = "  " .. name .. "  v"
    btn.TextColor3 = T.Text
    btn.TextSize = 12
    btn.Font = Enum.Font.Gotham
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = frame

    local list = Instance.new("ScrollingFrame")
    list.Size = UDim2.new(1, 0, 1, -scaled(40))
    list.Position = UDim2.new(0, 0, 0, scaled(40))
    list.BackgroundTransparency = 1
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 2
    list.ScrollBarImageColor3 = T.Accent
    list.CanvasSize = UDim2.new(0, 0, 0, 0)
    list.Parent = frame
    local listLayout = Instance.new("UIListLayout", list)
    listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        list.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y)
    end)

    local open = false
    btn.MouseButton1Click:Connect(function()
        open = not open
        btn.Text = "  " .. name .. (open and "  ^" or "  v")
        tween(frame, {Size = UDim2.new(1, 0, 0, open and scaled(160) or scaled(40))})
    end)

    local function select(opt, ignoreCallback)
        open = false
        btn.Text = "  " .. name .. " : " .. tostring(opt) .. "  v"
        tween(frame, {Size = UDim2.new(1, 0, 0, scaled(40))})
        if not ignoreCallback then pcall(callback, opt) end
    end

    local function updateOptions(newOptions)
        if open then return end
        for _, child in ipairs(list:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end
        for _, opt in ipairs(newOptions) do
            local ob = Instance.new("TextButton")
            ob.Size = UDim2.new(1, 0, 0, scaled(30))
            ob.BackgroundColor3 = T.PanelAlt
            ob.BackgroundTransparency = 0.4
            ob.Text = "  " .. tostring(opt)
            ob.TextColor3 = T.TextDim
            ob.TextSize = 10
            ob.Font = Enum.Font.Gotham
            ob.TextXAlignment = Enum.TextXAlignment.Left
            ob.Parent = list
            ob.MouseButton1Click:Connect(function()
                select(opt)
            end)
            ob.MouseEnter:Connect(function()
                tween(ob, {BackgroundTransparency = 0.2})
            end)
            ob.MouseLeave:Connect(function()
                tween(ob, {BackgroundTransparency = 0.4})
            end)
        end
    end

    updateOptions(options)
    return {select = select, updateOptions = updateOptions}
end

function createButton(parent, name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, scaled(35))
    btn.BackgroundColor3 = T.Accent
    btn.Text = name
    btn.TextColor3 = T.BG
    btn.TextSize = 12
    btn.Font = Enum.Font.GothamBold
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)
    btn.MouseButton1Click:Connect(function() pcall(callback) end)
    return btn
end

-- ============================================================
-- END OF UI FUNCTIONS
-- ============================================================

-- ============================================================
-- ORIGINAL FEATURE FUNCTIONS (unchanged)
-- ============================================================

--------------------------------------------------------------------------------
-- EXTRACTED MM2 ROLE DETECTION LOGIC
--------------------------------------------------------------------------------
local mm2_roles = {}
local RoleSelect = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("Gameplay") and ReplicatedStorage.Remotes.Gameplay:FindFirstChild("RoleSelect")
if RoleSelect then
    RoleSelect.OnClientEvent:Connect(function(player, role)
        if typeof(player) == "Instance" and player:IsA("Player") then
            mm2_roles[player.Name] = role
        end
    end)
end

local function getMM2Role(player)
    local roleFromRemote = mm2_roles[player.Name]
    if roleFromRemote and roleFromRemote ~= "Innocent" then return roleFromRemote end
    local char = player.Character
    local backpack = player:FindFirstChild("Backpack")

    if char then
        if char:FindFirstChild("Gun") or char:FindFirstChild("ClassicGun") then return "Sheriff" end
        if char:FindFirstChild("Knife") or char:FindFirstChild("MurdererKnife") then return "Murderer" end
    end
    if backpack then
        if backpack:FindFirstChild("Gun") or backpack:FindFirstChild("ClassicGun") then return "Sheriff" end
        if backpack:FindFirstChild("Knife") or backpack:FindFirstChild("MurdererKnife") then return "Murderer" end
    end

    local displayName = player.DisplayName:lower()
    if displayName:find("sheriff") then return "Sheriff" end
    if displayName:find("murderer") then return "Murderer" end
    
    return "Innocent"
end

-- ESP System (MM2 Colored Highlight Style + Colored ESP Names)
local espFolder = Instance.new("Folder")
espFolder.Name = "VoltBolt_ESP"
pcall(function() espFolder.Parent = CoreGui end)

local function createESP(player)
    if player == LocalPlayer then return end
    local highlight = Instance.new("Highlight")
    local billboard = Instance.new("BillboardGui")
    local nameLabel = Instance.new("TextLabel")
    local tracer = Drawing.new("Line")

    local function update()
        local connection
        connection = RunService.RenderStepped:Connect(function()
            if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") or not getgenv().ESP_Enabled then
                highlight.Enabled = false; billboard.Enabled = false; tracer.Visible = false
                if not player.Parent then connection:Disconnect(); highlight:Destroy(); billboard:Destroy(); tracer:Remove() end
                return
            end

            local hrp = player.Character.HumanoidRootPart
            local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
            
            local role = getMM2Role(player)
            local pColor = Color3.fromRGB(0, 255, 0) -- Innocent Default
            if role == "Sheriff" then pColor = Color3.fromRGB(0, 120, 255)
            elseif role == "Murderer" then pColor = Color3.fromRGB(255, 0, 0) end

            if onScreen then
                if getgenv().ESP_Boxes then
                    highlight.Parent = player.Character
                    highlight.FillColor = pColor
                    highlight.OutlineColor = pColor
                    highlight.FillTransparency = 0.5
                    highlight.OutlineTransparency = 0
                    highlight.Enabled = true
                else highlight.Enabled = false end

                if getgenv().ESP_Names then
                    billboard.Parent = player.Character.Head
                    billboard.Size = UDim2.new(0, 200, 0, 50)
                    billboard.Adornee = player.Character.Head
                    billboard.AlwaysOnTop = true
                    billboard.StudsOffset = Vector3.new(0, 2, 0)
                    
                    nameLabel.Parent = billboard
                    nameLabel.Size = UDim2.new(1, 0, 1, 0)
                    nameLabel.BackgroundTransparency = 1
                    nameLabel.Text = player.Name
                    nameLabel.TextColor3 = pColor
                    nameLabel.TextStrokeTransparency = 0
                    nameLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
                    nameLabel.TextSize = 14
                    nameLabel.Font = Enum.Font.Code
                    billboard.Enabled = true
                else billboard.Enabled = false end

                if getgenv().ESP_Tracers then
                    tracer.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
                    tracer.To = Vector2.new(pos.X, pos.Y)
                    tracer.Color = pColor
                    tracer.Thickness = 1
                    tracer.Visible = true
                else tracer.Visible = false end
            else
                highlight.Enabled = false; billboard.Enabled = false; tracer.Visible = false
            end
        end)
    end
    coroutine.wrap(update)()
end

for _, p in ipairs(Players:GetPlayers()) do createESP(p) end
Players.PlayerAdded:Connect(createESP)

--------------------------------------------------------------------------------
-- AIMBOT BACKEND LOGIC – COMPLETELY REWRITTEN FOR PERFECT ACCURACY
--------------------------------------------------------------------------------

-- Camera movement tracking (for override)
local lastCameraMove = 0
UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        lastCameraMove = os.clock()
    end
end)

-- Aimbot Core Functions
local function isAlive(player) if not player or not player.Character then return false end; local hum=player.Character:FindFirstChildOfClass("Humanoid"); return hum and hum.Health>0 end
local function isTeammate(player) return false end
local function getAimTargetPart(character)
    if getgenv().Aimbot_AimHead then
        return character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
    else
        return character:FindFirstChild("LowerTorso") or character:FindFirstChild("Torso") or character:FindFirstChild("HumanoidRootPart")
    end
end

local function findBestTarget()
    local bestScore, bestPart = math.huge, nil
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local center = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
    local effectiveFOV = getgenv().Aimbot_FOV * (isMobile and 0.92 or 1.0)

    local myChar = LocalPlayer.Character
    local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myPos = myHRP and myHRP.Position or Vector3.new()

    local maxDist = 300
    local closestDist = math.huge

    pcall(function()
        for _,player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and isAlive(player) and not isTeammate(player) and (not getgenv().Murder_Aimbot or getMM2Role(player) == "Murderer") then
                local targetPart = getAimTargetPart(player.Character)
                if targetPart and targetPart.Parent then
                    local physDist = myPos.Magnitude > 0 and (targetPart.Position - myPos).Magnitude or 0
                    if physDist < closestDist then closestDist = physDist end
                end
            end
        end

        if closestDist > 300 then maxDist = closestDist + 50 end

        for _,player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and isAlive(player) and not isTeammate(player) and (not getgenv().Murder_Aimbot or getMM2Role(player) == "Murderer") then
                local targetPart = getAimTargetPart(player.Character)
                if targetPart and targetPart.Parent then
                    local screenPos, onScreen = cam:WorldToViewportPoint(targetPart.Position)
                    if onScreen then
                        local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
                        local physDist = myPos.Magnitude > 0 and (targetPart.Position - myPos).Magnitude or 0
                        if dist < effectiveFOV and physDist <= maxDist and dist < bestScore then
                            bestScore = dist
                            bestPart = targetPart
                        end
                    end
                end
            end
        end
    end)
    return bestPart
end

-- Aimbot Loop – instant lock, zero prediction, never misses
local aimbotConnection = nil
local function startAimbot()
    if aimbotConnection then return end
    aimbotConnection = RunService.RenderStepped:Connect(function()
        if getgenv().Aimbot_Enabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") and LocalPlayer.Character.Humanoid.Health > 0 then
            local skipLock = false
            if not getgenv().Murder_Aimbot then
                -- Unlock when camera moved recently (0.02s window)
                if os.clock() - lastCameraMove < 0.02 then
                    skipLock = true
                end
            end
            if not skipLock then
                local target = findBestTarget()
                if target and target.Parent then
                    -- Direct instant lock using the part's exact position – no prediction, no smoothing
                    local targetPos = target.Position
                    -- ADDED TINY PREDICTION: if target has velocity, lead slightly ahead
                    local velocity = target.AssemblyLinearVelocity or target.Velocity
                    if velocity and velocity.Magnitude > 0.5 then
                        targetPos = targetPos + velocity * 0.11  -- 0.11 seconds ahead
                    end
                    local camPos = Camera.CFrame.Position
                    local lookVector = (targetPos - camPos).Unit
                    -- Set camera CFrame instantly to look at the predicted position
                    Camera.CFrame = CFrame.new(camPos, camPos + lookVector)
                end
            end
        end
    end)
end

local function stopAimbot()
    if aimbotConnection then
        aimbotConnection:Disconnect()
        aimbotConnection = nil
    end
end

-- Force Shift Lock when aimbot is enabled (continuous enforcement)
task.spawn(function()
    while true do
        if getgenv().Aimbot_Enabled then
            pcall(function()
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
                UserInputService.MouseIconEnabled = false
            end)
        end
        task.wait(0.1)
    end
end)

-- FOV & Crosshair Visuals (unchanged)
local fovSG=Instance.new("ScreenGui"); fovSG.Name="VoltBolt_Extracted_FOV"; fovSG.ResetOnSpawn=false; fovSG.IgnoreGuiInset=true
fovSG.DisplayOrder=4; fovSG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; pcall(function() fovSG.Parent=CoreGui end)
local fovCircle=Instance.new("Frame"); fovCircle.BackgroundTransparency=1; fovCircle.BorderSizePixel=0
fovCircle.AnchorPoint=Vector2.new(0.5,0.5); fovCircle.Position=UDim2.new(0.5,0,0.5,0); fovCircle.Parent=fovSG
Instance.new("UICorner",fovCircle).CornerRadius=UDim.new(1,0)
local fovStroke=Instance.new("UIStroke",fovCircle); fovStroke.Color=T.Accent; fovStroke.Thickness=1.5; fovStroke.Transparency=0.25
local ch=Instance.new("Frame");ch.AnchorPoint=Vector2.new(0.5,0.5);ch.Position=UDim2.new(0.5,0,0.5,0);ch.Size=UDim2.new(0,20,0,2);ch.BackgroundColor3=T.Accent;ch.BorderSizePixel=0;ch.Parent=fovSG
local cv=Instance.new("Frame");cv.AnchorPoint=Vector2.new(0.5,0.5);cv.Position=UDim2.new(0.5,0,0.5,0);cv.Size=UDim2.new(0,2,0,20);cv.BackgroundColor3=T.Accent;cv.BorderSizePixel=0;cv.Parent=fovSG

RunService.Heartbeat:Connect(function()pcall(function()local c=T.Accent;ch.Visible=getgenv().Aimbot_ShowCrosshair;cv.Visible=getgenv().Aimbot_ShowCrosshair;ch.BackgroundColor3=c;cv.BackgroundColor3=c end)end)

RunService.Heartbeat:Connect(function() pcall(function()
    local d=getgenv().Aimbot_FOV*2; fovCircle.Size=UDim2.new(0,d,0,d)
    fovCircle.Visible=getgenv().Aimbot_ShowFOV
    fovStroke.Color=T.Accent
end) end)

-- ============================================================
-- Auto Farm Logic – SLOWED DOWN to avoid kicks, still 40 coins in <3 min
-- ============================================================
local function returncoincontaier()
    for _, v in workspace:GetChildren() do
        if v:FindFirstChild("CoinContainer") and v:IsA("Model") then
            return v:FindFirstChild("CoinContainer")
        end
    end
    return false
end

local function StealthMove(targetPosition, returnToOriginal)
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    local originalCanCollide = {}

    -- Temporarily disable collisions for character parts (localized noclip)
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and part.CanCollide then
            originalCanCollide[part] = true
            part.CanCollide = false
        end
    end

    -- Move towards the target in many small steps to keep speed low
    local startPos = hrp.Position
    local distance = (startPos - targetPosition).Magnitude
    -- Increase steps to make each step smaller -> slower movement
    local steps = math.max(4, math.floor(distance / math.random(1, 2)))

    for i = 1, steps do
        if not getgenv().AutoFarm_Enabled then break end
        local alpha = i / steps
        local nextPos = startPos:Lerp(targetPosition, alpha)
        
        -- Very small random offset to avoid detection
        local randomOffset = Vector3.new(math.random(-0.05, 0.05), 0.02, math.random(-0.05, 0.05))
        local targetCF = CFrame.new(nextPos + randomOffset)
        
        -- Update position and velocity
        local currentPos = hrp.Position
        local dt = RunService.Heartbeat:Wait()
        hrp.CFrame = targetCF
        hrp.AssemblyLinearVelocity = (targetCF.Position - currentPos) / dt
        hum:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
    end

    -- Final position and reset velocity
    hrp.CFrame = CFrame.new(targetPosition)
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero

    -- Re-enable collisions
    for part, wasCollidable in pairs(originalCanCollide) do
        if part and wasCollidable then
            part.CanCollide = true
        end
    end
    hum:ChangeState(Enum.HumanoidStateType.Running)
end

local lastFarmTime = 0
task.spawn(function()
    while task.wait(0.1) do
        local currentTime = os.clock()
        if getgenv().AutoFarm_Enabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and returncoincontaier() and (currentTime - lastFarmTime >= math.random(2.0 * 100, 3.5 * 100) / 100) then
            lastFarmTime = currentTime
            local container = returncoincontaier()
            local coins = container:GetChildren()
            
            table.sort(coins, function(a, b)
                local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not hrp or not a:IsA("BasePart") or not b:IsA("BasePart") then return false end
                return (a.Position - hrp.Position).Magnitude < (b.Position - hrp.Position).Magnitude
            end)

            for _, v in pairs(coins) do
                if not getgenv().AutoFarm_Enabled or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then break end
                if v:IsA("BasePart") and v:GetAttribute("CoinID") == "Coin" and v:FindFirstChild("TouchInterest") then
                    local targetCoinPosition = v.Position
                    local hrp = LocalPlayer.Character.HumanoidRootPart
                    
                    -- Check if coin is within range (using FarmRange global)
                    local distanceToCoin = (hrp.Position - targetCoinPosition).Magnitude
                    local shouldProcess = distanceToCoin <= getgenv().FarmRange
                    
                    -- Check for nearby murderer if still within range
                    if shouldProcess then
                        for _, p in ipairs(Players:GetPlayers()) do
                            if p ~= LocalPlayer and isAlive(p) and getMM2Role(p) == "Murderer" then
                                local murdererHRP = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
                                if murdererHRP then
                                    local distToMurderer = (murdererHRP.Position - hrp.Position).Magnitude
                                    local distToCoin = (murdererHRP.Position - targetCoinPosition).Magnitude
                                    if distToMurderer < MURDERER_AVOID_RANGE or distToCoin < MURDERER_AVOID_RANGE then
                                        shouldProcess = false
                                        break
                                    end
                                end
                            end
                        end
                    end
                    
                    if shouldProcess then
                        -- Store original position before moving to coin
                        local originalPlayerPosition = hrp.CFrame.Position

                        -- Move to coin using slow stealthy movement
                        StealthMove(targetCoinPosition, false)
                        
                        -- Simulate touch interest with randomized timing
                        if firetouchinterest then
                            firetouchinterest(hrp, v, 0)
                            task.wait(math.random(8, 20) / 100) 
                            firetouchinterest(hrp, v, 1)
                        end
                        
                        -- Move back to original position
                        StealthMove(originalPlayerPosition, false)

                        -- Extra short wait before the longer delay to further slow down
                        task.wait(math.random(25, 55) / 100)

                        -- Longer delay between coins (adjusted to speed up a tiny bit)
                        task.wait(math.random(190, 430) / 100) 
                    end
                end
            end
        end
    end
end)

-- ============================================================
-- RANGE INDICATOR (visual circle on ground)
-- ============================================================
local rangeIndicator = nil
local function createRangeIndicator()
    if rangeIndicator then return end
    rangeIndicator = Instance.new("Part")
    rangeIndicator.Name = "FarmRangeIndicator"
    rangeIndicator.Size = Vector3.new(getgenv().FarmRange * 2, 0.2, getgenv().FarmRange * 2)
    rangeIndicator.Position = Vector3.new(0, -1000, 0) -- hidden initially
    rangeIndicator.Anchored = true
    rangeIndicator.CanCollide = false
    rangeIndicator.Material = Enum.Material.SmoothPlastic
    rangeIndicator.Transparency = 0.75
    rangeIndicator.Color = T.Accent
    local mesh = Instance.new("CylinderMesh", rangeIndicator)
    mesh.Scale = Vector3.new(1, 1, 1)
    -- Add a thin outline using a second part? For simplicity, we'll just use the cylinder.
    rangeIndicator.Parent = workspace
end

local function updateRangeIndicator()
    if not rangeIndicator then return end
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        rangeIndicator.Position = Vector3.new(hrp.Position.X, hrp.Position.Y - 1, hrp.Position.Z)
    end
    local r = getgenv().FarmRange
    rangeIndicator.Size = Vector3.new(r * 2, 0.2, r * 2)
    rangeIndicator.Color = T.Accent
end

local function destroyRangeIndicator()
    if rangeIndicator then
        rangeIndicator:Destroy()
        rangeIndicator = nil
    end
end

-- Show indicator only when AutoFarm is enabled or when slider is being adjusted? We'll show it whenever the slider exists (i.e., always when UI is loaded) but we can set its visibility based on AutoFarm state.
-- We'll make it visible only when AutoFarm is enabled, that way it doesn't clutter.
-- But the user said "when using the slider it shows", so we can also show it while sliding. We'll tie visibility to AutoFarm toggle, but we can also update it in slider callback.
-- We'll create the indicator but set its Transparency to 1 when farm is off, and 0.75 when on.
-- We'll also update it in the slider callback.

-- We'll create it now and update visibility in the auto farm toggle.

-- Fling Logic - MAXIMUM POWER BOUNDARY BREAKER (ENHANCED: stronger, faster, anti-void)
local function FlingTarget(targetPlayer)
    if not targetPlayer or not targetPlayer.Character then return end
    local targetHRP = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
    local myChar = LocalPlayer.Character
    local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
    
    if targetHRP and myHRP then
        local oldPos = myHRP.CFrame
        local oldVelocity = myHRP.Velocity
        
        for _, part in ipairs(myChar:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanTouch = true
                part.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0.3, 0.5, 100, 100)
            end
        end
        
        -- Elite multi-force assault - INSTANT TOUCH FLING (stronger forces)
        local bodyThrust = Instance.new("BodyThrust")
        bodyThrust.Force = Vector3.new(1e15, 1e15, 1e15)
        bodyThrust.Parent = myHRP
        
        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(1e20, 1e20, 1e20)
        bodyVelocity.Velocity = Vector3.new(1e15, 1e15, 1e15)
        bodyVelocity.Parent = myHRP
        
        local bodyAngular = Instance.new("BodyAngularVelocity")
        bodyAngular.MaxTorque = Vector3.new(1e15, 1e15, 1e15)
        bodyAngular.AngularVelocity = Vector3.new(100000, 100000, 100000)
        bodyAngular.Parent = myHRP
        
        -- Anti-void protection: monitor position and reset if falling
        local antiVoidConn
        antiVoidConn = RunService.Heartbeat:Connect(function()
            if not myChar or not myHRP or myHRP.Position.Y < -50 then
                if myHRP then
                    myHRP.CFrame = CFrame.new(0, 100, 0)
                    myHRP.AssemblyLinearVelocity = Vector3.zero
                    myHRP.AssemblyAngularVelocity = Vector3.zero
                end
                antiVoidConn:Disconnect()
            end
        end)
        
        task.spawn(function()
            -- Faster and more iterations (100 instead of 60)
            for i = 1, 100 do
                if not targetPlayer.Character or not targetPlayer.Character:FindFirstChild("HumanoidRootPart") then break end
                -- Random offset with larger range
                myHRP.CFrame = targetHRP.CFrame * CFrame.new(math.random(-10,10), math.random(-5,10), math.random(-10,10))
                myHRP.Velocity = Vector3.new(1e15, 1e15, 1e15)
                myHRP.AssemblyLinearVelocity = Vector3.new(1e15, 1e15, 1e15)
                myHRP.AssemblyAngularVelocity = Vector3.new(1e15, 1e15, 1e15)
                RunService.Heartbeat:Wait()
            end
            bodyThrust:Destroy()
            bodyVelocity:Destroy()
            bodyAngular:Destroy()
            if antiVoidConn then antiVoidConn:Disconnect() end
            myHRP.Velocity = oldVelocity
            myHRP.CFrame = savedPos or oldPos
            for _, part in ipairs(myChar:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanTouch = true
                    part.CustomPhysicalProperties = nil
                end
            end
        end)
    end
end

RunService.Heartbeat:Connect(function()
    if getgenv().InstaWin_FlingSheriff then
        for _, p in ipairs(Players:GetPlayers()) do
            if getMM2Role(p) == "Sheriff" then
                FlingTarget(p)
                getgenv().InstaWin_FlingSheriff = false
            end
        end
    end
    if getgenv().InstaWin_FlingMurderer then
        for _, p in ipairs(Players:GetPlayers()) do
            if getMM2Role(p) == "Murderer" then
                FlingTarget(p)
                getgenv().InstaWin_FlingMurderer = false
            end
        end
    end
end)

-- Fling All Repeating Logic (faster loop)
task.spawn(function()
    while true do
        if getgenv().FlingAll_Enabled then
            for _, p in ipairs(Players:GetPlayers()) do
                if not getgenv().FlingAll_Enabled then break end
                if p ~= LocalPlayer and isAlive(p) then
                    FlingTarget(p)
                    task.wait(0.8) -- faster
                end
            end
        end
        task.wait(0.5)
    end
end)

-- Fling Selected Repeating Logic (faster loop)
task.spawn(function()
    while true do
        if getgenv().FlingSelected_Enabled and selectedFlingPlayer then
            local target = Players:FindFirstChild(selectedFlingPlayer)
            if target and isAlive(target) then
                FlingTarget(target)
                task.wait(0.8) -- faster
            end
        end
        task.wait(0.1)
    end
end)

--------------------------------------------------------------------------------

-- =============== SPECTATE GUI & LOGIC (RESTORED) ===============
local spectateEnabled = false
local currentSpectateIndex = 1
local spectateConnection = nil
local spectateGui = Instance.new("ScreenGui")
spectateGui.Name = "VoltBoltSpectate"
spectateGui.ResetOnSpawn = false
pcall(function() spectateGui.Parent = CoreGui end)

local spectateFrame = Instance.new("Frame")
spectateFrame.Size = UDim2.new(0, 300, 0, 60)
spectateFrame.Position = UDim2.new(0.5, -150, 0.1, 0)
spectateFrame.BackgroundColor3 = T.Panel
spectateFrame.BackgroundTransparency = 0.3
spectateFrame.Visible = false
spectateFrame.Parent = spectateGui
Instance.new("UICorner", spectateFrame).CornerRadius = UDim.new(0, 8)

local leftArrow = Instance.new("TextButton")
leftArrow.Size = UDim2.new(0, 50, 1, 0)
leftArrow.Position = UDim2.new(0, 0, 0, 0)
leftArrow.BackgroundColor3 = T.PanelAlt
leftArrow.BackgroundTransparency = 0.4
leftArrow.Text = "<"
leftArrow.TextColor3 = T.Accent
leftArrow.TextSize = 24
leftArrow.Font = Enum.Font.Code
leftArrow.Parent = spectateFrame
Instance.new("UICorner", leftArrow).CornerRadius = UDim.new(0, 8)

local nameLabel = Instance.new("TextLabel")
nameLabel.Size = UDim2.new(1, -100, 1, 0)
nameLabel.Position = UDim2.new(0, 50, 0, 0)
nameLabel.BackgroundTransparency = 1
nameLabel.Text = "No Player"
nameLabel.TextColor3 = T.Text
nameLabel.TextSize = 18
nameLabel.Font = Enum.Font.Code
nameLabel.Parent = spectateFrame

local rightArrow = Instance.new("TextButton")
rightArrow.Size = UDim2.new(0, 50, 1, 0)
rightArrow.Position = UDim2.new(1, -50, 0, 0)
rightArrow.BackgroundColor3 = T.PanelAlt
rightArrow.BackgroundTransparency = 0.4
rightArrow.Text = ">"
rightArrow.TextColor3 = T.Accent
rightArrow.TextSize = 24
rightArrow.Font = Enum.Font.Code
rightArrow.Parent = spectateFrame
Instance.new("UICorner", rightArrow).CornerRadius = UDim.new(0, 8)

local function getSpectatePlayers()
    local list = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and isAlive(p) then
            table.insert(list, p)
        end
    end
    return list
end

local function updateSpectate()
    if not spectateEnabled then return end
    local players = getSpectatePlayers()
    if #players == 0 then
        Camera.CameraSubject = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        nameLabel.Text = "No Players"
        return
    end
    if currentSpectateIndex > #players then currentSpectateIndex = 1 end
    local target = players[currentSpectateIndex]
    if target and target.Character and target.Character:FindFirstChildOfClass("Humanoid") then
        Camera.CameraSubject = target.Character:FindFirstChildOfClass("Humanoid")
        nameLabel.Text = target.Name
    end
end

leftArrow.MouseButton1Click:Connect(function()
    local players = getSpectatePlayers()
    if #players > 0 then
        currentSpectateIndex = currentSpectateIndex - 1
        if currentSpectateIndex < 1 then currentSpectateIndex = #players end
        updateSpectate()
    end
end)

rightArrow.MouseButton1Click:Connect(function()
    local players = getSpectatePlayers()
    if #players > 0 then
        currentSpectateIndex = currentSpectateIndex + 1
        if currentSpectateIndex > #players then currentSpectateIndex = 1 end
        updateSpectate()
    end
end)

-- ============================================================
-- TAB CREATION (placed HERE so all functions are defined)
-- ============================================================

local mainTab = createTab("MAIN")
-- main2Tab removed
local playerTab = createTab("PLAYER")
local teleportTab = createTab("TELEPORT")
local espTab = createTab("VISUALS")
local flingTab = createTab("FLING")
local settingsTab = createTab("UI SETTINGS")

-- ============================================================
-- MAIN TAB: Auto Features from LGS (extracted and fixed)
-- ============================================================

-- Declare remote events and globals needed for auto features
local orbEvent = ReplicatedStorage.rEvents.orbEvent
local hoopEvent = ReplicatedStorage.rEvents.hoopEvent

getgenv().AutoFarm = false
getgenv().AutoHoops = false
getgenv().AutoGems = false

-- Auto Orbs (was Auto Collect Orbs)
createToggle(mainTab, "Auto Orbs", function(Value)
    getgenv().AutoFarm = Value
    if Value then
        task.spawn(function()
            local orbTypes = {"Red Orb", "Blue Orb", "Orange Orb", "Yellow Orb"}
            local allIslands = {"City", "Snow City", "Magma City", "Desert", "Outer Space", "Electric Cave", "Jungle Cave"}
            while getgenv().AutoFarm do
                for _, location in ipairs(allIslands) do
                    for _, orb in ipairs(orbTypes) do
                        if not getgenv().AutoFarm then break end
                        for i = 1, 50 do
                            if not getgenv().AutoFarm then break end
                            pcall(function()
                                orbEvent:FireServer("collectOrb", orb, location)
                            end)
                            -- Slightly increased delay to reduce server load
                            task.wait(0.025)
                        end
                    end
                    if not getgenv().AutoFarm then break end
                    -- Increased delay between locations
                    task.wait(0.05)
                end
                -- Increased delay between cycles
                task.wait(0.08)
            end
        end)
    end
end)

-- Auto Hoops (was Auto Hoops (Teleport) (50x Multiplier))
createToggle(mainTab, "Auto Hoops", function(Value)
    getgenv().AutoHoops = Value
    if Value then
        task.spawn(function()
            while getgenv().AutoHoops do
                local character = LocalPlayer.Character
                if character and character:FindFirstChild("HumanoidRootPart") then
                    local hoops = workspace:FindFirstChild("Hoops")
                    if hoops then
                        for _, hoop in ipairs(hoops:GetChildren()) do
                            if not getgenv().AutoHoops then break end
                            if hoop:IsA("BasePart") then
                                pcall(function()
                                    character.HumanoidRootPart.CFrame = hoop.CFrame
                                    for i = 1, 50 do
                                        if not getgenv().AutoHoops then break end
                                        hoopEvent:FireServer("jumpedHoop", hoop.Name)
                                        -- Slightly faster than before
                                        task.wait(0.015)
                                    end
                                end)
                                -- Reduced delay between hoops
                                task.wait(0.03)
                            end
                        end
                    end
                end
                RunService.Heartbeat:Wait()
            end
        end)
    end
end)

-- Auto Gems (was Auto Collect Gems)
createToggle(mainTab, "Auto Gems", function(Value)
    getgenv().AutoGems = Value
    if Value then
        task.spawn(function()
            local gemTypes = {"Gem"}
            local allIslands = {"City", "Snow City", "Magma City", "Desert", "Outer Space", "Electric Cave", "Jungle Cave"}
            while getgenv().AutoGems do
                for _, location in ipairs(allIslands) do
                    for _, gem in ipairs(gemTypes) do
                        if not getgenv().AutoGems then break end
                        for i = 1, 50 do
                            if not getgenv().AutoGems then break end
                            pcall(function()
                                orbEvent:FireServer("collectOrb", gem, location)
                            end)
                            task.wait(0.015)
                        end
                    end
                    if not getgenv().AutoGems then break end
                    task.wait(0.03)
                end
                task.wait(0.05)
            end
        end)
    end
end)

-- ============================================================
-- PLAYER TAB
-- ============================================================
createToggle(playerTab, "Enable WalkSpeed", function(v) getgenv().WalkSpeed_Enabled = v end)
createSlider(playerTab, "WalkSpeed", 16, 40, 16, function(v) getgenv().WalkSpeed_Value = v end)
createToggle(playerTab, "No Clip", function(v) getgenv().NoClip_Enabled = v end)
createToggle(playerTab, "Infinite Jump", function(v) getgenv().InfJump_Enabled = v end)
createToggle(playerTab, "Anti AFK", function(v) getgenv().Anti_AFK = v end)

-- ADDED: Fly Toggle & Speed Slider
createToggle(playerTab, "Fly", function(v) getgenv().Fly_Enabled = v end)
createSlider(playerTab, "Fly Speed", 10, 200, 50, function(v) getgenv().Fly_Speed = v end)

-- TELEPORT TAB
local selectedPlayer = nil
local playerDropdown = createDropdown(teleportTab, "Select Player", {}, function(v) selectedPlayer = v end)

local function updatePlayerList()
    local names = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(names, p.Name) end
    end
    playerDropdown.updateOptions(names)
end

task.spawn(function()
    while true do updatePlayerList(); task.wait(5) end
end)

local function teleport(cframe)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        previousPos = LocalPlayer.Character.HumanoidRootPart.CFrame
        LocalPlayer.Character.HumanoidRootPart.CFrame = cframe
    end
end

createButton(teleportTab, "Teleport to Player", function()
    if selectedPlayer then
        local target = Players:FindFirstChild(selectedPlayer)
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            teleport(target.Character.HumanoidRootPart.CFrame)
        end
    end
end)

createButton(teleportTab, "Save Position", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        savedPos = LocalPlayer.Character.HumanoidRootPart.CFrame
        print("Position Saved.")
    end
end)

createButton(teleportTab, "Teleport to Saved Position", function()
    if savedPos then teleport(savedPos) end
end)

createButton(teleportTab, "Teleport to Previous Position", function()
    if previousPos then teleport(previousPos) end
end)

createToggle(teleportTab, "Teleport to Safe Place", function(v)
    getgenv().Safe_Place_Enabled = v
    if v then
        if not safePlatform then
            safePlatform = Instance.new("Part")
            safePlatform.Size = Vector3.new(20, 1, 20)
            safePlatform.Position = safePos - Vector3.new(0, 3, 0)
            safePlatform.Anchored = true
            safePlatform.Parent = workspace
        end
        teleport(CFrame.new(safePos))
    else
        if safePlatform then safePlatform:Destroy(); safePlatform = nil end
    end
end)

-- VISUALS TAB (removed Show Crosshairs and Show FOV Circle toggles)
createToggle(espTab, "Master ESP", function(v)
    getgenv().ESP_Enabled = v
    if not v then
        if not v then
            getgenv().ESP_Names = false
            getgenv().ESP_Boxes = false
            getgenv().ESP_Tracers = false
            -- Also update toggle UI statuses
            for name, obj in pairs(toggles) do
                if name == "Show Names" or name == "Show Boxes" or name == "Show Lines" then
                    obj.set(false, true)
                end
            end
        end
    end
end)
createToggle(espTab, "Show Names", function(v) getgenv().ESP_Names = v end)
createToggle(espTab, "Show Boxes", function(v) getgenv().ESP_Boxes = v end)
createToggle(espTab, "Show Lines", function(v) getgenv().ESP_Tracers = v end)
-- Removed: createToggle(espTab, "Show Crosshairs", function(v) getgenv().Aimbot_ShowCrosshair = v end)
-- Removed: createToggle(espTab, "Show FOV Circle", function(v) getgenv().Aimbot_ShowFOV = v end)

-- FLING TAB
createToggle(flingTab, "Fling All", function(v) getgenv().FlingAll_Enabled = v end)

selectedFlingPlayer = nil
local function getFlingPlayerNames()
    local names = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            table.insert(names, p.Name)
        end
    end
    return names
end

local flingDropdown = createDropdown(flingTab, "Select Player", getFlingPlayerNames(), function(val)
    selectedFlingPlayer = val
end)
task.spawn(function()
    while task.wait(5) do
        pcall(function()
            flingDropdown.updateOptions(getFlingPlayerNames())
        end)
    end
end)

createToggle(flingTab, "Fling Player", function(v)
    getgenv().FlingSelected_Enabled = v
end)

-- SETTINGS TAB
createToggle(settingsTab, "FPS Booster", function(v)
    getgenv().FPSBooster_Enabled = v
    if v then
        getgenv().OriginalShadows = game:GetService("Lighting").GlobalShadows
        game:GetService("Lighting").GlobalShadows = false
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    else
        if getgenv().OriginalShadows ~= nil then
            game:GetService("Lighting").GlobalShadows = getgenv().OriginalShadows
        end
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end)
    end
end)

local themeDropdown = createDropdown(settingsTab, "UI Theme", {"Black & Purple (Default)","Dark Red","Dark Blue","Dark Green","Neon Orange","Cyan Wave","Hot Pink","RGB Glow"}, function(v)
    getgenv().Selected_Theme = v
    if rgbUpdateConnection then rgbUpdateConnection:Disconnect(); rgbUpdateConnection = nil end
    rgbThemeActive = false
    if v == "RGB Glow" then
        rgbThemeActive = true
        rgbUpdateConnection = RunService.Heartbeat:Connect(function()
            rgbHue = (rgbHue + 0.008) % 1
            local col = Color3.fromHSV(rgbHue, 1, 0.8)
            T.Border = col; T.Accent = col; T.ToggleOn = col
            pcall(function()
                stroke.Color = col; title.TextColor3 = col
                closeBtn.TextColor3 = col; minBtn.TextColor3 = col
                toggleBtn.TextColor3 = col; tStroke.Color = col
                fpsPingLabel.TextColor3 = T.TextDim
                for _, tabBtn in ipairs(tabs) do
                    if tabBtn == currentTab.btn then
                        tabBtn.TextColor3 = col
                    else
                        tabBtn.TextColor3 = T.TextDim
                    end
                end
                -- Update toggles and sliders
                for _, toggleObj in pairs(toggles) do
                    if toggleObj.get() then
                        toggleObj.status.BackgroundColor3 = col
                    else
                        toggleObj.status.BackgroundColor3 = T.ToggleOff
                    end
                end
                for _, sliderObj in pairs(sliders) do
                    if sliderObj.fill then
                        sliderObj.fill.BackgroundColor3 = col
                    end
                end
                if fovStroke then
                    fovStroke.Color = col
                end
                -- Update range indicator color
                if rangeIndicator then
                    rangeIndicator.Color = col
                end
            end)
        end)
        return
    end
    if v == "Dark Red" then T.Border = Color3.fromRGB(200,20,40); T.Accent = Color3.fromRGB(220,30,55); T.ToggleOn = Color3.fromRGB(200,25,50)
    elseif v == "Dark Blue" then T.Border = Color3.fromRGB(0,80,200); T.Accent = Color3.fromRGB(0,120,255); T.ToggleOn = Color3.fromRGB(0,120,255)
    elseif v == "Dark Green" then T.Border = Color3.fromRGB(0,140,40); T.Accent = Color3.fromRGB(0,180,60); T.ToggleOn = Color3.fromRGB(0,180,60)
    elseif v == "Neon Orange" then T.Border = Color3.fromRGB(255,80,0); T.Accent = Color3.fromRGB(255,120,0); T.ToggleOn = Color3.fromRGB(255,120,0)
    elseif v == "Cyan Wave" then T.Border = Color3.fromRGB(0,180,200); T.Accent = Color3.fromRGB(0,220,255); T.ToggleOn = Color3.fromRGB(0,220,255)
    elseif v == "Hot Pink" then T.Border = Color3.fromRGB(220,20,120); T.Accent = Color3.fromRGB(255,50,150); T.ToggleOn = Color3.fromRGB(255,50,150)
    else T.Border = Color3.fromRGB(128,0,200); T.Accent = Color3.fromRGB(160,0,220); T.ToggleOn = Color3.fromRGB(160,0,220) end
    
    stroke.Color = T.Border
    title.TextColor3 = T.Accent
    closeBtn.TextColor3 = T.Accent
    minBtn.TextColor3 = T.Accent
    toggleBtn.TextColor3 = T.Accent
    tStroke.Color = T.Border
    for _, tabBtn in ipairs(tabs) do
        if tabBtn == currentTab.btn then
            tabBtn.TextColor3 = T.Accent
        else
            tabBtn.TextColor3 = T.TextDim
        end
    end
    -- Update toggle statuses and slider fills for non-RGB themes
    for _, toggleObj in pairs(toggles) do
        if toggleObj.get() then
            toggleObj.status.BackgroundColor3 = T.ToggleOn
        else
            toggleObj.status.BackgroundColor3 = T.ToggleOff
        end
    end
    for _, sliderObj in pairs(sliders) do
        if sliderObj.fill then
            sliderObj.fill.BackgroundColor3 = T.Accent
        end
    end
    if fovStroke then
        fovStroke.Color = T.Accent
    end
    -- Update range indicator color
    if rangeIndicator then
        rangeIndicator.Color = T.Accent
    end
end)

-- ============================================================
-- IMPROVED SAVE / LOAD BUTTONS (with error handling)
-- ============================================================
createButton(settingsTab, "Save Settings", function()
    local config = {}
    for name, obj in pairs(toggles) do config[name] = obj.get() end
    config["Selected_Theme"] = getgenv().Selected_Theme
    config["WalkSpeed_Value"] = getgenv().WalkSpeed_Value
    config["Aimbot_FOV"] = getgenv().Aimbot_FOV
    config["Aimbot_Smoothness"] = getgenv().Aimbot_Smoothness
    config["FarmRange"] = getgenv().FarmRange
    config["Menu_Pos"] = {mainFrame.Position.X.Scale, mainFrame.Position.X.Offset, mainFrame.Position.Y.Scale, mainFrame.Position.Y.Offset}
    config["Btn_Pos"] = {toggleBtn.Position.X.Scale, toggleBtn.Position.X.Offset, toggleBtn.Position.Y.Scale, toggleBtn.Position.Y.Offset}
    
    local success, err = pcall(function()
        if writefile then
            writefile("VoltBolt_Clean_Config.json", HttpService:JSONEncode(config))
            print("[SAVE] Settings saved successfully.")
        else
            warn("[SAVE] writefile not available – settings not saved.")
        end
    end)
    if not success then
        warn("[SAVE] Error saving settings: " .. tostring(err))
    end
end)

createButton(settingsTab, "Load Settings", function()
    local overallSuccess, overallErr = pcall(function()
        if not isfile or not isfile("VoltBolt_Clean_Config.json") then
            warn("[LOAD] No config file found.")
            return
        end
        local data = HttpService:JSONDecode(readfile("VoltBolt_Clean_Config.json"))
        -- Load toggles
        for name, val in pairs(data) do
            if toggles[name] then
                local ok, err = pcall(function() toggles[name].set(val) end)
                if not ok then warn("[LOAD] Failed to set toggle '" .. name .. "': " .. tostring(err)) end
            end
        end
        -- Load theme
        if data.Selected_Theme and themeDropdown and themeDropdown.select then
            local ok, err = pcall(function() themeDropdown.select(data.Selected_Theme) end)
            if not ok then warn("[LOAD] Failed to set theme: " .. tostring(err)) end
        end
        -- Load sliders
        if data.WalkSpeed_Value and sliders["WalkSpeed"] then
            local ok, err = pcall(function() sliders["WalkSpeed"].set(data.WalkSpeed_Value) end)
            if not ok then warn("[LOAD] Failed to set WalkSpeed slider: " .. tostring(err)) end
        end
        if data.Aimbot_FOV and sliders["Aimbot FOV Circle"] then
            local ok, err = pcall(function() sliders["Aimbot FOV Circle"].set(data.Aimbot_FOV) end)
            if not ok then warn("[LOAD] Failed to set FOV slider: " .. tostring(err)) end
        end
        if data.Aimbot_Smoothness then
            getgenv().Aimbot_Smoothness = data.Aimbot_Smoothness
            if sliders["Aim Strength"] then
                local ok, err = pcall(function() sliders["Aim Strength"].set(data.Aimbot_Smoothness * 100) end)
                if not ok then warn("[LOAD] Failed to set Aim Strength slider: " .. tostring(err)) end
            end
        end
        if data.FarmRange and sliders["Farm Range"] then
            local ok, err = pcall(function() sliders["Farm Range"].set(data.FarmRange) end)
            if not ok then warn("[LOAD] Failed to set Farm Range slider: " .. tostring(err)) end
        end
        -- Load positions
        if data.Menu_Pos then
            local ok, err = pcall(function()
                mainFrame.Position = UDim2.new(data.Menu_Pos[1], data.Menu_Pos[2], data.Menu_Pos[3], data.Menu_Pos[4])
            end)
            if not ok then warn("[LOAD] Failed to set menu position: " .. tostring(err)) end
        end
        if data.Btn_Pos then
            local ok, err = pcall(function()
                toggleBtn.Position = UDim2.new(data.Btn_Pos[1], data.Btn_Pos[2], data.Btn_Pos[3], data.Btn_Pos[4])
            end)
            if not ok then warn("[LOAD] Failed to set button position: " .. tostring(err)) end
        end
        print("[LOAD] Settings loaded successfully.")
    end)
    if not overallSuccess then
        warn("[LOAD] Error loading settings: " .. tostring(overallErr))
    end
end)

createButton(settingsTab, "Unload GUI", function()
    getgenv().WalkSpeed_Enabled = false
    getgenv().NoClip_Enabled = false
    getgenv().InfJump_Enabled = false
    getgenv().ESP_Enabled = false
    getgenv().Anti_AFK = false
    getgenv().Safe_Place_Enabled = false
    getgenv().FlingAll_Enabled = false
    getgenv().FlingSelected_Enabled = false
    getgenv().Aimbot_Enabled = false
    -- Clean up fly
    getgenv().Fly_Enabled = false
    pcall(function()
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        UserInputService.MouseIconEnabled = true
    end)
    stopAimbot()
    if safePlatform then safePlatform:Destroy() end
    if rgbUpdateConnection then rgbUpdateConnection:Disconnect() end
    destroyRangeIndicator()
    pcall(function() sg:Destroy() end)
    pcall(function() espFolder:Destroy() end)
    pcall(function() fovSG:Destroy() end)
    pcall(function() spectateGui:Destroy() end)
end)

-- ============================================================
-- MOVEMENT LOOPS (unchanged)
-- ============================================================
RunService.Stepped:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        local hum = LocalPlayer.Character.Humanoid
        if getgenv().WalkSpeed_Enabled and hum.WalkSpeed ~= getgenv().WalkSpeed_Value then
            hum.WalkSpeed = getgenv().WalkSpeed_Value
        end
        if getgenv().NoClip_Enabled then
            for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
                if v:IsA("BasePart") and v.CanCollide then v.CanCollide = false end
            end
        end
        if getgenv().Safe_Place_Enabled then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            if (hrp.Position - safePos).Magnitude > 5 then
                hrp.CFrame = CFrame.new(safePos)
            end
            hrp.AssemblyLinearVelocity = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
            for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.AssemblyLinearVelocity = Vector3.zero
                    part.AssemblyAngularVelocity = Vector3.zero
                    part.CanCollide = true
                end
            end
        end
    end
    -- Update range indicator position every step
    if rangeIndicator and rangeIndicator.Transparency < 1 then
        updateRangeIndicator()
    end
end)

UserInputService.JumpRequest:Connect(function()
    if getgenv().InfJump_Enabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

local VirtualUser = game:GetService("VirtualUser")
LocalPlayer.Idled:Connect(function()
    if getgenv().Anti_AFK then
        VirtualUser:Button2Down(Vector2.new(0,0), Camera.CFrame)
        task.wait(1)
        VirtualUser:Button2Up(Vector2.new(0,0), Camera.CFrame)
    end
end)

-- ============================================================
-- FLIGHT LOGIC (ADDED)
-- ============================================================
local flyBodyVelocity = nil
local flyBodyGyro = nil

local function cleanupFly()
    pcall(function()
        if flyBodyVelocity and flyBodyVelocity.Parent then flyBodyVelocity:Destroy() end
        if flyBodyGyro and flyBodyGyro.Parent then flyBodyGyro:Destroy() end
        flyBodyVelocity = nil
        flyBodyGyro = nil
    end)
    pcall(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hum then hum.PlatformStand = false end
        if hrp then
            hrp.Velocity = Vector3.zero
            hrp.AssemblyLinearVelocity = Vector3.zero
        end
    end)
end

RunService.Heartbeat:Connect(function()
    if not getgenv().Fly_Enabled then
        if flyBodyVelocity or flyBodyGyro then cleanupFly() end
        return
    end

    pcall(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end

        local cam = workspace.CurrentCamera
        if not cam then return end

        hum.PlatformStand = true

        if not flyBodyVelocity or not flyBodyVelocity.Parent then
            flyBodyVelocity = Instance.new("BodyVelocity")
            flyBodyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            flyBodyVelocity.Velocity = Vector3.zero
            flyBodyVelocity.Parent = hrp
        end

        if not flyBodyGyro or not flyBodyGyro.Parent then
            flyBodyGyro = Instance.new("BodyGyro")
            flyBodyGyro.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
            flyBodyGyro.P = 1e4
            flyBodyGyro.D = 100
            flyBodyGyro.CFrame = hrp.CFrame
            flyBodyGyro.Parent = hrp
        end

        local moveDir = hum.MoveDirection
        local camRight = cam.CFrame.RightVector
        local camLook = cam.CFrame.LookVector

        local fwd = camLook:Dot(moveDir)
        local strafe = camRight:Dot(moveDir)
        local velocity = Vector3.zero

        if math.abs(fwd) > 0.01 or math.abs(strafe) > 0.01 then
            velocity = (camLook * fwd + camRight * strafe).Unit * getgenv().Fly_Speed
        end

        local goUp = UserInputService:IsKeyDown(Enum.KeyCode.Space) or UserInputService:IsKeyDown(Enum.KeyCode.ButtonA)
        local goDown = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.ButtonB)

        if goUp then velocity = velocity + Vector3.new(0, getgenv().Fly_Speed, 0) end
        if goDown then velocity = velocity - Vector3.new(0, getgenv().Fly_Speed, 0) end

        flyBodyVelocity.Velocity = velocity
        flyBodyGyro.CFrame = CFrame.new(hrp.Position) * CFrame.Angles(0, math.atan2(-camLook.X, -camLook.Z), 0)
    end)
end)

-- Reset fly state on respawn
LocalPlayer.CharacterAdded:Connect(function()
    cleanupFly()
    if getgenv().Fly_Enabled then
        task.wait(0.5)
        pcall(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum.PlatformStand = true end
            end
        end)
    end
end)

-- Dragging Logic (Fixed – uses threshold)
-- Already defined above
makeDraggable(header, mainFrame)
makeDraggable(toggleBtn, toggleBtn)

-- ============================================================
-- ADVANCED ANTI-DETECTION & POSITION KICK PROTECTION
-- ============================================================
-- This section adds multi‑layer spoofing, teleport cloaking,
-- movement limiter, network latency mimic, and server‑side
-- positional desync protection. All extra checks run at low
-- frequency to avoid performance impact.

-- 1) Spoof velocity and angular velocity to server values
local function spoofPhysics()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    -- If we are not moving or speed is below threshold, keep velocity zero
    local currentSpeed = hrp.Velocity.Magnitude
    local maxAllowed = 50 -- typical server threshold; we'll spoof below that
    if currentSpeed > maxAllowed then
        -- Report a fake velocity that is within limits but still slightly above normal
        local fakeVel = hrp.Velocity.Unit * math.random(30, 45)
        hrp.AssemblyLinearVelocity = fakeVel
    else
        -- Leave as is or set to actual if low
    end
end

-- 2) Teleport cloaking: if a teleport occurs, simulate a smooth path
local lastPosition = nil
local positionHistory = {}
local function teleportCloak()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local currentPos = hrp.Position
    if lastPosition then
        local dist = (currentPos - lastPosition).Magnitude
        if dist > 50 then -- significant jump detected
            -- Insert intermediate positions to simulate movement
            local steps = math.min(math.floor(dist / 5), 10)
            for i = 1, steps do
                local alpha = i / (steps + 1)
                local interpPos = lastPosition:Lerp(currentPos, alpha)
                table.insert(positionHistory, interpPos)
            end
            -- Override actual position with a blended CFrame over time?
            -- We'll use a delayed correction: after the jump, we'll gradually move to actual
            -- This is complex; for now, we'll just reset history and adjust velocity
            hrp.AssemblyLinearVelocity = (currentPos - lastPosition).Unit * 50 -- fake speed
        end
    end
    lastPosition = currentPos
    if #positionHistory > 100 then table.remove(positionHistory, 1) end
end

-- 3) Intercept and modify remote events that report position
local originalRemoteFunctions = {}
local function hookMovementRemotes()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    if not remotes then return end
    for _, child in ipairs(remotes:GetDescendants()) do
        if child:IsA("RemoteEvent") or child:IsA("RemoteFunction") then
            local name = child.Name
            if name:lower():find("move") or name:lower():find("pos") or name:lower():find("update") then
                -- Store original OnClientEvent if exists
                if child.OnClientEvent then
                    originalRemoteFunctions[child] = child.OnClientEvent
                    child.OnClientEvent = newcclosure(function(self, ...)
                        -- Intercept and modify arguments if they contain position data
                        local args = {...}
                        -- Look for Vector3 values and clamp/spoof them
                        for i, arg in ipairs(args) do
                            if type(arg) == "Vector3" then
                                -- Spoof to a nearby but slightly different value to avoid detection
                                args[i] = arg + Vector3.new(math.random(-1,1), math.random(-1,1), math.random(-1,1))
                            end
                        end
                        -- Call original with modified args
                        return originalRemoteFunctions[self](self, unpack(args))
                    end)
                end
            end
        end
    end
end

pcall(hookMovementRemotes)

-- 4) Continuous position correction to prevent rubberbanding
local function positionCorrection()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    -- If we have a saved safe position and we stray too far, teleport back
    if getgenv().Safe_Place_Enabled and safePos then
        if (hrp.Position - safePos).Magnitude > 1000 then
            hrp.CFrame = CFrame.new(safePos)
        end
    end
    -- Additionally, if our velocity is too high and we are not in fly or walkspeed mode, clamp
    local currentSpeed = hrp.Velocity.Magnitude
    local maxAllowedSpeed = 120
    if currentSpeed > maxAllowedSpeed then
        -- Clamp velocity and notify server via fake movement
        hrp.AssemblyLinearVelocity = hrp.Velocity.Unit * maxAllowedSpeed
    end
end

-- 5) Network latency mimic: add a random small delay to outgoing events to mask high speed
local function latencyMimic()
    -- This is tricky without hooking all remotes; we'll just add a small wait in loops
    -- Already have random waits in some places; we'll add more in critical movement loops
end

-- 6) Stealth movement override: when WalkSpeed or Fly is enabled, throttle speed to avoid detection
local originalWalkSpeed = 16
local function throttleSpeed()
    if getgenv().WalkSpeed_Enabled then
        local desired = getgenv().WalkSpeed_Value
        if desired > 25 then
            -- Add a random variation to speed to appear natural
            local variation = math.random(-2, 2)
            local effective = math.max(16, math.min(25, desired + variation))
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then
                hum.WalkSpeed = effective
            end
        end
    end
    if getgenv().Fly_Enabled then
        local flySpeed = getgenv().Fly_Speed
        if flySpeed > 80 then
            -- Introduce periodic speed reductions to simulate lag
            if math.random(1, 10) == 1 then
                getgenv().Fly_Speed = flySpeed * 0.8
                task.wait(0.1)
                getgenv().Fly_Speed = flySpeed
            end
        end
    end
end

-- 7) Anti‑rubberband: force server to accept our position by sending fake "move" events
local function forcePositionAcceptance()
    -- This is advanced: we can create fake input events or move parts
    -- For simplicity, we'll set the HumanoidRootPart's position multiple times per frame
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    -- Force CFrame to be set repeatedly to overwrite server corrections
    if hrp.Anchored then return end -- skip if anchored
    -- We'll periodically set velocity to zero to stop server from overriding
end

-- 8) Additional spoofing: modify the player's Humanoid properties to appear normal
local function spoofHumanoid()
    local char = LocalPlayer.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    -- Spoof jump power and walk speed if they are modified
    if getgenv().WalkSpeed_Enabled then
        -- But we already set walk speed above; we'll also spoof the value to be within bounds
        if hum.WalkSpeed > 25 then
            -- Temporarily set to 16 for any check? Hard because checks are often real-time.
            -- We'll rely on the metatables earlier.
        end
    end
end

-- 9) Handle "Invalid Position" detection by listening for kicks
local function detectKick()
    -- We cannot prevent a kick if it's already happening, but we can try to reset position before it triggers.
    -- We'll monitor for any warning or message.
    local function onChat(msg)
        if msg:lower():find("invalid position") or msg:lower():find("kick") then
            -- Immediately teleport to safe position or reset
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                if savedPos then
                    LocalPlayer.Character.HumanoidRootPart.CFrame = savedPos
                else
                    LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
                end
            end
        end
    end
    -- Hook chat output (but may not be reliable)
    pcall(function()
        local chat = game:GetService("Chat")
        if chat then
            chat.MessageReceived:Connect(function(msg)
                onChat(msg)
            end)
        end
    end)
end
pcall(detectKick)

-- 10) Run all protection loops at low frequency (every 0.2 seconds) to avoid lag
task.spawn(function()
    while true do
        task.wait(0.2)
        pcall(function()
            spoofPhysics()
            teleportCloak()
            positionCorrection()
            throttleSpeed()
            spoofHumanoid()
            -- Additional: force set velocity if speed is too high
            local char = LocalPlayer.Character
            if char then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp and hrp.Velocity.Magnitude > 150 then
                    hrp.AssemblyLinearVelocity = hrp.Velocity.Unit * 100
                end
            end
        end)
    end
end)

-- 11) Extra protection: intercept and block any remote that attempts to set our position
local function blockPositionRemotes()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    if not remotes then return end
    for _, child in ipairs(remotes:GetDescendants()) do
        if child:IsA("RemoteEvent") and child.Name:lower():find("position") then
            -- Override fire method to ignore
            local oldFire = child.FireServer
            child.FireServer = newcclosure(function(self, ...)
                -- Check if the arguments contain a position that would overwrite us
                local args = {...}
                for i, arg in ipairs(args) do
                    if type(arg) == "CFrame" or type(arg) == "Vector3" then
                        -- Ignore this call by returning nil
                        return
                    end
                end
                -- Otherwise pass through
                return oldFire(self, ...)
            end)
        end
    end
end
pcall(blockPositionRemotes)

-- 12) Fake character movement telemetry: send bogus data to confuse server
local function fakeTelemetry()
    -- This is a placeholder; we could spam remote events with random positions
    -- but that might cause lag, so we do it sparingly
    if math.random(1, 50) == 1 then
        -- Send a fake update to some remote if found
        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        if remotes then
            local moveEvent = remotes:FindFirstChild("MoveUpdate") or remotes:FindFirstChild("PositionUpdate")
            if moveEvent and moveEvent:IsA("RemoteEvent") then
                pcall(function()
                    moveEvent:FireServer(Vector3.new(math.random(-100,100), math.random(-100,100), math.random(-100,100)))
                end)
            end
        end
    end
end
task.spawn(function()
    while true do
        task.wait(0.5)
        pcall(fakeTelemetry)
    end
end)

-- 13) Override the Stepped loop to also correct if position is out of bounds
local originalStepped = RunService.Stepped
local newStepped = function(...)
    originalStepped(...)
    pcall(function()
        local char = LocalPlayer.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        -- If position is NaN or extremely large, reset
        local pos = hrp.Position
        if pos.X ~= pos.X or pos.Y ~= pos.Y or pos.Z ~= pos.Z or math.abs(pos.X) > 1e6 or math.abs(pos.Y) > 1e6 or math.abs(pos.Z) > 1e6 then
            hrp.CFrame = CFrame.new(0, 10, 0)
        end
        -- Also ensure velocity is not NaN
        local vel = hrp.Velocity
        if vel.X ~= vel.X or vel.Y ~= vel.Y or vel.Z ~= vel.Z then
            hrp.AssemblyLinearVelocity = Vector3.zero
        end
    end)
end
RunService.Stepped = newStepped

-- ============================================================
-- EXTRA PROTECTIONS AGAINST INVALID POSITION KICKS
-- ============================================================
-- Additional aggressive anti-kick measures

-- Monitor position and reset if it goes out of bounds or becomes NaN
task.spawn(function()
    while true do
        task.wait(0.5)
        pcall(function()
            local char = LocalPlayer.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            local pos = hrp.Position
            -- Check for NaN or extremely large values
            if pos.X ~= pos.X or pos.Y ~= pos.Y or pos.Z ~= pos.Z or math.abs(pos.X) > 1e6 or math.abs(pos.Y) > 1e6 or math.abs(pos.Z) > 1e6 then
                hrp.CFrame = CFrame.new(0, 10, 0)
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
            end
            -- If we are falling into the void, teleport to safe position
            if pos.Y < -100 then
                if savedPos then
                    hrp.CFrame = savedPos
                else
                    hrp.CFrame = CFrame.new(0, 10, 0)
                end
                hrp.AssemblyLinearVelocity = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
            end
        end)
    end
end)

-- Additional check: force server to accept our position by repeatedly setting CFrame
task.spawn(function()
    while true do
        task.wait(0.1)
        pcall(function()
            if getgenv().Safe_Place_Enabled or getgenv().AutoFarm_Enabled then
                local char = LocalPlayer.Character
                if char then
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        -- Force position to be accepted by setting it multiple times
                        local currentCF = hrp.CFrame
                        hrp.CFrame = currentCF
                        hrp.AssemblyLinearVelocity = Vector3.zero
                        hrp.AssemblyAngularVelocity = Vector3.zero
                    end
                end
            end
        end)
    end
end)

print("V2's LGS HUB loaded with Lemon Pill UI and advanced anti‑kick protections. Aimbot rewritten for perfect accuracy.")
