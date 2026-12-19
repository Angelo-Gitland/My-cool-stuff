-- Volt Bolt Custom UI Template V4
-- Fully Overhauled: Professional Top Bar, Close Button, Visible Floating Toggle, and Fixed ESP

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Configuration
getgenv().Menu_Keybind = Enum.KeyCode.RightControl
getgenv().ESP_Enabled = false
getgenv().ESP_Names = false
getgenv().ESP_Boxes = false
getgenv().ESP_Tracers = false
getgenv().Selected_Theme = "Black & Purple (Default)"
getgenv().FOV_Value = 70

-- Game Toggles
getgenv().Auto_Buy = false
getgenv().Auto_Upgrade = false
getgenv().Auto_Rebirth = false
getgenv().Auto_Evolve = false
getgenv().Auto_Ascend = false
-- Removed: Auto_Buy_Powers, Auto_Accept_Phone, Auto_Wake
getgenv().Collect_Fruits = false
getgenv().Xray_Enabled = false
getgenv().Anti_AFK = false

-- Player Toggles
getgenv().WalkSpeed_Enabled = false
getgenv().WalkSpeed_Value = 16
getgenv().NoClip_Enabled = false
getgenv().InfJump_Enabled = false

-- FPS Booster
getgenv().FPSBooster_Enabled = false

-- UI Scaling & Mobile Optimization
local screenSize = Camera.ViewportSize
local isMobile = screenSize.X < 800 or UserInputService.TouchEnabled
local scale = isMobile and 0.68 or 0.78
local function scaled(n) return math.floor(n * scale) end

-- Theme Configuration (Smooth & Clean)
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

-- Main ScreenGui
local sg = Instance.new("ScreenGui")
sg.Name = "VoltBoltV4"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
pcall(function() sg.Parent = CoreGui end)

-- Floating Toggle Button (Smooth, visible)
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, scaled(50), 0, scaled(50))
toggleBtn.Position = UDim2.new(0, 10, 0.5, -scaled(25))
toggleBtn.BackgroundColor3 = T.Panel
toggleBtn.BackgroundTransparency = 0.15
toggleBtn.Text = "VB"
toggleBtn.TextColor3 = T.Accent
toggleBtn.TextSize = scaled(16)
toggleBtn.Font = Enum.Font.Code
toggleBtn.Parent = sg
toggleBtn.Visible = true

local toggleCorner = Instance.new("UICorner", toggleBtn)
toggleCorner.CornerRadius = UDim.new(1, 0)
local toggleStroke = Instance.new("UIStroke", toggleBtn)
toggleStroke.Color = T.Border
toggleStroke.Thickness = 2
toggleStroke.Transparency = 0.3

-- Main Frame (Glass effect)
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, scaled(430), 0, scaled(300))
mainFrame.Position = UDim2.new(0.5, -scaled(215), 0.5, -scaled(150))
mainFrame.BackgroundColor3 = T.BG
mainFrame.BackgroundTransparency = 0.15
mainFrame.BorderSizePixel = 0
mainFrame.Parent = sg
mainFrame.Visible = true

local corner = Instance.new("UICorner", mainFrame)
corner.CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", mainFrame)
stroke.Color = T.Border
stroke.Thickness = 1.5
stroke.Transparency = 0.4

-- Glass blur overlay
local glass = Instance.new("Frame")
glass.Size = UDim2.new(1, 0, 1, 0)
glass.BackgroundColor3 = T.Glass
glass.BackgroundTransparency = 0.97
glass.BorderSizePixel = 0
glass.Parent = mainFrame
Instance.new("UICorner", glass).CornerRadius = UDim.new(0, 12)

-- Top Bar (clean)
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, scaled(35))
topBar.BackgroundColor3 = T.Panel
topBar.BackgroundTransparency = 0.3
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -scaled(180), 1, 1)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "V2'S LEMON HUB"
title.TextColor3 = T.Accent
title.TextSize = scaled(14)
title.Font = Enum.Font.Code
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = topBar

-- FPS and Ping Counter Label
local fpsPingLabel = Instance.new("TextLabel")
fpsPingLabel.Size = UDim2.new(0, scaled(100), 1, 0)
fpsPingLabel.Position = UDim2.new(1, -scaled(140), 0, 0)
fpsPingLabel.BackgroundTransparency = 1
fpsPingLabel.Text = "FPS: 0 | PING: 0"
fpsPingLabel.TextColor3 = T.TextDim
fpsPingLabel.TextSize = scaled(10)
fpsPingLabel.Font = Enum.Font.Code
fpsPingLabel.TextXAlignment = Enum.TextXAlignment.Right
fpsPingLabel.Parent = topBar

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

-- Close Button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, scaled(30), 0, scaled(30))
closeBtn.Position = UDim2.new(1, -scaled(35), 0.5, -scaled(15))
closeBtn.BackgroundColor3 = T.PanelAlt
closeBtn.BackgroundTransparency = 0.5
closeBtn.Text = "X"
closeBtn.TextColor3 = T.Accent
closeBtn.TextSize = scaled(16)
closeBtn.Font = Enum.Font.Code
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

-- Sidebar
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, scaled(120), 1, -scaled(35))
sidebar.Position = UDim2.new(0, 0, 0, scaled(35))
sidebar.BackgroundColor3 = T.Panel
sidebar.BackgroundTransparency = 0.4
sidebar.BorderSizePixel = 0
sidebar.Parent = mainFrame
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 12)

-- Tab Container
local tabContainer = Instance.new("ScrollingFrame")
tabContainer.Size = UDim2.new(1, 0, 1, -scaled(10))
tabContainer.Position = UDim2.new(0, 0, 0, scaled(5))
tabContainer.BackgroundTransparency = 1
tabContainer.BorderSizePixel = 0
tabContainer.ScrollBarThickness = 0
tabContainer.Parent = sidebar
local tabLayout = Instance.new("UIListLayout", tabContainer)
tabLayout.Padding = UDim.new(0, 2)
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- Content Container
local contentContainer = Instance.new("Frame")
contentContainer.Size = UDim2.new(1, -scaled(130), 1, -scaled(45))
contentContainer.Position = UDim2.new(0, scaled(125), 0, scaled(40))
contentContainer.BackgroundTransparency = 1
contentContainer.Parent = mainFrame

-- Template Functions
local tabs = {}
local toggles = {}
local sliders = {}
local currentTab = nil

function createTab(name)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(0.9, 0, 0, scaled(30))
    tabBtn.BackgroundColor3 = T.PanelAlt
    tabBtn.BackgroundTransparency = 0.4
    tabBtn.Text = name
    tabBtn.TextColor3 = T.TextDim
    tabBtn.TextSize = scaled(10)
    tabBtn.Font = Enum.Font.Code
    tabBtn.Parent = tabContainer
    Instance.new("UICorner", tabBtn).CornerRadius = UDim.new(0, 6)
    
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.Visible = false
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = T.Accent
    page.Parent = contentContainer
    local pageLayout = Instance.new("UIListLayout", page)
    pageLayout.Padding = UDim.new(0, 6)
    
    tabBtn.MouseButton1Click:Connect(function()
        if currentTab then
            currentTab.page.Visible = false
            tween(currentTab.btn, {TextColor3 = T.TextDim, BackgroundColor3 = T.PanelAlt, BackgroundTransparency = 0.4})
        end
        page.Visible = true
        tween(tabBtn, {TextColor3 = T.Accent, BackgroundColor3 = T.Panel, BackgroundTransparency = 0.2})
        currentTab = {btn = tabBtn, page = page}
    end)
    
    local tabObj = {btn = tabBtn, page = page}
    table.insert(tabs, tabObj)
    if #tabs == 1 then
        page.Visible = true
        tabBtn.TextColor3 = T.Accent
        tabBtn.BackgroundColor3 = T.Panel
        tabBtn.BackgroundTransparency = 0.2
        currentTab = tabObj
    end
    return page
end

function createToggle(parent, name, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, scaled(35))
    frame.BackgroundColor3 = T.Panel
    frame.BackgroundTransparency = 0.3
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -50, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = T.Text
    label.TextSize = scaled(11)
    label.Font = Enum.Font.Code
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, scaled(30), 0, scaled(15))
    toggleBtn.Position = UDim2.new(1, -scaled(40), 0.5, -scaled(7.5))
    toggleBtn.BackgroundColor3 = T.ToggleOff
    toggleBtn.BackgroundTransparency = 0.3
    toggleBtn.Text = ""
    toggleBtn.Parent = frame
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)
    
    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, scaled(11), 0, scaled(11))
    indicator.Position = UDim2.new(0, 2, 0.5, -scaled(5.5))
    indicator.BackgroundColor3 = T.Text
    indicator.BackgroundTransparency = 0.6
    indicator.Parent = toggleBtn
    Instance.new("UICorner", indicator).CornerRadius = UDim.new(1, 0)
    
    local enabled = false
    local function set(state, ignoreCallback)
        enabled = state
        tween(toggleBtn, {BackgroundColor3 = enabled and T.ToggleOn or T.ToggleOff, BackgroundTransparency = enabled and 0.2 or 0.3})
        tween(indicator, {Position = UDim2.new(enabled and 0.6 or 0, 2, 0.5, -scaled(5.5)), BackgroundTransparency = enabled and 0.2 or 0.6})
        if not ignoreCallback then callback(enabled) end
    end
    
    local function toggle()
        set(not enabled)
    end

    toggleBtn.MouseButton1Click:Connect(toggle)
    local hitbox = Instance.new("TextButton")
    hitbox.Size = UDim2.new(0.4, 0, 1, 0)
    hitbox.Position = UDim2.new(0.6, 0, 0, 0)
    hitbox.BackgroundTransparency = 1
    hitbox.Text = ""
    hitbox.Parent = frame
    hitbox.MouseButton1Click:Connect(toggle)
    
    local toggleObj = {set = set, btn = toggleBtn, get = function() return enabled end}
    toggles[name] = toggleObj
    return toggleObj
end

function createSlider(parent, name, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, scaled(45))
    frame.BackgroundColor3 = T.Panel
    frame.BackgroundTransparency = 0.3
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -20, 0, scaled(20))
    label.Position = UDim2.new(0, 10, 0, 5)
    label.BackgroundTransparency = 1
    label.Text = name .. ": " .. default
    label.TextColor3 = T.Text
    label.TextSize = scaled(10)
    label.Font = Enum.Font.Code
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local sliderBG = Instance.new("Frame")
    sliderBG.Size = UDim2.new(1, -20, 0, scaled(4))
    sliderBG.Position = UDim2.new(0, 10, 0.7, 0)
    sliderBG.BackgroundColor3 = T.PanelAlt
    sliderBG.BackgroundTransparency = 0.5
    sliderBG.Parent = frame
    Instance.new("UICorner", sliderBG).CornerRadius = UDim.new(1, 0)

    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    sliderFill.BackgroundColor3 = T.Accent
    sliderFill.BackgroundTransparency = 0.3
    sliderFill.Parent = sliderBG
    Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(1, 0)

    -- Slider thumb (dot)
    local thumb = Instance.new("Frame")
    thumb.Size = UDim2.new(0, 14, 0, 14)
    thumb.AnchorPoint = Vector2.new(0.5, 0.5)
    thumb.Position = UDim2.new((default - min) / (max - min), 0, 0.5, 0)
    thumb.BackgroundColor3 = T.Accent
    thumb.BackgroundTransparency = 0.2
    thumb.BorderSizePixel = 0
    thumb.Parent = sliderBG
    Instance.new("UICorner", thumb).CornerRadius = UDim.new(1, 0)
    
    -- Glow ring on thumb
    local glow = Instance.new("Frame")
    glow.Size = UDim2.new(1.6, 0, 1.6, 0)
    glow.AnchorPoint = Vector2.new(0.5, 0.5)
    glow.Position = UDim2.new(0.5, 0, 0.5, 0)
    glow.BackgroundColor3 = T.Accent
    glow.BackgroundTransparency = 0.85
    glow.BorderSizePixel = 0
    glow.Parent = thumb
    Instance.new("UICorner", glow).CornerRadius = UDim.new(1, 0)

    local function setValue(val)
        val = math.clamp(val, min, max)
        local percent = (val - min) / (max - min)
        sliderFill.Size = UDim2.new(percent, 0, 1, 0)
        thumb.Position = UDim2.new(percent, 0, 0.5, 0)
        label.Text = name .. ": " .. val
        callback(val)
    end

    local isDragging = false
    local function update(input)
        local pos = math.clamp((input.Position.X - sliderBG.AbsolutePosition.X) / sliderBG.AbsoluteSize.X, 0, 1)
        local val = math.floor(min + (max - min) * pos)
        setValue(val)
    end

    sliderBG.InputBegan:Connect(function(input)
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
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then isDragging = false end
    end)

    sliders[name] = {set = setValue}
    return sliders[name]
end

function createDropdown(parent, name, options, callback)
    options = options or {}
    callback = callback or function() end
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, scaled(35))
    frame.BackgroundColor3 = T.Panel
    frame.BackgroundTransparency = 0.3
    frame.ClipsDescendants = true
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, scaled(35))
    btn.BackgroundTransparency = 1
    btn.Text = "  " .. name .. "  v"
    btn.TextColor3 = T.Text
    btn.TextSize = scaled(11)
    btn.Font = Enum.Font.Code
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = frame

    local list = Instance.new("ScrollingFrame")
    list.Size = UDim2.new(1, 0, 1, -scaled(35))
    list.Position = UDim2.new(0, 0, 0, scaled(35))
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
        tween(frame, {Size = UDim2.new(1, -10, 0, open and scaled(160) or scaled(35))})
    end)

    local function select(opt, ignoreCallback)
        open = false
        btn.Text = "  " .. name .. " : " .. tostring(opt) .. "  v"
        tween(frame, {Size = UDim2.new(1, -10, 0, scaled(35))})
        if not ignoreCallback then pcall(callback, opt) end
    end

    local function updateOptions(newOptions)
        for _, child in ipairs(list:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end
        for _, opt in ipairs(newOptions) do
            local ob = Instance.new("TextButton")
            ob.Size = UDim2.new(1, 0, 0, scaled(26))
            ob.BackgroundColor3 = T.PanelAlt
            ob.BackgroundTransparency = 0.4
            ob.Text = "  " .. tostring(opt)
            ob.TextColor3 = T.TextDim
            ob.TextSize = scaled(10)
            ob.Font = Enum.Font.Code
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
    btn.Size = UDim2.new(1, -10, 0, scaled(30))
    btn.BackgroundColor3 = T.Panel
    btn.BackgroundTransparency = 0.3
    btn.Text = name
    btn.TextColor3 = T.Text
    btn.TextSize = scaled(11)
    btn.Font = Enum.Font.Code
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseEnter:Connect(function()
        tween(btn, {BackgroundTransparency = 0.15})
    end)
    btn.MouseLeave:Connect(function()
        tween(btn, {BackgroundTransparency = 0.3})
    end)
    btn.MouseButton1Click:Connect(function() pcall(callback) end)
end

-- Toggle Menu Logic
local function toggleMenu()
    mainFrame.Visible = not mainFrame.Visible
end

closeBtn.MouseButton1Click:Connect(toggleMenu)
toggleBtn.MouseButton1Click:Connect(toggleMenu)
UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == getgenv().Menu_Keybind then
        toggleMenu()
    end
end)

-- ESP Logic (Fixed)
local espFolder = Instance.new("Folder", CoreGui)
espFolder.Name = "VoltBolt_ESP_V4"

local function createESP(player)
    local tracer = Drawing.new("Line")
    tracer.Visible = false
    tracer.Color = T.Accent
    tracer.Thickness = 1
    tracer.Transparency = 1

    local function update()
        local char = player.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not player.Parent or not char then 
            tracer.Visible = false
            return 
        end
        
        local container = espFolder:FindFirstChild(player.Name) or Instance.new("Folder", espFolder)
        container.Name = player.Name
        
        -- Name ESP
        local bg = container:FindFirstChild("NameTag")
        if getgenv().ESP_Enabled and getgenv().ESP_Names and hrp then
            if not bg then
                bg = Instance.new("BillboardGui", container);
                bg.Name = "NameTag"; bg.Size = UDim2.new(0, 100, 0, 20); bg.AlwaysOnTop = true;
                bg.ExtentsOffset = Vector3.new(0, 3, 0)
                local lbl = Instance.new("TextLabel", bg);
                lbl.Size = UDim2.new(1, 0, 1, 0); lbl.BackgroundTransparency = 1; lbl.TextColor3 = T.Accent; lbl.TextStrokeTransparency = 0; lbl.Font = Enum.Font.Code;
                lbl.TextSize = 10
            end
            bg.Adornee = hrp;
            bg.TextLabel.Text = player.Name
            bg.TextLabel.TextColor3 = T.Accent
        elseif bg then bg:Destroy() end
        
        -- Box ESP
        local box = container:FindFirstChild("Box")
        if getgenv().ESP_Enabled and getgenv().ESP_Boxes and char then
            if not box then box = Instance.new("Highlight", container);
                box.Name = "Box"; box.FillTransparency = 1; box.OutlineColor = T.Accent; box.OutlineTransparency = 0 end
            box.Adornee = char
            box.OutlineColor = T.Accent
        elseif box then box:Destroy() end

        -- Tracer ESP
        if getgenv().ESP_Enabled and getgenv().ESP_Tracers and hrp then
            local screenPos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
        
            if onScreen then
                tracer.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                tracer.To = Vector2.new(screenPos.X, screenPos.Y)
                tracer.Visible = true
                tracer.Color = T.Accent
            else tracer.Visible = false end
        else tracer.Visible = false end
    end
    
    RunService.RenderStepped:Connect(function()
        if player ~= LocalPlayer then pcall(update) else tracer.Visible = false end
    end)
end

for _, p in ipairs(Players:GetPlayers()) do createESP(p) end
Players.PlayerAdded:Connect(createESP)

-- Menu Content
local mainTab = createTab("MAIN")
local extrasTab = createTab("EXTRAS")
local playerTab = createTab("PLAYER")
local teleportTab = createTab("TELEPORT")
local espTab = createTab("VISUALS")
local settingsTab = createTab("UI SETTINGS")

-- MAIN TAB
createToggle(mainTab, "Auto Buy", function(v) getgenv().Auto_Buy = v end)
createToggle(mainTab, "Auto Upgrade", function(v) getgenv().Auto_Upgrade = v end)
createToggle(mainTab, "Auto Rebirth", function(v) getgenv().Auto_Rebirth = v end)
-- Removed Auto Evolve and Auto Ascend from MAIN
createToggle(mainTab, "Collect Fruits", function(v) 
    getgenv().Collect_Fruits = v 
    if v then
        task.delay(math.random(3, 8), function()
            if getgenv().Collect_Fruits and toggles["Collect Fruits"] then
                toggles["Collect Fruits"].set(false)
            end
        end)
    end
end)

-- EXTRAS TAB
-- Moved Auto Evolve and Auto Ascend here
createToggle(extrasTab, "Auto Evolve", function(v) getgenv().Auto_Evolve = v end)
createToggle(extrasTab, "Auto Ascend", function(v) getgenv().Auto_Ascend = v end)
-- Removed Auto Buy Powers, Auto Accept Phone Offers, Auto Wake Income Sources

createToggle(extrasTab, "X-ray", function(v) getgenv().Xray_Enabled = v end)
createToggle(extrasTab, "Anti AFK", function(v) getgenv().Anti_AFK = v end)

-- Anti AFK Logic
local VirtualUser = game:GetService("VirtualUser")
LocalPlayer.Idled:Connect(function()
    if getgenv().Anti_AFK then
        VirtualUser:Button2Down(Vector2.new(0,0), Camera.CFrame)
        task.wait(1)
        VirtualUser:Button2Up(Vector2.new(0,0), Camera.CFrame)
    end
end)

-- PLAYER TAB
createToggle(playerTab, "Enable WalkSpeed", function(v) getgenv().WalkSpeed_Enabled = v end)
createSlider(playerTab, "WalkSpeed", 16, 300, 16, function(v) getgenv().WalkSpeed_Value = v end)
createToggle(playerTab, "No Clip", function(v) getgenv().NoClip_Enabled = v end)
createToggle(playerTab, "Infinite Jump", function(v) getgenv().InfJump_Enabled = v end)
createSlider(playerTab, "Camera FOV", 30, 200, 70, function(v) getgenv().FOV_Value = v end)

-- TELEPORT TAB
local selectedPlayer = nil
local previousPos = nil
local playerDropdown = createDropdown(teleportTab, "Select Player", {}, function(v) selectedPlayer = v end)

local function updatePlayerList()
    local names = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then table.insert(names, p.Name) end
    end
    playerDropdown.updateOptions(names)
end

task.spawn(function()
    while true do
        updatePlayerList()
        task.wait(30)
    end
end)

createButton(teleportTab, "Teleport to Player", function()
    if selectedPlayer then
        local target = Players:FindFirstChild(selectedPlayer)
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            previousPos = LocalPlayer.Character.HumanoidRootPart.CFrame
            LocalPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame
        end
    end
end)

createButton(teleportTab, "Return to Previous Position", function()
    if previousPos and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = previousPos
    end
end)

-- VISUALS TAB
createToggle(espTab, "Master ESP", function(state) getgenv().ESP_Enabled = state end)
createToggle(espTab, "Show Names", function(state) getgenv().ESP_Names = state end)
createToggle(espTab, "Show Boxes", function(state) getgenv().ESP_Boxes = state end)
createToggle(espTab, "Show Lines", function(state) getgenv().ESP_Tracers = state end)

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
                closeBtn.TextColor3 = col; toggleBtn.TextColor3 = col; toggleStroke.Color = col
                for _, tab in ipairs(tabs) do tab.page.ScrollBarImageColor3 = col end
                for _, t in pairs(toggles) do if t.get() then t.btn.BackgroundColor3 = col else t.btn.BackgroundColor3 = T.ToggleOff end end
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
    toggleBtn.TextColor3 = T.Accent
    toggleStroke.Color = T.Border
    for _, tab in ipairs(tabs) do tab.page.ScrollBarImageColor3 = T.Accent end
    for _, t in pairs(toggles) do if t.btn.BackgroundColor3 ~= T.ToggleOff then t.btn.BackgroundColor3 = T.ToggleOn end end
end)

createButton(settingsTab, "Save Settings", function()
    local config = {
        ESP_Enabled = getgenv().ESP_Enabled,
        ESP_Names = getgenv().ESP_Names,
        ESP_Boxes = getgenv().ESP_Boxes,
        ESP_Tracers = getgenv().ESP_Tracers,
        Selected_Theme = getgenv().Selected_Theme,
        Auto_Buy = getgenv().Auto_Buy,
        Auto_Upgrade = getgenv().Auto_Upgrade,
        Auto_Rebirth = getgenv().Auto_Rebirth,
        Auto_Evolve = getgenv().Auto_Evolve,
        Auto_Ascend = getgenv().Auto_Ascend,
        -- Removed Auto_Buy_Powers, Auto_Accept_Phone, Auto_Wake
        Collect_Fruits = getgenv().Collect_Fruits,
        Xray_Enabled = getgenv().Xray_Enabled,
        WalkSpeed_Enabled = getgenv().WalkSpeed_Enabled,
        WalkSpeed_Value = getgenv().WalkSpeed_Value,
        NoClip_Enabled = getgenv().NoClip_Enabled,
        InfJump_Enabled = getgenv().InfJump_Enabled,
        Anti_AFK = getgenv().Anti_AFK or false,
        FOV_Value = getgenv().FOV_Value,
        Menu_Position = {mainFrame.Position.X.Scale, mainFrame.Position.X.Offset, mainFrame.Position.Y.Scale, mainFrame.Position.Y.Offset},
        Button_Position = {toggleBtn.Position.X.Scale, toggleBtn.Position.X.Offset, toggleBtn.Position.Y.Scale, toggleBtn.Position.Y.Offset}
    }
    pcall(function()
        if writefile then
            writefile("VoltBoltV4_Config.json", HttpService:JSONEncode(config))
            print("[VOLT BOLT V4] Settings saved.")
        end
    end)
end)

createButton(settingsTab, "Load Settings", function()
    pcall(function()
        if isfile and isfile("VoltBoltV4_Config.json") then
            local data = HttpService:JSONDecode(readfile("VoltBoltV4_Config.json"))
            if data then
                if toggles["Master ESP"] then toggles["Master ESP"].set(data.ESP_Enabled) end
                if toggles["Show Names"] then toggles["Show Names"].set(data.ESP_Names) end
                if toggles["Show Boxes"] then toggles["Show Boxes"].set(data.ESP_Boxes) end
                if toggles["Show Lines"] then toggles["Show Lines"].set(data.ESP_Tracers) end
                if data.Selected_Theme then themeDropdown.select(data.Selected_Theme) end
                
                if toggles["Auto Buy"] then toggles["Auto Buy"].set(data.Auto_Buy) end
                if toggles["Auto Upgrade"] then toggles["Auto Upgrade"].set(data.Auto_Upgrade) end
                if toggles["Auto Rebirth"] then toggles["Auto Rebirth"].set(data.Auto_Rebirth) end
                if toggles["Auto Evolve"] then toggles["Auto Evolve"].set(data.Auto_Evolve) end
                if toggles["Auto Ascend"] then toggles["Auto Ascend"].set(data.Auto_Ascend) end
                -- Removed others
                if toggles["Collect Fruits"] then toggles["Collect Fruits"].set(data.Collect_Fruits) end
                if toggles["X-ray"] then toggles["X-ray"].set(data.Xray_Enabled) end
                if toggles["Anti AFK"] then toggles["Anti AFK"].set(data.Anti_AFK) end
                
                if toggles["Enable WalkSpeed"] then toggles["Enable WalkSpeed"].set(data.WalkSpeed_Enabled) end
                if toggles["No Clip"] then toggles["No Clip"].set(data.NoClip_Enabled) end
                if toggles["Infinite Jump"] then toggles["Infinite Jump"].set(data.InfJump_Enabled) end
                
                if data.WalkSpeed_Value and sliders["WalkSpeed"] then sliders["WalkSpeed"].set(data.WalkSpeed_Value) end
                if data.FOV_Value and sliders["Camera FOV"] then sliders["Camera FOV"].set(data.FOV_Value) end
                
                if data.Menu_Position then mainFrame.Position = UDim2.new(data.Menu_Position[1], data.Menu_Position[2], data.Menu_Position[3], data.Menu_Position[4]) end
                if data.Button_Position then toggleBtn.Position = UDim2.new(data.Button_Position[1], data.Button_Position[2], data.Button_Position[3], data.Button_Position[4]) end
                
                print("[VOLT BOLT V4] Settings loaded.")
            end
        end
    end)
end)

createButton(settingsTab, "Unload GUI", function()
    -- Turn off all toggles
    getgenv().Auto_Buy = false
    getgenv().Auto_Upgrade = false
    getgenv().Auto_Rebirth = false
    getgenv().Auto_Evolve = false
    getgenv().Auto_Ascend = false
    -- Removed others
    getgenv().Collect_Fruits = false
    getgenv().Xray_Enabled = false
    getgenv().WalkSpeed_Enabled = false
    getgenv().NoClip_Enabled = false
    getgenv().InfJump_Enabled = false
    getgenv().ESP_Enabled = false
    getgenv().ESP_Names = false
    getgenv().ESP_Boxes = false
    getgenv().ESP_Tracers = false
    getgenv().Anti_AFK = false
    
    -- Destroy GUI
    pcall(function() sg:Destroy() end)
    pcall(function() espFolder:Destroy() end)
end)

-- Game Logic for Sell Lemons
local userTycoon = nil
local function findTycoon()
    for _, v in pairs(workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:match("Tycoon%d") then
            if v:FindFirstChild("Owner") and v.Owner.Value == LocalPlayer then
                return v
            end
        end
    end
end

task.spawn(function()
    while true do
        if not userTycoon or not userTycoon.Parent then
            userTycoon = findTycoon()
        end
        task.wait(0.5)
    end
end)

-- INDEPENDENT BACKGROUND LOGIC LOOPS (each toggle runs in its own thread so they never cancel each other out)

-- Auto Buy (3 passes per frame for faster purchasing)
task.spawn(function()
    while true do
        RunService.Heartbeat:Wait()
        pcall(function()
        if getgenv().Auto_Buy and userTycoon then
            local purchases = userTycoon:FindFirstChild("Purchases")
            if purchases then
                for i = 1, 3 do
                    for _, obj in ipairs(purchases:GetDescendants()) do
                        if obj:IsA("Model") and obj:GetAttribute("Shown") == true and obj:GetAttribute("Purchased") ~= true then
                            local purchase = obj:FindFirstChild("Purchase")
                            if purchase then pcall(function() purchase:InvokeServer() end) end
                        end
                    end
                end
            end
        end
        end)
    end
end)

-- Auto Upgrade (ULTRA SPEED: 50 invokes per frame, ~3000/sec)
task.spawn(function()
    while true do
        RunService.Heartbeat:Wait()
        pcall(function()
        if getgenv().Auto_Upgrade and userTycoon then
            local purchases = userTycoon:FindFirstChild("Purchases")
            if purchases then
                for i = 1, 50 do
                    for _, obj in ipairs(purchases:GetDescendants()) do
                        if obj:IsA("RemoteFunction") and obj.Name == "Upgrade" then
                            pcall(function() obj:InvokeServer(1) end)
                        end
                    end
                end
            end
        end
        end)
    end
end)

-- Auto Rebirth (3 invokes per frame)
task.spawn(function()
    while true do
        RunService.Heartbeat:Wait()
        pcall(function()
        if getgenv().Auto_Rebirth and userTycoon then
            local remotes = userTycoon:FindFirstChild("Remotes")
            local remote = remotes and remotes:FindFirstChild("Rebirth")
            if remote then
                for i = 1, 3 do
                    pcall(function() remote:InvokeServer() end)
                end
            end
        end
        end)
    end
end)

-- Auto Evolve (3 invokes per frame)
task.spawn(function()
    while true do
        RunService.Heartbeat:Wait()
        pcall(function()
        if getgenv().Auto_Evolve and userTycoon then
            local remotes = userTycoon:FindFirstChild("Remotes")
            local remote = remotes and remotes:FindFirstChild("Evolve")
            if remote then
                for i = 1, 3 do
                    pcall(function() remote:InvokeServer() end)
                end
            end
        end
        end)
    end
end)

-- Auto Ascend (3 invokes per frame)
task.spawn(function()
    while true do
        RunService.Heartbeat:Wait()
        pcall(function()
        if getgenv().Auto_Ascend and userTycoon then
            local remotes = userTycoon:FindFirstChild("Remotes")
            local remote = remotes and remotes:FindFirstChild("Ascend")
            if remote then
                for i = 1, 3 do
                    pcall(function() remote:InvokeServer() end)
                end
            end
        end
        end)
    end
end)

-- FIX: Collect Fruits — each fireclickdetector wrapped individually so one error never stops the loop
local fruitDetectors = {}
local function checkObj(obj)
    if obj:IsA("ClickDetector") then
        local p = obj.Parent
        if p and (p.Name == "ClickPart" or p.Name == "Fruit" or (p.Parent and p.Parent.Name == "Fruit")) then
            if not table.find(fruitDetectors, obj) then
                table.insert(fruitDetectors, obj)
            end
        end
    end
end

workspace.DescendantAdded:Connect(checkObj)

task.spawn(function()
    while true do
        if getgenv().Collect_Fruits then
            -- rebuild detector list fresh each pass
            fruitDetectors = {}
            pcall(function()
                for _, v in ipairs(workspace:GetDescendants()) do
                    checkObj(v)
                end
            end)
            -- fire each detector in its own pcall so one failure never stops the rest
            for _, det in ipairs(fruitDetectors) do
                if det and det.Parent then
                    pcall(function() fireclickdetector(det) end)
                end
            end
        end
        task.wait(0.1)
    end
end)

-- Player Loop (WalkSpeed, NoClip, InfJump)
RunService.Stepped:Connect(function()
    if LocalPlayer.Character then
        if getgenv().WalkSpeed_Enabled then
            LocalPlayer.Character.Humanoid.WalkSpeed = getgenv().WalkSpeed_Value
        end
        if getgenv().NoClip_Enabled then
            for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
    end
end)

-- FIX: Camera FOV — Roblox hard-caps FieldOfView at 120.
-- For values above 120 we zoom the camera back along its own look vector to simulate wider FOV.
local BASE_FOV_CAP = 120
local fovZoomOffset = CFrame.new(0, 0, 0)
RunService.RenderStepped:Connect(function()
    if Camera then
        local fov = getgenv().FOV_Value or 70
        if fov <= BASE_FOV_CAP then
            -- normal range: just set FieldOfView directly, no zoom needed
            Camera.FieldOfView = fov
        else
            -- above 120: pin FOV at 120 and pull camera back to widen apparent view
            Camera.FieldOfView = BASE_FOV_CAP
            local zoomBack = (fov - BASE_FOV_CAP) * 0.25
            Camera.CFrame = Camera.CFrame * CFrame.new(0, 0, zoomBack)
        end
    end
end)

UserInputService.JumpRequest:Connect(function()
    if getgenv().InfJump_Enabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

-- X-ray Logic (Make walls see-through)
local wallTransparency = {}
local function isWall(part)
    if not part:IsA("BasePart") then return false end
    local name = part.Name:lower()
    if name:find("wall") or name:find("barrier") or name:find("door") or name:find("fence") then return true end
    if part.Parent and (part.Parent.Name:lower():find("wall") or part.Parent.Name:lower():find("building") or part.Parent.Name:lower():find("map")) then return true end
    if part.Size.X > 10 or part.Size.Y > 10 or part.Size.Z > 10 then return true end
    return false
end

local lastXrayState = false
task.spawn(function()
    while true do
        pcall(function()
            local currentState = getgenv().Xray_Enabled
            if currentState then
                if not lastXrayState then
                    for _, obj in ipairs(workspace:GetDescendants()) do
                        if isWall(obj) then
                            if not wallTransparency[obj] then
                                wallTransparency[obj] = obj.Transparency
                            end
                            obj.Transparency = 0.5
                        end
                    end
                    lastXrayState = true
                else
                    for _, obj in ipairs(workspace:GetDescendants()) do
                        if isWall(obj) and not wallTransparency[obj] then
                            wallTransparency[obj] = obj.Transparency
                            obj.Transparency = 0.5
                        end
                    end
                end
                task.wait(2)
            else
                if lastXrayState then
                    for obj, originalTrans in pairs(wallTransparency) do
                        if obj and obj.Parent then
                            obj.Transparency = originalTrans
                        end
                    end
                    wallTransparency = {}
                    lastXrayState = false
                end
                task.wait(0.2)
            end
        end)
    end
end)

-- Dragging Logic for Main Frame (with slider check)
local dragging, dragStart, startPos
topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = mainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

-- Dragging for Floating Toggle
local tDragging, tDragStart, tStartPos
toggleBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        tDragging = true; tDragStart = input.Position; tStartPos = toggleBtn.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if tDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - tDragStart
        toggleBtn.Position = UDim2.new(tStartPos.X.Scale, tStartPos.X.Offset + delta.X, tStartPos.Y.Scale, tStartPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then tDragging = false end
end)
