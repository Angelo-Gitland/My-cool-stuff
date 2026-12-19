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

local players, userInputService, runService, tweenService, teleportService, httpService, marketplaceService, statsService, coreGui, contentProvider, guiService, contextActionService, lighting, starterGui, avatarEditorService, assetService, starterPlayer, virtualInputManager, virtualUser, localPlayer, getMouse, v3, loader, jordiLoader2, frame, textLabel2, v6, v32, v33, f6, v38, v39, v40, v41, v42, v43, v50, v51, v52, v53, v54, v55, v56, v57, v58, v60, v61, v62, v81, v82, v83, v84, v85, v86, v87, overview, movement, players2, utility, server, v89, v90, v91, f47, v160, v241, v242, v244, v260, v265, text28, v267, v275, v279, v300, parent5, v373, v374, v375, v395, v396, v430, v863, v865

players = game:GetService("Players")

userInputService = game:GetService("UserInputService")
runService = game:GetService("RunService")
tweenService = game:GetService("TweenService")
teleportService = game:GetService("TeleportService")
httpService = game:GetService("HttpService")
marketplaceService = game:GetService("MarketplaceService")
statsService = game:GetService("Stats")
coreGui = game:GetService("CoreGui")
contentProvider = game:GetService("ContentProvider")
guiService = game:GetService("GuiService")
contextActionService = game:GetService("ContextActionService")

do
    lighting = game:GetService("Lighting")
    starterGui = game:GetService("StarterGui")
    avatarEditorService = game:GetService("AvatarEditorService")
    assetService = game:GetService("AssetService")
    starterPlayer = game:GetService("StarterPlayer")
    virtualInputManager = game:GetService("VirtualInputManager")
    virtualUser = game:GetService("VirtualUser")

    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

localPlayer = players.LocalPlayer

while not localPlayer do
    task.wait(0.1)
    localPlayer = players.LocalPlayer
end

local total = 0

while total < 20 do
    local character = localPlayer.Character

    if character and character:FindFirstChildOfClass("Humanoid")
    and character:FindFirstChild("HumanoidRootPart") then
    break
end

task.wait(0.25)
total = total + 0.25
end
end

do
    while not workspace.CurrentCamera do
        task.wait(0.1)
    end

localPlayer:WaitForChild("PlayerGui", 10)
local v1 = os.clock()
local v2 = 0

while os.clock() - v1 < 15 do
    if contentProvider.RequestQueueSize == 0 then
        v2 = v2 + 0.1

        if v2 >= 1 then
            break
        end
else
    v2 = 0
end

task.wait(0.1)
end

task.wait(1)
getMouse = localPlayer:GetMouse()

v3 = {
Fly = false, Noclip = false, InfiniteJump = false, ClickTP = false, GodMode = false, ClickTPKey = Enum.KeyCode.LeftControl, BindingClickTPKey = false, CurrentSpeed = 16, CurrentJumpPower = 50, CurrentFlySpeed = 60, SelectedPlayer = nil, HighlightEnabled = true, FriendsOnly = false, FriendsFirst = true, Spectating = false, SavedPositions = {}, Character = nil, Humanoid = nil, RootPart = nil, Minimized = false, Connections = {}, AntiAFK = true, Wide = false, Collapsed = false, Cols = 1, MenuKey = Enum.KeyCode.H, BindingKey = false, WheelKey = Enum.KeyCode.G, BindingWheelKey = false, IconsOnly = false, ShiftLockKey = nil, BindingShiftLockKey = false, WheelOpen = false, BindingToggleKey = nil, ToggleKeys = {}, PianoPlaying = false, PianoInjecting = false, PianoInjectKey = nil, PianoInjectAt = 0, PianoKeySet = nil, TeleportSide = "Back", FollowSide = "Back", FollowDistance = 6, FollowTarget = nil, PlayerKeys = {}, PlayerKeyMode = "Toggle", BindingPlayerKey = nil, UIScale = 1.3, TextBonus = 5, Boost = {}, CardHeight = 236, CardGap = 12, CardInnerGap = 4, Compact = false, Animations = true, Tooltips = true, Notifications = true, ConfirmPrompts = true, AutoRefresh = true, PlayerSort = "Name", Transparency = 0, BubbleFade = 0, Radius = "Default", EmoteConfig = {
StopWhenMoving = false, ResumeAfterMove = false, Looped = true, StopOthers = true, HighPriority = true, Speed = 1, TimePosition = 0, Weight = 1, FadeIn = 0.1, FadeOut = 0.1, }, }

v3.Loader = { Ready = false }

loader = v3.Loader
local jordiLoader = coreGui:FindFirstChild("JordiLoader")

if jordiLoader then
    jordiLoader:Destroy()
end
end

jordiLoader2 = Instance.new("ScreenGui")
jordiLoader2.Name = "JordiLoader"
jordiLoader2.ResetOnSpawn = false
jordiLoader2.IgnoreGuiInset = true
jordiLoader2.DisplayOrder = 1000
jordiLoader2.Parent = coreGui

frame = Instance.new("Frame")
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.Position = UDim2.fromScale(0.5, 0.5)
frame.Size = UDim2.fromOffset(280, 86)
frame.BackgroundColor3 = Color3.fromRGB(34, 34, 36)
frame.BorderSizePixel = 0

do
    frame.Parent = jordiLoader2

    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, 12)
    uiCorner.Parent = frame

    local uiStroke = Instance.new("UIStroke")
    uiStroke.Color = Color3.fromRGB(84, 84, 90)
    uiStroke.Thickness = 1
    uiStroke.Parent = frame

    local textLabel = Instance.new("TextLabel")
    textLabel.BackgroundTransparency = 1
    textLabel.Position = UDim2.fromOffset(16, 10)
    textLabel.Size = UDim2.new(1, -32, 0, 22)
    textLabel.Text = "JordiHUB"
    textLabel.TextColor3 = Color3.new(1, 1, 1)
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextSize = 16
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.Parent = frame
end

do
    textLabel2 = Instance.new("TextLabel")
    textLabel2.BackgroundTransparency = 1
    textLabel2.Position = UDim2.fromOffset(16, 34)
    textLabel2.Size = UDim2.new(1, -32, 0, 16)
    textLabel2.Text = "Starting..."
    textLabel2.TextColor3 = Color3.fromRGB(190, 190, 194)
    textLabel2.Font = Enum.Font.Gotham
    textLabel2.TextSize = 12
    textLabel2.TextXAlignment = Enum.TextXAlignment.Left
    textLabel2.Parent = frame

    local frame2 = Instance.new("Frame")
    frame2.Position = UDim2.new(0, 16, 0, 62)
    frame2.Size = UDim2.new(1, -32, 0, 6)
    frame2.BackgroundColor3 = Color3.fromRGB(62, 62, 66)
    frame2.BorderSizePixel = 0
    frame2.Parent = frame

    local uiCorner2 = Instance.new("UICorner")
    uiCorner2.CornerRadius = UDim.new(0, 3)
    uiCorner2.Parent = frame2

    local frame3 = Instance.new("Frame")
    frame3.Size = UDim2.new(0.02, 0, 1, 0)
    frame3.BackgroundColor3 = Color3.fromRGB(235, 235, 238)
    frame3.BorderSizePixel = 0
    frame3.Parent = frame2

    local uiCorner3 = Instance.new("UICorner")
    uiCorner3.CornerRadius = UDim.new(0, 3)
    uiCorner3.Parent = frame3

    function loader.Set(text, p1)
        if not jordiLoader2.Parent then
            return
        end

    textLabel2.Text = text
    tweenService:Create(frame3, TweenInfo.new(0.2), { Size = UDim2.new(p1, 0, 1, 0) }):Play()
    task.wait(0.05)
end

function loader.Finish()
    if loader.Ready then
        return
    end

loader.Ready = true

if jordiLoader2.Parent then
    textLabel2.Text = "Ready"
    frame3.Size = UDim2.new(1, 0, 1, 0)

    task.delay(0.4, function()
        if jordiLoader2.Parent then
            jordiLoader2:Destroy()
        end
end)
end
end
end

function loader.Wait()
    while not loader.Ready do
        task.wait(0.1)
    end
end

task.delay(30, loader.Finish)

v3.KeyChecks = {}

function v3.KeyOwner(p2, p3)
    if p2 == v3.MenuKey and p3 ~= "Menu Key" then
        return "Menu Key"
    end

if p2 == v3.ClickTPKey and p3 ~= "Click TP" then
    return "Click TP"
end

if p2 == v3.WheelKey and p3 ~= "Emote Wheel" then
    return "Emote Wheel"
end

for key, value in pairs(v3.ToggleKeys) do
    local v4 = v3.ToggleLabels[key]

    if value == p2.Name and v4 ~= p3 then
        return v4
    end
end

for index, value2 in ipairs(v3.KeyChecks) do
    local v5 = value2(p2)

    if v5 and v5 ~= p3 then
        return v5
    end
end

return nil
end

v6 = {
Sharp = { Card = 4, Button = 3, Input = 3 }, Default = { Card = 14, Button = 10, Input = 10 }, Round = { Card = 18, Button = 13, Input = 13 }, }

v3.Folders = {
Root = "JordiHUB", Settings = "JordiHUB/Settings", Emotes = "JordiHUB/Emotes", Bundles = "JordiHUB/Bundles", Piano = "JordiHUB/Piano", }

if isfolder and makefolder then
    for index2, value3 in ipairs({ "Root", "Settings", "Emotes", "Bundles", "Piano" }) do
        local v7 = value3

        pcall(function()
            if not isfolder(v3.Folders[v7]) then
                makefolder(v3.Folders[v7])
            end
    end)
end
end

function v3.Migrate(p4, p5)
    pcall(function()
        if isfile and readfile and writefile and isfile(p4) and not isfile(p5) then
            writefile(p5, readfile(p4))
        end
end)
end

local v8 = v3.Folders.Settings .. "/Settings.json"
v3.Migrate("AdminPanel_Settings.json", v8)

local function f1()
    if not writefile then
        return
    end

pcall(function()
    local compact = v3.Compact
    local animations = v3.Animations
    local tooltips = v3.Tooltips
    local confirmPrompts = v3.ConfirmPrompts
    local autoRefresh = v3.AutoRefresh
    local notifications = v3.Notifications
    local playerSort = v3.PlayerSort
    local transparency = v3.Transparency
    local radius = v3.Radius
    local friendsFirst = v3.FriendsFirst
    local highlightEnabled = v3.HighlightEnabled
    local iconsOnly = v3.IconsOnly
    local bubbleFade = v3.BubbleFade

    writefile(v8, httpService:JSONEncode({
    Compact = compact, Animations = animations, Tooltips = tooltips, ConfirmPrompts = confirmPrompts, AutoRefresh = autoRefresh, Notifications = notifications, PlayerSort = playerSort, Transparency = transparency, Radius = radius, FriendsFirst = friendsFirst, HighlightEnabled = highlightEnabled, IconsOnly = iconsOnly, BubbleFade = bubbleFade, Accent = v3.AccentRGB, MenuKey = v3.MenuKey.Name, ClickTPKey = v3.ClickTPKey.Name, Emote = v3.EmoteConfig, WheelKey = v3.WheelKey.Name, ShiftLockKey = v3.ShiftLockKey and v3.ShiftLockKey.Name or nil, TeleportSide = v3.TeleportSide, FollowSide = v3.FollowSide, FollowDistance = v3.FollowDistance, PlayerKeys = v3.PlayerKeys, PlayerKeyMode = v3.PlayerKeyMode, ToggleKeys = v3.ToggleKeys, Boost = v3.Boost, }))
end)
end

do
    local function f2()
        local v9 = readfile and isfile
        local v10

        if not v9 then
            return
        else
            local v11

            v11, v10 = pcall(function()
                if isfile(v8) then
                    return httpService:JSONDecode(readfile(v8))
                end
        end)

    if not v11 or type(v10) ~= "table" then
        return
    else
        for index3, value4 in ipairs({
        "Compact", "Animations", "Tooltips", "Notifications", "ConfirmPrompts", "AutoRefresh", "FriendsFirst", "HighlightEnabled", "IconsOnly", }) do
            if type(v10[value4]) == "boolean" then
                v3[value4] = v10[value4]
            end
    end

if type(v10.Transparency) == "number" then
    v3.Transparency = math.clamp(v10.Transparency, 0, 0.28)
end

if type(v10.BubbleFade) == "number" then
    v3.BubbleFade = math.clamp(v10.BubbleFade, 0, 1)
end

if type(v10.Accent) == "table" and #v10.Accent == 3 then
    local v12 = tonumber(v10.Accent[1])
    local v13 = tonumber(v10.Accent[2])
    local v14 = tonumber(v10.Accent[3])

    if v12 and v13 and v14 then
        v3.AccentRGB = {
        math.clamp(math.floor(v12), 0, 255), math.clamp(math.floor(v13), 0, 255), math.clamp(math.floor(v14), 0, 255), }
    end
end

if v10.PlayerSort == "Name" or v10.PlayerSort == "Distance"
or v10.PlayerSort == "Health" then
v3.PlayerSort = v10.PlayerSort
end

if type(v10.Radius) == "string" and v6[v10.Radius] then
    v3.Radius = v10.Radius
end

if type(v10.MenuKey) == "string" then
    local v15, v16 = pcall(function() return Enum.KeyCode[v10.MenuKey] end)

    if v15 and v16 and v16 ~= Enum.KeyCode.Unknown then
        v3.MenuKey = v16
    end
end

if type(v10.ClickTPKey) == "string" then
    local v17, v18 = pcall(function() return Enum.KeyCode[v10.ClickTPKey] end)

    if v17 and v18 and v18 ~= Enum.KeyCode.Unknown then
        v3.ClickTPKey = v18
    end
end

if type(v10.WheelKey) == "string" then
    local v19, v20 = pcall(function() return Enum.KeyCode[v10.WheelKey] end)

    if v19 and v20 and v20 ~= Enum.KeyCode.Unknown then
        v3.WheelKey = v20
    end
end

if type(v10.ShiftLockKey) == "string" then
    local v21, v22 = pcall(function() return Enum.KeyCode[v10.ShiftLockKey] end)

    if v21 and v22 and v22 ~= Enum.KeyCode.Unknown then
        v3.ShiftLockKey = v22
    end
end

local v23 = {
Back = true, Front = true, Left = true, Right = true, Above = true, }

if v23[v10.TeleportSide] then
    v3.TeleportSide = v10.TeleportSide
end

if v23[v10.FollowSide] then
    v3.FollowSide = v10.FollowSide
end

if type(v10.FollowDistance) == "number" then
    v3.FollowDistance = math.clamp(v10.FollowDistance, 2, 30)
end

if v10.PlayerKeyMode == "Toggle" or v10.PlayerKeyMode == "Hold" then
    v3.PlayerKeyMode = v10.PlayerKeyMode
end

if type(v10.PlayerKeys) == "table" then
    for key2, value5 in pairs(v10.PlayerKeys) do
        local v24 = value5

        if type(key2) == "string" and type(v24) == "string" then
            local v25, v26 = pcall(function() return Enum.KeyCode[v24] end)

            if v25 and v26 and v26 ~= Enum.KeyCode.Unknown then
                v3.PlayerKeys[key2] = v26.Name
            end
    end
end
end

if type(v10.ToggleKeys) == "table" then
    for index4, value6 in ipairs({ "Fly", "Noclip", "InfiniteJump" }) do
        local v27 = v10.ToggleKeys[value6]

        if type(v27) == "string" then
            local v28, v29 = pcall(function() return Enum.KeyCode[v27] end)

            if v28 and v29 and v29 ~= Enum.KeyCode.Unknown then
                v3.ToggleKeys[value6] = v29.Name
            end
    end
end
end

if type(v10.Boost) == "table" then
    for index5, value7 in ipairs({
    "Bg", "Stop3D", "Unlock", "Quality", "Potato", "Render", "FxBoost", "NoFog", "Terrain", "NoTextures", "Hud", "Accessories", }) do
        if type(v10.Boost[value7]) == "boolean" then
            v3.Boost[value7] = v10.Boost[value7]
        end
end

for key3, value8 in pairs({
BgFps = { 1, 30 }, MaxFps = { 30, 360 }, Level = { 1, 21 }, Distance = { 50, 1000 }, }) do
    local v30 = v10.Boost[key3]

    if type(v30) == "number" then
        v3.Boost[key3] = math.clamp(v30, value8[1], value8[2])
    end
end
end

if type(v10.Emote) == "table" then
    local emoteConfig = v3.EmoteConfig

    for index6, value9 in ipairs({
    "StopWhenMoving", "ResumeAfterMove", "Looped", "StopOthers", "HighPriority", }) do
        if type(v10.Emote[value9]) == "boolean" then
            emoteConfig[value9] = v10.Emote[value9]
        end
end

for key4, value10 in pairs({
Speed = { 0, 5 }, TimePosition = { 0, 1 }, Weight = { 0, 1 }, FadeIn = { 0, 2 }, FadeOut = { 0, 2 }, }) do
    local v31 = v10.Emote[key4]

    if type(v31) == "number" then
        emoteConfig[key4] = math.clamp(v31, value10[1], value10[2])
    end
end
end

return
end
end
end

f2()
v3.Loader.Set("Loading settings...", 0.1)
end

local function f3(p6, p7, p8)
    for index7, value11 in ipairs(p6) do
        if value11[2] == p7
        or type(p7) == "number" and type(value11[2]) == "number"
        and math.abs(value11[2] - p7) < 0.001 then
        return index7
    end
end

return p8 or 1
end

v32 = {}
v33 = getgenv and getgenv() or _G
local v34 = tostring(tick())
local v35 = tostring(math.random(1, 1000000))

local function f4(connect)
    table.insert(v3.Connections, connect)
    return connect
end

local v36 = v34 .. "_" .. v35

local function f5()
    return v33.AdminPanelSession == v36
end

local function f7()
    v3.Noclip = false
    v3.Fly = false

    v33.AdminPanelSession = nil

    if v3.EmoteCleanup then
        pcall(v3.EmoteCleanup)
    end

if v3.BundleCleanup then
    pcall(v3.BundleCleanup)
end

if v3.PianoCleanup then
    pcall(v3.PianoCleanup)
end

if v3.CinemaCleanup then
    pcall(v3.CinemaCleanup)
end

if v3.CameraCleanup then
    pcall(v3.CameraCleanup)
end

if v3.PlayerCenterCleanup then
    pcall(v3.PlayerCenterCleanup)
end

if v3.BoostCleanup then
    pcall(v3.BoostCleanup)
end

if v3.ShiftLockCleanup then
    pcall(v3.ShiftLockCleanup)
end

if v3.NoclipCleanup then
    pcall(v3.NoclipCleanup)
end

for index8, value12 in ipairs(v3.Connections) do
    local v37 = value12
    pcall(function() v37:Disconnect() end)
end

table.clear(v3.Connections)
f6()
local character2 = localPlayer.Character

if character2 then
    local humanoidRootPart = character2:FindFirstChild("HumanoidRootPart")
    local humanoid = character2:FindFirstChildOfClass("Humanoid")

    if humanoidRootPart then
        for index9, value13 in ipairs({ "AdminFlyForce", "AdminFlyGyro" }) do
            local findFirstChild = humanoidRootPart:FindFirstChild(value13)

            if findFirstChild then
                findFirstChild:Destroy()
            end
    end
end

if humanoid then
    humanoid.PlatformStand = false
    local currentCamera = workspace.CurrentCamera

    if currentCamera then
        currentCamera.CameraSubject = humanoid
    end
end
end

local adminPanelV60 = coreGui:FindFirstChild("AdminPanelV60")

if adminPanelV60 then
    adminPanelV60:Destroy()
end
end

do
    function f6()
        for key5 in pairs(v32) do
            if key5 and key5.Parent then
                key5.CanCollide = true
            end
    end

table.clear(v32)
end

v33.AdminPanelCleanup = nil
_G.AdminPanelCleanup = nil
local character3 = localPlayer.Character

if character3 then
    for index10, value14 in ipairs({ "Head", "Torso", "UpperTorso", "HumanoidRootPart" }) do
        local findFirstChild2 = character3:FindFirstChild(value14)

        if findFirstChild2 and findFirstChild2:IsA("BasePart") then
            findFirstChild2.CanCollide = true
        end
end

local humanoid2 = character3:FindFirstChildOfClass("Humanoid")
local currentCamera2 = workspace.CurrentCamera

if humanoid2 and currentCamera2 then
    currentCamera2.CameraSubject = humanoid2
end
end

local adminPanelV602 = coreGui:FindFirstChild("AdminPanelV60")

if adminPanelV602 then
    adminPanelV602:Destroy()
end

v33.AdminPanelSession = v36
v33.AdminPanelCleanup = f7

v38 = {
Background = Color3.fromRGB(24, 24, 26), Panel = Color3.fromRGB(34, 34, 36), Panel2 = Color3.fromRGB(27, 27, 29), Card = Color3.fromRGB(52, 52, 55), CardHover = Color3.fromRGB(68, 68, 72), Input = Color3.fromRGB(62, 62, 66), Accent = Color3.fromRGB(254, 254, 254), AccentDark = Color3.fromRGB(150, 152, 156), Green = Color3.fromRGB(240, 240, 242), Red = Color3.fromRGB(226, 92, 100), Orange = Color3.fromRGB(205, 207, 210), Text = Color3.fromRGB(255, 255, 255), SubText = Color3.fromRGB(190, 190, 194), Muted = Color3.fromRGB(135, 135, 140), Stroke = Color3.fromRGB(84, 84, 90), Switch = Color3.fromRGB(90, 90, 96), WhiteKey = Color3.fromRGB(236, 238, 245), BlackKey = Color3.fromRGB(19, 20, 27), NoteWhite = Color3.fromRGB(185, 187, 191), NoteBlack = Color3.fromRGB(230, 230, 233), KeyActive = Color3.fromRGB(235, 235, 238), }

v38.Border = v38.Stroke

if v3.AccentRGB then
    local color = Color3.fromRGB(v3.AccentRGB[1], v3.AccentRGB[2], v3.AccentRGB[3])

    if color ~= v38.Accent then
        v38.Accent = color
        v38.AccentDark = color:Lerp(Color3.new(0, 0, 0), 0.25)
        v38.KeyActive = color
        v38.NoteWhite = color
        v38.NoteBlack = color:Lerp(Color3.new(1, 1, 1), 0.2)
    end
end
end

v39 = {
Overview = "▣", Movement = "↕", Players = "♟", Utility = "▤", Server = "◉", Boost = "▲", Emotes = "♪", Piano = "♫", Settings = "⚙", }

local function f8(character4)
    v3.Character = character4
    v3.Humanoid = character4 and character4:FindFirstChildOfClass("Humanoid")
    v3.RootPart = character4 and character4:FindFirstChild("HumanoidRootPart")

    if v3.Humanoid then
        v3.Humanoid.WalkSpeed = v3.CurrentSpeed
        v3.Humanoid.JumpPower = v3.CurrentJumpPower
        v3.Humanoid.JumpHeight = v3.CurrentJumpPower / 7.2

        v3.Humanoid.Died:Connect(function()
            v3.Noclip = false
            f6()

            if v3.SetNoclipToggle then
                v3.SetNoclipToggle(false, false)
            end
    end)

if v3.GodMode then
    v3.Humanoid.MaxHealth = math.huge
    v3.Humanoid.Health = math.huge
end
end

if v3.OnCharacterChanged then
    task.defer(v3.OnCharacterChanged)
end
end

f8(localPlayer.Character)

v40 = { Card = 14, Button = 10, Input = 10 }
v41 = setmetatable({}, { __mode = "k" })
v42 = setmetatable({}, { __mode = "k" })
v43 = setmetatable({}, { __mode = "k" })

local function f9(bubbleLabel, p9)
    local v44 = type(p9) == "string" and p9 or nil

    local uiCorner4 = Instance.new("UICorner")
    uiCorner4.CornerRadius = UDim.new(0, v44 and v40[v44] or p9 or v40.Button)
    uiCorner4.Parent = bubbleLabel

    if v44 then
        v41[uiCorner4] = v44
    end

return uiCorner4
end

local v45

local function f10(p10, index11, p11)
    local instance = Instance.new(p10)

    for key6, value15 in pairs(index11 or {}) do
        instance[key6] = value15
    end

if index11 and index11.TextSize then
    instance.TextSize = index11.TextSize + (v3.TextBonus or 1)
end

if index11 and index11.Font then
    local regular = v45[index11.Font.Name] or Enum.FontWeight.Regular

    instance.FontFace = Font.new(
    "rbxasset://fonts/families/Montserrat.json", regular, Enum.FontStyle.Normal
    )
end

if p11 then
    instance.Parent = p11
end

return instance
end

v45 = {
Gotham = Enum.FontWeight.Regular, GothamMedium = Enum.FontWeight.Medium, GothamSemibold = Enum.FontWeight.SemiBold, GothamBold = Enum.FontWeight.Bold, Oswald = Enum.FontWeight.Bold, }

local function f11(p12)
    if not p12 then
        return false
    else
        local v46, v47 = pcall(function() return localPlayer:IsFriendsWith(p12.UserId) end)
        return v46 and v47 or false
    end
end

local function f12(p13, p14, p15)
    return tweenService:Create(p13, TweenInfo.new(
    v3.Animations and (p14 or 0.15) or 0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
    ), p15)
end

local function f13(parent, p16, p17, p18, p19)
    local uiPadding = Instance.new("UIPadding")
    uiPadding.PaddingLeft = UDim.new(0, p16 or 0)
    uiPadding.PaddingRight = UDim.new(0, p17 or 0)
    uiPadding.PaddingTop = UDim.new(0, p18 or 0)
    uiPadding.PaddingBottom = UDim.new(0, p19 or 0)
    uiPadding.Parent = parent

    return uiPadding
end

local function f14(parent2, p20, p21, p22)
    local uiStroke2 = Instance.new("UIStroke")
    uiStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    uiStroke2.Color = p20 or v38.Border
    uiStroke2.Thickness = p21 or 1
    uiStroke2.Transparency = 1
    uiStroke2.Enabled = false
    uiStroke2.Parent = parent2

    return uiStroke2
end

local function f15(p23, cardInnerGap, horizontal)
    return f10("UIListLayout", {
    Padding = UDim.new(0, cardInnerGap or 6), SortOrder = Enum.SortOrder.LayoutOrder, FillDirection = horizontal or Enum.FillDirection.Vertical, }, p23)
end

local f16

local function f17(p24)
    local v48 = f16(p24)
    return v48 and v48:FindFirstChild("HumanoidRootPart")
end

function f16(p25)
    return p25 and p25.Character
end

local function f18(p26)
    if not p26 then
        return "--"
    end

if p26 > 100000 then
    return "∞"
end

return tostring(math.max(0, math.floor(p26)))
end

local function f19(p27)
    local v49 = f16(p27)
    return v49 and v49:FindFirstChildOfClass("Humanoid")
end

local function f20(p28)
    if p28 >= 3600 then
        return string.format("%dh %02dm", math.floor(p28 / 3600), math.floor(p28 % 3600 / 60))
    end

if p28 >= 60 then
    return string.format("%dm", math.floor(p28 / 60))
end

return string.format("%ds", p28)
end

local function f21()
end

local function f22()
end

local function f23()
    if not v3.RootPart then
        return
    end

v3.Waypoint = v3.RootPart.CFrame
end

local function f24()
end

v50 = { Smoothing = 10, Velocity = Vector3.zero }

function v50.Ensure(p29)
    local adminFlyForce = p29:FindFirstChild("AdminFlyForce")

    if not adminFlyForce then
        adminFlyForce = Instance.new("BodyVelocity")
        adminFlyForce.Name = "AdminFlyForce"
        adminFlyForce.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
        adminFlyForce.P = 10000
        adminFlyForce.Velocity = Vector3.zero
        adminFlyForce.Parent = p29
    end

local adminFlyGyro = p29:FindFirstChild("AdminFlyGyro")

if not adminFlyGyro then
    adminFlyGyro = Instance.new("BodyGyro")
    adminFlyGyro.Name = "AdminFlyGyro"
    adminFlyGyro.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
    adminFlyGyro.P = 6000
    adminFlyGyro.D = 600
    adminFlyGyro.CFrame = p29.CFrame
    adminFlyGyro.Parent = p29
end

return adminFlyForce, adminFlyGyro
end

function v50.Remove(p30)
    if not p30 then
        return
    end

for index12, value16 in ipairs({ "AdminFlyForce", "AdminFlyGyro" }) do
    local findFirstChild3 = p30:FindFirstChild(value16)

    if findFirstChild3 then
        findFirstChild3:Destroy()
    end
end
end

v51 = f10("ScreenGui", {
Name = "AdminPanelV60", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, Enabled = false, }, coreGui)

v52 = f10("UIScale", {}, v51)
v53 = {}
v54 = {}

v55 = f10("Frame", {
Name = "Main", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(820, 580), Position = UDim2.fromOffset(410, 300), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = true, ClipsDescendants = true, }, v51)

f10("UIGradient", {
Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(38, 38, 40), Color3.fromRGB(24, 24, 26)), }, v55)

v56 = f10("UIScale", {}, v55)
f9(v55, 10)
f14(v55, v38.Accent, 1, 0.2)

do
    table.insert(v54, v55)

    v57 = f10("Frame", {
    Name = "TitleBar", Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = v38.Panel, BorderSizePixel = 0, }, v55)

    f9(v57, 10)

    table.insert(v54, v57)

    table.insert(v54, f10("Frame", {
    Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 1, -12), BackgroundColor3 = v38.Panel, BorderSizePixel = 0, }, v57))

    f10("Frame", {
    Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = v38.Border, BorderSizePixel = 0, }, v57)

    f9(f10("Frame", {
    Size = UDim2.fromOffset(8, 8), Position = UDim2.new(0, 16, 0.5, -4), BackgroundColor3 = v38.Accent, BorderSizePixel = 0, }, v57), 4)

    f10("TextLabel", {
    Size = UDim2.new(0, 160, 1, 0), Position = UDim2.new(0, 32, 0, 0), BackgroundTransparency = 1, Text = "JordiHUB", TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, }, v57)

    v58 = f10("TextLabel", {
    AnchorPoint = Vector2.new(1, 0), Size = UDim2.new(0, 170, 1, 0), Position = UDim2.new(1, -112, 0, 0), BackgroundTransparency = 1, Text = "Press H to hide", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, }, v57)

    local function f25(text2, p31, backgroundColor3, backgroundTransparency)
        local v59 = f10("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(28, 28), Position = UDim2.new(1, p31, 0.5, 0), BackgroundColor3 = backgroundColor3, BackgroundTransparency = 1, Text = text2, TextColor3 = v38.SubText, Font = Enum.Font.GothamBold, TextSize = 16, AutoButtonColor = false, }, v57)

        f9(v59, "Button")

        v59.MouseEnter:Connect(function()
            f12(v59, 0.12, {
            BackgroundTransparency = backgroundTransparency, TextColor3 = Color3.new(1, 1, 1), }):Play()
        end)

    v59.MouseLeave:Connect(function()
        f12(v59, 0.12, { BackgroundTransparency = 1, TextColor3 = v38.SubText }):Play()
    end)

return v59
end

v60 = f25("−", -74, Color3.new(1, 1, 1), 0.88)
v3.FullscreenButton = f25("□", -42, Color3.new(1, 1, 1), 0.88)
v61 = f25("×", -10, v38.Red, 0.1)
end

v3.BubbleW = 44
v3.BubbleH = 44

v62 = f10("TextButton", {
Name = "Bubble", AnchorPoint = Vector2.new(1, 1), Size = UDim2.fromOffset(v3.BubbleW, v3.BubbleH), Position = UDim2.fromOffset(800, 600), BackgroundColor3 = v38.Panel, BackgroundTransparency = 0.05, Text = "", AutoButtonColor = false, Visible = false, ZIndex = 300, }, v51)

f9(v62, 22)
f14(v62, v38.Accent, 1, 0.5)
local v63 = f10("UIScale", { Scale = 0 }, v62)

do
    v3.BubbleLabel = f10("TextLabel", {
    AnchorPoint = Vector2.new(1, 0.5), AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 26), BackgroundColor3 = v38.Panel, BackgroundTransparency = 0.05, Text = "JordiHUB", TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 11, Visible = false, ZIndex = 300, }, v51)

    f9(v3.BubbleLabel, 13)
    f13(v3.BubbleLabel, 10, 10, 0, 0)

    v3.BubbleArrow = f10("TextButton", {
    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextScaled = true, AutoButtonColor = false, ZIndex = 302, }, v62)

    f13(v3.BubbleArrow, 6, 6, 12, 12)
    f10("UITextSizeConstraint", { MaxTextSize = 18, MinTextSize = 8 }, v3.BubbleArrow)

    local v64 = {
    LeftControl = "LCtrl", RightControl = "RCtrl", LeftShift = "LShift", RightShift = "RShift", LeftAlt = "LAlt", RightAlt = "RAlt", Backspace = "Bksp", Return = "Enter", Escape = "Esc", Insert = "Ins", Delete = "Del", PageUp = "PgUp", PageDown = "PgDn", CapsLock = "Caps", One = "1", Two = "2", Three = "3", Four = "4", Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9", Zero = "0", }

    function v3.UpdateBubbleKey()
        local name = v3.MenuKey.Name
        local v65 = v64[name]

        local bubbleArrow = v3.BubbleArrow
        bubbleArrow.Text = v65 or name
    end

v3.UpdateBubbleKey()

function v3.ApplyBubbleFade()
    local bubbleFade2 = v3.BubbleFade or 0
    v62.BackgroundTransparency = 0.05 + 0.95 * bubbleFade2
    v3.BubbleArrow.TextTransparency = bubbleFade2
end

v3.ApplyBubbleFade()
end

local function f26()
    local currentCamera3 = workspace.CurrentCamera
    local viewportSize = currentCamera3 and currentCamera3.ViewportSize or Vector2.new(800, 600)
    local scale = v52.Scale
    return viewportSize.X / scale, viewportSize.Y / scale
end

function v3.PlaceBubble()
    local v66, v67 = f26()
    v62.Position = UDim2.fromOffset(v66 - 16, v67 - 16)

    v3.BubbleLabel.Position = UDim2.fromOffset(
    v66 - 16 - v3.BubbleW - 6, v67 - 16 - v3.BubbleH / 2
    )

    if v3.BubbleMenu then
        v3.BubbleMenu.Position = UDim2.fromOffset(v66 - 16, v67 - 16 - v3.BubbleH - 6)
    end
end

function v3.RefreshBubble()
    if v3.Minimized or v3.HudOn == true then
        v3.PlaceBubble()
        v3.BubbleLabel.Visible = v3.HudOn == true

        if not v62.Visible then
            v62.Visible = true
            v63.Scale = 0
        end

    f12(v63, 0.18, { Scale = 1 }):Play()
else
    if v3.SetBubbleMenu then
        v3.SetBubbleMenu(false)
    end

v3.BubbleLabel.Visible = false
f12(v63, 0.12, { Scale = 0 }):Play()

task.delay(0.12, function()
    if not (v3.Minimized or v3.HudOn) then
        v62.Visible = false
    end
end)
end
end

local function f27(offset, offset2, index13, index14, p32)
    local v68, v69 = f26()
    local v70, v71, v72, v73

    if p32 then
        v71 = v68 - index13 / 2 - 10
        v73 = index14 / 2 + 10
        v70 = index13 / 2 + 10
        v72 = v69 - index14 / 2 - 10
    else
        v70 = 100 - index13 / 2
        v71 = v68 + index13 / 2 - 100
        v72 = v69 - 44 + index14 / 2
        v73 = index14 / 2
    end

return math.clamp(offset, math.min(v70, v71), math.max(v70, v71)), math.clamp(offset2, math.min(v73, v72), math.max(v73, v72))
end

local function f28(p33, p34, p35, p36)
    local v74 = false
    local v75 = false
    local offset3 = nil
    local v76 = nil
    local vector

    f4(p33.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

local connect2

if v3.Fullscreen and not p35 then
    return
else
    v74 = true
    v75 = false
    vector = Vector2.new(input.Position.X, input.Position.Y)
    local offset4 = p34.Position.Y.Offset
    offset3 = p34.Position.X.Offset
    v76 = offset4

    connect2 = nil

    connect2 = input.Changed:Connect(function()
        if input.UserInputState == Enum.UserInputState.End then
        connect2:Disconnect()
        v74 = false

        if not v75 and p36 then
            p36()
        end
end
end)

return
end
end))

f4(userInputService.InputChanged:Connect(function(input2)
    if not v74 then
        return
    end

if input2.UserInputType ~= Enum.UserInputType.MouseMovement
and input2.UserInputType ~= Enum.UserInputType.Touch then
return
else
    local v77 = not v75
    local v78 = Vector2.new(input2.Position.X, input2.Position.Y) - vector

    if v77 and v78.Magnitude < 6 then
        return
    else
        v75 = true
        local scale2 = v52.Scale

        local v79, v80 = f27(
        offset3 + v78.X / scale2, v76 + v78.Y / scale2, p34.Size.X.Offset, p34.Size.Y.Offset, p35
        )

        p34.Position = UDim2.fromOffset(v79, v80)
        return
    end
end
end))
end

v81 = f10("Frame", {
Name = "Sidebar", Position = UDim2.new(0, 0, 0, 40), Size = UDim2.new(0, 156, 1, -40), BackgroundColor3 = v38.Panel, BorderSizePixel = 0, }, v55)

f9(v81, 10)

table.insert(v54, v81)

table.insert(v54, f10("Frame", {
Size = UDim2.new(1, 0, 0, 12), BackgroundColor3 = v38.Panel, BorderSizePixel = 0, }, v81))

table.insert(v54, f10("Frame", {
Size = UDim2.new(0, 12, 1, 0), Position = UDim2.new(1, -12, 0, 0), BackgroundColor3 = v38.Panel, BorderSizePixel = 0, }, v81))

f10("Frame", {
Size = UDim2.new(0, 1, 1, 0), Position = UDim2.new(1, -1, 0, 0), BackgroundColor3 = v38.Border, BorderSizePixel = 0, }, v81)

v82 = f10("Frame", {
Position = UDim2.new(0, 8, 0, 12), Size = UDim2.new(1, -16, 1, -72), BackgroundTransparency = 1, }, v81)

f15(v82, 2)

f10("Frame", {
Position = UDim2.new(0, 14, 1, -58), Size = UDim2.new(1, -28, 0, 1), BackgroundColor3 = v38.Border, BorderSizePixel = 0, }, v81)

v83 = f10("Frame", {
Position = UDim2.new(0, 8, 1, -46), Size = UDim2.new(1, -16, 0, 34), BackgroundTransparency = 1, }, v81)

v84 = f10("Frame", {
Name = "Content", Position = UDim2.new(0, 156, 0, 40), Size = UDim2.new(1, -156, 1, -40), BackgroundTransparency = 1, }, v55)

f13(v84, 14, 8, 14, 12)

do
    v85 = f10("Frame", {
    Name = "PagesHolder", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true, }, v84)

    v86 = f10("Frame", {
    Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = v38.Background, BackgroundTransparency = 1, BorderSizePixel = 0, Active = false, ZIndex = 50, }, v85)

    v87 = {}

    local function f29(key7, p37)
        local v88

        if p37 then
            v88 = f10("Frame", {
            Name = key7 .. "Page", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, }, v85)
        else
            v88 = f10("ScrollingFrame", {
            Name = key7 .. "Page", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = v38.Border, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false, }, v85)

            f13(v88, 0, 8, 0, 6)
            f15(v88, 10)
        end

    v87[key7] = v88
    return v88
end

overview = f29("Overview")
movement = f29("Movement")
players2 = f29("Players")
utility = f29("Utility")
server = f29("Server")
v89 = f29("Emotes", true)

f29("Piano", true)
f29("Boost")

v90 = f29("Settings")
end

do
    v91 = overview

    local v92 = f10("Frame", {
    Size = UDim2.new(0, 280, 1, -20), Position = UDim2.new(0.5, -140, 0, 8), BackgroundTransparency = 1, ZIndex = 500, }, v51)

    f10("UIListLayout", {
    Padding = UDim.new(0, 4), HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Top, }, v92)

    function f21(text3)
        if v3.Notifications == false then
            return
        end

    local v93 = f10(
    "Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, ZIndex = 501 }, v92
    )

    local v94 = f10("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 0, -14), BackgroundColor3 = v38.Card, BackgroundTransparency = 1, Text = text3, TextColor3 = v38.Text, TextTransparency = 1, Font = Enum.Font.GothamSemibold, TextSize = 12, TextWrapped = true, ZIndex = 501, }, v93)

    f9(v94, "Card")
    local v95 = f14(v94, v38.Accent, 1, 1)

    f12(v94, 0.2, {
    Position = UDim2.new(0, 0, 0, 0), TextTransparency = 0, BackgroundTransparency = 0.02, }):Play()

    f12(v95, 0.2, { Transparency = 0.45 }):Play()

    task.delay(2.5, function()
        if v93 and v93.Parent then
            local v96 = f12(v94, 0.2, {
            Position = UDim2.new(0, 0, 0, -10), TextTransparency = 1, BackgroundTransparency = 1, })

            f12(v95, 0.2, { Transparency = 1 }):Play()

            v96:Play()
            v96.Completed:Wait()

            if v93 then
                v93:Destroy()
            end
    end
end)
end
end

local v97 = setmetatable({}, { __mode = "k" })

local function f30(p38, p39)
    p38:SetAttribute("Base", p39)

    p38.MouseEnter:Connect(function()
        f12(p38, 0.12, {
        BackgroundColor3 = (p38:GetAttribute("Base") or p39):Lerp(Color3.new(1, 1, 1), 0.08), }):Play()
    end)

p38.MouseLeave:Connect(function()
    f12(p38, 0.12, { BackgroundColor3 = p38:GetAttribute("Base") or p39 }):Play()
end)

local textColor3, f31, f32

if p38:IsA("TextButton") then
    textColor3 = nil

    function f31(index15)
        return index15.R * 0.299 + index15.G * 0.587 + index15.B * 0.114
    end

function f32(p40, p41)
    if f31(p40) > 0.6 then
        if f31(p41) > 0.45 then
            return Color3.fromRGB(24, 24, 26)
        end

    return p41
end

if f31(p41) < 0.45 then
    return Color3.new(1, 1, 1)
end

return p41
end

local function f33()
    if not textColor3 then
        return
    else
        local v98 = textColor3
        textColor3 = nil
        local base = p38:GetAttribute("Base") or p39
        f12(p38, 0.12, { BackgroundColor3 = base, TextColor3 = f32(base, v98) }):Play()
        return
    end
end

p38.MouseButton1Down:Connect(function()
    if p38.Text == "" then
        return
    end

textColor3 = p38.TextColor3

f12(p38, 0.06, {
BackgroundColor3 = Color3.new(1, 1, 1), TextColor3 = Color3.fromRGB(24, 24, 26), }):Play()
end)

p38.MouseButton1Up:Connect(f33)
p38.MouseLeave:Connect(f33)
end
end

local function f34(key8)
    v97[key8] = (v97[key8] or 0) + 1
    return v97[key8]
end

local udim = UDim2.fromOffset(0, 0)

local function f35(p42)
    if typeof(p42) == "Color3" then
        return p42, Color3.new(1, 1, 1), false
    elseif p42 == "primary" then
        return v38.Accent, Color3.fromRGB(24, 24, 26), false
    elseif p42 == "danger" then
        return v38.Red, Color3.new(1, 1, 1), false
    else
        if p42 == "success" then
            return v38.Green, Color3.fromRGB(20, 20, 24), false
        end

    return v38.Input, v38.Text, true
end
end

local v99 = f10("TextLabel", {
Name = "Tooltip", AutomaticSize = Enum.AutomaticSize.XY, Size = udim, BackgroundColor3 = v38.Panel, BackgroundTransparency = 1, Text = "", TextColor3 = v38.Text, TextTransparency = 1, Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true, Visible = false, ZIndex = 600, }, v51)

local function f36(p43, p44, p45)
    local v100 = f10("Frame", {
    AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 0, 18), BackgroundColor3 = p45, BackgroundTransparency = 0.86, BorderSizePixel = 0, }, p43)

    f9(v100, 9)
    f13(v100, 7, 8, 0, 0)

    f10("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, }, v100)

    local v101 = f10("Frame", {
    Size = UDim2.fromOffset(6, 6), BackgroundColor3 = p45, BorderSizePixel = 0, LayoutOrder = 1, }, v100)

    f9(v101, 3)

    local v102 = f10("TextLabel", {
    AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), BackgroundTransparency = 1, Text = p44, TextColor3 = p45, Font = Enum.Font.GothamBold, TextSize = 9, LayoutOrder = 2, }, v100)

    local v103 = p44
    local v104 = p45

    return v100, function(text4, p46)
        if text4 == v103 and p46 == v104 then
            return
        end

    v103 = text4
    v104 = p46
    v102.Text = text4

    f12(v100, 0.15, { BackgroundColor3 = p46 }):Play()
    f12(v101, 0.15, { BackgroundColor3 = p46 }):Play()
    f12(v102, 0.15, { TextColor3 = p46 }):Play()
end
end

f10("UISizeConstraint", { MaxSize = Vector2.new(230, math.huge) }, v99)
f13(v99, 8, 8, 5, 5)
f9(v99, "Input")

local function f37(p47)
    return f10("Frame", {
    Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = v38.Border, BackgroundTransparency = 0.45, BorderSizePixel = 0, LayoutOrder = f34(p47), }, p47)
end

local v105 = f14(v99, v38.Border, 1, 1)
local count = 0

local function f38()
    count = count + 1
    local v106 = count

    f12(v99, 0.12, { BackgroundTransparency = 1, TextTransparency = 1 }):Play()
    f12(v105, 0.12, { Transparency = 1 }):Play()

    task.delay(0.13, function()
        if v106 == count and v99.Parent then
            v99.Visible = false
        end
end)
end

local function f39(p48, text5, text6)
    local v107 = f10("Frame", {
    Size = UDim2.new(0, 100, 0, 64), BackgroundColor3 = v38.Card, BorderSizePixel = 0, LayoutOrder = f34(p48), }, p48)

    f9(v107, "Card")
    f14(v107, v38.Accent, 1, 0.2)

    f10("TextLabel", {
    Size = UDim2.new(1, -24, 0, 14), Position = UDim2.new(0, 12, 0, 10), BackgroundTransparency = 1, Text = text5, TextColor3 = v38.Muted, Font = Enum.Font.GothamSemibold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, }, v107)

    return f10("TextLabel", {
    Size = UDim2.new(1, -24, 0, 26), Position = UDim2.new(0, 12, 0, 28), BackgroundTransparency = 1, Text = text6, TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Left, }, v107)
end

local function f40(settingsButton, name2)
    if not name2 or name2 == "" then
        return
    end

settingsButton.MouseEnter:Connect(function()
    count = count + 1
    local v108 = count

    task.delay(0.5, function()
        if v108 ~= count or not v3.Tooltips or v3.Minimized or not settingsButton.Parent then
            return
        end

    v99.Text = name2
    v99.Visible = true

    runService.Heartbeat:Wait()

    if v108 ~= count or not settingsButton.Parent then
        return
    else
        local scale3 = v52.Scale
        local v109, v110 = f26()
        local v111 = v99.AbsoluteSize.X / scale3
        local v112 = v99.AbsoluteSize.Y / scale3
        local v113 = settingsButton.AbsolutePosition.X / scale3

        local v114 = (settingsButton.AbsolutePosition.Y + settingsButton.AbsoluteSize.Y)
        / scale3
        + 4

        if v114 + v112 > v110 - 4 then
            v114 = settingsButton.AbsolutePosition.Y / scale3 - v112 - 4
        end

    local v115 = math.clamp(v113, 4, math.max(4, v109 - v111 - 4))
    v99.Position = UDim2.fromOffset(v115, v114)

    f12(v99, 0.15, { BackgroundTransparency = 0.03, TextTransparency = 0 }):Play()
    f12(v105, 0.15, { Transparency = 0.2 }):Play()

    return
end
end)
end)

settingsButton.MouseLeave:Connect(f38)
end

local function f41(p49, text7)
    return f10("TextLabel", {
    Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = text7, TextColor3 = v38.SubText, Font = Enum.Font.GothamSemibold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = f34(p49), }, p49)
end

local function f42(overview2, p50, p51, p52)
    local v116 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = f34(overview2), }, overview2)

    local udim2 = UDim2.fromOffset(10, 10)

    local v117 = f10(
    "UIGridLayout", { SortOrder = Enum.SortOrder.LayoutOrder, CellPadding = udim2 }, v116
    )

    local function f43()
        local wide = v3.Wide and p51 or p52
        v117.CellSize = UDim2.new(1 / wide, -math.ceil(10 * (wide - 1) / wide), 0, p50)
    end

table.insert(v53, f43)
f43()
return v116
end

local function f44(p53, text8, text9)
    local v118 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 46), BackgroundTransparency = 1, LayoutOrder = f34(p53), }, p53)

    f10("TextLabel", {
    Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = text8, TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 21, TextXAlignment = Enum.TextXAlignment.Left, }, v118)

    f10("TextLabel", {
    Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 0, 28), BackgroundTransparency = 1, Text = text9, TextColor3 = v38.SubText, Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, }, v118)

    return v118
end

local function f45(p54, text10, p55)
    local v119 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, LayoutOrder = f34(p54), }, p54)

    f10("TextLabel", {
    Size = UDim2.new(0.42, 0, 1, 0), BackgroundTransparency = 1, Text = text10, TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v119)

    return f10("TextLabel", {
    Size = UDim2.new(0.58, 0, 1, 0), Position = UDim2.new(0.42, 0, 0, 0), BackgroundTransparency = 1, Text = p55 or "--", TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Right, }, v119)
end

local function f46(p56, text11, p57)
    return f10("TextLabel", {
    Size = UDim2.new(1, 0, 0, p57 or 26), BackgroundTransparency = 1, Text = text11, TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 10, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = f34(p56), }, p56)
end

local function f48(overview3, p58, p59, p60)
    local v120 = p60
    v120 = v120 or 0.5

    local v121 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = f34(overview3), }, overview3)

    local v122 = f15(v121, 10, Enum.FillDirection.Horizontal)
    local v123 = f47(v121, p58)
    local v124 = f47(v121, p59)
    local v125 = math.ceil(5)

    local function f49()
        if v3.Wide then
            v122.FillDirection = Enum.FillDirection.Horizontal
            v123.Size = UDim2.new(v120, -v125, 0, 0)
            v124.Size = UDim2.new(1 - v120, -v125, 0, 0)
        else
            v122.FillDirection = Enum.FillDirection.Vertical
            v123.Size = UDim2.new(1, 0, 0, 0)
            v124.Size = UDim2.new(1, 0, 0, 0)
        end
end

table.insert(v53, f49)
f49()
return v123, v124
end

function f47(p61, p62)
    local v126 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = v38.Card, BorderSizePixel = 0, LayoutOrder = f34(p61), }, p61)

    f9(v126, "Card")
    f14(v126, v38.Accent, 1, 0.2)
    v43[f13(v126, 10, 10, 10, 10)] = 10
    v42[f15(v126, 6)] = 6

    if p62 then
        f10("TextLabel", {
        Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = p62, TextColor3 = v38.SubText, Font = Enum.Font.GothamSemibold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = f34(v126), }, v126)
    end

return v126
end

local function f50(p63, p64, p65, p66, p67, p68)
    local v127 = p65 or false

    local v128 = f10("TextButton", {
    Size = UDim2.new(1, 0, 0, p67 and 42 or 30), BackgroundColor3 = v38.CardHover, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = f34(p63), }, p63)

    f9(v128, "Button")

    f10("TextLabel", {
    Size = UDim2.new(1, -100, 0, 16), Position = UDim2.new(0, 6, 0, p67 and 5 or 7), BackgroundTransparency = 1, Text = p64, TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v128)

    if p67 then
        f10("TextLabel", {
        Size = UDim2.new(1, -100, 0, 14), Position = UDim2.new(0, 6, 0, 22), BackgroundTransparency = 1, Text = p67, TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v128)
    end

local vector2 = Vector2.new(1, 0.5)
local udim3 = UDim2.fromOffset(28, 14)
local udim4 = UDim2.new(1, -52, 0.5, 0)
local v129 = v127

local v130 = f10("TextLabel", {
AnchorPoint = vector2, Size = udim3, Position = udim4, BackgroundTransparency = 1, Text = v127 and "ON" or "OFF", TextColor3 = v129 and v38.Green or v38.Muted, Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Right, }, v128)

local v131 = f10("Frame", {
AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(34, 18), Position = UDim2.new(1, -10, 0.5, 0), BackgroundColor3 = v127 and v38.Accent or v38.Switch, BorderSizePixel = 0, }, v128)

f9(v131, 9)

local v132 = f10("Frame", {
AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(12, 12), Position = v127 and UDim2.new(1, -15, 0.5, 0) or UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, }, v131)

f9(v132, 6)

local function f51(p69, p70)
    v127 = p69
    v130.Text = v127 and "ON" or "OFF"

    f12(v130, 0.18, { TextColor3 = v127 and v38.Green or v38.Muted }):Play()
    f12(v131, 0.18, { BackgroundColor3 = v127 and v38.Accent or v38.Switch }):Play()

    f12(v132, 0.18, {
    Position = v127 and UDim2.new(1, -15, 0.5, 0) or UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = v127 and Color3.fromRGB(24, 24, 26) or Color3.new(1, 1, 1), }):Play()

    if p70 ~= false and p66 then
        p66(v127)
    end
end

v132.BackgroundColor3 = v127 and Color3.fromRGB(24, 24, 26) or Color3.new(1, 1, 1)

v128.MouseEnter:Connect(function() f12(v128, 0.12, { BackgroundTransparency = 0.6 }):Play() end)
v128.MouseLeave:Connect(function() f12(v128, 0.12, { BackgroundTransparency = 1 }):Play() end)

v128.MouseButton1Click:Connect(function()
    f51(not v127)
    f21(p64 .. (v127 and " enabled" or " disabled"))
end)

f40(v128, p68)
return v128, f51
end

local function f52(settingsButton2, p71)
    local v133, textColor32, v134 = f35(p71)

    settingsButton2.BackgroundColor3 = v133
    settingsButton2.TextColor3 = textColor32

    f9(settingsButton2, "Button")
    f14(settingsButton2, v38.Border, 1, v134 and 0.35 or 1)
    f30(settingsButton2, v133)
end

local function f53(settingsButton3, friendsOnly)
    local v135, textColor33, v136 = f35(friendsOnly)
    settingsButton3:SetAttribute("Base", v135)
    f12(settingsButton3, 0.15, { BackgroundColor3 = v135, TextColor3 = textColor33 }):Play()
    local uiStroke3 = settingsButton3:FindFirstChildOfClass("UIStroke")

    if uiStroke3 and not settingsButton3:GetAttribute("KeepBorder") then
        f12(uiStroke3, 0.15, { Transparency = v136 and 0.35 or 1 }):Play()
    end
end

local function f54(p72, p73, p74)
    local v137 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, p73), BackgroundTransparency = 1, LayoutOrder = f34(p72), }, p72)

    f15(v137, 6, Enum.FillDirection.Horizontal)
    local v138 = #p74
    local v139 = {}

    for index16, value17 in ipairs(p74) do
        local v140 = f10("TextButton", {
        Size = UDim2.new(1 / v138, -math.ceil(6 * (v138 - 1) / v138), 1, 0), Text = value17[1], Font = Enum.Font.GothamSemibold, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false, LayoutOrder = index16, }, v137)

        f52(v140, value17[2])
        f40(v140, value17[4])

        if value17[3] then
            v140.MouseButton1Click:Connect(value17[3])
        end

    v139[index16] = v140
end

return v139
end

local function f55(p75, text12, p76, p77, p78, p79)
    local v141 = f10("TextButton", {
    Size = UDim2.new(1, 0, 0, p78 or 30), Text = text12, Font = Enum.Font.GothamSemibold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false, LayoutOrder = f34(p75), }, p75)

    f52(v141, p76)
    f40(v141, p79)

    if p77 then
        v141.MouseButton1Click:Connect(p77)
    end

return v141
end

v3.ToggleSetters = {}
v3.ToggleTiles = {}
v3.ToggleApply = {}
v3.ToggleKeyButtons = {}
v3.ToggleLabels = { Fly = "Fly", Noclip = "Noclip", InfiniteJump = "Infinite Jump" }

function v3.ToggleKeyText(key9)
    if v3.BindingToggleKey == key9 then
        return "Press a key..."
    else
        local v142 = v3.ToggleKeys[key9]
        return v142 and "Key: " .. v142 or "Key: None"
    end
end

function v3.RefreshToggleKeys()
    for key10, value18 in pairs(v3.ToggleKeyButtons) do
        value18.Text = v3.ToggleKeyText(key10)
    end
end

function v3.AttachToggleKey(p80, key11, p81)
    v3.ToggleSetters[key11] = p81
    v3.ToggleTiles[key11] = p80

    local v143 = f10("TextButton", {
    AnchorPoint = Vector2.new(1, 1), Size = UDim2.fromOffset(96, 20), Position = UDim2.new(1, -10, 1, -8), Text = v3.ToggleKeyText(key11), Font = Enum.Font.GothamSemibold, TextSize = 9, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false, ZIndex = 2, }, p80)

    f52(v143, "secondary")
    f40(v143, "Click, then press a key to toggle this. Backspace clears, Esc cancels.")
    v3.ToggleKeyButtons[key11] = v143

    v143.MouseButton1Click:Connect(function()
        if v3.BindingToggleKey == key11 then
            v3.BindingToggleKey = nil
        else
            v3.BindingToggleKey = key11
            v3.BindingKey = false
            v3.BindingClickTPKey = false

            if v3.UpdateKeyUI then
                v3.UpdateKeyUI()
            end

        if v3.UpdateClickTPKeyUI then
            v3.UpdateClickTPKeyUI()
        end
end

v3.RefreshToggleKeys()
end)
end

local function f56(p82, text13, text14, p83, p84, p85)
    local v144 = p83

    local v146 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, p85 and 42 or 34), BackgroundTransparency = 1, LayoutOrder = f34(p82), }, p82)

    f10("TextLabel", {
    Size = UDim2.new(1, -120, 0, 16), Position = UDim2.new(0, 6, 0, p85 and 5 or 9), BackgroundTransparency = 1, Text = text13, TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v146)

    if p85 then
        f10("TextLabel", {
        Size = UDim2.new(1, -120, 0, 14), Position = UDim2.new(0, 6, 0, 22), BackgroundTransparency = 1, Text = p85, TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v146)
    end

local v147 = f10("TextButton", {
AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(104, 26), Position = UDim2.new(1, -6, 0.5, 0), Text = text14[v144][1], Font = Enum.Font.GothamSemibold, TextSize = 11, AutoButtonColor = false, }, v146)

f52(v147, "secondary")

local function f57(p86, p87)
    v144 = p86
    v147.Text = text14[v144][1]

    if p87 ~= false and p84 then
        p84(text14[v144][2], v144)
    end
end

v147.MouseButton1Click:Connect(function() f57(v144 % #text14 + 1) end)
return f57
end

local function f58(p88, text15, index17, index18, p89, text16, p90, p91, p92, p93)
    local v148 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = f34(p88), }, p88)

    f10("TextLabel", {
    Size = UDim2.new(0.62, -6, 0, 16), Position = UDim2.new(0, 6, 0, 2), BackgroundTransparency = 1, Text = text15, TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v148)

    local v149 = f10("TextLabel", {
    Size = UDim2.new(0.38, -30, 0, 16), Position = UDim2.new(0.62, 0, 0, 2), BackgroundTransparency = 1, Text = "", TextColor3 = v38.Accent, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, }, v148)

    local v150 = f10("Frame", {
    Size = UDim2.new(1, -20, 0, 4), Position = UDim2.new(0, 10, 0, 29), BackgroundColor3 = v38.Input, BorderSizePixel = 0, }, v148)

    f9(v150, 2)

    local v151 = f10("Frame", {
    Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = v38.Accent, BorderSizePixel = 0, }, v150)

    f9(v151, 2)

    local v152 = f10("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 2, }, v150)

    f9(v152, 6)

    local v153 = f10("TextButton", {
    Size = UDim2.new(1, 0, 0, 22), Position = UDim2.new(0, 0, 0, 18), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 3, }, v148)

    local function f59(index19, p94)
        local v154 = math.floor(math.clamp(index19, index17, index18) / text16 + 0.5) * text16
        local v155 = tonumber(string.format("%.3f", math.clamp(v154, index17, index18)))
        local v156 = (v155 - index17) / (index18 - index17)
        v151.Size = UDim2.new(v156, 0, 1, 0)
        v152.Position = UDim2.new(v156, 0, 0.5, 0)
        v149.Text = text16 >= 1 and tostring(v155) or string.format("%.2f", v155)

        if p94 and p90 then
            p90(v155)
        end
end

local v157 = false
local x = 0
local v158 = 1

local function f60(x2)
    f59(index17 + math.clamp((x2 - x) / math.max(v158, 1), 0, 1) * (index18 - index17), true)
end

local function f61()
    if not v157 then
        return
    end

v157 = false

if p91 and v3.EndSliderHide then
    v3.EndSliderHide()
end

if p92 then
    p92()
end
end

v153.InputBegan:Connect(function(input3)
    if input3.UserInputType == Enum.UserInputType.MouseButton1
    or input3.UserInputType == Enum.UserInputType.Touch then
    v157 = true
    local x3 = v150.AbsoluteSize.X
    x = v150.AbsolutePosition.X
    v158 = x3
    f60(input3.Position.X)

    if p91 and v3.BeginSliderHide then
        v3.BeginSliderHide(v148)
    end
end
end)

f4(userInputService.InputChanged:Connect(function(input4)
    if not v157 then
        return
    elseif input4.UserInputType == Enum.UserInputType.MouseMovement then
        if not userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            f61()
            return
        end

    f60(input4.Position.X)
    return
elseif input4.UserInputType == Enum.UserInputType.Touch then
    f60(input4.Position.X)
end
end))

f4(userInputService.InputEnded:Connect(function(input5)
    if input5.UserInputType == Enum.UserInputType.MouseButton1
    or input5.UserInputType == Enum.UserInputType.Touch then
    f61()
end
end))

f59(p89, false)

if p93 then
    local v159 = f10("TextButton", {
    AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(20, 18), Position = UDim2.new(1, -4, 0, 1), Text = "↺", Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false, ZIndex = 4, }, v148)

    f52(v159, "secondary")
    f40(v159, "Reset to default")
    v159.MouseButton1Click:Connect(function() f59(p89, true) end)
end

return f59
end

v160 = {}

function v160.Columns(p95, p96)
    local v161 = p96
    v161 = v161 or 3

    local v162 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = f34(p95), }, p95)

    f15(v162, 10, Enum.FillDirection.Horizontal)
    local v163 = { Holder = v162, Cards = {}, Columns = {} }

    for i = 1, v161 do
        local v164 = f10("Frame", {
        Size = UDim2.new(1 / v161, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = i, }, v162)

        f15(v164, 10)
        v163.Columns[i] = v164
    end

function v163.Apply()
    local v165 = math.clamp(v3.Cols or 1, 1, v161)
    local udim5 = UDim2.new(1 / v165, -math.ceil(10 * (v165 - 1) / v165), 0, 0)

    for index20, value19 in ipairs(v163.Columns) do
        value19.Visible = index20 <= v165
        value19.Size = udim5
    end

for index21, value20 in ipairs(v163.Cards) do
    value20.LayoutOrder = index21
    value20.Parent = v163.Columns[(index21 - 1) % v165 + 1]
end
end

function v163.Add(p97)
    table.insert(v163.Cards, p97)
    v163.Apply()
end

table.insert(v53, v163.Apply)
return v163
end

function v160.CardGrid(p98, p99, p100)
    local v166 = p99
    v166 = v166 or 3

    local v167 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = f34(p98), }, p98)

    local v168 = f10("UIGridLayout", {
    SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Left, VerticalAlignment = Enum.VerticalAlignment.Top, CellPadding = UDim2.fromOffset(v3.CardGap, v3.CardGap), }, v167)

    local v169 = { Holder = v167, Cards = {}, Fixed = true }

    function v169.Apply()
        local v170 = math.clamp(v3.Cols or 1, 1, v166)
        local cardGap = v3.CardGap

        v168.FillDirectionMaxCells = v170

        v168.CellSize = UDim2.new(
        1 / v170, -math.ceil(cardGap * (v170 - 1) / v170), 0, p100 or v3.CardHeight
        )
    end

function v169.Add(p101)
    table.insert(v169.Cards, p101)
    p101.LayoutOrder = #v169.Cards
    p101.Parent = v167
end

table.insert(v53, v169.Apply)
v169.Apply()
return v169
end

function v160.FixedCard(p102, p103)
    local v171 = f47(p102.Holder, p103)
    v171.AutomaticSize = Enum.AutomaticSize.None
    v171.Size = UDim2.new(1, 0, 0, v3.CardHeight)
    v171.ClipsDescendants = true

    local uiListLayout = v171:FindFirstChildOfClass("UIListLayout")

    if uiListLayout then
        uiListLayout.Padding = UDim.new(0, v3.CardInnerGap)
        v42[uiListLayout] = v3.CardInnerGap
    end

p102.Add(v171)
return v171
end

function v160.Feature(p104, text17, p105, p106, p107)
    local v172 = p106 or false
    local v173 = p107 ~= false
    local v174 = p104.Fixed == true

    local v175 = f10("Frame", {
    Size = v174 and UDim2.new(1, 0, 0, v3.CardHeight) or UDim2.new(1, 0, 0, 0), AutomaticSize = v174 and Enum.AutomaticSize.None or Enum.AutomaticSize.Y, ClipsDescendants = v174, BackgroundColor3 = v38.Card, BorderSizePixel = 0, })

    f9(v175, "Card")
    f14(v175, v38.Accent, 1, 0.2)
    v43[f13(v175, 10, 10, 10, 10)] = 10
    local cardInnerGap2 = v174 and v3.CardInnerGap or 6
    v42[f15(v175, cardInnerGap2)] = cardInnerGap2
    v175:SetAttribute("On", v172)

    local v176 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1, LayoutOrder = f34(v175), }, v175)

    f10("TextLabel", {
    Size = UDim2.new(1, v173 and -52 or 0, 0, 18), BackgroundTransparency = 1, Text = text17, TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v176)

    f10("TextLabel", {
    Size = UDim2.new(1, v173 and -52 or 0, 0, 26), Position = UDim2.new(0, 0, 0, 20), BackgroundTransparency = 1, Text = p105 or "", TextColor3 = v38.SubText, Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, }, v176)

    f37(v175)

    local function f62()
    end

local v177, v178

if v173 then
    v177 = f10("TextButton", {
    AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(40, 22), Position = UDim2.new(1, 0, 0, 0), BackgroundColor3 = v172 and v38.Accent or v38.Switch, Text = "", AutoButtonColor = false, }, v176)

    f9(v177, 11)

    v178 = f10("Frame", {
    AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(16, 16), Position = v172 and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, }, v177)

    f9(v178, 8)
    v178.BackgroundColor3 = v172 and Color3.fromRGB(24, 24, 26) or Color3.new(1, 1, 1)

    function f62(p108, p109)
        v172 = p108
        v175:SetAttribute("On", v172)

        f12(v177, 0.18, { BackgroundColor3 = v172 and v38.Accent or v38.Switch }):Play()

        f12(v178, 0.18, {
        Position = v172 and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = v172 and Color3.fromRGB(24, 24, 26) or Color3.new(1, 1, 1), }):Play()

        if p109 ~= false and p107 then
            p107(v172)
        end
end

v177.MouseButton1Click:Connect(function() f62(not v172) end)
end

p104.Add(v175)
return v175, f62
end

function v160.KeyRow(p110, text18, text19, p111)
    local v179 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, LayoutOrder = f34(p110), }, p110)

    f10("TextLabel", {
    Size = UDim2.new(1, -112, 1, 0), BackgroundTransparency = 1, Text = text18, TextColor3 = v38.Text, Font = Enum.Font.Oswald, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, }, v179)

    local v180 = f10("TextButton", {
    AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(106, 24), Position = UDim2.new(1, 0, 0.5, 0), Text = text19, Font = Enum.Font.GothamSemibold, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false, }, v179)

    f52(v180, "secondary")

    if p111 then
        v180.MouseButton1Click:Connect(p111)
    end

return v180
end

local function f63(p112, p113)
    local v181 = f10("ScrollingFrame", {
    Size = UDim2.new(1, 0, 0, p113), BackgroundColor3 = v38.Panel2, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = v38.Border, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, LayoutOrder = f34(p112), }, p112)

    f9(v181, "Card")
    f15(v181, 3)
    f13(v181, 4, 4, 4, 4)
    return v181
end

local v182 = {}

local v183 = f10("Frame", {
Name = "Modal", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, Active = true, Visible = false, ZIndex = 400, }, v51)

local v184 = f10("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 320, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundColor3 = v38.Card, BorderSizePixel = 0, ZIndex = 401, }, v183)

f9(v184, "Card")
f14(v184, v38.Border, 1, 0.2)
f13(v184, 18, 18, 16, 16)
f15(v184, 8)
local v185 = f10("UIScale", {}, v184)

local v186 = f10("TextLabel", {
Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = "Confirm Action", TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = f34(v184), }, v184)

local v187 = f10("TextLabel", {
Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = "", TextColor3 = v38.SubText, Font = Enum.Font.Gotham, TextSize = 12, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = f34(v184), }, v184)

local v188 = f54(v184, 32, { { "Cancel", "secondary" }, { "Confirm", "danger" } })
local v189 = v188[1]
local v190 = v188[2]
local count2 = 0

local function f64()
    count2 = count2 + 1
    local v191 = count2

    f12(v183, 0.15, { BackgroundTransparency = 1 }):Play()
    f12(v185, 0.15, { Scale = 0.95 }):Play()

    task.delay(0.16, function()
        if v191 == count2 then
            v183.Visible = false
        end
end)
end

function v182.Show(text20, text21, text22, p114, callback)
    count2 = count2 + 1
    v182.Callback = callback
    v186.Text = text20
    v187.Text = text21
    v190.Text = text22
    f53(v190, p114 and "danger" or "primary")

    v183.BackgroundTransparency = 1
    v183.Visible = true

    v185.Scale = 0.95

    f12(v183, 0.18, { BackgroundTransparency = 0.45 }):Play()
    f12(v185, 0.18, { Scale = 1 }):Play()
end

local function f65(p115, p116, p117, p118)
    if not v3.ConfirmPrompts then
        p116()
        return
    end

v182.Show("Confirm Action", p115, p117 or "Confirm", p118 ~= false, p116)
end

v190.MouseButton1Click:Connect(function()
    f64()
    local callback2 = v182.Callback
    v182.Callback = nil

    if callback2 then
        callback2()
    end
end)

v189.MouseButton1Click:Connect(function()
    v182.Callback = nil
    f64()
end)

local v192 = {}

local function f66(p119)
    local v193 = v91 ~= p119
    v91 = p119

    for key12, value21 in pairs(v87) do
        value21.Visible = value21 == p119
    end

for key13, value22 in pairs(v192) do
    local v194 = key13 == p119
    value22.Active = v194

    f12(value22.Item, 0.15, { BackgroundTransparency = v194 and 0.82 or 1 }):Play()
    f12(value22.Label, 0.15, { TextColor3 = v194 and v38.Text or v38.SubText }):Play()
    f12(value22.Icon, 0.15, { TextColor3 = v194 and v38.Accent or v38.Muted }):Play()
    f12(value22.Indicator, 0.18, { Size = UDim2.fromOffset(3, v194 and 16 or 0) }):Play()
end

if v193 then
    p119.Position = UDim2.new(0, 0, 0, 10)
    f12(p119, 0.2, { Position = UDim2.new(0, 0, 0, 0) }):Play()
    v86.BackgroundTransparency = 0.5
    f12(v86, 0.22, { BackgroundTransparency = 1 }):Play()
end

if p119 == players2 then
elseif p119 == v87.Piano then
    if v3.RefreshPianoFiles then
        v3.RefreshPianoFiles()
    end
elseif p119 == v90 then
    if v3.RefreshDiagnostics then
        v3.RefreshDiagnostics()
    end
end
end

do
    local function f67(p120, text23, p121, key14)
        local v195 = f10("TextButton", {
        Name = p121 .. "Nav", Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = v38.Accent, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = f34(p120), }, p120)

        f9(v195, "Button")

        local v196 = f10("Frame", {
        AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(3, 0), Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = v38.Accent, BorderSizePixel = 0, }, v195)

        f9(v196, 2)

        local v197 = {
        Item = v195, Icon = f10("TextLabel", {
        Size = UDim2.new(0, 22, 1, 0), Position = UDim2.new(0, 12, 0, 0), BackgroundTransparency = 1, Text = text23, TextColor3 = v38.Muted, Font = Enum.Font.GothamBold, TextSize = 14, }, v195), Label = f10("TextLabel", {
        Size = UDim2.new(1, -44, 1, 0), Position = UDim2.new(0, 40, 0, 0), BackgroundTransparency = 1, Text = p121, TextColor3 = v38.SubText, Font = Enum.Font.GothamSemibold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, }, v195), Indicator = v196, Active = false, }

        v192[key14] = v197

        v195.MouseEnter:Connect(function()
            if not v197.Active then
                f12(v195, 0.12, { BackgroundTransparency = 0.93 }):Play()
            end
    end)

v195.MouseLeave:Connect(function()
    if not v197.Active then
        f12(v195, 0.12, { BackgroundTransparency = 1 }):Play()
    end
end)

v195.MouseButton1Click:Connect(function() f66(key14) end)
end

f67(v82, v39.Overview, "Overview", overview)
f67(v82, v39.Movement, "Movement", movement)
f67(v82, v39.Players, "Spectate", players2)
f67(v82, v39.Utility, "Utility", utility)
f67(v82, v39.Server, "Server", server)
f67(v82, v39.Boost, "Boost", v87.Boost)
f67(v82, v39.Emotes, "Animation", v89)
f67(v82, v39.Piano, "Piano", v87.Piano)
f67(v83, v39.Settings, "Settings", v90)

table.insert(v53, function()
    for key15, value23 in pairs(v192) do
        value23.Label.Visible = not v3.Collapsed
        local icon = value23.Icon
        icon.Position = v3.Collapsed and UDim2.new(0.5, -11, 0, 0) or UDim2.new(0, 12, 0, 0)
    end
end)

v3.OverviewError = select(2, pcall(function()
    f44(overview, "Dashboard", "Live stats, active features and quick actions")

    local v198 = {
    Samples = {}, Bars = {}, LastSample = 0, LastMem = 0, MemText = "--", }

    local v199 = f47(overview)

    local v200 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, LayoutOrder = f34(v199), }, v199)

    local v201 = f10("ImageLabel", {
    Size = UDim2.fromOffset(52, 52), BackgroundColor3 = v38.Input, ScaleType = Enum.ScaleType.Crop, Image = "", }, v200)

    f9(v201, 26)

    f10("TextLabel", {
    Size = UDim2.new(1, -170, 0, 20), Position = UDim2.fromOffset(62, 6), BackgroundTransparency = 1, Text = "Welcome back, " .. localPlayer.DisplayName, TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v200)

    f10("TextLabel", {
    Size = UDim2.new(1, -170, 0, 18), Position = UDim2.fromOffset(62, 28), BackgroundTransparency = 1, Text = "@" .. localPlayer.Name .. "  •  " .. tostring(localPlayer.AccountAge) .. " days old", TextColor3 = v38.SubText, Font = Enum.Font.Gotham, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v200)

    local v202, v203 = f36(v200, "HEALTHY", v38.Green)
    v202.AnchorPoint = Vector2.new(1, 0)
    v202.Position = UDim2.new(1, 0, 0, 6)

    local v204 = f42(overview, 64, 3, 2)
    local v205 = f39(v204, "FPS", "--")
    local v206 = f39(v204, "PING", "--")
    local v207 = f39(v204, "PLAYERS", "--")
    local v208 = f39(v204, "MEMORY", "--")
    local v209 = f39(v204, "HEALTH", "--")
    local v210 = f39(v204, "SESSION", "0s")
    local v211 = f47(overview, "ACTIVE FEATURES")
    local textLabel3 = v211:FindFirstChildOfClass("TextLabel")

    local v212 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = f34(v211), }, v211)

    local udim6 = UDim.new(0, 6)

    f10("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal, Wraps = true, Padding = udim6, SortOrder = Enum.SortOrder.LayoutOrder, }, v212)

    local v213 = {
    { "Fly", function() return v3.Fly end }, { "Noclip", function() return v3.Noclip end }, { "Inf Jump", function() return v3.InfiniteJump end }, { "Click TP", function() return v3.ClickTP end }, { "God Mode", function() return v3.GodMode end }, { "Anti AFK", function() return v3.AntiAFK end }, { "Spectating", function() return v3.Spectating end }, { "Following", function() return v3.FollowTarget ~= nil end }, { "Piano", function() return v3.PianoPlaying end }, }

    local v214 = {}

    for index22, value24 in ipairs(v213) do
        local v215, v216 = f36(v212, string.upper(value24[1]), v38.Muted)
        v215.LayoutOrder = index22
        v214[index22] = v216
    end

f54(f47(overview, "QUICK ACTIONS"), 30, {
{ "Movement", "secondary", function() f66(movement) end }, { "Spectate", "secondary", function() f66(players2) end }, { "Utility", "secondary", function() f66(utility) end }, { "Animation", "secondary", function() f66(v89) end }, })

local v217, v218 = f48(overview, "SESSION INFORMATION", "ACCOUNT")
local v220 = f45(v217, "Game", "loading...")
f45(v217, "Place ID", tostring(game.PlaceId))
local v223 = f45(v217, "Server Uptime", "--")
local v224 = f45(v217, "Session Duration", "0m 00s")
local v225 = f45(v217, "Rig Type", "--")
local v226 = f45(v217, "Position", "--")

f45(v218, "Username", "@" .. localPlayer.Name)
f45(v218, "Display Name", localPlayer.DisplayName)
f45(v218, "User ID", tostring(localPlayer.UserId))
f45(v218, "Account Age", tostring(localPlayer.AccountAge) .. " days")
f45(v218, "Membership", "Standard")

local v227 = f45(v218, "Walk Speed", "--")
local v228 = f45(v218, "Jump Power", "--")

task.spawn(function()
    v3.Loader.Wait()
    task.wait(1)

    if not f5() then
        return
    else
        local v229, v230 = pcall(function()
            return players:GetUserThumbnailAsync(
            localPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100
            )
        end)

    if v229 and v230 and v201.Parent then
        v201.Image = v230
    end

local v231, v232 = pcall(function()
    return marketplaceService:GetProductInfo(game.PlaceId).Name
end)

if v220 and v220.Parent then
    v220.Text = v231 and v232 or "Place " .. tostring(game.PlaceId)
end

return
end
end)

local v233 = os.clock()

function f24(text24, text25, text26)
    local v234 = os.clock()

    v205.Text = tostring(text24)
    v205.TextColor3 = text24 >= 55 and v38.Green or text24 >= 30 and v38.Orange or v38.Red

    if text25 then
        v206.Text = tostring(text25) .. " ms"
        v206.TextColor3 = text25 < 120 and v38.Green or text25 < 250 and v38.Orange or v38.Red
    else
        v206.Text = "--"
        v206.TextColor3 = v38.Text
    end

v207.Text = tostring(text26) .. " / " .. tostring(players.MaxPlayers)

if v234 - v198.LastMem >= 2 then
    v198.LastMem = v234
    local v235, v236 = pcall(function() return statsService:GetTotalMemoryUsageMb() end)
    v198.MemText = v235 and v236 and tostring(math.floor(v236)) .. " MB" or "--"
end

v208.Text = v198.MemText
local humanoid3 = v3.Humanoid
local v237

if humanoid3 then
    local maxHealth = humanoid3.MaxHealth
    local health = humanoid3.Health

    if health > 100000 then
        v237 = 1
    elseif maxHealth > 0 then
        v237 = health / maxHealth
    else
        v237 = 0
    end

v209.Text = f18(health)
v209.TextColor3 = v237 > 0.5 and v38.Green or v237 > 0.2 and v38.Orange or v38.Red
else
    v209.Text = "--"
    v209.TextColor3 = v38.Text
end

local v238 = math.floor(v234 - v233)
v210.Text = f20(v238)
v224.Text = string.format("%dm %02ds", math.floor(v238 / 60), v238 % 60)

if text25 and text25 >= 400 then
    v203("UNSTABLE", v38.Red)
elseif text24 < 30 or text25 and text25 >= 300 then
    v203("DEGRADED", v38.Orange)
else
    v203("HEALTHY", v38.Green)
end

local count3 = 0

for index23, value25 in ipairs(v213) do
    local v239 = value25[2]() and true or false

    if v239 then
        count3 = count3 + 1
    end

v214[index23](string.upper(value25[1]), v239 and v38.Green or v38.Muted)
end

if textLabel3 then
    textLabel3.Text = count3 > 0 and "ACTIVE FEATURES  •  " .. count3 .. " ON"
    or "ACTIVE FEATURES"
end

local v240 = math.floor(time())

v223.Text = string.format(
"%dh %02dm", math.floor(v240 / 3600), math.floor(v240 % 3600 / 60)
)

v225.Text = humanoid3 and humanoid3.RigType.Name or "--"

if v3.RootPart then
    local position = v3.RootPart.Position
    v226.Text = string.format("%.0f, %.0f, %.0f", position.X, position.Y, position.Z)
else
    v226.Text = "--"
end

if humanoid3 then
    local jumpPower = humanoid3.UseJumpPower and humanoid3.JumpPower
    or humanoid3.JumpHeight * 7.2

    v227.Text = tostring(math.floor(humanoid3.WalkSpeed + 0.5))
    v228.Text = tostring(math.floor(jumpPower + 0.5))
else
    v227.Text = "--"
    v228.Text = "--"
end
end
end))
end

do
    if v3.OverviewError then
        warn("[AdminPanel/Overview] Overview page failed to initialize: " .. tostring(v3.OverviewError))
    end

v241 = f44(movement, "Movement", "Toggle features, tune values, bind keys")
v242 = {}
local v243 = v160.CardGrid(movement, 3)
v244 = {}

function v3.ToggleApply.Fly(p122)
    v3.Fly = p122
    v50.Velocity = Vector3.zero
    local rootPart = v3.RootPart

    if not rootPart then
        return
    end

if p122 then
    v50.Ensure(rootPart)

    if v3.Humanoid then
        v3.Humanoid.PlatformStand = true
    end
else
    v50.Remove(rootPart)

    if v3.Humanoid then
        v3.Humanoid.PlatformStand = false
    end
end
end

function v3.ToggleApply.Noclip(p123)
    v3.Noclip = p123

    if not p123 then
        f6()
    end
end

function v3.ToggleApply.InfiniteJump(infiniteJump)
    v3.InfiniteJump = infiniteJump
end

function v3.TileCallback(key16)
    return function(p124)
        if p124 and v3.ToggleKeys[key16] then
            return
        end

    v3.ToggleApply[key16](p124)
end
end

local function f68(p125, key17, p126)
    v3.ToggleSetters[key17] = p126
    v3.ToggleTiles[key17] = p125

    v3.ToggleKeyButtons[key17] = v160.KeyRow(p125, "Key", v3.ToggleKeyText(key17), function()
        if v3.BindingToggleKey == key17 then
            v3.BindingToggleKey = nil
        else
            v3.BindingToggleKey = key17
            v3.BindingKey = false
            v3.BindingClickTPKey = false

            if v3.UpdateKeyUI then
                v3.UpdateKeyUI()
            end

        if v3.UpdateClickTPKeyUI then
            v3.UpdateClickTPKeyUI()
        end
end

v3.RefreshToggleKeys()
end)
end

local v245, v246 = v160.Feature(
v243, "Fly", "Fly where your camera looks - WASD, Space up, Ctrl down", false, v3.TileCallback("Fly")
)

local v247 = f58(
v245, "Flight Rate", 0, 10, 3, 1, function(index24) v3.CurrentFlySpeed = index24 * 20 end, nil, nil, true
)

table.insert(v242, function() v247(3, true) end)
f68(v245, "Fly", v246)
table.insert(v244, v246)

local v248, v249 = v160.Feature(
v243, "Noclip", "Walk through walls, doors and floors", false, v3.TileCallback("Noclip")
)

v3.SetNoclipToggle = v249
f68(v248, "Noclip", v249)
table.insert(v244, v249)
v3.ToggleKeys.InfiniteJump = nil

local v250 = {
v160.Feature(
v243, "Infinite Jump", "Jump again and again in mid air", false, function(infiniteJump2) v3.InfiniteJump = infiniteJump2 end
), }

table.insert(v244, v250[2])

local v251, v252 = v160.Feature(
v243, "Click TP", "Hold your key and click to appear there", false, function(clickTP) v3.ClickTP = clickTP end
)

local v253 = v160.KeyRow(v251, "Hold Key", "Key: " .. v3.ClickTPKey.Name, function()
    v3.BindingClickTPKey = true
    v3.UpdateClickTPKeyUI()
end)

function v3.UpdateClickTPKeyUI()
    v253.Text = v3.BindingClickTPKey and "Press a key..." or "Key: " .. v3.ClickTPKey.Name
end

v3.UpdateClickTPKeyUI()

table.insert(v244, v252)

local function f69(p127, p128, p129, p130, p131, p132, fn, index25)
    local v254 = p131
    local v255 = false

    local v256, v257 = v160.Feature(v243, p127, p128, false, function(p133)
        v255 = p133
        fn(p133 and v254 * index25 or p132)
    end)

local v258 = f58(v256, p129, 0, p130, p131, 1, function(index26)
    v254 = index26

    if v255 then
        fn(index26 * index25)
    end
end, nil, nil, true)

table.insert(v242, function() v258(p131, true) end)
table.insert(v244, v257)

return v256
end

f69("Speed Hack", "Run faster than anyone on the map", "Speed Factor", 10, 2, 16, function(p134)
    v3.CurrentSpeed = p134

    if v3.Humanoid then
        v3.Humanoid.WalkSpeed = p134
    end
end, 30)

f69("High Jump", "Jump onto rooftops and high cover", "Jump Multiplier", 10, 2, 50, function(p135)
    v3.CurrentJumpPower = p135

    if v3.Humanoid then
        v3.Humanoid.JumpPower = p135
        v3.Humanoid.JumpHeight = p135 / 7.2
    end
end, 50)
end

do
    local function f70(text27, p136, p137, p138, p139)
        local v259 = f10("TextButton", {
        AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(p137, 22), Position = UDim2.new(1, p136, 0, 2), Text = text27, Font = Enum.Font.GothamBold, TextSize = 9, AutoButtonColor = false, ZIndex = 2, }, v241)

        f52(v259, p138)
        v259.MouseButton1Click:Connect(p139)
        return v259
    end

f70("RESET", 0, 52, "secondary", function()
    for index27, value26 in ipairs(v242) do
        value26()
    end
end)

f70("DISABLE ALL", -58, 80, "danger", function()
    for index28, value27 in ipairs(v244) do
        value27(false)
    end
end)

f44(players2, "Spectate", "Pick a player, then press Spectate")
v260 = f47(players2, "PLAYER LIST")
end

local v261 = {}
local v262 = {}

local function f71(userId, fn2)
    if v261[userId] then
        fn2(v261[userId])
        return
    end

task.spawn(function()
    local v263, v264 = pcall(function()
        return players:GetUserThumbnailAsync(
        userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100
        )
    end)

if v263 and v264 then
    v261[userId] = v264
    fn2(v264)
end
end)
end

v265 = {}
text28 = ""

local function f72(p140)
    local v266 = v262[p140.UserId]

    if v266 == nil then
        v262[p140.UserId] = false
        task.spawn(function() v262[p140.UserId] = f11(p140) end)
        return false
    end

return v266
end

do
    v267 = f10("TextBox", {
    Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = v38.Input, PlaceholderText = "Search players...", PlaceholderColor3 = v38.Muted, Text = "", TextColor3 = v38.Text, Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = f34(v260), }, v260)

    f9(v267, "Input")
    f13(v267, 10, 10, 0, 0)
    local v268 = f14(v267, v38.Border, 1, 0.3)

    v267.Focused:Connect(function()
        f12(v268, 0.12, { Color = v38.Accent, Transparency = 0 }):Play()
    end)

v267.FocusLost:Connect(function()
    f12(v268, 0.12, { Color = v38.Border, Transparency = 0.3 }):Play()
end)
end

local v269 = { "Name", "Distance", "Health" }

local v270 = f54(v260, 26, {
{ "Only: OFF", "secondary", nil, "Friends only: show just your friends" }, {
"First: " .. (v3.FriendsFirst and "ON" or "OFF"), v3.FriendsFirst and "primary" or "secondary", nil, "Friends first: list friends above other players", }, { v3.PlayerSort .. " ▼", "secondary", nil, "Cycle sorting: Name, Distance, Health" }, })

local v271 = v270[2]
local v272 = v270[3]
local v273 = v270[1]

for index29, value28 in ipairs(v270) do
    value28:SetAttribute("KeepBorder", true)
    local uiStroke4 = value28:FindFirstChildOfClass("UIStroke")

    if uiStroke4 then
        uiStroke4.Color = v38.Accent
        uiStroke4.Transparency = 0.2
    end
end

v272.MouseButton1Click:Connect(function()
    v3.PlayerSort = v269[(table.find(v269, v3.PlayerSort) or 0) % #v269 + 1]
    v272.Text = v3.PlayerSort .. " ▼"
end)

local v274 = f10("TextLabel", {
Size = UDim2.new(1, 0, 0, 14), BackgroundTransparency = 1, Text = "0 Players", TextColor3 = v38.Muted, Font = Enum.Font.GothamSemibold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = f34(v260), }, v260)

v275 = f63(v260, 250)

local v276 = f10("TextLabel", {
Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Text = "No players found", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 11, LayoutOrder = 100000, }, v275)

local function f73(p141)
    local currentCamera4 = workspace.CurrentCamera
    local v277 = f19(p141)

    if currentCamera4 and v277 then
        currentCamera4.CameraSubject = v277
    end
end

function v222()
    local currentCamera5 = workspace.CurrentCamera
    local v278 = f19(localPlayer)

    if currentCamera5 and v278 then
        currentCamera5.CameraSubject = v278
    end

v3.Spectating = false
v3.SpectateTarget = nil

if v3.UpdateSpectateBar then
    v3.UpdateSpectateBar()
end
end

v279 = f10("Highlight", {
Name = "SelectedPlayerHighlight", FillTransparency = 1, OutlineColor = v38.Accent, OutlineTransparency = 0, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, Enabled = false, }, v51)

local function f74(p142)
    if not p142 then
        return
    end

v3.SelectedPlayer = p142

if v3.Spectating then
    v3.SpectateTarget = p142
    f73(p142)
    f21("Spectating " .. p142.Name)
    return
end

f21("Selected " .. p142.Name)
end

do
    local v280, v281

    function f108()
        local selectedPlayer = v3.SelectedPlayer
        local character5 = selectedPlayer and selectedPlayer.Character

        if character5 and v3.HighlightEnabled then
            if v279.Adornee ~= character5 then
                v279.Adornee = character5
            end

        local getObjects = game:GetObjects("rbxassetid://" .. v3)

        if getObjects and #getObjects > 0 then
            local function f75(value29)
                if value29:IsA("Animation") then
                    table.insert(v279, value29:Clone())

                    table.insert(v280[v281[2]], {
                    Name = value29.Name, AnimationId = value29.AnimationId, BundleId = tostring(v280[v281[3]]), })
                end
        end

    f75(getObjects[1])

    for index30, value30 in ipairs(getObjects[1]:GetDescendants()) do
        f75(value30)
    end
end

return
end

v279.Adornee = nil
v279.Enabled = false
end

function v221()
    v3.SelectedPlayer = nil
end

local function f76(value31)
    local v282 = f10("TextButton", {
    Size = UDim2.new(1, 0, 0, 46), BackgroundColor3 = v38.Card, Text = "", AutoButtonColor = false, }, v275)

    f9(v282, "Button")
    local stroke = f14(v282, v38.Accent, 1, 0.2)
    f30(v282, v38.Card)

    local v283 = f10("ImageLabel", {
    Size = UDim2.fromOffset(34, 34), Position = UDim2.new(0, 8, 0.5, -17), BackgroundColor3 = v38.Input, ScaleType = Enum.ScaleType.Crop, Image = "", }, v282)

    f9(v283, 17)

    local v284 = f10("Frame", {
    AnchorPoint = Vector2.new(1, 1), Size = UDim2.fromOffset(10, 10), Position = UDim2.new(1, 1, 1, 1), BackgroundColor3 = v38.Green, BorderSizePixel = 0, }, v283)

    f9(v284, 5)
    f14(v284, v38.Card, 2, 0)

    f71(value31.UserId, function(image)
        if v283 and v283.Parent then
            v283.Image = image
        end
end)

local name3 = f10("TextLabel", {
Size = UDim2.new(1, -150, 0, 16), Position = UDim2.new(0, 50, 0, 6), BackgroundTransparency = 1, Text = value31.DisplayName, TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v282)

local udim7 = UDim2.new(1, -150, 0, 14)
local udim8 = UDim2.new(0, 50, 0, 24)
local name4 = value31.Name
local subText = v38.SubText
local gotham = Enum.Font.Gotham
local atEnd = Enum.TextTruncate.AtEnd
local left = Enum.TextXAlignment.Left

local sub = f10("TextLabel", {
Size = udim7, Position = udim8, BackgroundTransparency = 1, Text = "@" .. name4, TextColor3 = subText, Font = gotham, TextSize = 10, TextTruncate = atEnd, TextXAlignment = left, }, v282)

local v285 = f36(v282, "FRIEND", v38.Green)
v285.AnchorPoint = Vector2.new(1, 0.5)
v285.Position = UDim2.new(1, -8, 0.5, 0)
v285.Visible = false

v282.MouseButton1Click:Connect(function()
    if v3.SelectedPlayer == value31 then
        f21("Unselected " .. value31.Name .. (v3.Spectating and ", stopped spectating" or ""))
    else
        f74(value31)
    end
end)

local v286 = {
Frame = v282, Stroke = stroke, Dot = v284, Name = name3, Sub = sub, FriendChip = v285, Selected = false, }

v265[value31] = v286
return v286
end

function f109(key18)
    local v287 = v265[key18]

    if v287 then
        v287.Frame:Destroy()
        v265[key18] = nil
    end
end

function v219()
    local playerSort2

    if not f5() then
        return
    else
        local v288 = string.lower(text28)
        local rootPart2 = v3.RootPart
        local v289 = {}

        for key19 in pairs(v265) do
        end

    for index31, value32 in ipairs(players:GetPlayers()) do
        if value32 ~= localPlayer then
            local v290 = f72(value32)
            local v291 = f19(value32)
            local v292 = f17(value32)

            local v293 = v288 == "" or string.find(string.lower(value32.Name), v288, 1, true)
            or string.find(string.lower(value32.DisplayName), v288, 1, true)

            local v294 = v293
            v294 = v293 and (not v3.FriendsOnly or v290)

            local v295 = v265[value32]

            local v296 = v295
            v296 = v295 or f76(value32)
            v296.Frame.Visible = v294 and true or false

            if v294 then
                table.insert(v289, {
                Player = value32, Row = v296, Friend = v290, HP = v291 and v291.Health or nil, Distance = v292 and rootPart2 and (v292.Position - rootPart2.Position).Magnitude
                or nil, })
            end
    end
end

playerSort2 = v3.PlayerSort

table.sort(v289, function(p143, p144)
    if v3.FriendsFirst and p143.Friend ~= p144.Friend then
        return p143.Friend
    elseif playerSort2 == "Distance" then
        local distance = p143.Distance or math.huge
        local distance2 = p144.Distance or math.huge

        if distance ~= distance2 then
            return distance < distance2
        end

    return string.lower(p143.Player.DisplayName) < string.lower(p144.Player.DisplayName)
elseif playerSort2 == "Health" then
    local hp = p143.HP or -1
    local hp2 = p144.HP or -1

    if hp ~= hp2 then
        return hp > hp2
    end

return string.lower(p143.Player.DisplayName) < string.lower(p144.Player.DisplayName)
else
    return string.lower(p143.Player.DisplayName) < string.lower(p144.Player.DisplayName)
end
end)

for index32, value33 in ipairs(v289) do
    local row = value33.Row
    local v297 = value33.Player == v3.SelectedPlayer
    local v298 = value33.HP ~= nil and value33.HP > 0
    row.Frame.LayoutOrder = index32
    local v299 = { "@" .. value33.Player.Name }

    if value33.HP then
        table.insert(v299, f18(value33.HP) .. " HP")
    end

if value33.Distance then
    table.insert(v299, tostring(math.floor(value33.Distance)) .. " studs")
end

row.Sub.Text = table.concat(v299, "  •  ")

local dot = row.Dot
dot.BackgroundColor3 = value33.HP == nil and v38.Muted or v298 and v38.Green or v38.Red

row.FriendChip.Visible = value33.Friend
row.Name.Size = UDim2.new(1, value33.Friend and -130 or -60, 0, 16)

if row.Selected ~= v297 then
    row.Selected = v297
    local lerp = v297 and v38.Card:Lerp(v38.Accent, 0.14) or v38.Card
    row.Frame:SetAttribute("Base", lerp)

    f12(row.Frame, 0.15, { BackgroundColor3 = lerp }):Play()

    f12(row.Stroke, 0.15, {
    Transparency = v297 and 0 or 0.2, Thickness = v297 and 1.5 or 1, }):Play()
end
end

v276.Visible = #v289 == 0
v276.Text = v3.FriendsOnly and "No friends found" or "No players found"

v274.Text = tostring(#v289) .. (#v289 == 1 and " Player" or " Players")
return
end
end

function f22(p145)
end

v267:GetPropertyChangedSignal("Text"):Connect(function() text28 = v267.Text end)

v273.MouseButton1Click:Connect(function()
    v3.FriendsOnly = not v3.FriendsOnly
    v273.Text = "Only: " .. (v3.FriendsOnly and "ON" or "OFF")
    f53(v273, v3.FriendsOnly and "primary" or "secondary")
end)
end

local function f77(text29)
    v3.FriendsFirst = text29
    v271.Text = "First: " .. (text29 and "ON" or "OFF")
    f53(v271, text29 and "primary" or "secondary")

    if v300 then
        v300(text29, false)
    end
end

do
    v271.MouseButton1Click:Connect(function() f77(not v3.FriendsFirst) end)

    local v301 = f10("Frame", {
    Name = "SpectateBar", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(380, 118), Position = UDim2.fromOffset(400, 500), BackgroundColor3 = v38.Panel, BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 250, }, v51)

    f9(v301, "Card")
    f14(v301, v38.Accent, 1, 0.35)

    local v302 = f10(
    "Frame", { Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1, ZIndex = 250 }, v301
    )

    local v303 = f10("TextLabel", {
    Size = UDim2.new(1, -78, 0, 16), Position = UDim2.new(0, 10, 0, 5), BackgroundTransparency = 1, Text = "", TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 251, }, v302)

    local v304 = f10("TextLabel", {
    Size = UDim2.new(1, -78, 0, 13), Position = UDim2.new(0, 10, 0, 21), BackgroundTransparency = 1, Text = "", TextColor3 = v38.SubText, Font = Enum.Font.Gotham, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 251, }, v302)

    local v305 = f10("TextLabel", {
    AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(60, 16), Position = UDim2.new(1, -10, 0, 5), BackgroundTransparency = 1, Text = "", TextColor3 = v38.Accent, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 251, }, v302)

    local function f78()
        local v306 = {}

        for index33, value34 in ipairs(players:GetPlayers()) do
            if value34 ~= localPlayer and f19(value34) then
                table.insert(v306, value34)
            end
    end

table.sort(v306, function(p146, p147)
    return string.lower(p146.DisplayName) < string.lower(p147.DisplayName)
end)

return v306
end

local function f79()
    local selectedPlayer2 = v3.SelectedPlayer

    if not selectedPlayer2 then
        v303.Text = "No player"
        v304.Text = ""
        v305.Text = ""
        return
    else
        local v307 = f78()
        local v308 = table.find(v307, selectedPlayer2)
        v303.Text = selectedPlayer2.DisplayName .. "  (@" .. selectedPlayer2.Name .. ")"
        v305.Text = v308 and v308 .. " / " .. #v307 or "- / " .. #v307
        local v309 = {}
        local v310 = f19(selectedPlayer2)

        if v310 then
            table.insert(v309, f18(v310.Health) .. " HP")
        end

    local v311 = f17(selectedPlayer2)

    if v311 and v3.RootPart then
        table.insert(v309, tostring(math.floor((v311.Position - v3.RootPart.Position).Magnitude)) .. " studs")
    end

v304.Text = #v309 > 0 and table.concat(v309, "  •  ") or "No character"
return
end
end

local function f80()
    local v312, v313 = f26()
    v301.Position = UDim2.fromOffset(v312 / 2, v313 - 16 - v301.Size.Y.Offset / 2)
end

function v3.UpdateSpectateBar()
    v301.Visible = v3.Spectating == true

    if v3.Spectating then
        f80()
        f79()
    end
end

local function f81(index34)
    local v314 = f78()

    if #v314 == 0 then
        return
    else
        local v315 = v314[((table.find(v314, v3.SelectedPlayer) or 0) - 1 + index34) % #v314 + 1]

        if v315 == v3.SelectedPlayer then
            return
        end

    f74(v315)
    f79()
    return
end
end

local parent3 = f54(v301, 30, {
{ "◀ Prev", "secondary", function() f81(-1) end, "Spectate the previous player" }, {
"Go To", "primary", function()
    local selectedPlayer3 = v3.SelectedPlayer

    if not (selectedPlayer3 and f17(selectedPlayer3)) or not v3.RootPart then
        return
    end

if v3.GoToPlayer and v3.GoToPlayer(selectedPlayer3) then
end
end, "Teleport to this player and stop spectating", }, { "Stop", "danger", function() end, "Stop spectating and close this bar" }, { "Next ▶", "secondary", function() f81(1) end, "Spectate the next player" }, })[1].Parent

parent3.Position = UDim2.new(0, 8, 0, 42)
parent3.Size = UDim2.new(1, -16, 0, 30)

local v316 = 0

f4(runService.Heartbeat:Connect(function()
    if not f5() or not v301.Visible then
        return
    end

if os.clock() - v316 < 0.2 then
    return
end

v316 = os.clock()
f80()
f79()
end))

v3.PlayerCenterError = select(2, pcall(function()
    local v317 = {
    Follow = nil, FollowConn = nil, Last = {}, Held = {}, CopyToken = 0, Shown = nil, }

    local v318 = {
    { "Behind", "Back" }, { "Front", "Front" }, { "Left", "Left" }, { "Right", "Right" }, { "Above", "Above" }, }

    local function f82(p148)
        return function( .. .)
            local v319, v320 = pcall(p148, .. .)

            if not v319 then
                warn("[AdminPanel/Players] " .. tostring(v320))
            end
    end
end

local function f83(p149)
    return p149 ~= nil and p149.Parent == players
end

local function f84(p150)
    local selectedPlayer4 = v3.SelectedPlayer

    if not selectedPlayer4 then
        return nil
    end

if not f83(selectedPlayer4) then
    return nil
end

return selectedPlayer4
end

local function f85(selectedPlayer5)
    local v321 = f19(selectedPlayer5)

    if not v321 then
        return "--"
    end

return f18(v321.Health) .. "/" .. f18(v321.MaxHealth)
end

local function f86(selectedPlayer6)
    local rootPart3 = v3.RootPart
    local v322 = f17(selectedPlayer6)

    if v322 and rootPart3 then
        return tostring(math.floor((v322.Position - rootPart3.Position).Magnitude)) .. " studs"
    end

return "--"
end

local function f87(p151)
    if v317.MirrorConn then
        v317.MirrorConn:Disconnect()
        v317.MirrorConn = nil
    end

v317.Mirror = nil
v317.MirrorLastId = nil

if v317.Refresh then
    v317.Refresh()
end
end

local function f88(p152)
    local v323 = p152 or f84()

    if not v323 then
        return
    end

if not f83(v323) then
    return
end

if not v3.CopyEmote or not v3.GetPlayerEmote then
    return
end

if v317.MirrorConn then
    v317.MirrorConn:Disconnect()
    v317.MirrorConn = nil
end

v317.Mirror = v323
v317.MirrorLastId = nil

local v324 = 0

v317.MirrorConn = runService.Heartbeat:Connect(function()
    if not f5() then
        f87(true)
        return
    else
        local v325 = os.clock()

        if v325 - v324 < 0.1 then
            return
        else
            v324 = v325
            local mirror = v317.Mirror

            if not f83(mirror) then
                f87(true)
                return
            else
                local v326, v327 = pcall(v3.GetPlayerEmote, mirror)

                if not v326 or v327 == v317.MirrorLastId then
                    return
                end

            v317.MirrorLastId = v327

            if v327 then
                pcall(v3.CopyEmote, mirror, true)
            elseif v3.StopEmote then
                pcall(v3.StopEmote)
            end

        return
    end
end
end
end)

f21("Copying " .. v323.Name .. "'s actions")

if v317.Refresh then
    v317.Refresh()
end
end

local function f89(p153, p154, followDistance)
    local cframe = p153.CFrame
    local position2

    if p154 == "Front" then
        position2 = (cframe * CFrame.new(0, 0, -followDistance)).Position
    elseif p154 == "Left" then
        position2 = (cframe * CFrame.new(-followDistance, 0, 0)).Position
    elseif p154 == "Right" then
        position2 = (cframe * CFrame.new(followDistance, 0, 0)).Position
    elseif p154 == "Above" then
        position2 = cframe.Position + Vector3.new(0, followDistance, 0)
    else
        position2 = (cframe * CFrame.new(0, 0, followDistance)).Position
    end

if p154 == "Above" then
    return CFrame.new(position2) * cframe.Rotation
else
    local vector3 = Vector3.new(cframe.Position.X, position2.Y, cframe.Position.Z)

    if (vector3 - position2).Magnitude < 0.05 then
        return CFrame.new(position2) * cframe.Rotation
    end

return CFrame.lookAt(position2, vector3)
end
end

function v3.GoToPlayer(p155)
    local v328 = p155 or f84()
    local rootPart4, v329

    if not v328 then
        return false
    elseif not f83(v328) then
        return false
    else
        rootPart4 = v3.RootPart
        v329 = f17(v328)

        if not v329 then
            f21(v328.Name .. " has no character")
            return false
        end

    if not rootPart4 or not rootPart4.Parent then
        return false
    end

if not pcall(function()
    rootPart4.CFrame = f89(v329, v3.TeleportSide, 4)
    rootPart4.AssemblyLinearVelocity = Vector3.zero
end) then
return false
end

f21("Teleported to " .. v328.Name)
return true
end
end

local function f90(p156)
    if v317.FollowConn then
        v317.FollowConn:Disconnect()
        v317.FollowConn = nil
    end

v317.Follow = nil
v3.FollowTarget = nil
local rootPart5 = v3.RootPart

if rootPart5 and rootPart5.Parent then
    pcall(function() rootPart5.AssemblyLinearVelocity = Vector3.zero end)
end

if v317.Refresh then
    v317.Refresh()
end
end

local function f91(p157)
    local v330 = p157 or f84()

    if not v330 then
        return
    end

if not f83(v330) then
    return
end

if v317.FollowConn then
    v317.FollowConn:Disconnect()
    v317.FollowConn = nil
end

v317.Follow = v330
v3.FollowTarget = v330

v317.FollowConn = runService.Heartbeat:Connect(function(delta)
    if not f5() then
        f90(true)
        return
    else
        local follow = v317.Follow

        if not f83(follow) then
            f90(true)
            return
        else
            local v331 = f17(follow)
            local rootPart6 = v3.RootPart

            if not v331 or not rootPart6 or not rootPart6.Parent then
                return
            end

        rootPart6.CFrame = rootPart6.CFrame:Lerp(
        f89(v331, v3.FollowSide, v3.FollowDistance), 1 - math.exp(-14 * delta)
        )

        rootPart6.AssemblyLinearVelocity = Vector3.zero

        return
    end
end
end)

f21("Following " .. v330.Name)

if v317.Refresh then
    v317.Refresh()
end
end

local function f92(p158)
    v3.HighlightEnabled = p158
    f21(p158 and "Highlight enabled" or "Highlight disabled")

    if v317.Refresh then
        v317.Refresh()
    end
end

local function f93(p159, p160)
    if not f83(p159) then
        return
    elseif not workspace.CurrentCamera then
        return
    else
        if not f19(p159) then
            return
        end

    v3.SelectedPlayer = p159
    v3.Spectating = true
    v3.SpectateTarget = p159

    f73(p159)

    if v3.UpdateSpectateBar then
        v3.UpdateSpectateBar()
    end

f21("Now spectating " .. p159.Name)

if p160 and v3.HidePanel then
    v3.HidePanel()
end

return
end
end

local v332 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = v260.LayoutOrder, }, players2)

local v333 = f15(v332, 10, Enum.FillDirection.Horizontal)

v260.Parent = v332
v260.LayoutOrder = 1

local v334 = f47(v332, "SELECTED PLAYER")
v334.LayoutOrder = 2
v334.Visible = false

local function f94()
    local v335

    if not players2.Visible then
        return
    else
        local v336 = v52.Scale * v56.Scale

        if v336 <= 0 then
            return
        else
            local v337 = (v260.AbsoluteSize.Y - v275.AbsoluteSize.Y) / v336

            if v334.Visible and v3.Wide then
                v335 = v334.AbsoluteSize.Y / v336
            else
                v335 = v85.AbsoluteSize.Y / v336 - 46 - 10 - 6
            end

        local v338 = math.max(250, math.floor(v335 - v337))

        if v275.Size.Y.Offset ~= v338 then
            v275.Size = UDim2.new(1, 0, 0, v338)
        end

    return
end
end
end

local function f95()
    local v339 = math.ceil(5)

    if v334.Visible and v3.Wide then
        v333.FillDirection = Enum.FillDirection.Horizontal
        v260.Size = UDim2.new(0.5, -v339, 0, 0)
        v334.Size = UDim2.new(0.5, -v339, 0, 0)
    else
        v333.FillDirection = Enum.FillDirection.Vertical
        v260.Size = UDim2.new(1, 0, 0, 0)
        v334.Size = UDim2.new(1, 0, 0, 0)
    end

f94()
end

table.insert(v53, f95)
f95()

local v340 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, LayoutOrder = f34(v334), }, v334)

local v341 = f10("ImageLabel", {
Size = UDim2.fromOffset(48, 48), Position = UDim2.fromOffset(0, 2), BackgroundColor3 = v38.Input, ScaleType = Enum.ScaleType.Crop, Image = "", }, v340)

f9(v341, 24)

local v342 = f10("TextLabel", {
Size = UDim2.new(1, -58, 0, 18), Position = UDim2.fromOffset(58, 2), BackgroundTransparency = 1, Text = "", TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v340)

local v343 = f10("TextLabel", {
Size = UDim2.new(1, -58, 0, 14), Position = UDim2.fromOffset(58, 21), BackgroundTransparency = 1, Text = "", TextColor3 = v38.SubText, Font = Enum.Font.Gotham, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v340)

local v344 = f10("TextLabel", {
Size = UDim2.new(1, -58, 0, 14), Position = UDim2.fromOffset(58, 37), BackgroundTransparency = 1, Text = "", TextColor3 = v38.Muted, Font = Enum.Font.GothamSemibold, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v340)

local v345 = f45(v334, "User ID", "--")
local v346 = f45(v334, "Status", "--")
local v347 = f45(v334, "Friend", "--")
f37(v334)

local v348 = f54(v334, 30, {
{
"Spectate", "primary", f82(function()
    local v349 = f84()

    if not v349 then
        return
    end

if not (v3.Spectating and v3.SpectateTarget == v349) then
    f93(v349, true)
end

v317.Refresh()
end), "Watch this player's camera. The panel minimizes.", }, {
"Follow", "secondary", f82(function()
    local v350 = f84()

    if not v350 then
        return
    end

if v317.Follow == v350 then
    f90(false)
else
    f91(v350)
end

v317.Refresh()
end), "Keep following this player at your chosen distance", }, })

local v351 = v348[2]
local v352 = v348[1]

local v353 = f54(v334, 30, {
{
"Go To", "secondary", f82(function() v3.GoToPlayer() end), "Teleport next to this player", }, {
"Highlight: ON", "secondary", f82(function() f92(not v3.HighlightEnabled) end), "Outline the selected player through walls", }, })[2]

local v354 = f55(v334, "Copy Action", "secondary", f82(function()
    local v355 = f84()

    if not v355 then
        return
    end

if v317.Mirror == v355 then
    f87(false)
else
    f88(v355)
end

v317.Refresh()
end), 30, "Live copy: whenever they change emote, you change to the same one")

f41(v334, "SETTINGS")

f56(v334, "Follow Position", v318, f3(v318, v3.FollowSide, 1), function(followSide)
    v3.FollowSide = followSide
end)

f58(
v334, "Follow Distance", 2, 30, v3.FollowDistance, 1, function(followDistance2) v3.FollowDistance = followDistance2 end, nil, f1, true
)

f56(v334, "Go To Side", v318, f3(v318, v3.TeleportSide, 1), function(teleportSide)
    v3.TeleportSide = teleportSide
end)

local v356 = f54(v301, 30, {
{
"Follow", "secondary", f82(function()
    local v357 = f84()

    if not v357 then
        return
    end

if v317.Follow == v357 then
    f90(false)
else
    f91(v357)
end

v317.Refresh()
end), "Keep following this player", }, {
"Highlight: ON", "secondary", f82(function() f92(not v3.HighlightEnabled) end), "Outline this player through walls", }, {
"Copy Action", "secondary", f82(function()
    local v358 = f84()

    if not v358 then
        return
    end

if v317.Mirror == v358 then
    f87(false)
else
    f88(v358)
end

v317.Refresh()
end), "Live copy: whenever they change emote, you change to the same one", }, })

local v359 = v356[2]
local v360 = v356[3]
local v361 = v356[1]

local parent4 = v356[1].Parent
parent4.Position = UDim2.new(0, 8, 0, 80)
parent4.Size = UDim2.new(1, -16, 0, 30)

local function f96(key20, p161, fn3)
    if v317.Last[key20] ~= p161 then
        v317.Last[key20] = p161
        fn3()
    end
end

function v317.Refresh()
    local v362, selectedPlayer7, v363, v364, v365

    if not f5() then
        return
    else
        selectedPlayer7 = v3.SelectedPlayer

        if not f83(selectedPlayer7) then
            selectedPlayer7 = nil
        end

    local v366 = selectedPlayer7 ~= nil

    if v334.Visible ~= v366 then
        v334.Visible = v366
        f95()
    end

if not v366 then
    v317.Shown = nil
    return
else
    if v317.Shown ~= selectedPlayer7 then
        v317.Shown = selectedPlayer7
        v341.Image = ""

        f71(selectedPlayer7.UserId, function(image2)
            if v341 and v341.Parent and v317.Shown == selectedPlayer7 then
                v341.Image = image2
            end
    end)
end

local v367 = f19(selectedPlayer7)
local v368 = f72(selectedPlayer7)
v342.Text = selectedPlayer7.DisplayName
v343.Text = "@" .. selectedPlayer7.Name
v344.Text = "HP " .. f85(selectedPlayer7) .. "  •  " .. f86(selectedPlayer7)
v345.Text = tostring(selectedPlayer7.UserId)

v347.Text = v368 and "Yes" or "No"
v347.TextColor3 = v368 and v38.Green or v38.Text

if v367 then
    local v369 = v367.Health > 0
    v346.Text = v369 and v367:GetState().Name or "Dead"
    v346.TextColor3 = v369 and v38.Green or v38.Red
else
    v346.Text = "No character"
    v346.TextColor3 = v38.Muted
end

v362 = v3.Spectating == true and v3.SpectateTarget == selectedPlayer7

f96("Spec", v362, function()
    v352.Text = v362 and "Stop Spectating" or "Spectate"
    f53(v352, v362 and "danger" or "primary")
end)

v363 = v317.Follow == selectedPlayer7

f96("Follow", v363, function()
    v351.Text = v363 and "Stop Following" or "Follow"
    f53(v351, v363 and "danger" or "secondary")
end)

v364 = v317.Mirror == selectedPlayer7

f96("Mirror", v364, function()
    v354.Text = v364 and "Stop Copying" or "Copy Action"
    f53(v354, v364 and "danger" or "secondary")
end)

v365 = v3.HighlightEnabled == true

f96("Highlight", v365, function()
    v353.Text = "Highlight: " .. (v365 and "ON" or "OFF")
    f53(v353, v365 and "primary" or "secondary")
end)

f96("BarFollow", v363, function()
    v361.Text = v363 and "Stop Follow" or "Follow"
    f53(v361, v363 and "danger" or "secondary")
end)

f96("BarMirror", v364, function()
    v360.Text = v364 and "Stop Copy" or "Copy Action"
    f53(v360, v364 and "danger" or "secondary")
end)

f96("BarHighlight", v365, function()
    v359.Text = "Highlight: " .. (v365 and "ON" or "OFF")
    f53(v359, v365 and "primary" or "secondary")
end)

return
end
end
end

function v219( .. .)
    v317.Refresh()
end

function v221( .. .)
    if v317.Follow then
        f90(false)
    end

if v317.Mirror then
    f87(false)
end
end

local v370 = 0

f4(runService.Heartbeat:Connect(function()
    if not f5() then
        return
    else
        local v371 = os.clock()

        if v371 - v370 < 0.2 then
            return
        end

    v370 = v371
    v1634 = v3.Spectating and v3.SpectateTarget and not f83(v3.SpectateTarget)

    if v91 == players2 and not v3.Minimized then
        v317.Refresh()
        f94()
    end

return
end
end))

function v3.PlayerCenterCleanup()
    f90(true)
    f87(true)
    table.clear(v317.Held)
    v3.BindingPlayerKey = nil

    pcall(function()
        v279.Enabled = false
        v279.Adornee = nil
    end)

if v3.Spectating then
    v3.Spectating = false
    v3.SpectateTarget = nil

    local currentCamera6 = workspace.CurrentCamera
    local v372 = f19(localPlayer)

    if currentCamera6 and v372 then
        currentCamera6.CameraSubject = v372
    end
end
end

v317.Refresh()
end))
end

if v3.PlayerCenterError then
    warn("[AdminPanel/Players] Player Control Center failed to initialize: " .. tostring(v3.PlayerCenterError))
end

parent5 = f44(utility, "Utility", "Camera, character tools and waypoint")
v373 = v160.CardGrid(utility, 3)

v374 = {
{ "Third Person", "Third" }, { "Behind", "Behind" }, { "Top Down", "Top" }, { "First Person", "First" }, }

v375 = {
Free = false, FreeSpeed = 3, UpKey = Enum.KeyCode.E, DownKey = Enum.KeyCode.Q, Pitch = 0, Yaw = 0, Position = Vector3.zero, Locked = false, Smooth = 5, Velocity = Vector3.zero, ViewPitch = 0, ViewYaw = 0, ModeOn = false, ModeIndex = 1, Distance = 0, FOVOn = false, FOV = 3, OldFOV = 70, Scriptable = false, SavedMin = nil, SavedMax = nil, }

local function f97()
    contextActionService:BindActionAtPriority(
    "AdminFreecamSink", function() return Enum.ContextActionResult.Sink end, false, Enum.ContextActionPriority.High.Value + 10, Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D, Enum.KeyCode.Space, v375.UpKey, v375.DownKey
    )
end

local function f98()
    if not v375.Scriptable then
        return
    else
        v375.Scriptable = false
        local currentCamera7 = workspace.CurrentCamera

        if currentCamera7 then
            currentCamera7.CameraType = Enum.CameraType.Custom

            if v3.Humanoid then
                currentCamera7.CameraSubject = v3.Humanoid
            end
    end

return
end
end

local function f99(p162)
end

local function f100()
    if not v375.SavedMin then
        return
    end

pcall(function()
    localPlayer.CameraMaxZoomDistance = v375.SavedMax
    localPlayer.CameraMinZoomDistance = v375.SavedMin
end)

v375.SavedMin = nil
v375.SavedMax = nil
end

do
    local function f101()
        if v375.Free then
            return
        elseif not v375.ModeOn then
            f98()
            f100()
            return
        else
            local v376 = v374[v375.ModeIndex][2]

            if v376 == "Behind" or v376 == "Top" then
                f100()
                pcall(function() localPlayer.CameraMode = Enum.CameraMode.Classic end)
                local currentCamera8 = workspace.CurrentCamera

                if currentCamera8 then
                    currentCamera8.CameraType = Enum.CameraType.Scriptable
                    v375.Scriptable = true
                end
        elseif v376 == "First" then
            f98()
            f100()
            pcall(function() localPlayer.CameraMode = Enum.CameraMode.LockFirstPerson end)
        else
            f98()
            pcall(function() localPlayer.CameraMode = Enum.CameraMode.Classic end)

            if v375.Distance == 0 then
                f100()
            else
                f99(v375.Distance * 10)
            end
    end

return
end
end

local v377 = v160.Feature(v373, "Freecam", "Fly the camera anywhere - WASD, your up / down keys, right mouse", false, function(p163)
    local currentCamera9 = workspace.CurrentCamera

    if p163 then
        if not currentCamera9 then
            return
        end

    v375.Free = true
    local v378, v379 = currentCamera9.CFrame:ToOrientation()

    v375.Pitch = v378
    v375.Yaw = v379
    v375.ViewPitch = v378
    v375.ViewYaw = v379
    v375.Velocity = Vector3.zero
    v375.Position = currentCamera9.CFrame.Position

    currentCamera9.CameraType = Enum.CameraType.Scriptable
    v375.Scriptable = true
    f97()
    return
end

v375.Free = false
pcall(function() contextActionService:UnbindAction("AdminFreecamSink") end)

if v375.Locked then
    v375.Locked = false
    userInputService.MouseBehavior = Enum.MouseBehavior.Default
end

f98()
f101()
end)

f58(v377, "Fly Speed", 0, 10, v375.FreeSpeed, 1, function(freeSpeed)
    v375.FreeSpeed = freeSpeed
end)

f58(v377, "Smoothness", 0, 10, v375.Smooth, 1, function(smooth) v375.Smooth = smooth end)

local function f102(p164)
    if v3.BindingFreecamKey == p164 then
        return "Press a key..."
    end

return (p164 == "Up" and v375.UpKey or v375.DownKey).Name
end

local v380, v381

local function f103()
    v380.Text = f102("Up")
    v381.Text = f102("Down")
end

local function f104(p165)
    if v3.BindingFreecamKey == p165 then
        v3.BindingFreecamKey = nil
    else
        v3.BindingFreecamKey = p165
        v3.BindingKey = false
        v3.BindingClickTPKey = false
        v3.BindingToggleKey = nil

        if v3.UpdateKeyUI then
            v3.UpdateKeyUI()
        end

    if v3.UpdateClickTPKeyUI then
        v3.UpdateClickTPKeyUI()
    end

if v3.RefreshToggleKeys then
    v3.RefreshToggleKeys()
end
end

f103()
end

v380 = v160.KeyRow(v377, "Up Key", v375.UpKey.Name, function() f104("Up") end)
v381 = v160.KeyRow(v377, "Down Key", v375.DownKey.Name, function() f104("Down") end)

f4(userInputService.InputBegan:Connect(function(input6)
    local bindingFreecamKey = v3.BindingFreecamKey

    if not bindingFreecamKey or input6.UserInputType ~= Enum.UserInputType.Keyboard then
        return
    else
        local keyCode = input6.KeyCode

        if keyCode == Enum.KeyCode.Unknown then
            return
        end

    task.defer(function() v3.BindingFreecamKey = nil end)

    if keyCode ~= Enum.KeyCode.Escape then
        if v3.KeyOwner(keyCode, "Freecam " .. string.lower(bindingFreecamKey)) then
            f21(keyCode.Name .. " is already used by " .. v3.KeyOwner(keyCode, "Freecam " .. string.lower(bindingFreecamKey)))
        else
            v375[bindingFreecamKey .. "Key"] = keyCode
            f21("Freecam " .. string.lower(bindingFreecamKey) .. " key set to " .. keyCode.Name)

            if v375.Free then
                f97()
            end
    end
end

task.defer(f103)
return
end
end))

table.insert(v3.KeyChecks, function(p166)
    if p166 == v375.UpKey then
        return "Freecam up"
    end

if p166 == v375.DownKey then
    return "Freecam down"
end
end)

local v382 = v160.Feature(v373, "Camera Mode", "Third person, behind, top down or first person", false, function(modeOn)
    v375.ModeOn = modeOn
    f101()
end)

local v383 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = f34(v382), }, v382)

f10("TextLabel", {
Size = UDim2.new(0.28, 0, 1, 0), Position = UDim2.new(0, 6, 0, 0), BackgroundTransparency = 1, Text = "Mode", TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, }, v383)

local v384 = f10("Frame", {
AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.new(0.72, -6, 0, 28), Position = UDim2.new(1, -6, 0.5, 0), BackgroundColor3 = v38.Panel2, BorderSizePixel = 0, }, v383)

f9(v384, "Input")
f14(v384, v38.Border, 1, 0.3)

local v385 = f10("TextLabel", {
Size = UDim2.new(1, -56, 1, 0), Position = UDim2.new(0, 28, 0, 0), BackgroundTransparency = 1, Text = v374[v375.ModeIndex][1], TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 11, }, v384)

local function f105(text30, udim9, index35)
    f10("TextButton", {
    Size = UDim2.fromOffset(28, 28), Position = udim9, BackgroundTransparency = 1, Text = text30, TextColor3 = v38.SubText, Font = Enum.Font.GothamBold, TextSize = 14, AutoButtonColor = false, }, v384).MouseButton1Click:Connect(function()
        v375.ModeIndex = (v375.ModeIndex - 1 + index35) % #v374 + 1
        v385.Text = v374[v375.ModeIndex][1]

        if v375.ModeOn then
            f101()
        end
end)
end

f105("<", UDim2.new(0, 0, 0, 0), -1)
f105(">", UDim2.new(1, -28, 0, 0), 1)

f58(v382, "Distance", 0, 10, 0, 1, function(distance3)
    v375.Distance = distance3

    if v375.ModeOn then
        f101()
    end
end)
end

f58(v160.Feature(v373, "FOV Changer", "Widen your view to spot flanks early", false, function(p167)
    local currentCamera10 = workspace.CurrentCamera

    if p167 then
        v375.OldFOV = currentCamera10 and currentCamera10.FieldOfView or 70
        v375.FOVOn = true
    else
        v375.FOVOn = false

        if currentCamera10 then
            currentCamera10.FieldOfView = v375.OldFOV
        end
end
end), "FOV Value", 0, 10, v375.FOV, 1, function(fov) v375.FOV = fov end)

f4(runService.RenderStepped:Connect(function(delta2)
    local cframe2

    if not f5() then
        return
    else
        local currentCamera11 = workspace.CurrentCamera

        if not currentCamera11 then
            return
        end

    if v375.Free then
        if currentCamera11.CameraType ~= Enum.CameraType.Scriptable then
            currentCamera11.CameraType = Enum.CameraType.Scriptable
        end

    if userInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        v375.Locked = true
        userInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
        local getMouseDelta = userInputService:GetMouseDelta()

        v375.Yaw = v375.Yaw - math.rad(getMouseDelta.X * 0.25)

        v375.Pitch = math.clamp(
        v375.Pitch - math.rad(getMouseDelta.Y * 0.25), math.rad(-89), math.rad(89)
        )
    elseif v375.Locked then
        v375.Locked = false
        userInputService.MouseBehavior = Enum.MouseBehavior.Default
    end

local v386 = 1

if v375.Smooth > 0 then
    v386 = 1 - math.exp(-(22 - v375.Smooth * 2) * delta2)
end

v375.ViewYaw = v375.ViewYaw + (v375.Yaw - v375.ViewYaw) * v386
v375.ViewPitch = v375.ViewPitch + (v375.Pitch - v375.ViewPitch) * v386

local cframe3 = CFrame.fromOrientation(v375.ViewPitch, v375.ViewYaw, 0)
local zero = Vector3.zero

if not userInputService:GetFocusedTextBox() then
    local v387 = 0
    local v388 = 0
    local v389 = 0

    if userInputService:IsKeyDown(Enum.KeyCode.W) then
        v387 = v387 - 1
    end

if userInputService:IsKeyDown(Enum.KeyCode.S) then
    v387 = v387 + 1
end

if userInputService:IsKeyDown(Enum.KeyCode.A) then
    v389 = v389 - 1
end

if userInputService:IsKeyDown(Enum.KeyCode.D) then
    v389 = v389 + 1
end

if userInputService:IsKeyDown(v375.UpKey) then
    v388 = v388 + 1
end

if userInputService:IsKeyDown(v375.DownKey) then
    v388 = v388 - 1
end

local v390 = cframe3:VectorToWorldSpace(Vector3.new(v389, 0, v387))
+ Vector3.new(0, v388, 0)

if v390.Magnitude > 0 then
    zero = v390.Unit * (v375.FreeSpeed * 20)
end
end

v375.Velocity = v375.Velocity:Lerp(zero, v386)

if v375.Velocity.Magnitude < 0.01 and zero.Magnitude == 0 then
    v375.Velocity = Vector3.zero
end

v375.Position = v375.Position + v375.Velocity * delta2
currentCamera11.CFrame = CFrame.new(v375.Position) * cframe3
elseif v375.ModeOn and v375.Scriptable then
    if currentCamera11.CameraType ~= Enum.CameraType.Scriptable then
        currentCamera11.CameraType = Enum.CameraType.Scriptable
    end

local rootPart7 = v3.RootPart

if rootPart7 then
    local v391 = v374[v375.ModeIndex][2]
    local v392 = v375.Distance == 0 and (v391 == "Top" and 50 or 12) or v375.Distance * 10
    local v393 = rootPart7.Position + Vector3.new(0, 2, 0)

    if v391 == "Top" then
        cframe2 = CFrame.lookAt(v393 + Vector3.new(0, v392, 0), v393, Vector3.new(0, 0, -1))
    else
        local v394 = -rootPart7.CFrame.LookVector
        local vector4 = Vector3.new(v394.X, 0, v394.Z)
        local unit = vector4.Magnitude > 0.01 and vector4.Unit

        local vector5 = unit
        vector5 = unit or Vector3.new(0, 0, 1)

        cframe2 = CFrame.lookAt(v393 + vector5 * v392 + Vector3.new(0, v392 * 0.25, 0), v393)
    end

currentCamera11.CFrame = currentCamera11.CFrame:Lerp(
cframe2, 1 - math.exp(-12 * delta2)
)
end
end

if v375.FOVOn then
    currentCamera11.FieldOfView = 70 + v375.FOV * 5
end

return
end
end))

function v3.CameraCleanup()
    v375.Free = false
    v375.ModeOn = false
    v375.FOVOn = false

    pcall(function() contextActionService:UnbindAction("AdminFreecamSink") end)
    pcall(function() userInputService.MouseBehavior = Enum.MouseBehavior.Default end)

    f98()
    f100()
    pcall(function() localPlayer.CameraMode = Enum.CameraMode.Classic end)
    local currentCamera12 = workspace.CurrentCamera

    if currentCamera12 then
        currentCamera12.FieldOfView = v375.OldFOV
    end
end

v395 = {
Master = false, Bars = 5, Vignette = 5, Blur = 0, FilterIndex = 1, HudHidden = false, }

v396 = {
{ Name = "None" }, {
Name = "Cinematic", Contrast = 0.25, Saturation = -0.3, Brightness = -0.03, Tint = Color3.fromRGB(255, 220, 185), }, {
Name = "Noir", Contrast = 0.35, Saturation = -1, Brightness = -0.05, Tint = Color3.new(1, 1, 1), }, {
Name = "Vintage", Contrast = 0.1, Saturation = -0.4, Brightness = 0.02, Tint = Color3.fromRGB(255, 232, 190), }, {
Name = "Cold", Contrast = 0.15, Saturation = -0.2, Brightness = -0.02, Tint = Color3.fromRGB(190, 220, 255), }, }

local v397 = f10("ScreenGui", {
Name = "AdminPanelCinema", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder = -10, }, coreGui)

local function f106(p168)
    return f10("Frame", {
    AnchorPoint = Vector2.new(0, p168), Position = UDim2.new(0, 0, p168, 0), Size = UDim2.new(1, 0, 0, 0), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, }, v397)
end

local v398 = f106(0)
local v399 = f106(1)
local v400 = {}

for index36, value35 in ipairs({
{
Size = UDim2.new(1, 0, 0.35, 0), Position = UDim2.new(0, 0, 0, 0), Anchor = Vector2.new(0, 0), Rotation = 90, }, {
Size = UDim2.new(1, 0, 0.35, 0), Position = UDim2.new(0, 0, 1, 0), Anchor = Vector2.new(0, 1), Rotation = 270, }, {
Size = UDim2.new(0.3, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), Anchor = Vector2.new(0, 0), Rotation = 0, }, {
Size = UDim2.new(0.3, 0, 1, 0), Position = UDim2.new(1, 0, 0, 0), Anchor = Vector2.new(1, 0), Rotation = 180, }, }) do
    local v401 = f10("Frame", {
    AnchorPoint = value35.Anchor, Position = value35.Position, Size = value35.Size, BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Visible = false, }, v397)

    table.insert(v400, {
    Frame = v401, Gradient = f10("UIGradient", { Rotation = value35.Rotation }, v401), })
end

local adminCinemaFilter = Instance.new("ColorCorrectionEffect")
adminCinemaFilter.Name = "AdminCinemaFilter"
adminCinemaFilter.Enabled = false
adminCinemaFilter.Parent = lighting

local adminCinemaFocus = Instance.new("DepthOfFieldEffect")
adminCinemaFocus.Name = "AdminCinemaFocus"
adminCinemaFocus.Enabled = false
adminCinemaFocus.FocusDistance = 30
adminCinemaFocus.InFocusRadius = 25
adminCinemaFocus.NearIntensity = 0
adminCinemaFocus.FarIntensity = 0
adminCinemaFocus.Parent = lighting

local v402 = {
"PlayerList", "Health", "Backpack", "Chat", "EmotesMenu", "SelfView", "Captures", }

local v403

local function f107()
    v403 = {}

    for index37, value36 in ipairs(v402) do
        local v404 = value36

        pcall(function()
            local v405 = Enum.CoreGuiType[v404]
            v403[v405] = starterGui:GetCoreGuiEnabled(v405)
            starterGui:SetCoreGuiEnabled(v405, false)
        end)
end
end

local function f110()
    if not v403 then
        return
    end

for key21, value37 in pairs(v403) do
    local v406 = key21
    local v407 = value37
    pcall(function() starterGui:SetCoreGuiEnabled(v406, v407) end)
end

v403 = nil
end

local function f112()
    local master = v395.Master

    if v395.HudHidden ~= master then
        v395.HudHidden = master

        if master then
            f107()
        else
            f110()
        end
end

local v408 = master and v395.Bars / 10 * 0.2 or 0

f12(v398, 0.3, { Size = UDim2.new(1, 0, v408, 0) }):Play()
f12(v399, 0.3, { Size = UDim2.new(1, 0, v408, 0) }):Play()

local v409 = 1 - 0.95 * (v395.Vignette / 10)

local numberSequence = NumberSequence.new({
NumberSequenceKeypoint.new(0, v409), NumberSequenceKeypoint.new(0.45, v409 + (1 - v409) * 0.65), NumberSequenceKeypoint.new(1, 1), })

for index38, value38 in ipairs(v400) do
    local frame4 = value38.Frame
    frame4.Visible = master and v395.Vignette > 0
    value38.Gradient.Transparency = numberSequence
end

local v410 = v396[v395.FilterIndex]

if master and v410.Contrast then
    adminCinemaFilter.Enabled = true
    adminCinemaFilter.Contrast = v410.Contrast
    adminCinemaFilter.Saturation = v410.Saturation
    adminCinemaFilter.Brightness = v410.Brightness
    adminCinemaFilter.TintColor = v410.Tint
else
    adminCinemaFilter.Enabled = false
end

adminCinemaFocus.Enabled = master and v395.Blur > 0
adminCinemaFocus.FarIntensity = v395.Blur / 10
end

do
    function v3.CinemaCleanup()
        if v395.HudHidden then
            f110()
        end

    pcall(function() adminCinemaFilter:Destroy() end)
    pcall(function() adminCinemaFocus:Destroy() end)
    pcall(function() v397:Destroy() end)
end

local v411 = v160.FixedCard(v373)

local v412 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, LayoutOrder = f34(v411), }, v411)

f10("TextLabel", {
Size = UDim2.new(1, -60, 0, 20), BackgroundTransparency = 1, Text = "CINEMA MODE", TextColor3 = v38.Accent, Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, }, v412)

f10("TextLabel", {
Size = UDim2.new(1, -60, 0, 16), Position = UDim2.new(0, 0, 0, 22), BackgroundTransparency = 1, Text = "Hides HUD, adds film bars", TextColor3 = v38.SubText, Font = Enum.Font.Gotham, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v412)

local v413 = f10("TextButton", {
AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(44, 22), Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = v38.Switch, Text = "", AutoButtonColor = false, }, v412)

f9(v413, 11)

local v414 = f10("Frame", {
AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(16, 16), Position = UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, }, v413)

f9(v414, 8)

v413.MouseButton1Click:Connect(function()
    v395.Master = not v395.Master

    f12(v413, 0.18, { BackgroundColor3 = v395.Master and v38.Accent or v38.Switch }):Play()

    f12(v414, 0.18, {
    Position = v395.Master and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = v395.Master and Color3.fromRGB(24, 24, 26) or Color3.new(1, 1, 1), }):Play()

    f112()
end)

f37(v411)

local v415 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 84), BackgroundTransparency = 1, LayoutOrder = f34(v411), }, v411)

f10("UIGridLayout", {
SortOrder = Enum.SortOrder.LayoutOrder, CellPadding = UDim2.fromOffset(10, 4), CellSize = UDim2.new(0.5, -5, 0, 40), }, v415)

local function f113(layoutOrder)
    return f10("Frame", { BackgroundTransparency = 1, LayoutOrder = layoutOrder }, v415)
end

f58(f113(1), "Film Bars", 0, 10, v395.Bars, 1, function(bars)
    v395.Bars = bars
    f112()
end, true)

f58(f113(2), "Vignette", 0, 10, v395.Vignette, 1, function(vignette)
    v395.Vignette = vignette
    f112()
end, true)

f58(f113(3), "Focus Blur", 0, 10, v395.Blur, 1, function(blur)
    v395.Blur = blur
    f112()
end, true)

local v416 = f113(4)

f10("TextLabel", {
Size = UDim2.new(1, -6, 0, 16), Position = UDim2.new(0, 6, 0, 2), BackgroundTransparency = 1, Text = "Filter", TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, }, v416)

local v417 = f10("Frame", {
Size = UDim2.new(1, -20, 0, 22), Position = UDim2.new(0, 10, 0, 18), BackgroundColor3 = v38.Panel2, BorderSizePixel = 0, }, v416)

f9(v417, "Input")
f14(v417, v38.Border, 1, 0.3)

local v418 = f10("TextLabel", {
Size = UDim2.new(1, -44, 1, 0), Position = UDim2.new(0, 22, 0, 0), BackgroundTransparency = 1, Text = v396[v395.FilterIndex].Name, TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, }, v417)

local function f114(text31, udim10, index39)
    f10("TextButton", {
    Size = UDim2.fromOffset(22, 22), Position = udim10, BackgroundTransparency = 1, Text = text31, TextColor3 = v38.SubText, Font = Enum.Font.GothamBold, TextSize = 14, AutoButtonColor = false, }, v417).MouseButton1Click:Connect(function()
        v395.FilterIndex = (v395.FilterIndex - 1 + index39) % #v396 + 1
        v418.Text = v396[v395.FilterIndex].Name
        f112()
    end)
end

f114("<", UDim2.new(0, 0, 0, 0), -1)
f114(">", UDim2.new(1, -22, 0, 0), 1)
end

do
    f112()
    local v419 = v160.FixedCard(v373, "CHARACTER")

    f50(v419, "God Mode", v3.GodMode, function(p169)
        v3.GodMode = p169

        if v3.Humanoid then
            if p169 then
                v3.Humanoid.MaxHealth = math.huge
                v3.Humanoid.Health = math.huge
            else
                v3.Humanoid.MaxHealth = 100

                if v3.Humanoid.Health > 100 then
                    v3.Humanoid.Health = 100
                end
        end
end
end, "Never take damage")

f50(
v419, "Anti AFK", v3.AntiAFK, function(antiAFK) v3.AntiAFK = antiAFK end, "Prevent idle kicks"
)

local v420 = f55(v419, "Reset Character", "danger", function()
    f65("Respawn with your current avatar? You will return to this spot.", function()
        local humanoid4 = v3.Humanoid
        local v421 = not humanoid4
        local rootPart8 = v3.RootPart

        if v421 or not rootPart8 or humanoid4.Health <= 0 then
            return
        end

    if v3.AvatarBusy then
        return
    end

v3.AvatarBusy = true
local cframe4 = rootPart8.CFrame
local v422 = nil

local connect3 = localPlayer.CharacterAdded:Connect(function(character6)
    v422 = character6
end)

humanoid4.Health = 0

task.spawn(function()
    local total2 = 0

    while not v422 and total2 < 10 do
        task.wait(0.1)
        total2 = total2 + 0.1
    end

connect3:Disconnect()

if not v422 then
    v3.AvatarBusy = false
    return
else
    local waitForChild = v422:WaitForChild("HumanoidRootPart", 10)

    if not waitForChild then
        v3.AvatarBusy = false
        return
    end

task.wait(0.6)

if waitForChild.Parent then
    waitForChild.CFrame = cframe4
end

task.wait(0.3)

if waitForChild.Parent then
    waitForChild.CFrame = cframe4
    waitForChild.AssemblyLinearVelocity = Vector3.zero
end

v3.AvatarBusy = false
return
end
end)
end, "Reset")
end, 22, "Respawns with your current avatar and returns you to the same spot.")

v420.AnchorPoint = Vector2.new(1, 0)
v420.Size = UDim2.fromOffset(100, 22)
v420.Position = UDim2.new(1, 0, 0, 2)
v420.TextSize = 10
v420.ZIndex = 2
v420.Parent = parent5

local v423 = { On = false, SaveKey = Enum.KeyCode.V, ReturnKey = Enum.KeyCode.B }

local v424 = v160.Feature(
v373, "Waypoint", "One key saves your spot - another takes you back", false, function(on) v423.On = on end
)

local v425, v426

local function f115()
    local v427 = v425
    v427.Text = v3.BindingWaypointKey == "Save" and "Press a key..." or v423.SaveKey.Name

    local v428 = v426
    v428.Text = v3.BindingWaypointKey == "Return" and "Press a key..." or v423.ReturnKey.Name
end

local function f116(p170)
    if v3.BindingWaypointKey == p170 then
        v3.BindingWaypointKey = nil
    else
        v3.BindingWaypointKey = p170
        v3.BindingKey = false
        v3.BindingClickTPKey = false
        v3.BindingToggleKey = nil
        v3.BindingFreecamKey = nil

        if v3.UpdateKeyUI then
            v3.UpdateKeyUI()
        end

    if v3.UpdateClickTPKeyUI then
        v3.UpdateClickTPKeyUI()
    end

if v3.RefreshToggleKeys then
    v3.RefreshToggleKeys()
end
end

f115()
end

v425 = v160.KeyRow(v424, "Save Key", v423.SaveKey.Name, function() f116("Save") end)
v426 = v160.KeyRow(v424, "Return Key", v423.ReturnKey.Name, function() f116("Return") end)

table.insert(v3.KeyChecks, function(p171)
    if p171 == v423.SaveKey then
        return "Waypoint save"
    end

if p171 == v423.ReturnKey then
    return "Waypoint return"
end
end)

f4(userInputService.InputBegan:Connect(function(input7, p172)
    if not f5() then
        return
    elseif input7.UserInputType ~= Enum.UserInputType.Keyboard then
        return
    else
        local bindingWaypointKey = v3.BindingWaypointKey

        if bindingWaypointKey then
            if v3.BindingFreecamKey or v3.BindingKey or v3.BindingClickTPKey or v3.BindingToggleKey then
                v3.BindingWaypointKey = nil
                f115()
                return
            else
                local keyCode2 = input7.KeyCode

                if keyCode2 == Enum.KeyCode.Unknown then
                    return
                end

            task.defer(function()
                v3.BindingWaypointKey = nil
                f115()
            end)

        if keyCode2 ~= Enum.KeyCode.Escape then
            if v3.KeyOwner(keyCode2, "Waypoint " .. string.lower(bindingWaypointKey)) then
                f21(keyCode2.Name .. " is already used by " .. v3.KeyOwner(keyCode2, "Waypoint " .. string.lower(bindingWaypointKey)))
            else
                v423[bindingWaypointKey .. "Key"] = keyCode2

                f21("Waypoint " .. string.lower(bindingWaypointKey) .. " key set to " .. keyCode2.Name)
            end
    end

return
end
elseif p172 or not v423.On or v3.PianoPlaying then
    return
elseif userInputService:GetFocusedTextBox() then
    return
elseif input7.KeyCode == v423.SaveKey then
    f23()
    return
elseif input7.KeyCode == v423.ReturnKey then
    if not v3.Waypoint then
        return
    end

if not v3.RootPart then
    return
end

v3.RootPart.CFrame = v3.Waypoint
v3.RootPart.AssemblyLinearVelocity = Vector3.zero

return
else
    return
end
end
end))
end

do
    do
        do
            do
                do
                    do
                        do
                            do
                                do
                                    do
                                        do
                                            do
                                                do
                                                    do
                                                        do
                                                            do
                                                                local v429 = f44(server, "Server", "Current server details")

                                                                v430 = f10("TextButton", {
                                                                AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(100, 22), Position = UDim2.new(1, 0, 0, 2), Text = "Public Servers", Font = Enum.Font.GothamBold, TextSize = 9, AutoButtonColor = false, ZIndex = 2, }, v429)

                                                                f52(v430, "primary")
                                                                local v431 = f47(server, "CURRENT SERVER")
                                                                local v432 = f45(v431, "Players", "--")

                                                                f45(v431, "Place ID", tostring(game.PlaceId))
                                                                f45(v431, "Job ID", tostring(game.JobId))

                                                                local v433 = f45(v431, "Max Players", "--")

                                                                function f111()
                                                                    v432.Text = tostring(#players:GetPlayers())
                                                                    v433.Text = tostring(players.MaxPlayers)
                                                                end

                                                            local v434 = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100"

                                                            v3.ServerFeatureError = select(2, pcall(function()
                                                                local v435 = v160.Columns(server, 2)

                                                                local function f117()
                                                                    local v436, v437 = pcall(function()
                                                                        return httpService:JSONDecode(game:HttpGet(v434))
                                                                    end)

                                                                if not v436 or type(v437) ~= "table" or not v437.data then
                                                                    return nil
                                                                else
                                                                    local v438 = {}

                                                                    for index40, value39 in ipairs(v437.data) do
                                                                        if value39.id ~= game.JobId
                                                                        and value39.playing < value39.maxPlayers then
                                                                        table.insert(v438, value39)
                                                                    end
                                                            end

                                                        if #v438 == 0 then
                                                            return nil
                                                        end

                                                    return v438
                                                end
                                        end

                                    local function f118(p173)
                                        teleportService:TeleportToPlaceInstance(
                                        game.PlaceId, p173.id, localPlayer
                                        )
                                    end

                                local function f119()
                                    if #players:GetPlayers() <= 1 then
                                        teleportService:Teleport(game.PlaceId, localPlayer)
                                        return
                                    end

                                if not pcall(function()
                                    teleportService:TeleportToPlaceInstance(
                                    game.PlaceId, game.JobId, localPlayer
                                    )
                                end) then
                            teleportService:Teleport(game.PlaceId, localPlayer)
                        end
                end

            local function f120(p174, p175, p176)
                local v439 = false
                local v440

                v1839, v440 = v160.Feature(v435, p174, p175, false, function(p177)
                    if not p177 or v439 then
                        return
                    end

                v439 = true

                task.spawn(function()
                    task.wait(1)
                    v439 = false

                    if v440 then
                        v440(false, false)
                    end
            end)
    end)
end

f120("Server Hop", "Jump to a different server of this game", function()
    local v441 = f117()

    if v441 then
        f118(v441[math.random(1, #v441)])
    end
end)

f120("Small Server", "Join the emptiest server of this game", function()
    local v442 = f117()

    if not v442 then
        return
    end

table.sort(v442, function(p178, p179)
    return p178.playing < p179.playing
end)

f118(v442[1])
end)

f120("Rejoin", "Reconnect to this same server", function()
    f119()
end)

local v443 = false
local v444 = false

v160.Feature(
v435, "Auto Rejoin", "Kicked or disconnected? Straight back in", false, function(p180) v443 = p180 end
)

task.spawn(function()
    local waitForChild2 = coreGui:WaitForChild(
    "RobloxPromptGui", 10
    )

    local waitForChild3 = waitForChild2 and waitForChild2:WaitForChild(
    "promptOverlay", 10
    )

    if not waitForChild3 then
        return
    end

f4(waitForChild3.ChildAdded:Connect(function(child)
    if not f5() or not v443 or v444
    or child.Name ~= "ErrorPrompt" then
    return
end

v444 = true

task.spawn(function()
    task.wait(1.5)
    pcall(f119)
    task.wait(8)
    v444 = false
end)
end))
end)

local frame5 = v160.Feature(
v435, "Copy Server Link", "Copy a link that opens Roblox in this server", false, false
):FindFirstChildOfClass("Frame")

for index41, value40 in ipairs(frame5:GetChildren()) do
    if value40:IsA("TextLabel") then
        value40.Size = UDim2.new(1, -84, 0, value40.Size.Y.Offset)
    end
end

local v445 = f10("TextButton", {
AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(74, 28), Position = UDim2.new(1, 0, 0.5, 0), Text = "COPY", Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false, }, frame5)

f52(v445, "success")

v445.MouseButton1Click:Connect(function()
    local v446 = "https://www.roblox.com/games/start?placeId=" .. tostring(game.PlaceId) .. "&gameInstanceId=" .. tostring(game.JobId)

    if setclipboard then
        setclipboard(v446)
        v445.Text = "COPIED"

        task.delay(1.2, function()
            if v445 and v445.Parent then
                v445.Text = "COPY"
            end
    end)
end
end)

f120("Low Ping Server", "Join the server with the lowest ping - less lag", function()
    local v447 = f117()

    if not v447 then
        return
    end

table.sort(v447, function(p181, p182)
    return (p181.ping or math.huge) < (p182.ping or math.huge)
end)

f118(v447[1])
end)
end))

if v3.ServerFeatureError then
    warn("[AdminPanel/Server] Server cards failed to initialize: " .. tostring(v3.ServerFeatureError))
end

local v448 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false, LayoutOrder = f34(server), }, server)

f15(v448, 10)

local v449 = f54(v448, 28, {
{ "Refresh Servers", "primary" }, })[1]

local udim11 = UDim2.new(1, 0, 0, 16)
local layoutOrder2 = f34(v448)

local v450 = f10("TextLabel", {
Size = udim11, BackgroundTransparency = 1, Text = "", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 11, Visible = false, LayoutOrder = layoutOrder2, }, v448)

local function f121(text32, p183)
    v450.Visible = text32 ~= ""
    v450.Text = text32
    v450.TextColor3 = p183 or v38.Muted
end

local v451 = v160.CardGrid(v448, 3)
local count4 = 0

local function f122()
    count4 = count4 + 1
    local v452 = count4

    for index42, value41 in ipairs(v451.Cards) do
        value41:Destroy()
    end

table.clear(v451.Cards)
f121("Loading servers...", v38.SubText)

task.spawn(function()
    local v453, v454 = pcall(function()
        return httpService:JSONDecode(game:HttpGet(v434))
    end)

if v452 ~= count4 then
    return
end

if not v453 or type(v454) ~= "table" then
    f121("Unable to load public servers.", v38.Red)
    return
else
    local count5 = 0

    for index43, value42 in ipairs(v454.data or {}) do
        local v455 = value42

        if v455.id ~= game.JobId then
            count5 = count5 + 1
            local playing = v455.playing or 0
            local v456 = math.max(v455.maxPlayers or 1, 1)
            local v457 = math.clamp(playing / v456, 0, 1)
            local v458 = playing >= v456

            local v459 = v160.Feature(v451, tostring(playing) .. " / " .. tostring(v456), "Server " .. string.sub(
            tostring(v455.id), 1, 8
            ) .. "...", false, false)

            local v460 = f10("Frame", {
            Size = UDim2.new(1, 0, 0, 4), BackgroundColor3 = v38.Input, BorderSizePixel = 0, LayoutOrder = f34(v459), }, v459)

            f9(v460, 2)
            local green = v457 < 0.7 and v38.Green

            local orange = green

            orange = green or v457 < 0.95 and v38.Orange
            or v38.Red

            f9(f10("Frame", {
            Size = UDim2.new(v457, 0, 1, 0), BackgroundColor3 = orange, BorderSizePixel = 0, }, v460), 2)

            f45(v459, "Ping", v455.ping
            and tostring(math.floor(v455.ping)) .. " ms"
            or "--")

            f55(v459, v458 and "FULL" or "JOIN", v458 and "secondary" or "primary", function()
                if v458 then
                    return
                end

            teleportService:TeleportToPlaceInstance(
            game.PlaceId, v455.id, localPlayer
            )
        end, 28)

    if count5 >= 30 then
        break
    end
end
end

if count5 == 0 then
    f121("No other public servers found.", v38.Muted)
else
    f121("")
end

return
end
end)
end

v449.MouseButton1Click:Connect(function() f122() end)
local v461 = {}

for index44, value43 in ipairs(server:GetChildren()) do
    if value43:IsA("GuiObject") and value43 ~= v448
    and value43 ~= v429 then
    table.insert(v461, value43)
end
end

local v462 = false

local function f123(text33)
    v462 = text33

    for index45, value44 in ipairs(v461) do
        value44.Visible = not text33
    end

v448.Visible = text33
v430.Text = text33 and "◀ Back" or "Public Servers"
f53(v430, text33 and "secondary" or "primary")

if text33 then
    f122()
end
end

v430.MouseButton1Click:Connect(function() f123(not v462) end)
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end

do
    v3.Assets = {
    Queue = {}, Head = 1, Tail = 0, Active = 0, Max = 3, Timeout = 5, Done = {}, }

    function v3.WaitCalm(p184)
        local v463 = p184 or 1
        local total3 = 0

        while true do
            local v464 = runService.Heartbeat:Wait()
            total3 = total3 + v464

            if v464 < 0.04 then
                break
            end

        if total3 >= v463 or not f5() then
            return
        end
end
end

function v3.NewPacer(p185)
    local v465 = (p185 or 4) / 1000
    local v466 = os.clock()

    return function()
        if os.clock() - v466 >= v465 then
            v3.WaitCalm(0.25)
            v466 = os.clock()
        end
end
end

v3.Startup = { List = {}, Running = false }

function v3.Later(fn4, p186)
    local startup = v3.Startup
    table.insert(startup.List, { Fn = fn4, Gap = p186 or 0.5 })

    if startup.Running then
        return
    end

startup.Running = true

task.spawn(function()
    v3.Loader.Wait()
    task.wait(2)
    local v467 = 1

    while f5() and startup.List[v467] do
        local v468 = startup.List[v467]
        v467 = v467 + 1
        v3.WaitCalm()
        pcall(v468.Fn)
        task.wait(v468.Gap)
    end

startup.List = {}
startup.Running = false
end)
end

local assets = v3.Assets

local function f124(image3)
    return image3.Parent ~= nil and image3:IsDescendantOf(v51)
end

local function f125(p187)
    local url = p187.Url
    local image4 = p187.Image

    if not f124(image4) then
        return
    end

if assets.Done[url] then
    image4.Image = url
    pcall(p187.Callback, true)
    return
end

v3.WaitCalm(0.5)
local v469

if not f124(image4) then
    return
else
    image4.Image = url
    v469 = false

    task.spawn(function()
        pcall(function() contentProvider:PreloadAsync({ image4 }) end)
        v469 = true
    end)

local v470 = os.clock()

while not v469 and os.clock() - v470 < assets.Timeout and f124(image4) do
    task.wait(0.05)
end

if v469 then
    assets.Done[url] = true
end

if f124(image4) then
    pcall(p187.Callback, v469)
end

return
end
end

local function f126()
    while f5() do
        local v471 = assets.Queue[assets.Head]

        if not v471 then
            break
        end

    assets.Queue[assets.Head] = nil
    assets.Head = assets.Head + 1

    pcall(f125, v471)
end

assets.Active = assets.Active - 1

if assets.Active == 0 and not assets.Queue[assets.Head] then
    assets.Queue = {}
    assets.Head = 1
    assets.Tail = 0
end
end

function v3.LoadThumb(image5, url2, p188)
    assets.Tail = assets.Tail + 1
    local queue = assets.Queue
    local tail = assets.Tail
    queue[tail] = { Image = image5, Url = url2, Callback = p188 or function() end }

    while assets.Active < assets.Max and assets.Queue[assets.Head] do
        assets.Active = assets.Active + 1
        task.spawn(f126)
    end
end

v3.Loader.Set("Loading boost tools...", 0.35)

v3.BoostInitError = select(2, pcall(function()
    local terrain = workspace:FindFirstChildOfClass("Terrain")
    local boost = v87.Boost
    local v472 = {}
    local boost2 = v3.Boost
    f44(boost, "Boost", "Performance tools - more FPS, less lag")
    local v473 = v160.CardGrid(boost, 3)

    local function f127(p189)
        local model = p189:FindFirstAncestorOfClass("Model")
        return model ~= nil and model:FindFirstChildOfClass("Humanoid") ~= nil
    end

local function f128(terrain2, key22, value45)
    if not pcall(function() terrain2[key22] = value45 end) and sethiddenproperty then
    pcall(sethiddenproperty, terrain2, key22, value45)
end
end

local function f129(terrain3, value46)
    local v474, v475 = pcall(function() return terrain3[value46] end)

    if v474 then
        return v475
    elseif gethiddenproperty then
        local v476, v477 = pcall(gethiddenproperty, terrain3, value46)

        if v476 then
            return v477
        end

    return nil
else
    return nil
end
end

local function f130(p190, p191, p192)
    local count6 = 0
    local connect4

    return function(p193)
        count6 = count6 + 1
        local v478 = count6

        if connect4 then
            connect4:Disconnect()
            connect4 = nil
        end

    if p193 then
        connect4 = workspace.DescendantAdded:Connect(function(descendant) end)

        task.spawn(function()
            local count7 = 0

            for index46, value47 in ipairs(workspace:GetDescendants()) do
                if v478 ~= count6 then
                    return
                end

            count7 = count7 + 1

            if count7 % 300 == 0 then
                v3.WaitCalm()
            end
    end
end)
end
end
end

local v479 = {
Unlock = false, Max = boost2.MaxFps or 60, Bg = false, BgFps = boost2.BgFps or 5, Stop3D = boost2.Stop3D == true, Away = false, Original = 60, }

if getfpscap then
    local v480, v481 = pcall(getfpscap)

    if v480 and type(v481) == "number" then
        v479.Original = v481
    end
end

f4(userInputService.WindowFocusReleased:Connect(function() v479.Away = true end))
f4(userInputService.WindowFocused:Connect(function() v479.Away = false end))

local v482 = { On = false, Level = boost2.Level or 1, Saved = nil }

local function f131(p194)
    local v483, v484 = pcall(function() return settings().Rendering end)

    if not v483 or not v484 then
        return
    end

if p194 then
    if not v482.Saved then
        v482.Saved = v484.QualityLevel
    end

pcall(function()
    v484.QualityLevel = Enum.QualityLevel[string.format("Level%02d", v482.Level)]
end)
elseif v482.Saved then
    pcall(function() v484.QualityLevel = v482.Saved end)
    v482.Saved = nil
end
end

local v485 = f130(function(p195)
    return p195:IsA("BasePart") and not p195:IsA("Terrain") and not f127(p195)
    and (p195.Material ~= Enum.Material.SmoothPlastic or p195.Reflectance ~= 0)
end, function(p196)
local material = p196.Material
local reflectance = p196.Reflectance

p196.Material = Enum.Material.SmoothPlastic
p196.Reflectance = 0

return { material, reflectance }
end, function(p197, p198)
p197.Material = p198[1]
p197.Reflectance = p198[2]
end)

local hidden = setmetatable({}, { __mode = "k" })

local v486 = {
Distance = boost2.Distance or 150, List = {}, Index = 1, Connection = nil, Hidden = hidden, }

local v487 = f130(function(p199)
    return p199:IsA("BasePart") and not p199:IsA("Terrain") and not f127(p199)
end, function(p200)
table.insert(v486.List, p200)
return true
end, function(key23)
if v486.Hidden[key23] then
    v486.Hidden[key23] = nil
    key23.LocalTransparencyModifier = 0
end
end)

local function f132(p201)
    v487(p201)

    if v486.Connection then
        v486.Connection:Disconnect()
        v486.Connection = nil
    end

if not p201 then
    table.clear(v486.List)
    v486.Index = 1
    return
end

v486.Connection = runService.Heartbeat:Connect(function()
    if not f5() then
        return
    else
        local currentCamera13 = workspace.CurrentCamera
        local list = v486.List
        local v488 = not currentCamera13
        local v489 = #list

        if v488 or v489 == 0 then
            return
        else
            local position3 = currentCamera13.CFrame.Position
            local distance4 = v486.Distance
            local index47 = v486.Index
            local count8 = 0

            while true do
                count8 = 1 + count8

                if not (count8 <= 1500) then
                    break
                end

            if v489 == 0 then
                break
            else
                if index47 > v489 then
                    index47 = 1
                end

            local v490 = list[index47]

            if v490.Parent then
                if (v490.Position - position3).Magnitude - v490.Size.Magnitude / 2 > distance4 then
                    if not v486.Hidden[v490] then
                        v486.Hidden[v490] = true
                        v490.LocalTransparencyModifier = 1
                    end
            elseif v486.Hidden[v490] then
                v486.Hidden[v490] = nil
                v490.LocalTransparencyModifier = 0
            end

        index47 = index47 + 1
    else
        list[index47] = list[v489]
        list[v489] = nil
        v489 = v489 - 1
    end
end
end

v486.Index = index47
return
end
end
end)
end

local v491 = {
ParticleEmitter = true, Trail = true, Beam = true, Smoke = true, Fire = true, Sparkles = true, }

local v492 = f130(function(p202)
    return v491[p202.ClassName] == true or p202:IsA("BasePart") and p202.CastShadow
end, function(p203)
if v491[p203.ClassName] then
    local enabled = p203.Enabled
    p203.Enabled = false
    return enabled
end

p203.CastShadow = false
return true
end, function(p204, enabled2)
if v491[p204.ClassName] then
    p204.Enabled = enabled2
else
    p204.CastShadow = true
end
end)

local v493

local function f133(p205)
    v492(p205)

    if p205 then
        if v493 then
            return
        end

    v493 = { Shadows = lighting.GlobalShadows, Post = {} }
    lighting.GlobalShadows = false

    for index48, value48 in ipairs(lighting:GetChildren()) do
        if value48:IsA("PostEffect") and not string.find(value48.Name, "AdminCinema", 1, true) then
            v493.Post[value48] = value48.Enabled
            value48.Enabled = false
        end
end

return
elseif v493 then
    lighting.GlobalShadows = v493.Shadows

    for key24, value49 in pairs(v493.Post) do
        if key24.Parent then
            key24.Enabled = value49
        end
end

v493 = nil
end
end

local connect5 = nil
local v494

local function f134(p206)
    if connect5 then
        connect5:Disconnect()
        connect5 = nil
    end

if p206 then
    if not v494 then
        v494 = { End = lighting.FogEnd, Atmos = {} }

    for index49, value50 in ipairs(lighting:GetChildren()) do
        if value50:IsA("Atmosphere") then
            v494.Atmos[value50] = { value50.Density, value50.Haze }
        end
end
end

lighting.FogEnd = 100000000

for key25 in pairs(v494.Atmos) do
    key25.Density = 0
    key25.Haze = 0
end

connect5 = lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
    if lighting.FogEnd < 100000000 then
        lighting.FogEnd = 100000000
    end
end)
elseif v494 then
    lighting.FogEnd = v494.End

for key26, value51 in pairs(v494.Atmos) do
    if key26.Parent then
        key26.Density = value51[1]
        key26.Haze = value51[2]
    end
end

v494 = nil
end
end

local v495

local function f135(p207)
    if not terrain then
        return
    elseif p207 then
        if v495 then
            return
        end

    v495 = {}

    for index50, value52 in ipairs({
    "Decoration", "WaterReflectance", "WaterWaveSize", "WaterWaveSpeed", }) do
        v495[value52] = f129(terrain, value52)
    end

f128(terrain, "Decoration", false)
f128(terrain, "WaterReflectance", 0)
f128(terrain, "WaterWaveSize", 0)
f128(terrain, "WaterWaveSpeed", 0)

return
elseif v495 then
    for key27, value53 in pairs(v495) do
        if value53 ~= nil then
            f128(terrain, key27, value53)
        end
end

v495 = nil
end
end

local v496 = f130(function(p208) return p208:IsA("Decal") and not f127(p208) end, function(p209)
    local transparency2 = p209.Transparency
    p209.Transparency = 1
    return transparency2
end, function(p210, transparency3) p210.Transparency = transparency3 end)

local v497 = { Connections = {}, Hidden = setmetatable({}, { __mode = "k" }) }

local function f136(value54)
    if value54:IsA("BasePart") then
        v497.Hidden[value54] = true
        value54.LocalTransparencyModifier = 1
    end
end

local function f137(character7)
    for index51, value55 in ipairs(character7:GetDescendants()) do
        if value55:IsA("Accessory") then
            for index52, value56 in ipairs(value55:GetDescendants()) do
                f136(value56)
            end
    end
end

local descendantAdded = character7.DescendantAdded

table.insert(v497.Connections, descendantAdded:Connect(function(p211)
    if p211:IsA("BasePart") and p211:FindFirstAncestorOfClass("Accessory") then
        f136(p211)
    end
end))
end

local function f138(value57)
    if value57 == localPlayer then
        return
    else
        if value57.Character then
            f137(value57.Character)
        end

    local characterAdded = value57.CharacterAdded
    table.insert(v497.Connections, characterAdded:Connect(f137))
    return
end
end

local function f139(p212)
    for index53, value58 in ipairs(v497.Connections) do
    end

table.clear(v497.Connections)

if p212 then
    for index54, value59 in ipairs(players:GetPlayers()) do
        f138(value59)
    end

local playerAdded = players.PlayerAdded
table.insert(v497.Connections, playerAdded:Connect(f138))
else
    for key28 in pairs(v497.Hidden) do
        if key28.Parent then
            key28.LocalTransparencyModifier = 0
        end
end

table.clear(v497.Hidden)
end
end

local connect6, v498

local function f140(p213)
    v3.HudOn = p213

    if connect6 then
        connect6:Disconnect()
        connect6 = nil
    end

if v498 then
    v498(p213, false)
end

if not p213 then
    v3.BubbleLabel.Text = "JordiHUB"
    v3.RefreshBubble()
    return
end

v3.BubbleLabel.Text = "FPS --"
v3.RefreshBubble()

local v499 = 0
local v500 = 0

connect6 = runService.Heartbeat:Connect(function(delta3)
    if not f5() then
        return
    end

v499 = v499 + 1
v500 = v500 + delta3

if v500 < 0.5 then
    return
else
    local v501 = "--"
    local v502 = math.floor(v499 / v500 + 0.5)
    v499 = 0
    v500 = 0

    local v503, v504 = pcall(function()
        return statsService.Network.ServerStatsItem["Data Ping"]:GetValue()
    end)

if v503 and v504 then
    v501 = tostring(math.floor(v504)) .. " ms"
end

local v505 = "--"
local v506, v507 = pcall(function() return statsService:GetTotalMemoryUsageMb() end)

if v506 and v507 then
    v505 = tostring(math.floor(v507)) .. " MB"
end

v3.BubbleLabel.Text = v502 .. " FPS  •  " .. v501 .. "  •  " .. v505
return
end
end)
end

local v508 = {}

local function f141(key29, p214, p215, fn5)
    local v509 = boost2[key29] == true

    local v510, v511 = v160.Feature(v473, p214, p215, v509, function(p216)
        boost2[key29] = p216
        fn5(p216)
    end)

if v509 then
    table.insert(v508, function() fn5(true) end)
end

return v510, v511
end

local v512 = f141(
"Bg", "Background Saver", "Alt-tabbed? Roblox drops to low FPS until you are back", function(bg) v479.Bg = bg end
)

f58(v512, "Background FPS", 1, 30, v479.BgFps, 1, function(bgFps)
    boost2.BgFps = bgFps
    v479.BgFps = bgFps
end, nil, f1)

f50(v512, "Stop 3D Too", v479.Stop3D, function(stop3D)
    boost2.Stop3D = stop3D
    v479.Stop3D = stop3D
end)

f58(f141("Unlock", "FPS Unlocker", "Lift Roblox's 60 FPS cap", function(unlock)
    v479.Unlock = unlock
end), "Max FPS", 30, 360, v479.Max, 10, function(p217)
boost2.MaxFps = p217
v479.Max = p217
end, nil, f1)

f58(f141("Quality", "Graphics Quality", "Force the render quality - low = fast", function(p218)
    v482.On = p218
    f131(p218)
end), "Quality (1 = lowest)", 1, 21, v482.Level, 1, function(level)
boost2.Level = level
v482.Level = level

if v482.On then
    f131(true)
end
end, nil, f1)

f141("Potato", "Potato Mode", "Plain smooth surfaces - huge boost on weak PCs", v485)

f58(f141("Render", "Render Distance", "Far-away map parts stop drawing - more FPS", f132), "Distance (studs)", 50, 1000, v486.Distance, 10, function(distance5)
    boost2.Distance = distance5
    v486.Distance = distance5
end, nil, f1)

f141("FxBoost", "FPS Boost", "Effects and shadows off - more frames per second", f133)
f141("NoFog", "No Fog", "Fog and haze gone - see to the horizon", f134)
f141("Terrain", "Terrain Lite", "No grass, calm water without reflections", f135)
f141("NoTextures", "No Textures", "Removes decals and textures from the map", v496)
f141("Hud", "Performance HUD", "Live FPS, ping and memory on screen", f140)

local v513 = f10("Frame", {
Name = "BubbleMenu", AnchorPoint = Vector2.new(1, 1), Size = UDim2.fromOffset(230, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = v38.Panel, BorderSizePixel = 0, Visible = false, ZIndex = 310, }, v51)

f9(v513, "Card")
f14(v513, v38.Accent, 1, 0.5)
f13(v513, 8, 8, 8, 8)
f15(v513, 4)

local v514 = f55(v513, "Open Panel", "primary", function()
    v3.SetBubbleMenu(false)

    if v3.Minimized then
        v3.ShowPanel()
    else
        v3.HidePanel()
    end
end, 28)

v3.BubbleMenu = v513
v3.BubbleMenuOpen = false

function v3.SetBubbleMenu(p219)
    v3.BubbleMenuOpen = p219
    v513.Visible = p219
    v3.UpdateBubbleKey()

    if p219 then
        v514.Text = v3.Minimized and "Open Panel" or "Hide Panel"
        v3.PlaceBubble()
    end
end

v3.BubbleArrow.MouseButton1Click:Connect(function()
    if v3.Minimized then
        if v3.ShowPanel then
            v3.ShowPanel()
        end
elseif v3.HidePanel then
    v3.HidePanel()
end
end)

v160.Feature(
v473, "AFK Mode", "Stops drawing the 3D world - GPU rests while you idle", false, function(p220) end
)

f141("Accessories", "Hide Accessories", "Other players' hats and gear stop rendering", f139)

v3.Later(function()
    for index55, value60 in ipairs(v508) do
        if not f5() then
            return
        end

    v3.WaitCalm()
    task.wait(0.5)
end
end, 0.5)

for index56, value61 in ipairs({ v485, f132, f133, f134, f135, v496, f139, f140, f131 }) do
    local v515 = value61
    table.insert(v472, function() v515(false) end)
end

function v3.BoostCleanup()
    v479.Unlock = false
    v479.Bg = false
    v479.Away = false

    for index57, value62 in ipairs(v472) do
    end
end
end))
end

if v3.BoostInitError then
    warn("[AdminPanel/Boost] Boost page failed to initialize: " .. tostring(v3.BoostInitError))
end

v3.Loader.Set("Loading animations...", 0.5)

v3.EmoteInitError = select(2, pcall(function()
    local v516 = {
    Config = v3.EmoteConfig, Saved = {}, Track = nil, Token = 0, Cache = {}, LastRig = nil, View = "Catalog", SaveFile = v3.Folders.Emotes .. "/SavedEmotes.json", }

    local config = v516.Config
    v3.Migrate("GazeEmotes_NewNEWN3WSaved.json", v516.SaveFile)

    local function f142()
        return v3.Humanoid ~= nil and v3.Humanoid.RigType == Enum.HumanoidRigType.R6
    end

function v516.SaveToFile()
    pcall(function()
        if writefile then
            writefile(v516.SaveFile, httpService:JSONEncode(v516.Saved))
        end
end)
end

function v516.LoadFromFile()
    local v517, v518 = pcall(function()
        if readfile and isfile and isfile(v516.SaveFile) then
            return httpService:JSONDecode(readfile(v516.SaveFile))
        end

    return {}
end)

v516.Saved = v517 and type(v518) == "table" and v518 or {}
local v519 = false

for index58, value63 in ipairs(v516.Saved) do
    if not value63.AnimationId then
        value63.AnimationId = "rbxassetid://" .. tostring(value63.AssetId or value63.Id)
        v519 = true
    end

if value63.Favorite == nil then
    value63.Favorite = false
    v519 = true
end

if not value63.Price then
    value63.Price = 0
    v519 = true
end

if not value63.Idx then
    value63.Idx = index58
    v519 = true
end
end

if v519 then
    v516.SaveToFile()
end
end

local function f143(value64)
    if value64:IsA("Animation") and value64.AnimationId ~= "" then
        return tonumber(string.match(value64.AnimationId, "%d+"))
    end

for index59, value65 in ipairs(value64:GetChildren()) do
    local v520 = f143(value65)

    if v520 then
        return v520
    end
end

return nil
end

function v516.Resolve(p221)
    local v521 = tonumber(p221)

    if not v521 then
        return nil
    end

if v516.Cache[v521] then
    return v516.Cache[v521]
end

local v522 = nil

pcall(function()
    local humanoidDescription = Instance.new("HumanoidDescription")
    humanoidDescription.WalkAnimation = v521
    humanoidDescription.RunAnimation = v521
    humanoidDescription.JumpAnimation = v521
    humanoidDescription.FallAnimation = v521
    humanoidDescription.ClimbAnimation = v521
    humanoidDescription.SwimAnimation = v521

    local humanoidModelFromDescription = players:CreateHumanoidModelFromDescription(
    humanoidDescription, Enum.HumanoidRigType.R15
    )

    local animate = humanoidModelFromDescription:FindFirstChild("Animate")

    if animate then
        for index60, value66 in ipairs(animate:GetChildren()) do
            if value66:IsA("Folder") and string.lower(value66.Name) ~= "idle" then
                for index61, value67 in ipairs(value66:GetChildren()) do
                    if value67:IsA("Animation") and value67.AnimationId ~= "" then
                        v522 = tonumber(string.match(value67.AnimationId, "%d+"))

                        if v522 then
                            break
                        end
                end
        end
end

if v522 then
    break
end
end
end

humanoidModelFromDescription:Destroy()
end)

if not v522 then
    pcall(function()
        local getObjects2 = game:GetObjects("rbxassetid://" .. tostring(v521))

        if getObjects2 and #getObjects2 > 0 then
            v522 = f143(getObjects2[1])
        end
end)
end

if v522 then
    v516.Cache[v521] = v522
end

return v522
end

v516.Checks = setmetatable({}, { __mode = "k" })

function v516.RefreshChecks()
    local currentId = v516.CurrentId

    for key30, value68 in pairs(v516.Checks) do
        if key30.Parent then
            key30.Visible = currentId ~= nil
            and (value68[1] == currentId or value68[2] == currentId)
        end
end
end

function v516.Stop()
    local track = v516.Track

    v516.Track = nil
    v516.Suspended = nil
    v516.CurrentId = nil
    v516.RefreshChecks()

    if track then
        pcall(function() track:Stop(config.FadeOut) end)
    end
end

function v516:Play()
    local humanoid5 = v3.Humanoid
    local v523 = not humanoid5 or humanoid5.Health <= 0
    local animation

    if v523 then
        return
    else
        v516.Token = v516.Token + 1
        local token = v516.Token
        v516.Stop()
        local v524 = v516.Resolve(self) or tonumber(self)

        if token ~= v516.Token then
            return
        end

    if not v524 then
        return
    end

humanoid5 = v3.Humanoid

if not humanoid5 or not humanoid5.Parent then
    return
else
    animation = Instance.new("Animation")
    animation.AnimationId = "rbxassetid://" .. tostring(v524)

    local animator = humanoid5:FindFirstChildOfClass("Animator")

    local v525, v526 = pcall(function()
        return (animator or humanoid5):LoadAnimation(animation)
    end)

if not v525 or not v526 then
    return
else
    local action4 = config.HighPriority and Enum.AnimationPriority.Action4
    or Enum.AnimationPriority.Action

    v526.Priority = action4

    if config.StopOthers and animator then
        for index62, value69 in ipairs(animator:GetPlayingAnimationTracks()) do
            if value69.Priority ~= action4 then
                value69:Stop()
            end
    end
end

v526.Looped = config.Looped
v526:Play(config.FadeIn, config.Weight == 0 and 0.001 or config.Weight, config.Speed)

if config.TimePosition > 0 and v526.Length > 0 then
    v526.TimePosition = math.clamp(config.TimePosition, 0, 1) * v526.Length
end

v516.Track = v526
v516.CurrentId = tonumber(self)
v516.RefreshChecks()

v526.Stopped:Connect(function()
    if v516.Track == v526 then
        v516.Track = nil
        v516.CurrentId = nil
        v516.RefreshChecks()
    end
end)

return
end
end
end
end

function v516.ApplyLive(p222)
    local track2 = v516.Track

    if not track2 or not track2.IsPlaying then
        return
    end

if p222 == "Speed" then
    track2:AdjustSpeed(config.Speed)
elseif p222 == "Weight" then
    track2:AdjustWeight(config.Weight == 0 and 0.001 or config.Weight)
elseif p222 == "TimePosition" and track2.Length > 0 then
    track2.TimePosition = math.clamp(config.TimePosition, 0, 1) * track2.Length
end
end

function v516.AddSaved(p223, name5, p224, p225)
    local v527 = p223
    v527 = tonumber(v527)

    if not v527 then
        return false, "Invalid ID"
    else
        local function f144()
            for index63, value70 in ipairs(v516.Saved) do
                if tonumber(value70.Id) == v527 then
                    return true
                end
        end

    return false
end

if f144() then
    return false, "Already saved"
else
    local v528 = v516.Resolve(p225 or v527)

    if f144() then
        return false, "Already saved"
    else
        local v529 = 1

        for index64, value71 in ipairs(v516.Saved) do
            v529 = math.max(v529, (tonumber(value71.Idx) or 0) + 1)
        end

    table.insert(v516.Saved, {
    Id = v527, AssetId = p225 or v527, Name = name5, AnimationId = "rbxassetid://" .. tostring(v528 or p225 or v527), Favorite = false, Price = p224 or 0, Idx = v529, })

    v516.SaveToFile()
    return true
end
end
end
end

v516.BindingEntry = nil
v516.BindButton = nil
v516.LastBound = nil

local v530 = {
One = "1", Two = "2", Three = "3", Four = "4", Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9", Zero = "0", LeftShift = "LShift", RightShift = "RShift", LeftControl = "LCtrl", RightControl = "RCtrl", LeftAlt = "LAlt", RightAlt = "RAlt", }

table.insert(v3.KeyChecks, function(p226)
    for index65, value72 in ipairs(v516.Saved) do
        if value72 ~= v516.BindingEntry and value72.Keybind == p226.Name then
            return "emote " .. (value72.Name or "?")
        end
end
end)

function v516.KeyText(p227)
    if not p227.Keybind then
        return "KEY"
    end

return "[" .. (v530[p227.Keybind] or p227.Keybind) .. "]"
end

function v516.CancelBind()
    v516.BindingEntry = nil
    v516.BindButton = nil
    v3.BindingEmote = false
end

function v516.BeginBind(p228, text34)
    if v3.PianoPlaying then
        return
    end

v516.CancelBind()
v516.BindingEntry = p228
v516.BindButton = text34

v3.BindingEmote = true
text34.Text = "..."
f21("Press a key for " .. (p228.Name or "emote") .. "  (Backspace = clear, Esc = cancel)")
end

f4(runService.RenderStepped:Connect(function()
    local suspended, track3

    if not f5() then
        return
    else
        local humanoid6 = v3.Humanoid
        local getState = humanoid6 and humanoid6:GetState()

        local v531 = humanoid6 ~= nil
        and (humanoid6.MoveDirection.Magnitude > 0.1
        or getState == Enum.HumanoidStateType.Jumping
        or getState == Enum.HumanoidStateType.Freefall)

        suspended = v516.Suspended

        if suspended then
            if config.StopWhenMoving or not config.ResumeAfterMove or not humanoid6
            or humanoid6.Health <= 0 then
            v516.Suspended = nil
            return
        elseif v531 then
            suspended.StillSince = nil
            return
        else
            suspended.StillSince = suspended.StillSince or os.clock()

            if os.clock() - suspended.StillSince < 0.15 then
                return
            end

        v516.Suspended = nil

        if pcall(function()
            local fadeIn = config.FadeIn

            suspended.Track:Play(
            fadeIn, config.Weight == 0 and 0.001 or config.Weight, config.Speed
            )

            local timePosition = 0

            if config.TimePosition > 0 and suspended.Track.Length > 0 then
                timePosition = math.clamp(config.TimePosition, 0, 1) * suspended.Track.Length
            end

        suspended.Track.TimePosition = timePosition
    end) then
v516.Track = suspended.Track
end

return
end
else
    track3 = v516.Track

    if not track3 or not track3.IsPlaying then
        return
    end

if track3.Looped ~= config.Looped then
    track3.Looped = config.Looped
end

if v531 and not config.StopWhenMoving then
    if config.ResumeAfterMove then
        v516.Suspended = { Track = track3, Time = track3.TimePosition }
        v516.Track = nil
        pcall(function() track3:Stop(config.FadeOut) end)
    else
        v516.Stop()
    end
end

return
end
end
end))

function v3.EmoteCleanup()
    v516.Token = v516.Token + 1
    v516.Stop()
end

local v532 = {
idle = true, walk = true, run = true, jump = true, fall = true, climb = true, swim = true, swimidle = true, sit = true, toolnone = true, toolslash = true, toollunge = true, mood = true, }

function v516.GetPlayerEmote(p229)
    local character8 = p229 and p229.Character
    local humanoid7 = character8 and character8:FindFirstChildOfClass("Humanoid")
    local animator2 = humanoid7 and humanoid7:FindFirstChildOfClass("Animator")

    if not animator2 then
        return nil, "Player character is unavailable"
    else
        local v533 = {}
        local animate2 = character8:FindFirstChild("Animate")

        if animate2 then
            for index66, value73 in ipairs(animate2:GetChildren()) do
                if v532[string.lower(value73.Name)] then
                    for index67, value74 in ipairs(value73:GetDescendants()) do
                        if value74:IsA("Animation") then
                            local v534 = tonumber(string.match(value74.AnimationId, "%d+"))

                            if v534 then
                                v533[v534] = true
                            end
                    end
            end
    end
end
end

local v535 = nil
local v536 = -1
local v537 = nil

for index68, value75 in ipairs(animator2:GetPlayingAnimationTracks()) do
    local animation2 = value75.Animation

    local v538 = animation2
    v538 = animation2 and tonumber(string.match(animation2.AnimationId, "%d+"))

    if v538 and not v533[v538] and value75.WeightCurrent > 0.05 then
        local value76 = value75.Priority == Enum.AnimationPriority.Core and 0
        or value75.Priority.Value

        if animate2 or value76 >= Enum.AnimationPriority.Action.Value then
            local v539 = value76 * 10 + value75.WeightCurrent

            if v539 > v536 then
                v536 = v539
                v537 = value75
                v535 = v538
            end
    end
end
end

if not v537 then
    return nil, "No emote playing"
end

return v535, v537
end
end

v3.GetPlayerEmote = v516.GetPlayerEmote

function v3.StopEmote()
    v516.Token = v516.Token + 1
    v516.Stop()
end

function v3.CopyEmote(p230, p231)
    local v540, v541 = v516.GetPlayerEmote(p230)

    if not v540 then
        f21(v541 or "No emote playing")
        return
    end

if not v3.Humanoid or v3.Humanoid.Health <= 0 then
    return
else
    local timePosition2 = v541.TimePosition

    v516.Cache[v540] = v540
    v516.Play(v540)

    local track4 = v516.Track

    if track4 and track4.IsPlaying and track4.Length > 0 then
        track4.TimePosition = timePosition2 % track4.Length
    end

if track4 and not p231 then
    f21("Copied emote from " .. p230.Name)
end

return
end
end

local function f145(p232, text35, udim12, udim13, p233, p234)
    local v542 = f10("TextButton", {
    Position = udim12, Size = udim13, BackgroundColor3 = p233, Text = text35, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamSemibold, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false, }, p232)

    f9(v542, "Button")
    f30(v542, p233)

    if p233 == v38.Input then
        v542.TextColor3 = v38.Text
    end

if p233 == v38.Green or p233 == v38.Accent then
    v542.TextColor3 = v38.Background
end

if p234 then
    v542.MouseButton1Click:Connect(p234)
end

return v542
end

local function f146(p235, placeholderText, udim14, udim15, p236)
    local v543 = f10("TextBox", {
    Position = udim14, Size = udim15, BackgroundColor3 = v38.Input, PlaceholderText = placeholderText, PlaceholderColor3 = v38.Muted, Text = "", TextColor3 = v38.Text, Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false, TextXAlignment = p236 or Enum.TextXAlignment.Left, }, p235)

    f9(v543, "Input")
    f13(v543, 8, 8, 0, 0)
    return v543
end

local function f147(p237)
    local v544 = f145(
    p237, "< PREV", UDim2.new(0, 0, 1, -26), UDim2.new(0, 64, 0, 26), v38.Input
    )

    local v545 = f145(
    p237, "NEXT >", UDim2.new(1, -64, 1, -26), UDim2.new(0, 64, 0, 26), v38.Input
    )

    local v546 = f10("TextBox", {
    Position = UDim2.new(0, 67, 1, -26), Size = UDim2.new(1, -134, 0, 26), BackgroundColor3 = v38.Input, Text = "Page 1", TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 11, ClearTextOnFocus = true, }, p237)

    f9(v546, "Input")
    return v544, v545, v546
end

local function f148(p238, name6, udim16, udim17, p239)
    local v547 = f10("ScrollingFrame", {
    Name = name6, Position = udim16, Size = udim17, BackgroundColor3 = v38.Panel2, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = v38.Border, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, }, p238)

    f9(v547, "Card")
    f13(v547, 4, 4, 4, 4)
    local udim18 = UDim2.fromOffset(6, 6)
    local udim19 = UDim2.fromOffset(170, 164)

    local v548 = f10("UIGridLayout", {
    SortOrder = Enum.SortOrder.LayoutOrder, CellPadding = udim18, CellSize = udim19, }, v547)

    local function f149()
        local v549 = v547.AbsoluteSize.X / (v52.Scale * v56.Scale) - 8 - 6

        if v549 <= 0 then
            return
        else
            local v550 = math.max(2, math.floor((v549 + 6) / 176))
            local v551 = math.floor((v549 - 6 * (v550 - 1)) / v550)
            local udim20 = UDim2.fromOffset(v551, v551 - 6)

            if v548.CellSize ~= udim20 then
                v548.CellSize = udim20
            end

        return
    end
end

v547:GetPropertyChangedSignal("AbsoluteSize"):Connect(f149)
task.defer(f149)
return v547
end

local function f150(p240)
    for index69, value77 in ipairs(p240:GetChildren()) do
        if value77:IsA("GuiObject") then
            value77:Destroy()
        end
end

local findFirstChild4 = p240.Parent and p240.Parent:FindFirstChild(p240.Name .. "Msg")

if findFirstChild4 then
    findFirstChild4:Destroy()
end
end

local function f151(p241, text36, p242)
    local findFirstChild5 = p241.Parent:FindFirstChild(p241.Name .. "Msg")

    if findFirstChild5 then
        findFirstChild5:Destroy()
    end

f10("TextLabel", {
Name = p241.Name .. "Msg", Position = p241.Position, Size = p241.Size, BackgroundTransparency = 1, Text = text36, TextColor3 = p242 or v38.Muted, Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true, ZIndex = 2, }, p241.Parent)
end

local function f152(price)
    local v552 = tonumber(price)

    if v552 and v552 > 0 then
        return "R$" .. tostring(v552), v38.Orange
    end

return "Free", v38.Green
end

local function f153(p243, p244, index70)
    local v553 = f10(
    "Frame", { BackgroundColor3 = v38.Card, BorderSizePixel = 0, LayoutOrder = index70 }, p243
    )

    f9(v553, "Card")
    f14(v553, v38.Accent, 1, 0.2)

    f9(f10("ImageLabel", {
    AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(64, 64), Position = UDim2.new(0.5, 0, 0, 6), BackgroundColor3 = v38.Input, ScaleType = Enum.ScaleType.Fit, Image = "rbxthumb://type=Asset&id=" .. tostring(p244.AssetId or p244.Id) .. "&w=150&h=150", }, v553), 6)

    f10("TextLabel", {
    Size = UDim2.new(1, -12, 0, 14), Position = UDim2.new(0, 6, 0, 74), BackgroundTransparency = 1, Text = p244.Name or "Unknown", TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, }, v553)

    local text37, textColor34 = f152(p244.Price)

    f10("TextLabel", {
    Size = UDim2.new(1, -12, 0, 12), Position = UDim2.new(0, 6, 0, 88), BackgroundTransparency = 1, Text = text37, TextColor3 = textColor34, Font = Enum.Font.GothamBold, TextSize = 10, }, v553)

    f40(v553, p244.Name)
    return v553
end

local function f154(p245, p246, p247)
    local v554 = f54(p245, 22, p247)

    local parent6 = v554[1].Parent
    parent6.Position = UDim2.new(0, 6, 0, p246)
    parent6.Size = UDim2.new(1, -12, 0, 22)

    return v554
end

local v555 = f10("Frame", {
Position = UDim2.new(0, 0, 0, 0), Size = UDim2.new(1, 0, 0, 46), BackgroundTransparency = 1, }, v89)

f15(v555, 0)
f44(v555, "Bundle Animations", "Bundles, emotes, mixes and favorites")

local v556 = f10("Frame", {
Name = "EmoteBody", Position = UDim2.new(0, 0, 0, 88), Size = UDim2.new(1, 0, 1, -88), BackgroundTransparency = 1, }, v89)

local v557 = f10("Frame", {
Name = "EmoteLeft", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, }, v556)

local v558 = f10("Frame", {
Name = "EmoteTabs", Position = UDim2.new(0, 0, 0, 50), Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, }, v89)

local v559 = f10("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }, v558)

f10("UIListLayout", {
FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, }, v559)

local v560 = f10("Frame", {
Name = "EmoteContent", Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, }, v557)

local function f155(visible)
    return f10(
    "Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = visible }, v560
    )
end

local v561 = f155(true)

local v562 = f155(false)
v562.Position = UDim2.new(0, 0, 0, 30)
v562.Size = UDim2.new(1, 0, 1, -30)

v516.SavedKind = "Emotes"

local v563 = f10(
"Frame", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Visible = false }, v560
)

local v564 = f145(
v563, "EMOTES", UDim2.new(0, 0, 0, 0), UDim2.new(0.33333333333333, -3, 1, 0), v38.Accent
)

local v565 = f145(
v563, "BUNDLES", UDim2.new(0.33333333333333, 0, 0, 0), UDim2.new(0.33333333333333, -3, 1, 0), v38.Input
)

local v566 = f145(
v563, "MIX", UDim2.new(0.66666666666667, 0, 0, 0), UDim2.new(0.33333333333333, 0, 1, 0), v38.Input
)

local function f156()
    for key31, value78 in pairs({ Emotes = v564, Bundles = v565, Mix = v566 }) do
        local v567 = v516.SavedKind == key31
        local accent = v567 and v38.Accent or v38.Input

        value78:SetAttribute("Base", accent)
        value78.BackgroundColor3 = accent
        value78.TextColor3 = v567 and Color3.fromRGB(24, 24, 26) or v38.SubText
    end
end

local function f157(savedKind)
    v516.SavedKind = savedKind

    if savedKind ~= "Mix" then
        v3.MixMode = nil
    end

f156()

if v516.Layout then
    v516.Layout()
end
end

v564.MouseButton1Click:Connect(function()
    if v3.PickingBundle and v3.MixCancelPick then
        v3.MixCancelPick()
    end

f157("Emotes")
end)

v565.MouseButton1Click:Connect(function() f157("Bundles") end)

v566.MouseButton1Click:Connect(function()
    if v3.PickingBundle and v3.MixCancelPick then
        v3.MixCancelPick()
    end

v3.MixMode = "Saved"
f157("Mix")
end)

f156()

local v568 = f10("ScrollingFrame", {
Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = v38.Border, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false, }, v560)

f13(v568, 8, 10, 2, 6)
f15(v568, 6)
local v569 = {}

v516.TabDefs = {
{ "Catalog", "EMOTES", 1.2 }, { "Bundles", "BUNDLES", 1.3 }, { "Mix", "MIX", 0.9 }, { "Saved", "★ FAVS", 1.2 }, }

local f158

for index71, value79 in ipairs(v516.TabDefs) do
    local v570 = value79[1]

    local v571 = f10("TextButton", {
    Name = v570 .. "Tab", LayoutOrder = index71, Size = UDim2.new(0.14285714285714, -5, 1, 0), BackgroundColor3 = v38.Input, Text = value79[2], TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextScaled = true, AutoButtonColor = false, }, v559)

    f9(v571, "Button")
    f13(v571, 4, 4, 7, 7)
    f10("UITextSizeConstraint", { MaxTextSize = 14, MinTextSize = 7 }, v571)
    f30(v571, v38.Input)
    v569[v570] = v571

    v571.MouseButton1Click:Connect(function()
        if v3.PickingBundle and v570 ~= "Bundles" and v570 ~= "Saved" then
            if v3.MixCancelPick then
                v3.MixCancelPick()
            end
    end

if v570 == "Stop" then
    if v3.StopEmote then
        v3.StopEmote()
    end

return
elseif v570 == "Reset" then
    if v3.BundleReset then
        v3.BundleReset()
    end

return
elseif v570 == "Mix" then
    v516.View = "Saved"
    v3.MixMode = "Build"
    f157("Mix")
    return
else
    if v570 == "Saved" then
        v516.View = "Saved"

        if v516.SavedKind == "Mix" and v3.MixMode ~= "Saved" then
            f157("Bundles")
        else
            f157(v516.SavedKind)
        end

    return
end

v516.View = v570

if v516.Layout then
    v516.Layout()
else
    f158(v570)
end

return
end
end)
end

v516.SettingsButton = f10("TextButton", {
AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(30, 24), Position = UDim2.new(1, 0, 0, 2), Text = "⚙", Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false, ZIndex = 2, }, v89)

f52(v516.SettingsButton, "secondary")
f40(v516.SettingsButton, "Animation settings")

v516.SettingsButton.MouseButton1Click:Connect(function()
    if v3.PickingBundle and v3.MixCancelPick then
        v3.MixCancelPick()
    end

v516.View = "Settings"

if v516.Layout then
    v516.Layout()
else
    f158("Settings")
end
end)

local function f159(text38, p248, p249, p250)
    local v572 = f10("TextButton", {
    AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(30, 24), Position = UDim2.new(1, p248, 0, 2), Text = text38, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false, ZIndex = 2, }, v89)

    f52(v572, "secondary")
    f40(v572, p249)
    v572.MouseButton1Click:Connect(p250)
    return v572
end

f159("🔄️", -34, "Reset animations to your original ones", function()
    if v3.PickingBundle and v3.MixCancelPick then
        v3.MixCancelPick()
    end

if v3.BundleReset then
    v3.BundleReset()
end
end)

f159("🟥", -68, "Stop the current animation", function()
    if v3.PickingBundle and v3.MixCancelPick then
        v3.MixCancelPick()
    end

if v3.StopEmote then
    v3.StopEmote()
end
end)

function v516.PaintTabs()
    local view = v516.View

    if view == "Saved" then
        view = v516.SavedKind == "Mix" and v3.MixMode ~= "Saved" and "Mix" or "Saved"
    end

for key32, value80 in pairs(v569) do
    local v573 = key32 == view
    local accent2 = v573 and v38.Accent or v38.Input
    value80:SetAttribute("Base", accent2)

    f12(value80, 0.15, {
    BackgroundColor3 = accent2, TextColor3 = v573 and v38.Background or v38.Text, }):Play()
end

if v516.SettingsButton then
    f53(v516.SettingsButton, v516.View == "Settings" and "primary" or "secondary")
end
end

local function f160()
    local v574 = f142()
    local total4 = 0
    local count9 = 0

    for index72, value81 in ipairs(v516.TabDefs) do
        local v575 = v574
        and (value81[1] == "Bundles" or value81[1] == "Mix" or value81[1] == "Saved")

        v569[value81[1]].Visible = not v575

        if not v575 then
            total4 = total4 + value81[3]
            count9 = count9 + 1
        end
end

local v576 = math.floor(6 * (count9 - 1) / count9)

for index73, value82 in ipairs(v516.TabDefs) do
    v569[value82[1]].Size = UDim2.new(value82[3] / total4, -v576, 1, 0)
end
end

local v577 = f146(
v561, "Search emotes - dance, wave, sit...", UDim2.new(0, 0, 0, 0), UDim2.new(1, -212, 0, 30)
)

f14(v577, v38.Border, 1, 0.3)

local v578 = f145(
v561, "SEARCH", UDim2.new(1, -88, 0, 0), UDim2.new(0, 88, 0, 30), v38.Accent
)

v578.TextColor3 = v38.Background

local v579 = f146(
v561, "Paste emote ID or roblox.com/catalog/... link", UDim2.new(0, 0, 0, 36), UDim2.new(1, -96, 0, 30)
)

f14(v579, v38.Border, 1, 0.3)

local v580 = f145(
v561, "Relevance ▼", UDim2.new(1, -204, 0, 0), UDim2.new(0, 108, 0, 30), v38.Input
)

local v581 = f145(v561, "PLAY", UDim2.new(1, -88, 0, 36), UDim2.new(0, 88, 0, 30), v38.Input)
local v582 = f148(v561, "CatalogGrid", UDim2.new(0, 0, 0, 72), UDim2.new(1, 0, 1, -98), 132)

local v583, v584, v585 = f147(v561)
v583.Visible = false

v584.Visible = false
v585.Visible = false

local v586 = f10("TextLabel", {
Position = UDim2.new(0, 4, 1, -20), Size = UDim2.new(1, -8, 0, 18), BackgroundTransparency = 1, Text = "Emotes loaded: 0", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 8, TextXAlignment = Enum.TextXAlignment.Left, }, v561)

local v587 = {
{ Enum.CatalogSortType.Relevance, "Relevance" }, { Enum.CatalogSortType.PriceHighToLow, "Price H-L" }, { Enum.CatalogSortType.PriceLowToHigh, "Price L-H" }, { Enum.CatalogSortType.MostFavorited, "Most Fav" }, { Enum.CatalogSortType.RecentlyCreated, "Recent" }, { Enum.CatalogSortType.Bestselling, "Bestsell" }, }

local v588 = {
Page = nil, Number = 1, Query = "", SortIndex = 1, Request = 0, Busy = false, }

local v589 = f146(v562, "Search saved...", UDim2.new(0, 0, 0, 0), UDim2.new(1, -96, 0, 30))
f14(v589, v38.Border, 1, 0.3)
local v590 = f145(v562, "+ ADD", UDim2.new(1, -88, 0, 0), UDim2.new(0, 88, 0, 30), v38.Accent)
local v591 = f148(v562, "SavedGrid", UDim2.new(0, 0, 0, 36), UDim2.new(1, 0, 1, -62), 160)

local v592, v593, v594 = f147(v562)
v592.Visible = false

v593.Visible = false
v594.Visible = false

local v595 = f10("TextLabel", {
Position = UDim2.new(0, 4, 1, -20), Size = UDim2.new(1, -8, 0, 18), BackgroundTransparency = 1, Text = "Saved emotes: 0", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 8, TextXAlignment = Enum.TextXAlignment.Left, }, v562)

local v596 = {
Page = 1, MaxPage = 1, SortIndex = 1, FavOnly = false, MaxPrice = -1, MinPrice = -1, }

local v597 = f10("Frame", {
Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, Active = true, Visible = false, ZIndex = 400, }, v51)

local v598 = f10("Frame", {
AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 300, 0, 176), Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundColor3 = v38.Card, BorderSizePixel = 0, ZIndex = 401, }, v597)

f9(v598, "Card")
f14(v598, v38.Border, 1, 0.2)

f10("TextLabel", {
Size = UDim2.new(1, -36, 0, 22), Position = UDim2.new(0, 18, 0, 14), BackgroundTransparency = 1, Text = "Add Custom Emote", TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 402, }, v598)

local v599 = f146(
v598, "Animation or Asset ID", UDim2.new(0, 18, 0, 46), UDim2.new(1, -36, 0, 30)
)

v599.ZIndex = 402

local v600 = f146(
v598, "Custom name (optional)", UDim2.new(0, 18, 0, 82), UDim2.new(1, -36, 0, 30)
)

v600.ZIndex = 402

local v601 = f10("TextButton", {
Size = UDim2.new(0.45, -21, 0, 32), Position = UDim2.new(0, 18, 1, -46), Text = "Cancel", Font = Enum.Font.GothamSemibold, TextSize = 12, AutoButtonColor = false, ZIndex = 402, }, v598)

f52(v601, "secondary")

local v602 = f10("TextButton", {
Size = UDim2.new(0.55, -21, 0, 32), Position = UDim2.new(0.45, 3, 1, -46), Text = "Add Emote", Font = Enum.Font.GothamSemibold, TextSize = 12, AutoButtonColor = false, ZIndex = 402, }, v598)

f52(v602, "primary")
f41(v568, "PLAYBACK")
local v603 = {}

local function f161(p251, key33)
    local v604 = { f50(v568, p251, config[key33], function(p252) config[key33] = p252 end) }
    v603[key33] = v604[2]
end

f161("Keep Playing When Moving", "StopWhenMoving")
f161("Replay After Moving", "ResumeAfterMove")
f161("Looped", "Looped")
f161("Stop Other Animations", "StopOthers")
f161("High Priority", "HighPriority")

f41(v568, "ANIMATION")
local v605 = {}

local function f162(p253, key34, p254, p255, p256)
    v605[key34] = f58(v568, p253, p254, p255, config[key34], p256, function(p257)
        config[key34] = p257
        v516.ApplyLive(key34)
    end, true, f1)
end

f162("Speed", "Speed", 0, 5, 0.05)
f162("Time Position", "TimePosition", 0, 1, 0.01)
f162("Weight", "Weight", 0, 1, 0.01)
f162("Fade In", "FadeIn", 0, 2, 0.05)
f162("Fade Out", "FadeOut", 0, 2, 0.05)

f55(v568, "Reset Emote Settings", "secondary", function()
    for key35, value83 in pairs({
    StopWhenMoving = false, ResumeAfterMove = false, Speed = 1, TimePosition = 0, Weight = 1, FadeIn = 0.1, FadeOut = 0.1, }) do
        config[key35] = value83

        if v603[key35] then
            v603[key35](value83, false)
        end

    if v605[key35] then
        v605[key35](value83, false)
    end
end

v516.ApplyLive("Speed")
v516.ApplyLive("Weight")
end)

function v588.Fetch(p258)
    local catalogSearchParams

    if f142() then
        return {
        IsFinished = true, GetCurrentPage = function()
            return {
            {
            Id = 115314801778770, Name = "Dance If Youre The Best", AssetId = 115314801778770, Price = 0, }, }
        end, AdvanceToNextPageAsync = function() end, }
else
    catalogSearchParams = CatalogSearchParams.new()
    catalogSearchParams.SearchKeyword = p258 or ""
    catalogSearchParams.CategoryFilter = Enum.CatalogCategoryFilter.None
    catalogSearchParams.SalesTypeFilter = Enum.SalesTypeFilter.All
    catalogSearchParams.AssetTypes = { Enum.AvatarAssetType.EmoteAnimation }
    catalogSearchParams.IncludeOffSale = true
    catalogSearchParams.SortType = v587[v588.SortIndex][1]
    catalogSearchParams.Limit = 30

    local v606, v607 = pcall(function()
        return avatarEditorService:SearchCatalog(catalogSearchParams)
    end)

return v606 and v607 or nil
end
end

function v588.UpdatePager()
    v585.Text = "Page " .. tostring(v588.Number)
    v583.Visible = v588.Number > 1
    v584.Visible = v588.Page ~= nil and not v588.Page.IsFinished
end

function v588.Render()
    f150(v582)

    if not v588.Page then
        v585.Text = "Error"
        v583.Visible = false
        v584.Visible = false

        f151(v582, [[
        Could not load the catalog.
        Press REFRESH to try again.]], v38.Red)

        return
    else
        local v608, v609 = pcall(function() return v588.Page:GetCurrentPage() end)

        if not v608 or not v609 then
            v585.Text = "Error"
            f151(v582, "Could not read this page.", v38.Red)
            return
        end

    if #v609 == 0 then
        f151(v582, "No emotes found.")
    end

for index74, value84 in ipairs(v609) do
    local v610 = value84
    local assetId = v610.AssetId or v610.Id

    local v611 = f154(f153(v582, v610, index74), 104, {
    { "PLAY", "primary", function() v516.Play(assetId) end }, { "SAVE", "success" }, })[2]

    v611.MouseButton1Click:Connect(function()
        v611.Text = "..."

        local v612, v613 = v516.AddSaved(
        v610.Id, v610.Name or "Unknown", v610.Price or 0, assetId
        )

        if v612 then
            f21("Saved " .. (v610.Name or "emote"))
        elseif v613 then
            f21(v613)
        end

    if v611 and v611.Parent then
        v611.Text = v612 and "SAVED" or "HAVE"

        task.delay(1, function()
            if v611 and v611.Parent then
                v611.Text = "SAVE"
            end
    end)
end
end)
end

v588.UpdatePager()
return
end
end

function v588.Search(p259)
    v588.Query = p259 or ""
    v588.Number = 1
    v588.Request = v588.Request + 1

    local request = v588.Request
    v585.Text = "Loading..."
    local page = v588.Fetch(v588.Query)

    if request ~= v588.Request then
        return
    end

v588.Page = page
v588.Render()
end

function v588.GoTo(p260)
    local v614

    if v588.Busy then
        return
    else
        v588.Busy = true
        v585.Text = "Loading..."
        v614 = v588.Fetch(v588.Query)
        local v615 = 1

        if v614 then
            for j = 2, p260 do
                if v614.IsFinished then
                    break
                end

            if not pcall(function() v614:AdvanceToNextPageAsync() end) then
            break
        end

    v615 = j
end

v588.Page = v614
v588.Number = v615
end

v588.Busy = false
v588.Render()

if v614 and v615 < p260 then
    f21("Last available page is " .. tostring(v615))
end

return
end
end

function v588.Next()
    if v588.Busy or not v588.Page or v588.Page.IsFinished then
        return
    else
        v588.Busy = true
        local v616 = pcall(function() v588.Page:AdvanceToNextPageAsync() end)
        v588.Busy = false

        if v616 then
            v588.Number = v588.Number + 1
            v588.Render()
        end

    return
end
end

function v588.Previous()
    if v588.Number > 1 then
        v588.GoTo(v588.Number - 1)
    end
end

v578.MouseButton1Click:Connect(function() v588.Search(v577.Text) end)

v577.FocusLost:Connect(function(p261)
    if p261 then
        v588.Search(v577.Text)
    end
end)

v580.MouseButton1Click:Connect(function()
    v588.SortIndex = v588.SortIndex % #v587 + 1
    v580.Text = v587[v588.SortIndex][2] .. " ▼"
    v588.Search(v588.Query)
end)

v584.MouseButton1Click:Connect(v588.Next)
v583.MouseButton1Click:Connect(v588.Previous)

v585.FocusLost:Connect(function(p262)
    local v617 = p262 and tonumber(string.match(v585.Text, "%d+"))

    if not v617 or v617 < 1 then
        v588.UpdatePager()
        return
    else
        local v618 = math.floor(v617)

        if v618 == v588.Number then
            v588.UpdatePager()
            return
        end

    v588.GoTo(v618)
    return
end
end)

function v596.Render()
    f150(v591)
    v516.CancelBind()
    local v619 = string.lower(v589.Text or "")
    local v620 = {}

    for index75, value85 in ipairs(v516.Saved) do
        local v621 = v619 == ""
        local name7 = value85.Name or ""

        if v621 or string.find(string.lower(name7), v619, 1, true) then
            local favOnly = v596.FavOnly
            local v622 = tonumber(value85.Price) or 0
            local v623 = true

            if favOnly and not value85.Favorite then
                v623 = false
            end

        if v596.MaxPrice >= 0 and v622 > v596.MaxPrice then
            v623 = false
        end

    if v596.MinPrice >= 0 and v622 < v596.MinPrice then
        v623 = false
    end

if v623 then
    table.insert(v620, value85)
end
end
end

table.sort(v620, function(p263, p264)
    local v624 = p263.Favorite == true

    if v624 ~= (p264.Favorite == true) then
        return v624
    else
        local sortIndex = v596.SortIndex

        if sortIndex == 1 then
            return (p263.Idx or 0) > (p264.Idx or 0)
        elseif sortIndex == 2 then
            return (p263.Idx or 0) < (p264.Idx or 0)
        elseif sortIndex == 3 then
            return string.lower(p263.Name or "") < string.lower(p264.Name or "")
        elseif sortIndex == 4 then
            return string.lower(p263.Name or "") > string.lower(p264.Name or "")
        elseif sortIndex == 5 then
            return (tonumber(p263.Price) or 0) > (tonumber(p264.Price) or 0)
        else
            if sortIndex == 6 then
                return (tonumber(p263.Price) or 0) < (tonumber(p264.Price) or 0)
            end

        return false
    end
end
end)

v596.MaxPage = math.max(1, math.ceil(#v620 / 10))
v596.Page = math.clamp(v596.Page, 1, v596.MaxPage)

v594.Text = "Page " .. v596.Page .. " / " .. v596.MaxPage
v592.Visible = v596.Page > 1
v593.Visible = v596.Page < v596.MaxPage

if #v620 == 0 then
    f151(v591, #v516.Saved == 0 and [[
    No saved emotes yet.
    Save some from the Catalog or use + ADD.]] or "No saved emotes match your filters.")

    return
else
    local v625 = (v596.Page - 1) * 10 + 1
    local v626 = math.min(v625 + 10 - 1, #v620)
    local v627 = v625 - 1

    while true do
        v627 = 1 + v627

        if not (v627 <= v626) then
            break
        end

    local v628 = v627
    local v629 = v620[v628]
    local v630 = f153(v591, v629, v628)

    local v631 = f10("TextButton", {
    AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(24, 24), Position = UDim2.new(1, -3, 0, 3), BackgroundTransparency = 1, Text = v629.Favorite and "★" or "☆", TextColor3 = v629.Favorite and v38.Orange or v38.Muted, Font = Enum.Font.GothamBold, TextSize = 16, AutoButtonColor = false, ZIndex = 3, }, v630)

    f40(v631, "Favorite")

    v631.MouseButton1Click:Connect(function()
        v629.Favorite = not v629.Favorite
        v516.SaveToFile()
        v596.Render()
    end)

f154(v630, 104, {
{ "PLAY", "primary", function() v516.Play(v629.Id) end }, {
v629.Slot and "Slot " .. v629.Slot or "SLOT", v629.Slot and "success" or "secondary", nil, "Click to open the wheel and pick which slot this emote goes in.", }, })[2].MouseButton1Click:Connect(function()
    v516.OpenAssign(v629)
end)

f154(v630, 130, {
{
"ID", "secondary", function()
    local gsub = tostring(v629.AnimationId):gsub("rbxassetid://", "")

    if setclipboard then
        setclipboard(gsub)
    else
        f21("Animation ID: " .. gsub)
    end
end, }, {
"DEL", "danger", function()
    for index76, value86 in ipairs(v516.Saved) do
        if value86 == v629 then
            table.remove(v516.Saved, index76)
            break
        end
end

v516.SaveToFile()
f21((v629.Name or "Emote") .. " removed")
v596.Render()
end, }, })
end

return
end
end

function v3.CancelEmoteBind()
    if not v516.BindingEntry then
        return
    end

v516.CancelBind()
v596.Render()
end

f4(userInputService.InputBegan:Connect(function(input8, p265)
    if not f5() then
        return
    elseif input8.UserInputType ~= Enum.UserInputType.Keyboard then
        return
    else
        local keyCode3 = input8.KeyCode

        if keyCode3 == Enum.KeyCode.Unknown then
            return
        elseif v3.PianoPlaying then
            return
        else
            local bindingEntry = v516.BindingEntry

            if bindingEntry then
                if keyCode3 == Enum.KeyCode.Escape then
                    v516.CancelBind()
                    v596.Render()
                    return
                elseif keyCode3 == Enum.KeyCode.Backspace then
                    bindingEntry.Keybind = nil

                    v516.CancelBind()
                    v516.SaveToFile()

                    v596.Render()
                    return
                else
                    local v632 = v3.KeyOwner(keyCode3)

                    if v632 then
                        f21(keyCode3.Name .. " is already used by " .. v632)
                        return
                    end

                bindingEntry.Keybind = keyCode3.Name

                v516.CancelBind()
                v516.SaveToFile()

                v596.Render()
                f21((bindingEntry.Name or "Emote") .. " bound to " .. keyCode3.Name)
                return
            end
    else
        if p265 or v3.BindingKey or v3.BindingClickTPKey or v3.BindingToggleKey
        or v3.BindingFreecamKey or v3.BindingWaypointKey then
        return
    end

return
end
end
end
end))

v589:GetPropertyChangedSignal("Text"):Connect(function()
    v596.Page = 1
    v596.Render()
end)

v592.MouseButton1Click:Connect(function()
    if v596.Page > 1 then
        v596.Page = v596.Page - 1
        v596.Render()
    end
end)

v593.MouseButton1Click:Connect(function()
    if v596.Page < v596.MaxPage then
        v596.Page = v596.Page + 1
        v596.Render()
    end
end)

v594.FocusLost:Connect(function(p266)
    local v633 = p266 and tonumber(string.match(v594.Text, "%d+"))

    if v633 then
        v596.Page = math.clamp(math.floor(v633), 1, v596.MaxPage)
    end

v596.Render()
end)

v590.MouseButton1Click:Connect(function()
    v599.Text = ""
    v600.Text = ""
    v597.Visible = true
end)

v601.MouseButton1Click:Connect(function() v597.Visible = false end)

v602.MouseButton1Click:Connect(function()
    local v634 = tonumber(v599.Text)

    if not v634 then
        return
    else
        local text39 = v600.Text ~= "" and v600.Text or "Custom ID: " .. tostring(v634)
        v602.Text = "Adding..."
        local v635, v636 = v516.AddSaved(v634, text39, 0)
        v602.Text = "Add Emote"

        if v635 then
            v597.Visible = false
            v596.Render()
            f21("Saved " .. text39)
        end

    return
end
end)

local v637 = {}

local function f163(p267, input9, cardHover)
    if p267:FindFirstChild("Shimmer") then
        return
    end

tweenService:Create(f10("UIGradient", {
Name = "Shimmer", Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, input9), ColorSequenceKeypoint.new(0.5, cardHover), ColorSequenceKeypoint.new(1, input9), }), Rotation = 35, Offset = Vector2.new(-1, 0), }, p267), TweenInfo.new(
1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1
), { Offset = Vector2.new(1, 0) }):Play()
end

local function f164(p268, text40, p269, p270, p271, textSize, p272)
    local v638 = p269 == "L"

    local v639 = f10("TextButton", {
    AnchorPoint = Vector2.new(v638 and 0 or 1, 0), Size = UDim2.fromOffset(p271, 22), Position = UDim2.new(v638 and 0 or 1, p270, 0, 10), BackgroundTransparency = 1, Text = text40, TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = textSize, AutoButtonColor = false, ZIndex = 6, }, p268)

    if p272 then
        v639.MouseButton1Click:Connect(p272)
    end

return v639
end

local function f165(p273, p274, layoutOrder3, p275)
    local v640 = tostring(p274.AssetId or p274.Id)
    local v641 = tostring(p274.Name or "Unknown")
    local v642 = "rbxthumb://type=Asset&id=" .. v640 .. "&w=150&h=150"

    local v643 = f10("Frame", {
    Name = "EmoteCard", BackgroundColor3 = v38.Card, BorderSizePixel = 0, LayoutOrder = layoutOrder3, }, p273)

    f9(v643, "Card")
    f14(v643, v38.Border, 1, 0.5)

    local v644 = f10("Frame", {
    Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 1, -56), BackgroundColor3 = v38.Background, BorderSizePixel = 0, ClipsDescendants = true, }, v643)

    f9(v644, 6)

    local v645 = f10("ImageLabel", {
    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 2, Image = "", }, v644)

    local v646

    if v637[v640] then
        v645.Image = v642
        v645.ImageTransparency = 0
    else
        v646 = f10("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 1, }, v644)

        f163(v646, v38.Input, v38.CardHover)

        v3.LoadThumb(v645, v642, function(p276)
            if p276 then
                v637[v640] = true
            end

        if v646.Parent then
            v646:Destroy()
        end

    f12(v645, 0.2, { ImageTransparency = 0 }):Play()
end)
end

local v647 = f10("Frame", {
Position = UDim2.new(0, 6, 1, -44), Size = UDim2.new(1, -12, 0, 38), BackgroundColor3 = v38.Input, BorderSizePixel = 0, }, v643)

f9(v647, 6)

f10("UITextSizeConstraint", { MaxTextSize = 13, MinTextSize = 7 }, (f10("TextLabel", {
Position = UDim2.fromOffset(6, 0), Size = UDim2.new(1, -12, 1, 0), BackgroundTransparency = 1, Text = string.upper(v641), TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextScaled = true, TextWrapped = true, }, v647)))

local v648 = f10("TextButton", {
Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 3, }, v643)

v648.MouseEnter:Connect(function()
    f12(v643, 0.12, { BackgroundColor3 = v38.CardHover }):Play()
end)

v648.MouseLeave:Connect(function()
    f12(v643, 0.12, { BackgroundColor3 = v38.Card }):Play()
end)

v648.MouseButton1Click:Connect(function()
    if p275 then
        p275()
    end
end)

local v649 = f10("TextLabel", {
AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = Color3.fromRGB(70, 200, 110), Text = "✓", TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 6, Visible = false, ZIndex = 7, }, v643)

f9(v649, 9)
local v650 = { tonumber(p274.AssetId), tonumber(p274.Id) }
v516.Checks[v649] = v650
local currentId2 = v516.CurrentId
v649.Visible = currentId2 ~= nil and (v650[1] == currentId2 or v650[2] == currentId2)
return v643
end

local function f166(p277)
    local findFirstChild6 = p277.Parent and p277.Parent:FindFirstChild(p277.Name .. "Msg")

    if findFirstChild6 then
        findFirstChild6:Destroy()
    end
end

local function f167(id)
    local v651 = tonumber(id)

    for index77, value87 in ipairs(v516.Saved) do
        if tonumber(value87.Id) == v651 then
            return value87
        end
end

return nil
end

v588.Results = {}
v588.Drawn = 0
v588.DrawGen = 0
v588.Loading = false

local function f168()
    local v652 = v588.Page ~= nil and not v588.Page.IsFinished

    v586.Text = "Emotes loaded: " .. #v588.Results .. (v652 and "  •  scroll down for more" or "")
end

local function f169(p278, p279)
    local assetId2 = p278.AssetId or p278.Id
    local v653 = tostring(p278.Name or "Unknown")
    local v654 = f165(v582, p278, p279, function() v516.Play(assetId2) end)
    local v655 = false

    local v656

    v656 = f164(v654, f167(p278.Id) and "★" or "☆", "L", 8, 26, 11, function()
        if v655 then
            return
        else
            local v657 = f167(p278.Id)

            if v657 then
                for index78, value88 in ipairs(v516.Saved) do
                    if value88 == v657 then
                        table.remove(v516.Saved, index78)
                        break
                    end
            end

        v516.SaveToFile()

        v656.Text = "☆"
        v656.TextColor3 = v38.Text

        return
    end

v655 = true
v656.Text = "…"

task.spawn(function()
    local v658, v659 = v516.AddSaved(
    p278.Id, p278.Name or "Unknown", p278.Price or 0, assetId2
    )

    v655 = false

    if v656 and v656.Parent then
        local v660 = f167(p278.Id) ~= nil
        v656.Text = v660 and "★" or "☆"

        local v661 = v656
        v661.TextColor3 = v660 and v38.Orange or v38.Text
    end
end)

return
end
end)

if f167(p278.Id) then
    v656.TextColor3 = v38.Orange
end

f164(v654, "ID", "L", 34, 26, 9, function()
    local v662 = setclipboard or toclipboard

    if v662 and pcall(v662, tostring(assetId2)) then
        f21("Copied emote ID " .. tostring(assetId2))
    else
        f21("Emote ID: " .. tostring(assetId2))
    end
end)
end

function v588.Draw(p280)
    v588.DrawGen = v588.DrawGen + 1
    local drawGen = v588.DrawGen

    if not p280 then
        f150(v582)
        v588.Drawn = 0
        v582.CanvasPosition = Vector2.new(0, 0)
    else
        f166(v582)
    end

local results = v588.Results

if #results == 0 then
    f151(v582, "No emotes found.")
end

f168()

task.spawn(function()
    local v663 = v3.NewPacer(4)

    while v588.Drawn < #results do
        if drawGen ~= v588.DrawGen then
            return
        end

    v588.Drawn = v588.Drawn + 1
    pcall(f169, results[v588.Drawn], v588.Drawn)
    v663()
end
end)
end

local function f170()
    v557.Size = UDim2.new(1, 0, 1, 0)

    v568.Parent = v560
    v568.Position = UDim2.new(0, 0, 0, 0)
    v568.Size = UDim2.new(1, 0, 1, 0)

    f160()
    f158(v516.View)
end

function v588.LoadMore()
    local page2 = v588.Page

    if v588.Loading or not page2 or page2.IsFinished then
        return
    end

if v588.Drawn < #v588.Results then
    return
end

v588.Loading = true
local request2 = v588.Request
v586.Text = "Loading more..."

task.spawn(function()
    local v664 = pcall(function() page2:AdvanceToNextPageAsync() end)

    if request2 == v588.Request then
        if v664 then
            local v665, v666 = pcall(function() return page2:GetCurrentPage() end)

            if v665 and v666 then
                for index79, value89 in ipairs(v666) do
                    table.insert(v588.Results, value89)
                end
        end

    v588.Draw(true)
else
    f168()
end
end

v588.Loading = false
end)
end

function v588.Search(p281)
    v588.Query = p281 or ""
    v588.Number = 1
    v588.Request = v588.Request + 1

    local request3 = v588.Request

    v588.Page = nil
    v588.Results = {}
    v588.Drawn = 0
    v588.Loading = false
    v588.DrawGen = v588.DrawGen + 1

    f150(v582)
    f151(v582, "Loading...", v38.SubText)
    v586.Text = "Loading..."
    local v667 = v588.Fetch(v588.Query)

    if request3 ~= v588.Request then
        return
    elseif not v667 then
        v586.Text = "Error"

        f151(v582, [[
        Could not load the catalog.
        Press SEARCH to try again.]], v38.Red)

        return
    else
        local v668, v669 = pcall(function() return v667:GetCurrentPage() end)

        if not v668 or not v669 then
            v586.Text = "Error"
            f151(v582, "Could not read this page.", v38.Red)
            return
        end

    v588.Page = v667
    v588.Results = v669
    v588.Draw(false)

    return
end
end

function v588.Render()
    v588.Draw(false)
end

function v588.UpdatePager()
    f168()
end

v582:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
    if v582.CanvasPosition.Y <= 0 then
        return
    end

if v582.AbsoluteCanvasSize.Y - (v582.CanvasPosition.Y + v582.AbsoluteSize.Y) < 200 then
    v588.LoadMore()
end
end)

local function f171()
    local text41 = v579.Text or ""
    local v670 = tonumber(string.match(text41, "catalog/(%d+)") or string.match(text41, "(%d+)"))

    if not v670 then
        return
    end

task.spawn(v516.Play, v670)
end

v581.MouseButton1Click:Connect(f171)

v579.FocusLost:Connect(function(p282)
    if p282 then
        f171()
    end
end)

function v596.Render()
    f150(v591)
    v516.CancelBind()
    v596.DrawGen = (v596.DrawGen or 0) + 1
    local drawGen2 = v596.DrawGen
    local v671 = string.lower(v589.Text or "")
    local v672 = {}

    for index80, value90 in ipairs(v516.Saved) do
        local name8 = value90.Name or ""

        if v671 == "" or string.find(string.lower(name8), v671, 1, true) then
            table.insert(v672, value90)
        end
end

table.sort(v672, function(p283, p284) return (p283.Idx or 0) > (p284.Idx or 0) end)
v595.Text = "Saved emotes: " .. #v672

if #v672 == 0 then
    f151(v591, #v516.Saved == 0 and [[
    No saved emotes yet.
    Press the star on an emote to save it, or use + ADD.]] or "No saved emotes match your search.")

    return
end

task.spawn(function()
    local v673 = v3.NewPacer(4)

    for index81, value91 in ipairs(v672) do
        if drawGen2 ~= v596.DrawGen then
            return
        end

    v673()
end
end)
end

function f158(p285)
    local v674 = p285

    if (v674 == "Saved" or v674 == "Bundles") and f142() then
        v674 = "Catalog"
    end

v516.View = v674
local v675 = v674 == "Saved" and v516.SavedKind == "Bundles"
local v676 = v674 == "Saved" and v516.SavedKind == "Mix"
local v677 = v674 == "Bundles" or v675
v561.Visible = v674 == "Catalog"
v562.Visible = v674 == "Saved" and not v675 and not v676
v563.Visible = v674 == "Saved" and (not v676 or v3.MixMode == "Saved")
v568.Visible = v674 == "Settings"

if v3.SetBundleVisible then
    v3.SetBundleVisible(v677, v675 and "Saved" or "Discover")
end

if v3.SetMixVisible then
    v3.SetMixVisible(v676, v3.MixMode)
end

v516.PaintTabs()

if v674 == "Saved" and not v675 and not v676 then
    v596.Render()
end
end

table.insert(v53, f170)
v516.Layout = f170

function v3.RefreshEmoteView()
    f170()
end

function v3.RefreshEmoteTabs()
    v516.PaintTabs()
end

function v3.ShowMixBuilder()
    v516.View = "Saved"
    v3.MixMode = "Build"
    f157("Mix")
end

function v3.ShowBundlesForPick()
    v516.View = "Bundles"
    v3.MixMode = "Build"
    f170()
end

function v516.OnCharacter()
    v516.Track = nil
    v516.Suspended = nil
    v516.CurrentId = nil
    v516.RefreshChecks()

    local v678 = f142()
    f160()

    if v516.LastRig ~= v678 then
        v516.LastRig = v678

        if v678 and v516.View == "Saved" then
            f158("Catalog")
        end

    task.spawn(v588.Search, v588.Query)
end
end

v3.OnCharacterChanged = v516.OnCharacter

local v679 = {
[Enum.KeyCode.One] = 1, [Enum.KeyCode.Two] = 2, [Enum.KeyCode.Three] = 3, [Enum.KeyCode.Four] = 4, [Enum.KeyCode.Five] = 5, [Enum.KeyCode.Six] = 6, [Enum.KeyCode.Seven] = 7, [Enum.KeyCode.Eight] = 8, }

local v680 = f10("TextButton", {
Name = "EmoteWheel", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Visible = false, ZIndex = 350, }, v51)

local v681 = f10("CanvasGroup", {
GroupTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(320, 320), BackgroundColor3 = Color3.fromRGB(18, 18, 22), BackgroundTransparency = 0.12, BorderSizePixel = 0, ZIndex = 351, }, v680)

f9(v681, 160)
f14(v681, v38.Border, 2, 0.3)
local v682 = f10("UIScale", {}, v681)

local function f172(p286, p287, p288, p289)
    return tweenService:Create(p286, TweenInfo.new(
    v3.Animations and p287 or 0, p288, Enum.EasingDirection.Out
    ), p289)
end

local count10 = 0

local v683 = f10("TextLabel", {
AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(120, 50), BackgroundTransparency = 1, Text = [[
Select an
Emote]], TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 10, TextWrapped = true, ZIndex = 353, }, v681)

for k = 1, 8 do
    local v684 = (k - 1) * 45 + 22.5
    local v685 = math.rad(v684)

    f10("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, math.sin(v685) * 106, 0.5, -math.cos(v685) * 106), Size = UDim2.fromOffset(2, 108), Rotation = v684, BackgroundColor3 = v38.Border, BackgroundTransparency = 0.35, BorderSizePixel = 0, ZIndex = 352, }, v681)
end

local v686 = {}

for m = 1, 8 do
    local v687 = math.rad((m - 1) * 45)
    local vector6 = Vector2.new(math.sin(v687), -math.cos(v687))

    local v688 = f10("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, vector6.X * 106, 0.5, vector6.Y * 106), Size = UDim2.fromOffset(72, 72), BackgroundColor3 = v38.Accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 352, }, v681)

    f9(v688, 36)

    local icon2 = f10("ImageLabel", {
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(58, 58), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit, Image = "", Visible = false, ZIndex = 353, }, v688)

    f10("TextLabel", {
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, vector6.X * 143, 0.5, vector6.Y * 143), Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, Text = tostring(m), TextColor3 = v38.Muted, Font = Enum.Font.GothamBold, TextSize = 6, ZIndex = 353, }, v681)

    v686[m] = {
    Highlight = v688, Icon = icon2, Plus = f10("TextLabel", {
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 1, Text = "+", TextColor3 = v38.SubText, Font = Enum.Font.GothamBold, TextSize = 16, Visible = false, ZIndex = 353, }, v688), Pop = f10("UIScale", {}, v688), Entry = nil, }
end

local v689

function v516.RefreshWheel()
    local count11 = 0

    while true do
        count11 = 1 + count11

        if not (8 >= count11) then
            break
        end

    local v690 = count11

    local v691 = v686[v690]
    v691.Entry = nil

    for index82, value92 in ipairs(v516.Saved) do
        if value92.Slot == v690 then
            v691.Entry = value92
            break
        end
end

if v691.Entry then
    local v692 = tostring

    local icon3 = v691.Icon

    icon3.Image = "rbxthumb://type=Asset&id=" .. v692(v691.Entry.AssetId or v691.Entry.Id) .. "&w=150&h=150"

    v691.Icon.Visible = true
else
    v691.Icon.Image = ""
    v691.Icon.Visible = false
end

local v693 = v689 ~= nil

local plus = v691.Plus
plus.Visible = v693 and v691.Entry == nil
end
end

local v694 = false

local function f173(getMouseLocation)
    local v695 = getMouseLocation - (v681.AbsolutePosition + v681.AbsoluteSize / 2)

    if v695.Magnitude < v681.AbsoluteSize.X * 0.14 then
        return nil, v695.Magnitude
    end

return math.floor((math.deg(math.atan2(v695.X, -v695.Y)) % 360 + 22.5) / 45) % 8 + 1, v695.Magnitude
end

local v696 = nil

local function f174(key36)
    v696 = key36

    for index83, value93 in ipairs(v686) do
        local v697 = index83 == key36

        f172(value93.Highlight, 0.16, Enum.EasingStyle.Quint, {
        BackgroundTransparency = v697 and 0.5 or 1, }):Play()

        f172(value93.Pop, 0.18, Enum.EasingStyle.Back, { Scale = v697 and 1.15 or 1 }):Play()
    end

local entry = key36 and v686[key36].Entry

if v689 then
    local v698 = key36 and entry and entry ~= v689 and entry or v689

    v683.Text = (v698 == v689 and [[
    Place
    ]] or [[
    Replace
    ]]) .. string.sub(v698.Name or "Emote", 1, 18)
else
    v683.Text = entry and (entry.Name or "Emote") or [[
    Select an
    Emote]]
end

v683.TextTransparency = 0.6
f172(v683, 0.15, Enum.EasingStyle.Quad, { TextTransparency = 0 }):Play()
end

local function f175(input10)
    if input10.UserInputType == Enum.UserInputType.Touch then
        return Vector2.new(input10.Position.X, input10.Position.Y) + guiService:GetGuiInset()
    end

return userInputService:GetMouseLocation()
end

local v699

local function f176()
    v699 = nil

    task.spawn(function()
        local mouseBehavior = userInputService.MouseBehavior
        local count12 = 0

        while true do
            count12 = 1 + count12

            if not (3 >= count12) then
                break
            end

        userInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        runService.RenderStepped:Wait()
    end

userInputService.MouseBehavior = mouseBehavior
end)
end

local v700 = false

function v516.SetWheel(p290, p291)
    if p290 == v694 then
        return
    end

v694 = p290
v3.WheelOpen = p290
v689 = p290 and p291 or nil

if not p290 then
    v700 = false
end

local v701

if p290 then
    v516.RefreshWheel()
    f174(nil)
    count10 = count10 + 1
    v680.Visible = true
    f176()
    v680.BackgroundTransparency = 1
    v681.GroupTransparency = 1
    v682.Scale = 0.8

    for index84, value94 in ipairs(v686) do
        value94.Pop.Scale = 1
        value94.Highlight.BackgroundTransparency = 1
    end

f172(v680, 0.2, Enum.EasingStyle.Quad, { BackgroundTransparency = 0.6 }):Play()
f172(v681, 0.18, Enum.EasingStyle.Quad, { GroupTransparency = 0 }):Play()
f172(v682, 0.28, Enum.EasingStyle.Back, { Scale = 1 }):Play()
else
    count10 = count10 + 1
    v701 = count10

    f172(v680, 0.15, Enum.EasingStyle.Quad, { BackgroundTransparency = 1 }):Play()
    f172(v681, 0.15, Enum.EasingStyle.Quad, { GroupTransparency = 1 }):Play()
    f172(v682, 0.15, Enum.EasingStyle.Quad, { Scale = 0.9 }):Play()

    task.delay(v3.Animations and 0.16 or 0, function()
        if v701 == count10 then
            v680.Visible = false
        end
end)
end
end

function v516.OpenAssign(p292)
    if v3.PianoPlaying then
        return
    end

v516.SetWheel(true, p292)
end

local function f177(key37)
    local v702 = v689

    if not v702 then
        return
    end

f172(v686[key37].Pop, 0.2, Enum.EasingStyle.Back, { Scale = 1.3 }):Play()

f172(v686[key37].Highlight, 0.2, Enum.EasingStyle.Quad, {
BackgroundTransparency = 0.2, }):Play()

v516.SetWheel(false)

if v702.Slot == key37 then
    v702.Slot = nil
    f21((v702.Name or "Emote") .. " removed from wheel")
else
    for index85, value95 in ipairs(v516.Saved) do
        if value95 ~= v702 and value95.Slot == key37 then
            value95.Slot = nil
        end
end

v702.Slot = key37
f21((v702.Name or "Emote") .. " > wheel slot " .. key37)
end

v516.SaveToFile()
v516.RefreshWheel()

v596.Render()
end

local function f178(entry2)
    for index86, value96 in ipairs(v686) do
        if value96.Entry == entry2 then
            f172(value96.Pop, 0.2, Enum.EasingStyle.Back, { Scale = 1.3 }):Play()

            f172(value96.Highlight, 0.2, Enum.EasingStyle.Quad, {
            BackgroundTransparency = 0.2, }):Play()
        end
end

v516.SetWheel(false)
local track5 = v516.Track

if track5 and track5.IsPlaying and v516.LastBound == entry2 then
    v516.Token = v516.Token + 1
    v516.Stop()
else
    v516.LastBound = entry2
    task.spawn(v516.Play, entry2.Id)
end
end

v680.InputChanged:Connect(function(input11)
    if input11.UserInputType == Enum.UserInputType.Touch then
        v699 = f175(input11)
    elseif input11.UserInputType == Enum.UserInputType.MouseMovement then
        v699 = nil
    end
end)

v680.InputBegan:Connect(function(input12)
    if input12.UserInputType ~= Enum.UserInputType.MouseButton1
    and input12.UserInputType ~= Enum.UserInputType.Touch then
    return
elseif not v694 then
    return
else
    local v703 = f175(input12)

    if input12.UserInputType == Enum.UserInputType.Touch then
        v699 = v703
    end

local v704, v705 = f173(v703)

if not v704 or v705 > v681.AbsoluteSize.X / 2 then
    v516.SetWheel(false)
    return
elseif v689 then
    f177(v704)
    return
else
    local entry3 = v686[v704].Entry

    if entry3 then
        f178(entry3)
    else
        f21("Slot " .. v704 .. " is empty - assign it in Emotes > Saved")
    end

return
end
end
end)

f4(runService.RenderStepped:Connect(function()
    if not v694 then
        return
    else
        local v706 = f173(v699 or userInputService:GetMouseLocation())

        if v706 ~= v696 then
            f174(v706)
        end

    return
end
end))

f41(v568, "QUICK EMOTE WHEEL")
local v707

function v516.RefreshWheelKeyText()
    local v708 = v707
    v708.Text = v3.BindingWheelKey and "Press a key..." or "Wheel Key: " .. v3.WheelKey.Name
end

v707 = f55(v568, "Wheel Key: " .. v3.WheelKey.Name, "secondary", function()
    if v3.BindingWheelKey then
        v3.BindingWheelKey = false
    else
        v3.BindingWheelKey = true
        v3.BindingKey = false
        v3.BindingClickTPKey = false
        v3.BindingToggleKey = nil
        v3.BindingFreecamKey = nil
        v3.BindingWaypointKey = nil

        if v3.UpdateKeyUI then
            v3.UpdateKeyUI()
        end

    if v3.UpdateClickTPKeyUI then
        v3.UpdateClickTPKeyUI()
    end

if v3.RefreshToggleKeys then
    v3.RefreshToggleKeys()
end
end

v516.RefreshWheelKeyText()
end, 30, "Click, then press the key that opens the emote wheel. Esc cancels.")

f46(v568, "Assign emotes to slots 1-8 with the SLOT button in Emotes > Saved.", 26)

f4(userInputService.InputBegan:Connect(function(input13, p293)
    if not f5() or input13.UserInputType ~= Enum.UserInputType.Keyboard then
        return
    else
        local keyCode4 = input13.KeyCode

        if keyCode4 == Enum.KeyCode.Unknown then
            return
        elseif v3.BindingWheelKey then
            task.defer(function()
                v3.BindingWheelKey = false
                v516.RefreshWheelKeyText()
            end)

        if keyCode4 ~= Enum.KeyCode.Escape then
            if v3.KeyOwner(keyCode4, "Emote Wheel") then
                f21(keyCode4.Name .. " is already used by " .. v3.KeyOwner(keyCode4, "Emote Wheel"))
            else
                v3.WheelKey = keyCode4
                f21("Emote wheel key set to " .. keyCode4.Name)
            end
    end

return
elseif v3.PianoPlaying then
    return
elseif v694 then
    if keyCode4 == v3.WheelKey and not v700 or keyCode4 == Enum.KeyCode.Escape then
        v516.SetWheel(false)
    elseif v679[keyCode4] then
        if v689 then
            f177(v679[keyCode4])
        else
            local entry4 = v686[v679[keyCode4]].Entry

            if entry4 then
                f178(entry4)
            else
                f21("Slot " .. v679[keyCode4] .. " is empty")
            end
    end
end

return
else
    if p293 or userInputService:GetFocusedTextBox() then
        return
    end

if keyCode4 == v3.WheelKey then
    v516.SetWheel(true)
    v700 = true
end

return
end
end
end))

f4(userInputService.InputEnded:Connect(function(input14)
    if not f5() or input14.UserInputType ~= Enum.UserInputType.Keyboard then
        return
    end

if input14.KeyCode ~= v3.WheelKey or not v694 or not v700 or v689 then
    return
else
    local entry5 = v696 and v686[v696] and v686[v696].Entry

    if entry5 then
        f178(entry5)
    else
        v516.SetWheel(false)
    end

return
end
end))

v516.RefreshWheel()
v3.EmoteUI = { Content = v560, Settings = v568 }

v516.LoadFromFile()
v516.RefreshWheel()

f158("Catalog")

v3.Later(function()
    if f5() then
        v516.OnCharacter()
    end
end, 3)
end))

if v3.EmoteInitError then
    warn("[AdminPanel/Emotes] Emotes page failed to initialize: " .. tostring(v3.EmoteInitError))
end

v3.Loader.Set("Loading bundles...", 0.65)

v3.BundleInitError = select(2, pcall(function()
    local emoteUI = v3.EmoteUI

    if not emoteUI then
        error("Emotes page is not ready")
    end

local v709 = {
idleanimation = "idle", walkanimation = "walk", runanimation = "run", jumpanimation = "jump", fallanimation = "fall", climbanimation = "climb", swimidleanimation = "swimidle", swimanimation = "swim", }

local v710 = {
idleanimation = "Idle", walkanimation = "Walk", runanimation = "Run", jumpanimation = "Jump", fallanimation = "Fall", climbanimation = "Climb", swimidleanimation = "S.Idle", swimanimation = "Swim", }

local v711 = {
idleanimation = "Idle", walkanimation = "Walk", runanimation = "Run", jumpanimation = "Jump", fallanimation = "Fall", climbanimation = "Climb", swimidleanimation = "Swim Idle", swimanimation = "Swim", }

local v712 = {
"idleanimation", "walkanimation", "runanimation", "jumpanimation", "fallanimation", "climbanimation", "swimidleanimation", "swimanimation", }

local v713 = v3.Folders.Bundles .. "/BundleCache.json"
local v714 = v3.Folders.Bundles .. "/Equipped.json"
local v715 = v3.Folders.Bundles .. "/Bookmarks.json"
local v716 = v3.Folders.Bundles .. "/Settings.json"
v3.Migrate("animation_bundle_data_cache.json", v713)

pcall(function()
    if delfile and isfile then
        for index87, value97 in ipairs({
        v714, v3.Folders.Bundles .. "/Originals_" .. tostring(game.PlaceId) .. ".json", }) do
            if isfile(value97) then
                delfile(value97)
            end
    end
end
end)

v3.Migrate("FeUgcAnim_Bookmarks.json", v715)
v3.Migrate("FeUgcAnim_Settings.json", v716)

local function f179(p294)
    local v717, v718 = pcall(function()
        if isfile and not isfile(p294) then
            return nil
        end

    return readfile(p294)
end)

if v717 and v718 then
    local v719, v720 = pcall(function() return httpService:JSONDecode(v718) end)
    return v719 and type(v720) == "table" and v720 or {}
end

return {}
end

local function f180(p295, p296)
    if p295 == v714 then
        return
    end

pcall(function() writefile(p295, httpService:JSONEncode(p296)) end)
end

local v721 = {
Items = {}, Buttons = {}, Strokes = {}, Tab = "Discover", Page = 1, Results = {}, SavedList = {}, Cursor = nil, Slot = "idleanimation", Track = nil, Type = nil, Name = "None", Id = nil, Gen = 0, Conn = nil, Request = 0, Loaded = false, Detail = false, Asset = {}, File = f179(v713), Equipped = {}, Bookmarks = f179(v715), Settings = f179(v716), }

if v721.Settings.autoEquip == nil then
    v721.Settings.autoEquip = true
end

v721.Draft = {}
v721.Picking = nil

v3.Later(function()
    local v722, v723 = pcall(function()
        return game:HttpGet("https://raw.githubusercontent.com/TribalFootball/TuffTeto/main/animation_bundle_data_cache.json")
    end)

if not (v722 and v723) then
    return
else
    v3.WaitCalm()
    local v724, v725 = pcall(function() return httpService:JSONDecode(v723) end)

    if not v724 or type(v725) ~= "table" then
        return
    else
        local count13 = 0

        for key38, value98 in pairs(v725) do
            if not v721.File[key38] then
                v721.File[key38] = value98
            end

        count13 = count13 + 1

        if count13 % 200 == 0 then
            v3.WaitCalm()
        end
end

v3.WaitCalm()
f180(v713, v721.File)
return
end
end
end, 1)

v721.Original = nil

local function f181(animate3)
    local v726 = {}

    for index88, value99 in ipairs(animate3:GetChildren()) do
        local v727 = {}

        for index89, value100 in ipairs(value99:GetChildren()) do
            if value100:IsA("Animation") then
                local weight = value100:FindFirstChild("Weight")

                table.insert(v727, {
                Name = value100.Name, AnimationId = value100.AnimationId, Weight = weight and weight:IsA("NumberValue") and weight.Value or nil, })
            end
    end

if #v727 > 0 then
    v726[value99.Name] = v727
end
end

return v726
end

local function f182(p297, animate4)
    local v728 = {}
    local v729 = false

    f4(animate4.DescendantAdded:Connect(function(descendant2)
        if not descendant2:IsA("Animation") or animate4.Disabled then
            return
        else
            local parent7 = descendant2.Parent

            if not parent7 or parent7 == animate4 then
                return
            end

        v728[parent7.Name] = true

        if v729 then
            return
        end

    v729 = true

    task.delay(0.5, function()
        v729 = false

        if not v721.Original or v721.Original.Char ~= p297 or not animate4.Parent then
            table.clear(v728)
            return
        elseif animate4.Disabled then
            task.delay(0.5, function() v728 = {} end)
            return
        else
            local v730 = f181(animate4)

            for key39 in pairs(v728) do
                if v730[key39] then
                    v721.Original.Data[key39] = v730[key39]
                end
        end

    table.clear(v728)
    v33.AdminPanelOriginal = v721.Original
    return
end
end)

return
end
end))
end

local function f183(character9)
    if not character9 then
        return
    end

if v721.Original and v721.Original.Char == character9 then
    return
else
    local animate5 = character9:FindFirstChild("Animate")

    if not animate5 then
        return
    else
        local adminPanelOriginal = v33.AdminPanelOriginal

        if adminPanelOriginal and adminPanelOriginal.Char == character9
        and adminPanelOriginal.Data then
        v721.Original = adminPanelOriginal
        f182(character9, animate5)
        return
    else
        local v731 = f181(animate5)

        if next(v731) == nil then
            return
        end

    v721.Original = { Char = character9, Data = v731 }
    v33.AdminPanelOriginal = v721.Original
    f182(character9, animate5)
    return
end
end
end
end

local function makeAnimation(character10)
    if not character10 then
        return
    else
        f183(character10)
        local waitForChild4 = character10:WaitForChild("Animate", 5)
        local v732 = not waitForChild4
        local waitForChild5 = character10:WaitForChild("Humanoid", 5)

        if v732 or not waitForChild5 then
            return
        end

    for index90, value101 in ipairs(waitForChild5:GetPlayingAnimationTracks()) do
        local v733 = value101

        pcall(function()
            v733:AdjustWeight(0, 0)
            v733:Stop(0)
        end)
end

waitForChild4.Disabled = true

for key40, value102 in pairs(v721.Equipped) do
    local v734 = v709[string.lower(key40)]

    local findFirstChild7 = v734
    findFirstChild7 = v734 and waitForChild4:FindFirstChild(v734)

    if findFirstChild7 and type(value102) == "table" then
        for index91, value103 in ipairs(findFirstChild7:GetChildren()) do
            if value103:IsA("Animation") then
                value103:Destroy()
            end
    end

for index92, value104 in ipairs(value102) do
    local animation3 = Instance.new("Animation")
    animation3.Name = value104.Name
    animation3.AnimationId = value104.AnimationId
    animation3.Parent = findFirstChild7
end
end
end

task.wait(0.05)
waitForChild4.Disabled = false
return
end
end

local function f184(character11)
    if not character11 or v721.Settings.autoEquip == false then
        return
    end

task.spawn(function()
    local waitForChild6 = character11:WaitForChild("Animate", 5)

    if waitForChild6 and character11:WaitForChild("Humanoid", 5) then
        local waitForChild7 = waitForChild6:WaitForChild("idle", 5)

        if waitForChild7 then
            waitForChild7:WaitForChild("Animation1", 3)
        end

    task.wait(0.1)
    makeAnimation(character11)
end
end)
end

local function f185(character12)
    task.spawn(function()
        local waitForChild8 = character12 and character12:WaitForChild("Animate", 5)

        if not waitForChild8 then
            return
        else
            local waitForChild9 = waitForChild8:WaitForChild("idle", 5)

            if waitForChild9 then
                waitForChild9:WaitForChild("Animation1", 3)
            end

        task.wait(0.1)
        f183(character12)
        return
    end
end)
end

if localPlayer.Character then
    f185(localPlayer.Character)
    f184(localPlayer.Character)
end

f4(localPlayer.CharacterAdded:Connect(function(character13)
    v721.Original = nil
    v33.AdminPanelOriginal = nil
    f185(character13)
    f184(character13)

    if v721.Settings.autoEquip == false then
        v721.WornId = nil

        if v721.RefreshChecks then
            v721.RefreshChecks()
        end
end
end))

local function makeAnimation2(id2, p298, assetType)
    local v735 = tostring(id2)
    local v736, v737, v738

    if v721.Asset[v735] then
        return v721.Asset[v735]
    elseif v721.File[v735] then
        local v739 = {}

        for index93, value105 in ipairs(v721.File[v735]) do
            local animation4 = Instance.new("Animation")
            local animationId = value105.AnimationId

            animation4.Name = value105.Name
            animation4.AnimationId = animationId

            table.insert(v739, animation4)
        end

    v721.Asset[v735] = v739
    return v739
else
    v736 = {}
    v737 = {}
    v738 = "IdleAnimation"
    local v740 = assetType and string.lower(assetType) or ""

    if v740:find("idle") and not v740:find("swim") then
        v738 = "IdleAnimation"
    elseif v740:find("walk") then
        v738 = "WalkAnimation"
    elseif v740:find("run") then
        v738 = "RunAnimation"
    elseif v740:find("jump") then
        v738 = "JumpAnimation"
    elseif v740:find("fall") then
        v738 = "FallAnimation"
    elseif v740:find("climb") then
        v738 = "ClimbAnimation"
    elseif v740:find("swim") then
        v738 = "SwimAnimation"
    end

pcall(function()
    local humanoidDescription2 = Instance.new("HumanoidDescription")
    humanoidDescription2[v738] = tonumber(id2)

    local humanoidModelFromDescription2 = players:CreateHumanoidModelFromDescription(
    humanoidDescription2, Enum.HumanoidRigType.R15
    )

    local animate6 = humanoidModelFromDescription2:FindFirstChild("Animate")

    if animate6 then
        local v741 = string.lower(string.gsub(v738, "Animation", ""))

        for index94, value106 in ipairs(v738 == "SwimAnimation" and { "swim", "swimidle" }
        or { v741 }) do
            local findFirstChild8 = animate6:FindFirstChild(value106)

            if findFirstChild8 then
                for index95, value107 in ipairs(findFirstChild8:GetChildren()) do
                    if value107:IsA("Animation") and value107.AnimationId ~= "" then
                        local clone = value107:Clone()
                        table.insert(v736, clone)

                        table.insert(v737, {
                        Name = clone.Name, AnimationId = clone.AnimationId, BundleId = tostring(p298), })
                    end
            end
    end
end
end

humanoidModelFromDescription2:Destroy()
end)

if #v736 == 0 then
    pcall(function()
        local getObjects3 = game:GetObjects("rbxassetid://" .. v735)

        if getObjects3 and #getObjects3 > 0 then
            local function f186(value108)
                if value108:IsA("Animation") then
                    table.insert(v736, value108:Clone())

                    table.insert(v737, {
                    Name = value108.Name, AnimationId = value108.AnimationId, BundleId = tostring(p298), })
                end
        end

    f186(getObjects3[1])

    for index96, value109 in ipairs(getObjects3[1]:GetDescendants()) do
        f186(value109)
    end
end
end)
end

v721.Asset[v735] = v736
v721.File[v735] = v737

f180(v713, v721.File)
return v736
end
end

local function f187(p299, input15, cardHover2)
    if p299:FindFirstChild("Shimmer") then
        return
    end

tweenService:Create(f10("UIGradient", {
Name = "Shimmer", Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, input15), ColorSequenceKeypoint.new(0.5, cardHover2), ColorSequenceKeypoint.new(1, input15), }), Rotation = 35, Offset = Vector2.new(-1, 0), }, p299), TweenInfo.new(
1.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1
), { Offset = Vector2.new(1, 0) }):Play()
end

local v742 = f10("Frame", {
Name = "BundleView", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, }, emoteUI.Content)

local v743 = f10("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1 }, v742)

local v744 = f10("TextButton", {
Size = UDim2.new(0.5, -3, 0, 26), Text = "DISCOVER", Font = Enum.Font.GothamSemibold, TextSize = 11, AutoButtonColor = false, }, v743)

f52(v744, "primary")

local v745 = f10("TextButton", {
Position = UDim2.new(0.5, 3, 0, 0), Size = UDim2.new(0.5, -3, 0, 26), Text = "SAVED", Font = Enum.Font.GothamSemibold, TextSize = 11, AutoButtonColor = false, }, v743)

f52(v745, "secondary")
v744.Visible = false
v745.Visible = false

local v746 = f10("TextBox", {
Position = UDim2.new(0, 0, 0, 0), Size = UDim2.new(1, -212, 0, 30), BackgroundColor3 = v38.Input, PlaceholderText = "Search animation packs — ninja, zombie...", PlaceholderColor3 = v38.Muted, Text = "", TextColor3 = v38.Text, Font = Enum.Font.Gotham, TextSize = 11, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, }, v743)

f9(v746, "Input")
f13(v746, 12, 12, 0, 0)
local v747 = f14(v746, v38.Border, 1, 0.3)

v746.Focused:Connect(function()
    f12(v747, 0.12, { Color = v38.Accent, Transparency = 0 }):Play()
end)

v746.FocusLost:Connect(function()
    f12(v747, 0.12, { Color = v38.Border, Transparency = 0.3 }):Play()
end)

local v748 = f10("TextButton", {
AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(88, 30), BackgroundColor3 = v38.Accent, Text = "SEARCH", TextColor3 = v38.Background, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false, }, v743)

f9(v748, "Button")
f30(v748, v38.Accent)

local v749 = f10("TextBox", {
Position = UDim2.new(0, 0, 0, 36), Size = UDim2.new(1, -96, 0, 30), BackgroundColor3 = v38.Input, PlaceholderText = "Paste bundle ID or roblox.com/bundles/... link", PlaceholderColor3 = v38.Muted, Text = "", TextColor3 = v38.Text, Font = Enum.Font.Gotham, TextSize = 11, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, }, v743)

f9(v749, "Input")
f13(v749, 12, 12, 0, 0)
f14(v749, v38.Border, 1, 0.3)

local v750 = f10("TextButton", {
AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 36), Size = UDim2.fromOffset(88, 30), Text = "APPLY", Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false, }, v743)

f52(v750, "secondary")

local v751 = {
{ Enum.CatalogSortType.Relevance, "Relevance" }, { Enum.CatalogSortType.RecentlyCreated, "Recent" }, { Enum.CatalogSortType.MostFavorited, "Most Fav" }, { Enum.CatalogSortType.Bestselling, "Bestsell" }, { Enum.CatalogSortType.PriceHighToLow, "Price H-L" }, { Enum.CatalogSortType.PriceLowToHigh, "Price L-H" }, }

v721.SortIndex = 1

local v752 = f10("TextButton", {
Position = UDim2.new(1, -204, 0, 0), Size = UDim2.new(0, 108, 0, 30), Text = v751[1][2] .. " ▼", Font = Enum.Font.GothamSemibold, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false, }, v743)

f52(v752, "secondary")

local v753 = f10("ScrollingFrame", {
Position = UDim2.new(0, 0, 0, 72), Size = UDim2.new(1, 0, 1, -98), BackgroundColor3 = v38.Panel2, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = v38.Border, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, }, v743)

f9(v753, "Card")
f13(v753, 4, 4, 4, 4)

local v754 = f10("UIGridLayout", {
SortOrder = Enum.SortOrder.LayoutOrder, CellPadding = UDim2.fromOffset(6, 6), CellSize = UDim2.fromOffset(170, 164), }, v753)

local function f188()
    local v755 = v753.AbsoluteSize.X / (v52.Scale * v56.Scale) - 8 - 6

    if v755 <= 0 then
        return
    else
        local v756 = math.max(2, math.floor((v755 + 6) / 176))
        local v757 = math.floor((v755 - 6 * (v756 - 1)) / v756)
        local udim21 = UDim2.fromOffset(v757, v757 - 6)

        if v754.CellSize ~= udim21 then
            v754.CellSize = udim21
        end

    return
end
end

v753:GetPropertyChangedSignal("AbsoluteSize"):Connect(f188)
task.defer(f188)

local v758 = f10("TextLabel", {
Position = v753.Position, Size = v753.Size, BackgroundTransparency = 1, Text = "", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true, Visible = false, ZIndex = 5, }, v743)

local v759 = f10("TextLabel", {
Position = UDim2.new(0, 4, 1, -20), Size = UDim2.new(1, -8, 0, 18), BackgroundTransparency = 1, Text = "Bundles loaded: 0", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 8, TextXAlignment = Enum.TextXAlignment.Left, }, v743)

local v760 = f10("Frame", {
Position = UDim2.new(0, 0, 1, -26), Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Visible = false, }, v743)

local v761 = f10("TextButton", {
Size = UDim2.new(0, 64, 1, 0), Text = "< PREV", Font = Enum.Font.GothamSemibold, TextSize = 11, AutoButtonColor = false, }, v760)

f52(v761, "secondary")

local v762 = f10("TextButton", {
Position = UDim2.new(1, -64, 0, 0), Size = UDim2.new(0, 64, 1, 0), Text = "NEXT >", Font = Enum.Font.GothamSemibold, TextSize = 11, AutoButtonColor = false, }, v760)

f52(v762, "secondary")

local v763 = f10("TextLabel", {
Position = UDim2.new(0, 68, 0, 0), Size = UDim2.new(1, -136, 1, 0), BackgroundTransparency = 1, Text = "Page 1", TextColor3 = v38.SubText, Font = Enum.Font.GothamBold, TextSize = 11, }, v760)

local v764 = f10("TextButton", {
Position = UDim2.new(0, 0, 0, 72), Size = UDim2.new(1, 0, 0, 26), Text = "SAVE TO MIX", Visible = false, Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false, }, v743)

f52(v764, "success")
f40(v764, "Save every animation you have equipped right now into the Mix tab")

v764.MouseButton1Click:Connect(function()
    if v721.Picking then
        if v3.MixCancelPick then
            v3.MixCancelPick()
        end

    return
end

if v3.SaveMixQuick then
    v3.SaveMixQuick()
end
end)

local function f189()
    v743.Visible = true
    v743.Size = UDim2.new(1, 0, 1, 0)
    f188()
end

table.insert(v53, f189)

local function f190(p300, value110)
    if #p300 == 0 then
        return nil
    elseif value110 == "swimidleanimation" then
        for index97, value111 in ipairs(p300) do
            if string.lower(value111.Name):find("idle") then
                return value111
            end
    end

return p300[2] or p300[1]
else
    if value110 == "swimanimation" then
        for index98, value112 in ipairs(p300) do
            if string.lower(value112.Name) == "swim" then
                return value112
            end
    end

return p300[1]
end

return p300[1]
end
end

local function f191(p301)
    local v765 = {}

    for index99, value113 in ipairs(p301) do
        table.insert(v765, value113)
    end

if #v765 > 0 then
    pcall(function() contentProvider:PreloadAsync(v765) end)
end
end

local function makeAnimation3(character14, value114, key41)
    local waitForChild10 = character14:WaitForChild("Animate", 5)
    local humanoid8 = character14:FindFirstChildOfClass("Humanoid")

    if not waitForChild10 or not humanoid8 then
        return
    else
        f183(character14)

        for index100, value115 in ipairs(humanoid8:GetPlayingAnimationTracks()) do
            local v766 = value115

            pcall(function()
                v766:AdjustWeight(0, 0)
                v766:Stop(0)
            end)
    end

waitForChild10.Disabled = true
local v767 = string.lower(key41 or "")
local v768 = v709[v767]

local findFirstChild9 = v768
findFirstChild9 = v768 and waitForChild10:FindFirstChild(v768)

if findFirstChild9 then
    for index101, value116 in ipairs(findFirstChild9:GetChildren()) do
        if value116:IsA("Animation") then
            value116:Destroy()
        end
end

v721.Equipped[v767] = {}

for index102, value117 in ipairs(value114) do
    local animation5 = Instance.new("Animation")
    local animationId2 = value117.AnimationId

    animation5.Name = value117.Name
    animation5.AnimationId = animationId2
    animation5.Parent = findFirstChild9

    table.insert(v721.Equipped[v767], {
    Name = animation5.Name, AnimationId = animation5.AnimationId, })
end

f180(v714, v721.Equipped)
end

task.wait(0.05)
waitForChild10.Disabled = false
return
end
end

local function f192(p302)
    if not localPlayer.Character then
        return
    else
        local v769 = {}
        local v770 = {}

        for index103, value118 in ipairs(v712) do
            local v771 = p302[value118]

            if v771 then
                local v772 = makeAnimation2(v771.Id, nil, v771.AssetType)

                if value118 == "idleanimation" then
                    v770[value118] = v772

                    for index104, value119 in ipairs(v772) do
                        table.insert(v769, value119)
                    end
            else
                local v773 = f190(v772, value118)

                if v773 then
                    v770[value118] = { v773 }
                    table.insert(v769, v773)
                end
        end
end
end

f191(v769)

for key42, value120 in pairs(v770) do
    makeAnimation3(localPlayer.Character, value120, key42)
end

return
end
end

local function f193(p303, p304)
    for index105, value121 in ipairs(p303.Items) do
        local v774 = string.lower(value121.AssetType or "")

        if v774 == "swimanimation" then
            p304.swimanimation = value121
            p304.swimidleanimation = value121
        elseif v710[v774] then
            p304[v774] = value121
        end
end
end

local function f194(id3, p305, pickSlot)
    task.spawn(function()
        local v775, v776 = pcall(function() return assetService:GetBundleDetailsAsync(id3) end)

        if v775 and v776 and v776.Items and localPlayer.Character then
            local v777 = {}
            f193(v776, v777)

            if pickSlot then
                local v778 = v777[pickSlot]

                if v778 then
                    f192({ [pickSlot] = v778 })
                    f21("Equipped " .. v711[pickSlot])
                else
                    f21("This bundle has no " .. v711[pickSlot] .. " animation")
                end
        else
            f192(v777)

            v721.WornId = tostring(id3)
            v721.RefreshChecks()

            if v721.FillDraft then
                v721.FillDraft(v777, v776.Name)
            end
    end
end

if p305 then
    p305()
end
end)
end

local function f195(id4, name9)
    local v779 = tostring(id4)
    local v780

    if v721.Bookmarks[v779] then
        v721.Bookmarks[v779] = nil
        v780 = false
    else
        v721.Bookmarks[v779] = {
        Id = id4, Name = name9, Fav = false, Time = tick(), }

        v780 = true
    end

f180(v715, v721.Bookmarks)
f21(v780 and "Saved to bookmarks" or "Removed from bookmarks")
return v780
end

local v781 = {}

local function f196(p306)
    return "rbxthumb://type=BundleThumbnail&id=" .. tostring(p306) .. "&w=150&h=150"
end

local function f197()
end

local function f198()
    for index106, value122 in ipairs(v753:GetChildren()) do
        if value122.Name == "BundleCard" then
            value122:Destroy()
        end
end

table.clear(v721.Strokes)
v753.CanvasPosition = Vector2.new(0, 0)
end

v721.Drawn = 0
v721.DrawGen = 0
v721.Checks = setmetatable({}, { __mode = "k" })

function v721.RefreshChecks()
    for key43, value123 in pairs(v721.Checks) do
        if key43.Parent then
            key43.Visible = v721.WornId ~= nil and v721.WornId == value123
        end
end
end

local function f199()
    if v721.Tab == "Saved" then
        v759.Text = "Favorites: " .. #v721.SavedList
    else
        local v782 = v721.Cursor ~= nil and not v721.Cursor.IsFinished

        v759.Text = "Bundles loaded: " .. #v721.Results .. (v782 and "  •  scroll down for more" or "")
    end
end

local f200

local function f201(p307, layoutOrder4)
    local v783 = tostring(p307.Id)
    local v784 = tostring(p307.Name or "Unknown")

    local v785 = f10("Frame", {
    Name = "BundleCard", BackgroundColor3 = v38.Card, BorderSizePixel = 0, LayoutOrder = layoutOrder4, }, v753)

    f9(v785, "Card")
    v721.Strokes[v783] = f14(v785, v38.Border, 1, 0.5)

    local v786 = f10("Frame", {
    Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 1, -56), BackgroundColor3 = v38.Background, BorderSizePixel = 0, ClipsDescendants = true, }, v785)

    f9(v786, 6)

    local v787 = f10("ImageLabel", {
    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ImageTransparency = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 2, Image = "", }, v786)

    local v788

    if v781[v783] then
        v787.Image = f196(v783)
        v787.ImageTransparency = 0
    else
        v788 = f10("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 1, }, v786)

        f187(v788, v38.Input, v38.CardHover)

        v3.LoadThumb(v787, f196(v783), function(p308)
            if p308 then
                v781[v783] = true
            end

        if v788.Parent then
            v788:Destroy()
        end

    f12(v787, 0.2, { ImageTransparency = 0 }):Play()
end)
end

local v789 = f10("Frame", {
Position = UDim2.new(0, 6, 1, -44), Size = UDim2.new(1, -12, 0, 38), BackgroundColor3 = v38.Input, BorderSizePixel = 0, }, v785)

f9(v789, 6)

local v790 = f10("TextLabel", {
Position = UDim2.fromOffset(6, 0), Size = UDim2.new(1, -12, 1, 0), BackgroundTransparency = 1, Text = string.upper(v784), TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextScaled = true, TextWrapped = true, }, v789)

f10("UITextSizeConstraint", { MaxTextSize = 13, MinTextSize = 7 }, v790)

local v791 = f10("TextButton", {
Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 3, }, v785)

v791.MouseEnter:Connect(function()
    f12(v785, 0.12, { BackgroundColor3 = v38.CardHover }):Play()
end)

v791.MouseLeave:Connect(function()
    f12(v785, 0.12, { BackgroundColor3 = v38.Card }):Play()
end)

local v792 = false

v791.MouseButton1Click:Connect(function()
    if v721.Picking then
        if v3.MixPicked then
            v3.MixPicked(p307.Id, v784)
        end

    return
end

if v792 then
    return
end

v792 = true
v790.Text = "EQUIPPING..."

f194(p307.Id, function()
    v792 = false

    if v790 and v790.Parent then
        v790.Text = string.upper(v784)
    end
end, v721.PickSlot)
end)

local function f202(text42, p309, textSize2, p310)
    local v793 = f10("TextButton", {
    AnchorPoint = Vector2.new(0, 0), Size = UDim2.fromOffset(26, 22), Position = UDim2.new(0, p309, 0, 10), BackgroundTransparency = 1, Text = text42, TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = textSize2, AutoButtonColor = false, ZIndex = 6, }, v785)

    v793.MouseButton1Click:Connect(p310)
    return v793
end

local v794 = v721.Bookmarks[v783] ~= nil

local v795

v795 = f202(v794 and "★" or "☆", 8, 11, function()
    local v796 = v795
    local v797 = f195(p307.Id, v784)
    v796.Text = v797 and "★" or "☆"

    local v798 = v795
    v798.TextColor3 = v797 and v38.Orange or v38.Text

    if v721.Tab == "Saved" and not v797 then
        f200(v746.Text)
    end
end)

v795.TextColor3 = v794 and v38.Orange or v38.Text

f202("ID", 34, 9, function()
    local v799 = setclipboard or toclipboard

    if v799 and pcall(v799, v783) then
        f21("Copied bundle ID " .. v783)
    else
        f21("Bundle ID: " .. v783)
    end
end)

local v800 = f10("TextLabel", {
AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = Color3.fromRGB(70, 200, 110), Text = "✓", TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 6, Visible = v721.WornId == v783, ZIndex = 7, }, v785)

f9(v800, 9)
v721.Checks[v800] = v783
end

local function f203(p311, p312)
    v721.DrawGen = v721.DrawGen + 1
    local drawGen3 = v721.DrawGen

    if not p312 then
        f198()
        v721.Drawn = 0
    end

f197(p311)
v758.Visible = #p311 == 0

if #p311 == 0 then
    v758.Text = v721.Tab == "Saved" and [[
    No saved bundles yet.
    Press the star on a bundle to save it.]] or "No bundles found."

    v758.TextColor3 = v38.Muted
end

f199()

task.spawn(function()
    local v801 = v3.NewPacer(4)

    while v721.Drawn < #p311 do
        if drawGen3 ~= v721.DrawGen then
            return
        end

    v721.Drawn = v721.Drawn + 1
    pcall(f201, p311[v721.Drawn], v721.Drawn)
    v801()
end
end)
end

local v802 = false

local function f204()
    if v802 or v721.Tab ~= "Discover" or not v721.Cursor or v721.Cursor.IsFinished then
        return
    end

if v721.Drawn < #v721.Results then
    return
end

v802 = true
local request4 = v721.Request
v759.Text = "Loading more..."

task.spawn(function()
    local v803 = pcall(function() v721.Cursor:AdvanceToNextPageAsync() end)

    if request4 == v721.Request then
        if v803 then
            for index107, value124 in ipairs(v721.Cursor:GetCurrentPage()) do
                table.insert(v721.Results, value124)
            end

        f203(v721.Results, true)
    else
        f199()
    end
end

v802 = false
end)
end

v753:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
    if v753.CanvasPosition.Y <= 0 then
        return
    end

if v753.AbsoluteCanvasSize.Y - (v753.CanvasPosition.Y + v753.AbsoluteSize.Y) < 200 then
    f204()
end
end)

local function f205()
    local text43 = v749.Text or ""
    local v804 = tonumber(string.match(text43, "bundles/(%d+)") or string.match(text43, "(%d+)"))

    if not v804 then
        return
    end

if v721.ApplyBusy then
    return
end

v721.ApplyBusy = true
v750.Text = "..."

f194(v804, function()
    v721.ApplyBusy = false

    if v750 and v750.Parent then
        v750.Text = "APPLY"
    end
end, v721.PickSlot)
end

v750.MouseButton1Click:Connect(f205)

v749.FocusLost:Connect(function(p313)
    if p313 then
        f205()
    end
end)

local function f206(p314)
    if v721.Tab == p314 then
        return
    end

v721.Tab = p314

f53(v744, p314 == "Discover" and "primary" or "secondary")
f53(v745, p314 == "Saved" and "primary" or "secondary")

f200(v746.Text)
end

function f200(p315)
    v721.Page = 1
    v721.Request = v721.Request + 1

    local request5 = v721.Request
    f198()

    v758.Text = "Loading..."
    v758.TextColor3 = v38.SubText
    v758.Visible = true

    v763.Text = "Loading..."

    if v721.Tab == "Saved" then
        v721.SavedList = {}
        local v805 = string.lower(p315 or "")

        for key44, value125 in pairs(v721.Bookmarks) do
            if v805 == "" or string.find(string.lower(value125.Name or ""), v805, 1, true) then
                table.insert(v721.SavedList, value125)
            end
    end

table.sort(v721.SavedList, function(p316, p317)
    if p316.Fav == p317.Fav then
        return (p316.Time or 0) > (p317.Time or 0)
    end

return p316.Fav and not p317.Fav
end)

f203(v721.SavedList)
return
end

v721.Results = {}
v721.Cursor = nil

local catalogSearchParams2 = CatalogSearchParams.new()
catalogSearchParams2.SearchKeyword = p315 or ""
catalogSearchParams2.BundleTypes = { Enum.BundleType.Animations }
catalogSearchParams2.IncludeOffSale = true
catalogSearchParams2.Limit = 30

pcall(function() catalogSearchParams2.CreatorType = Enum.CreatorType.User end)
pcall(function() catalogSearchParams2.SalesTypeFilter = Enum.SalesTypeFilter.All end)
pcall(function() catalogSearchParams2.SortType = v751[v721.SortIndex][1] end)

task.spawn(function()
    local v806, v807 = pcall(function()
        return avatarEditorService:SearchCatalog(catalogSearchParams2)
    end)

if request5 ~= v721.Request then
    return
end

if v806 and v807 then
    v721.Cursor = v807
    v721.Results = v807:GetCurrentPage()
    f203(v721.Results)
else
    v763.Text = "Error"

    v758.Text = [[
    Could not load bundles.
    Press SEARCH to try again.]]

    v758.TextColor3 = v38.Red
end
end)
end

v744.MouseButton1Click:Connect(function() f206("Discover") end)
v745.MouseButton1Click:Connect(function() f206("Saved") end)
v748.MouseButton1Click:Connect(function() f200(v746.Text) end)

v752.MouseButton1Click:Connect(function()
    v721.SortIndex = v721.SortIndex % #v751 + 1
    v752.Text = v751[v721.SortIndex][2] .. " ▼"

    if v721.Tab == "Discover" then
        f200(v746.Text)
    end
end)

v746.FocusLost:Connect(function(p318)
    if p318 then
        f200(v746.Text)
    end
end)

v762.MouseButton1Click:Connect(function()
    local savedList = v721.Tab == "Saved" and v721.SavedList or v721.Results

    if v721.Page * 12 < #savedList then
        v721.Page = v721.Page + 1
        f203(savedList)
    elseif v721.Tab == "Discover" and v721.Cursor and not v721.Cursor.IsFinished then
        v763.Text = "Loading..."

        task.spawn(function()
            if pcall(function() v721.Cursor:AdvanceToNextPageAsync() end) then
            for index108, value126 in ipairs(v721.Cursor:GetCurrentPage()) do
                table.insert(v721.Results, value126)
            end

        v721.Page = v721.Page + 1
        f203(v721.Results)
    else
        f203(v721.Results)
    end
end)
end
end)

v761.MouseButton1Click:Connect(function()
    if v721.Page > 1 then
        v721.Page = v721.Page - 1
        f203(v721.Tab == "Saved" and v721.SavedList or v721.Results)
    end
end)

f41(emoteUI.Settings, "BUNDLE ANIMATIONS")

f50(emoteUI.Settings, "Auto-Equip Bundles", v721.Settings.autoEquip, function(autoEquip)
    v721.Settings.autoEquip = autoEquip
    f180(v716, v721.Settings)
end, "Re-apply saved bundle animations on respawn")

f55(emoteUI.Settings, "Clear Animation Cache", "secondary", function()
    table.clear(v721.Asset)
    table.clear(v721.File)
    f180(v713, v721.File)
end, 30, "Forget downloaded bundle data (re-fetched when needed)")

local v808 = v3.Folders.Bundles .. "/Mixes.json"
v721.Mixes = f179(v808)

local v809 = f10("ScrollingFrame", {
Name = "MixView", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = v38.Border, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Visible = false, }, emoteUI.Content)

f15(v809, 6)
f13(v809, 0, 6, 0, 4)

local v810 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, LayoutOrder = f34(v809), }, v809)

local v811 = f10("TextBox", {
Size = UDim2.new(1, -128, 0, 28), BackgroundColor3 = v38.Input, PlaceholderText = "Mix name...", PlaceholderColor3 = v38.Muted, Text = "", TextColor3 = v38.Text, Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, }, v810)

f9(v811, "Input")
f13(v811, 8, 8, 0, 0)
f14(v811, v38.Border, 1, 0.3)

local v812 = f10("TextButton", {
AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 120, 0, 28), Text = "SAVE", Font = Enum.Font.GothamSemibold, TextSize = 10, AutoButtonColor = false, }, v810)

f52(v812, "primary")
f40(v812, "Save the animations you set below as a mix (type a name first)")
local v813 = f41(v809, "BUILD A MIX")

local v814 = {
{ "idle", "Idle", { "idleanimation" } }, { "walk", "Walk", { "walkanimation" } }, { "run", "Run", { "runanimation" } }, { "jump", "Jump", { "jumpanimation" } }, { "fall", "Fall", { "fallanimation" } }, { "climb", "Climb", { "climbanimation" } }, { "swim", "Swim", { "swimanimation", "swimidleanimation" } }, }

local v815 = {}

local v816 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = v38.Panel2, BorderSizePixel = 0, LayoutOrder = f34(v809), }, v809)

f9(v816, "Card")
f14(v816, v38.Border, 1, 0.55)
f15(v816, 4)
f13(v816, 6, 6, 6, 6)

function v721.RefreshDraft()
    for index109, value127 in ipairs(v814) do
        local v817 = v815[value127[1]]
        local v818 = v721.Draft[value127[1]]

        if v817 then
            local name10 = v817.Name
            name10.Text = v818 and v818.Bundle or "None"

            local name11 = v817.Name
            name11.TextColor3 = v818 and v38.Text or v38.Muted

            v817.Clear.Visible = v818 ~= nil
        end
end
end

function v721.FillDraft(p319, p320)
    for index110, value128 in ipairs(v814) do
        local v819 = {}

        for index111, value129 in ipairs(value128[3]) do
            local v820 = p319[value129] and v721.Equipped[value129]

            if type(v820) == "table" and #v820 > 0 then
                v819[value129] = {}

                for index112, value130 in ipairs(v820) do
                    table.insert(v819[value129], {
                    Name = value130.Name, AnimationId = value130.AnimationId, })
                end
        end
end

if next(v819) ~= nil then
    v721.Draft[value128[1]] = { Bundle = tostring(p320 or "Bundle"), Slots = v819 }
end
end

v721.RefreshDraft()
end

local v821 = f10("Frame", {
Name = "PickBanner", Size = UDim2.new(1, 0, 0, 46), BackgroundColor3 = v38.Card, BorderSizePixel = 0, Visible = false, ZIndex = 30, }, v89)

f9(v821, "Card")
f14(v821, v38.Accent, 1.5, 0)

f10("TextLabel", {
Size = UDim2.new(1, -110, 0, 18), Position = UDim2.new(0, 12, 0, 6), BackgroundTransparency = 1, Text = "CHOOSING ANIMATION MODE", TextColor3 = v38.Accent, Font = Enum.Font.GothamBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 31, }, v821)

local v822 = f10("TextLabel", {
Size = UDim2.new(1, -110, 0, 16), Position = UDim2.new(0, 12, 0, 25), BackgroundTransparency = 1, Text = "", TextColor3 = v38.SubText, Font = Enum.Font.Gotham, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 31, }, v821)

local v823 = f10("TextButton", {
AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(80, 28), Position = UDim2.new(1, -8, 0.5, 0), Text = "CANCEL", Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false, ZIndex = 32, }, v821)

f52(v823, "danger")

v823.MouseButton1Click:Connect(function()
    if v3.MixCancelPick then
        v3.MixCancelPick()
    end
end)

local function f207(p321)
    v721.Picking = nil
    v721.PickBusy = false

    v3.PickingBundle = false
    v821.Visible = false
    v764.Text = "SAVE TO MIX"
    f53(v764, "success")

    if p321 and v3.ShowMixBuilder then
        v3.ShowMixBuilder()
    elseif v3.RefreshEmoteTabs then
        v3.RefreshEmoteTabs()
    end
end

v3.MixEndPick = f207

function v3.MixCancelPick()
    if not v721.Picking then
        return
    end

f207(true)
end

local function f208(text44)
    v721.Picking = text44
    v3.PickingBundle = true

    v822.Text = "Pick a bundle for " .. text44[2] .. " from Bundles or Favs - any other button cancels"

    v821.Visible = true
    v764.Text = "PICKING " .. string.upper(text44[2]) .. "  -  CANCEL"
    f53(v764, "danger")
    f21("Choose a bundle for " .. text44[2])

    if v3.ShowBundlesForPick then
        v3.ShowBundlesForPick()
    end
end

function v3.MixPicked(p322, p323)
    local picking = v721.Picking

    if not picking or v721.PickBusy then
        return
    end

v721.PickBusy = true
f21("Loading " .. tostring(p323) .. "...")

task.spawn(function()
    local v824, v825 = pcall(function() return assetService:GetBundleDetailsAsync(p322) end)
    local v826 = {}

    if v824 and v825 and v825.Items then
        f193(v825, v826)
    end

local v827 = {}

for index113, value131 in ipairs(picking[3]) do
    local v828 = v826[value131]

    if v828 then
        local v829 = makeAnimation2(v828.Id, p322, v828.AssetType)
        local v830 = {}

        if value131 == "idleanimation" then
            for index114, value132 in ipairs(v829) do
                table.insert(v830, value132)
            end
    else
        local v831 = f190(v829, value131)

        if v831 then
            table.insert(v830, v831)
        end
end

if #v830 > 0 then
    v827[value131] = {}

    for index115, value133 in ipairs(v830) do
        table.insert(v827[value131], {
        Name = value133.Name, AnimationId = value133.AnimationId, })
    end
end
end
end

v721.PickBusy = false

if v721.Picking ~= picking then
    return
end

if next(v827) == nil then
    f21("This bundle has no " .. picking[2] .. " animation - pick another")
    return
end

v721.Draft[picking[1]] = { Bundle = tostring(p323), Slots = v827 }
f21(picking[2] .. " set to " .. tostring(p323))
f207(true)
end)
end

for index116, value134 in ipairs(v814) do
    local v832 = value134

    local v833 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = v38.Card, BorderSizePixel = 0, LayoutOrder = index116, }, v816)

    f9(v833, "Button")
    f14(v833, v38.Accent, 1, 0.2)

    f10("TextLabel", {
    Position = UDim2.new(0, 8, 0, 0), Size = UDim2.new(0, 44, 1, 0), BackgroundTransparency = 1, Text = v832[2], TextColor3 = v38.Accent, Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, }, v833)

    local name12 = f10("TextLabel", {
    Position = UDim2.new(0, 54, 0, 0), Size = UDim2.new(1, -136, 1, 0), BackgroundTransparency = 1, Text = "None", TextColor3 = v38.Muted, Font = Enum.Font.GothamSemibold, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v833)

    local v834 = f10("TextButton", {
    AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(44, 22), Position = UDim2.new(1, -34, 0.5, 0), Text = "SET", Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false, }, v833)

    f52(v834, "primary")
    f40(v834, "Choose a " .. v832[2] .. " animation from the bundles")

    local v835 = f10("TextButton", {
    AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(24, 22), Position = UDim2.new(1, -6, 0.5, 0), Text = "X", Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false, Visible = false, }, v833)

    f52(v835, "danger")
    f40(v835, "Clear " .. v832[2])
    v834.MouseButton1Click:Connect(function() f208(v832) end)

    v835.MouseButton1Click:Connect(function()
        v721.Draft[v832[1]] = nil
        v721.RefreshDraft()
        f21(v832[2] .. " cleared")
    end)

v815[v832[1]] = { Name = name12, Clear = v835 }
end

local v836 = f54(v809, 30, {
{
"APPLY", "primary", function()
    if v3.MixApplyDraft then
        v3.MixApplyDraft()
    end
end, "Equip the animations you set above", }, {
"CLEAR ALL", "danger", function()
    if v3.MixClearDraft then
        v3.MixClearDraft()
    end
end, "Empty the builder", }, })

local v837 = f41(v809, "SAVED MIXES")

local v838 = f10("ScrollingFrame", {
Size = UDim2.new(1, 0, 0, 170), BackgroundColor3 = v38.Panel2, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = v38.Border, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, LayoutOrder = f34(v809), }, v809)

f9(v838, "Card")
f15(v838, 4)
f13(v838, 4, 4, 4, 4)

f10("TextLabel", {
Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Name = "MixNote", Text = "Slots that are not in a mix keep your current animation until you respawn.", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 9, TextWrapped = true, LayoutOrder = f34(v809), }, v809)

local function f209(p324)
    local v839 = {}

    for key45, value135 in pairs(p324 or {}) do
        if type(value135) == "table" and #value135 > 0 then
            v839[key45] = {}

            for index117, value136 in ipairs(value135) do
                table.insert(v839[key45], { Name = value136.Name, AnimationId = value136.AnimationId })
            end
    end
end

return v839
end

local function f210(p325)
    if not localPlayer.Character then
        return
    end

v721.WornId = nil
v721.RefreshChecks()

table.clear(v721.Equipped)

for key46, value137 in pairs(f209(p325.Slots)) do
    v721.Equipped[key46] = value137
end

f180(v714, v721.Equipped)

task.spawn(function()
    makeAnimation(localPlayer.Character)
    f21("Wearing mix: " .. tostring(p325.Name))
end)
end

local f211

function f211()
    for index118, value138 in ipairs(v838:GetChildren()) do
        if value138:IsA("GuiObject") then
            value138:Destroy()
        end
end

if #v721.Mixes == 0 then
    f10("TextLabel", {
    Size = UDim2.new(1, 0, 0, 70), BackgroundTransparency = 1, Text = [[
    No saved mixes yet.
    Wear animations in Bundles (Idle, Walk, Run...),
    then press SAVE CURRENT.]], TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 11, TextWrapped = true, }, v838)

    return
end

for index119, value139 in ipairs(v721.Mixes) do
    local v840 = value139

    local v841 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 52), BackgroundColor3 = v38.Card, BorderSizePixel = 0, LayoutOrder = index119, }, v838)

    f9(v841, "Card")
    f14(v841, v38.Accent, 1, 0.2)

    f10("TextLabel", {
    Position = UDim2.new(0, 10, 0, 7), Size = UDim2.new(1, -150, 0, 18), BackgroundTransparency = 1, Text = tostring(v840.Name or "Mix"), TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v841)

    local v842 = {}

    for index120, value140 in ipairs(v712) do
        local slots = v840.Slots and v840.Slots[value140]

        if type(slots) == "table" and #slots > 0 then
            table.insert(v842, v710[value140])
        end
end

f10("TextLabel", {
Position = UDim2.new(0, 10, 0, 28), Size = UDim2.new(1, -150, 0, 16), BackgroundTransparency = 1, Text = #v842 > 0 and table.concat(v842, "  •  ") or "Empty", TextColor3 = v38.SubText, Font = Enum.Font.Gotham, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, }, v841)

local parent8 = f54(v841, 26, {
{ "WEAR", "primary", function() f210(v840) end, "Equip every animation in this mix" }, {
"DEL", "danger", function()
    f65('Delete mix "' .. tostring(v840.Name) .. '"?', function()
        local v843 = table.find(v721.Mixes, v840)

        if v843 then
            table.remove(v721.Mixes, v843)
        end

    f180(v808, v721.Mixes)
    f211()
end, "Delete")
end, }, })[1].Parent

parent8.AnchorPoint = Vector2.new(1, 0.5)
parent8.Position = UDim2.new(1, -8, 0.5, 0)
parent8.Size = UDim2.new(0, 128, 0, 26)
end
end

v812.MouseButton1Click:Connect(function()
    if v3.MixSaveDraft then
        v3.MixSaveDraft()
    end
end)

function v3.SaveMixQuick()
    local v844 = f209(v721.Equipped)

    if next(v844) == nil then
        return
    else
        local text45 = v811.Text

        if text45 == "" then
            text45 = "Mix " .. tostring(#v721.Mixes + 1)
        end

    table.insert(v721.Mixes, { Name = text45, Slots = v844, Time = os.time() })
    f180(v808, v721.Mixes)
    v811.Text = ""
    f211()
    f21("Saved mix: " .. text45)
    return
end
end

local function f212()
    local v845 = {}

    for key47, value141 in pairs(v721.Draft) do
        for key48, value142 in pairs(value141.Slots) do
            v845[key48] = value142
        end
end

return f209(v845)
end

function v3.MixApplyDraft()
    local v846 = f212()

    if next(v846) == nil then
        return
    end

f210({ Name = "Custom mix", Slots = v846 })
end

function v3.MixSaveDraft()
    local v847 = f212()

    if next(v847) == nil then
        return
    else
        local text46 = v811.Text

        if text46 == "" then
            text46 = "Mix " .. tostring(#v721.Mixes + 1)
        end

    table.insert(v721.Mixes, { Name = text46, Slots = v847, Time = os.time() })
    f180(v808, v721.Mixes)
    v811.Text = ""
    f211()
    f21("Saved mix: " .. text46)
    return
end
end

function v3.MixClearDraft()
    table.clear(v721.Draft)
    v721.RefreshDraft()
end

v811.FocusLost:Connect(function(p326)
    if p326 and v3.MixSaveDraft then
        v3.MixSaveDraft()
    end
end)

function v3.SetMixVisible(p327, p328)
    v809.Visible = p327

    if p327 then
        local v848 = (p328 or v3.MixMode or "Build") == "Saved"

        v809.Position = v848 and UDim2.new(0, 0, 0, 30) or UDim2.new(0, 0, 0, 0)
        v809.Size = v848 and UDim2.new(1, 0, 1, -30) or UDim2.new(1, 0, 1, 0)

        v810.Visible = not v848
        v813.Visible = not v848
        v816.Visible = not v848
        v836[1].Parent.Visible = not v848
        v837.Visible = v848

        v838.Visible = v848
        v838.Size = UDim2.new(1, 0, 0, 300)

        local mixNote = v809:FindFirstChild("MixNote")

        if mixNote then
            mixNote.Visible = v848
        end

    v721.RefreshDraft()
    f211()
end
end

function v3.SetBundleVisible(p329, p330)
    v742.Visible = p329

    if p329 then
        local v849 = p330 or "Discover"
        local v850 = v849 == "Saved"

        v742.Position = v850 and UDim2.new(0, 0, 0, 30) or UDim2.new(0, 0, 0, 0)
        v742.Size = v850 and UDim2.new(1, 0, 1, -30) or UDim2.new(1, 0, 1, 0)

        f189()
        v752.Visible = not v850
        v746.Size = v850 and UDim2.new(1, -96, 0, 30) or UDim2.new(1, -212, 0, 30)

        if v721.Tab ~= v849 then
            v721.Loaded = true
            f206(v849)
        elseif not v721.Loaded then
            v721.Loaded = true
            f200(v746.Text)
        end
else
    v721.Detail = false

    if v721.Picking and v3.MixEndPick then
        v3.MixEndPick(false)
    end
end
end

function v3.BundleReset()
    f65("Reset your bundle animations back to your avatar's default animations?", function()
        if localPlayer.Character then
            f183(localPlayer.Character)
        end

    table.clear(v721.Equipped)
    f180(v714, v721.Equipped)

    task.spawn(function()
        local character15 = localPlayer.Character
        local humanoid9 = character15 and character15:FindFirstChildOfClass("Humanoid")
        local animate7 = character15 and character15:FindFirstChild("Animate")
        local original = v721.Original

        if humanoid9 and animate7 and original and original.Char == character15
        and not original.Tainted then
        for index121, value143 in ipairs(humanoid9:GetPlayingAnimationTracks()) do
            local v851 = value143

            pcall(function()
                v851:AdjustWeight(0, 0)
                v851:Stop(0)
            end)
    end

animate7.Disabled = true

for key49, value144 in pairs(original.Folders) do
    local findFirstChild10 = animate7:FindFirstChild(key49)

    if findFirstChild10 then
        for index122, value145 in ipairs(findFirstChild10:GetChildren()) do
            if value145:IsA("Animation") then
                value145:Destroy()
            end
    end

for index123, value146 in ipairs(value144) do
    value146:Clone().Parent = findFirstChild10
end
end
end

task.wait(0.05)
animate7.Disabled = false
return
end

if not (humanoid9 and animate7 and humanoid9.RigType == Enum.HumanoidRigType.R15) then
    return
else
    local v852 = pcall(function()
        local v853, v854 = pcall(function()
            return players:GetHumanoidDescriptionFromUserId(localPlayer.UserId)
        end)

    local humanoidDescription3 = v854

    if not v853 or not humanoidDescription3 then
        humanoidDescription3 = Instance.new("HumanoidDescription")
    end

local humanoidModelFromDescription3 = players:CreateHumanoidModelFromDescription(
humanoidDescription3, Enum.HumanoidRigType.R15
)

local animate8 = humanoidModelFromDescription3:FindFirstChild("Animate")

if not animate8 then
    humanoidModelFromDescription3:Destroy()
    error("no default animations")
end

for index124, value147 in ipairs(humanoid9:GetPlayingAnimationTracks()) do
    local v855 = value147

    pcall(function()
        v855:AdjustWeight(0, 0)
        v855:Stop(0)
    end)
end

animate7.Disabled = true

for index125, value148 in ipairs(animate8:GetChildren()) do
    local findFirstChild11 = animate7:FindFirstChild(value148.Name)

    if findFirstChild11 and value148:IsA("Folder") then
        for index126, value149 in ipairs(findFirstChild11:GetChildren()) do
            if value149:IsA("Animation") then
                value149:Destroy()
            end
    end

for index127, value150 in ipairs(value148:GetChildren()) do
    if value150:IsA("Animation") then
        value150:Clone().Parent = findFirstChild11
    end
end
end
end

humanoidModelFromDescription3:Destroy()
task.wait(0.05)
end)

animate7.Disabled = false

if v852 then
    v721.Original = nil
    v33.AdminPanelOriginal = nil
    f183(character15)
end

f21(v852 and "Animations reset to default"
or "Equipped animations cleared - respawn to apply")

return
end
end)
end, "Reset")
end

function v3.BundleReset()
    f65("Reset your bundle animations back to your original animations?", function()
        local character16 = localPlayer.Character
        local humanoid10 = character16 and character16:FindFirstChildOfClass("Humanoid")
        local animate9 = character16 and character16:FindFirstChild("Animate")

        if not (humanoid10 and animate9) then
            return
        end

    f183(character16)

    v721.WornId = nil
    v721.RefreshChecks()

    table.clear(v721.Equipped)
    f180(v714, v721.Equipped)

    task.spawn(function()
        local original2 = v721.Original

        local data = original2 and original2.Char == character16 and not original2.Tainted
        and original2.Data and next(original2.Data) ~= nil

        local data2

        if data then
            data2 = original2.Data
        end

    if not data2 then
        pcall(function()
            local starterCharacterScripts = starterPlayer:FindFirstChild("StarterCharacterScripts")

            local animate10 = starterCharacterScripts
            and starterCharacterScripts:FindFirstChild("Animate")

            if animate10 then
                local v856 = f181(animate10)

                if next(v856) ~= nil then
                    data2 = v856
                end
        end
end)
end

if not data2 and humanoid10.RigType == Enum.HumanoidRigType.R15 then
    pcall(function()
        local v857, v858 = pcall(function()
            return players:GetHumanoidDescriptionFromUserId(localPlayer.UserId)
        end)

    local humanoidDescription4 = v858

    if not v857 or not humanoidDescription4 then
        humanoidDescription4 = Instance.new("HumanoidDescription")
    end

local humanoidModelFromDescription4 = players:CreateHumanoidModelFromDescription(
humanoidDescription4, Enum.HumanoidRigType.R15
)

local animate11 = humanoidModelFromDescription4:FindFirstChild("Animate")

if animate11 then
    local v859 = f181(animate11)

    if next(v859) ~= nil then
        data2 = v859
    end
end

humanoidModelFromDescription4:Destroy()
end)
end

if not data2 and humanoid10.RigType == Enum.HumanoidRigType.R6 then
    data2 = {
    idle = {
    {
    Name = "Animation1", AnimationId = "http://www.roblox.com/asset/?id=180435571", Weight = 9, }, {
    Name = "Animation2", AnimationId = "http://www.roblox.com/asset/?id=180435792", Weight = 1, }, }, walk = {
    { Name = "WalkAnim", AnimationId = "http://www.roblox.com/asset/?id=180426354" }, }, run = {
    { Name = "RunAnim", AnimationId = "http://www.roblox.com/asset/?id=180426354" }, }, jump = {
    { Name = "JumpAnim", AnimationId = "http://www.roblox.com/asset/?id=125750702" }, }, fall = {
    { Name = "FallAnim", AnimationId = "http://www.roblox.com/asset/?id=180436148" }, }, climb = {
    { Name = "ClimbAnim", AnimationId = "http://www.roblox.com/asset/?id=180436334" }, }, }
end

if not data2 then
    return
elseif not animate9.Parent then
    animate9 = character16:FindFirstChild("Animate")

    if not animate9 then
        return
    end

for index128, value151 in ipairs(humanoid10:GetPlayingAnimationTracks()) do
    local v860 = value151

    pcall(function()
        v860:AdjustWeight(0, 0)
        v860:Stop(0)
    end)
end

animate9.Disabled = true

for key50, value152 in pairs(data2) do
    local findFirstChild12 = animate9:FindFirstChild(key50)

    if findFirstChild12 and type(value152) == "table" then
        for index129, value153 in ipairs(findFirstChild12:GetChildren()) do
            if value153:IsA("Animation") then
                value153:Destroy()
            end
    end

for index130, value154 in ipairs(value152) do
    local animation6 = Instance.new("Animation")
    animation6.Name = value154.Name
    animation6.AnimationId = value154.AnimationId

    if value154.Weight then
        local weight2 = Instance.new("NumberValue")
        weight2.Name = "Weight"
        weight2.Value = value154.Weight
        weight2.Parent = animation6
    end

animation6.Parent = findFirstChild12
end
end
end

task.wait(0.05)
animate9.Disabled = false
return
else
    for index131, value155 in ipairs(humanoid10:GetPlayingAnimationTracks()) do
        local v861 = value155

        pcall(function()
            v861:AdjustWeight(0, 0)
            v861:Stop(0)
        end)
end

animate9.Disabled = true

for key51, value156 in pairs(data2) do
    local findFirstChild13 = animate9:FindFirstChild(key51)

    if findFirstChild13 and type(value156) == "table" then
        for index132, value157 in ipairs(findFirstChild13:GetChildren()) do
            if value157:IsA("Animation") then
                value157:Destroy()
            end
    end

for index133, value158 in ipairs(value156) do
    local animation7 = Instance.new("Animation")
    animation7.Name = value158.Name
    animation7.AnimationId = value158.AnimationId

    if value158.Weight then
        local weight3 = Instance.new("NumberValue")
        weight3.Name = "Weight"
        weight3.Value = value158.Weight
        weight3.Parent = animation7
    end

animation7.Parent = findFirstChild13
end
end
end

task.wait(0.05)
animate9.Disabled = false
return
end
end)
end, "Reset")
end

function v3.BundleCleanup()
    v721.Gen = v721.Gen + 1

    if v721.Track then
        pcall(function() v721.Track:Stop() end)
    end

if v721.Conn then
    pcall(function() v721.Conn:Disconnect() end)
end
end
end))

if v3.BundleInitError then
    warn("[AdminPanel/Bundles] Bundle tab failed to initialize: " .. tostring(v3.BundleInitError))
end

v3.AccentDefault = Color3.fromRGB(254, 254, 254)

local function f213(radius2)
    local default = v6[radius2] or v6.Default
    local button = default.Button
    local input16 = default.Input

    v40.Card = default.Card
    v40.Button = button
    v40.Input = input16

    for key52, value159 in pairs(v41) do
        if key52.Parent then
            key52.CornerRadius = UDim.new(0, v40[value159])
        end
end
end

local function f214(color2)
    local accent3 = v38.Accent

    if accent3 == color2 then
        return
    end

v38.Accent = color2
v38.AccentDark = color2:Lerp(Color3.new(0, 0, 0), 0.25)

if color2 == v3.AccentDefault then
    v38.KeyActive = Color3.fromRGB(235, 235, 238)
    v38.NoteWhite = Color3.fromRGB(185, 187, 191)
    v38.NoteBlack = Color3.fromRGB(230, 230, 233)
else
    v38.KeyActive = color2
    v38.NoteWhite = color2
    v38.NoteBlack = color2:Lerp(Color3.new(1, 1, 1), 0.2)
end

for index134, value160 in ipairs(v51:GetDescendants()) do
    if not (value160:IsA("GuiObject") and value160:GetAttribute("NoAccent")) then
        if value160:IsA("GuiObject") then
            if value160.BackgroundColor3 == accent3 then
                value160.BackgroundColor3 = color2
            end

        if value160:IsA("TextLabel") or value160:IsA("TextButton") or value160:IsA("TextBox") then
            if value160.TextColor3 == accent3 then
                value160.TextColor3 = color2
            end
    end

if value160:GetAttribute("Base") == accent3 then
    value160:SetAttribute("Base", color2)
end
elseif value160:IsA("UIStroke") then
    if value160.Color == accent3 then
        value160.Color = color2
    end
elseif value160:IsA("Highlight") then
    if value160.OutlineColor == accent3 then
        value160.OutlineColor = color2
    end
end
end
end
end

local function f215()
    for index135, value161 in ipairs(v54) do
        value161.BackgroundTransparency = v3.Transparency
    end
end

local function f216()
    for key53, value162 in pairs(v42) do
        if key53.Parent then
            key53.Padding = UDim.new(0, v3.Compact and math.ceil(value162 / 2) or value162)
        end
end

for key54, value163 in pairs(v43) do
    if key54.Parent then
        local v862 = v3.Compact and math.ceil(value163 * 0.6) or value163

        key54.PaddingLeft = UDim.new(0, v862)
        key54.PaddingRight = UDim.new(0, v862)
        key54.PaddingTop = UDim.new(0, v862)
        key54.PaddingBottom = UDim.new(0, v862)
    end
end
end

do
    v863 = v160.CardGrid(v90, 3, 340)
    local v864 = v160.FixedCard(v863, "INTERFACE")
    v865 = v160.FixedCard(v863, "BEHAVIOR")

    f50(v864, "Compact Mode", v3.Compact, function(compact2)
        v3.Compact = compact2
        f216()
    end, "Tighter spacing inside cards")

f37(v864)

f50(
v864, "Animations", v3.Animations, function(animations2) v3.Animations = animations2 end, "Smooth transitions and fades"
)

f37(v864)

f50(v864, "Tooltips", v3.Tooltips, function(p331)
    v3.Tooltips = p331

    if not p331 then
        f38()
    end
end, "Hover hints for controls")

f37(v864)

f50(
v864, "Notifications", v3.Notifications, function(notifications2) v3.Notifications = notifications2 end, "Pop-up messages at the top"
)

f37(v864)

local v866 = v160.KeyRow(v864, "Menu Key", v3.MenuKey.Name, function()
    v3.BindingKey = true
    v3.UpdateKeyUI()
end)

f40(v866, "Click, then press the key that shows or hides the panel.")

function v3.UpdateKeyUI()
    v866.Text = v3.BindingKey and "Press a key..." or v3.MenuKey.Name
    v58.Text = "Press " .. v3.MenuKey.Name .. " to hide"

    if v3.UpdateBubbleKey then
        v3.UpdateBubbleKey()
    end
end

f46(v864, "Click, then press a key to show or hide the panel. Esc cancels.", 26)
end

do
    f50(
    v865, "Confirmation Prompts", v3.ConfirmPrompts, function(confirmPrompts2) v3.ConfirmPrompts = confirmPrompts2 end, "Ask before destructive actions"
    )

    f37(v865)

    f50(
    v865, "Auto Refresh", v3.AutoRefresh, function(autoRefresh2) v3.AutoRefresh = autoRefresh2 end, "Keep the player list up to date"
    )

    f37(v865)
    local v867 = { { "Name", "Name" }, { "Distance", "Distance" }, { "Health", "Health" } }

    f56(
    v865, "Player Sorting", v867, f3(v867, v3.PlayerSort, 1), function(playerSort3) v3.PlayerSort = playerSort3 end, "Order of the player list"
    )

    f37(v865)

    v145, v300 = f50(
    v865, "Friends First", v3.FriendsFirst, function(p332) f77(p332) end, "List friends above other players"
    )

    local function f217(name13)
        local playerScripts = localPlayer:FindFirstChild("PlayerScripts")
        local findFirstChild14 = playerScripts and playerScripts:FindFirstChild("BoundKeys", true)

        if not findFirstChild14 or not findFirstChild14:IsA("StringValue") then
            return false
        end

    findFirstChild14.Value = name13
    return true
end

local function f218()
    if v3.BindingShiftLockKey then
        return "Press a key..."
    end

return v3.ShiftLockKey and v3.ShiftLockKey.Name or "Default"
end

f37(v865)

local v868

v868 = v160.KeyRow(v865, "Shift Lock Key", f218(), function()
    if v3.BindingShiftLockKey then
        v3.BindingShiftLockKey = false
    else
        v3.BindingShiftLockKey = true
        v3.BindingKey = false
        v3.BindingClickTPKey = false
        v3.BindingToggleKey = nil
        v3.BindingFreecamKey = nil
        v3.BindingWaypointKey = nil
        v3.BindingWheelKey = false

        if v3.UpdateKeyUI then
            v3.UpdateKeyUI()
        end

    if v3.UpdateClickTPKeyUI then
        v3.UpdateClickTPKeyUI()
    end

if v3.RefreshToggleKeys then
    v3.RefreshToggleKeys()
end
end

v868.Text = f218()
end)

f40(
v868, "Click, then press the key that toggles shift lock. Backspace resets to default, Esc cancels."
)

table.insert(v3.KeyChecks, function(p333)
    if v3.ShiftLockKey and p333 == v3.ShiftLockKey then
        return "Shift Lock"
    end
end)

f4(userInputService.InputBegan:Connect(function(input17)
    if not f5() or not v3.BindingShiftLockKey then
        return
    elseif input17.UserInputType ~= Enum.UserInputType.Keyboard then
        return
    else
        local keyCode5 = input17.KeyCode

        if keyCode5 == Enum.KeyCode.Unknown then
            return
        end

    task.defer(function()
        v3.BindingShiftLockKey = false
        v868.Text = f218()
    end)

if keyCode5 == Enum.KeyCode.Escape then
elseif keyCode5 == Enum.KeyCode.Backspace then
    v3.ShiftLockKey = nil
    f217("LeftShift,RightShift")
elseif v3.KeyOwner(keyCode5, "Shift Lock") then
    f21(keyCode5.Name .. " is already used by " .. v3.KeyOwner(keyCode5, "Shift Lock"))
elseif f217(keyCode5.Name) then
    v3.ShiftLockKey = keyCode5
    f21("Shift lock key set to " .. keyCode5.Name)
end

return
end
end))

function v3.ShiftLockCleanup()
    f217("LeftShift,RightShift")
end

if v3.ShiftLockKey then
    task.defer(function() f217(v3.ShiftLockKey.Name) end)
end
end

do
    local v869 = v160.FixedCard(v863, "APPEARANCE")
    local v870 = { { "Opaque", 0 }, { "Light", 0.08 }, { "Medium", 0.16 }, { "High", 0.28 } }

    f56(v869, "Transparency", v870, f3(v870, v3.Transparency, 1), function(transparency4)
        v3.Transparency = transparency4
        f215()
    end, "Window background")

f37(v869)
local v871 = { { "Sharp", "Sharp" }, { "Default", "Default" }, { "Round", "Round" } }

f56(v869, "Corner Radius", v871, f3(v871, v3.Radius, 2), function(p334)
    v3.Radius = p334
    f213(p334)
end, "Roundness of cards and buttons")

f37(v869)

f50(v869, "Icons Only", v3.IconsOnly, function(iconsOnly2)
    v3.IconsOnly = iconsOnly2

    if v3.Relayout then
        v3.Relayout()
    end
end, "Shrink the sidebar to icons")

f37(v869)

f58(v869, "Circle Transparency", 0, 100, math.floor((v3.BubbleFade or 0) * 100 + 0.5), 5, function(p335)
    v3.BubbleFade = p335 / 100
    v3.ApplyBubbleFade()
end, nil, f1)

f37(v869)

local v872 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1, LayoutOrder = f34(v869), }, v869)

f10("TextLabel", {
Size = UDim2.new(1, -6, 0, 16), Position = UDim2.fromOffset(6, 2), BackgroundTransparency = 1, Text = "Accent Color", TextColor3 = v38.Text, Font = Enum.Font.GothamSemibold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, }, v872)

local v873 = f10("Frame", {
Position = UDim2.fromOffset(6, 26), Size = UDim2.new(1, -12, 0, 24), BackgroundTransparency = 1, }, v872)

f10("UIListLayout", {
FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, }, v873)

local v874 = {
{ "White", 254, 254, 254 }, { "Blue", 88, 166, 255 }, { "Cyan", 64, 216, 230 }, { "Green", 88, 214, 130 }, { "Orange", 255, 166, 77 }, { "Pink", 255, 122, 182 }, { "Purple", 176, 128, 255 }, }

local v875 = {}

local function f219()
    local accentRGB = v3.AccentRGB
    local v876

    for index136, value164 in ipairs(v874) do
        if accentRGB == nil then
            v876 = index136 == 1
        else
            v876 = accentRGB[1] == value164[2] and accentRGB[2] == value164[3]
            and accentRGB[3] == value164[4]
        end

    v875[index136].Text = v876 and "✓" or ""
end
end

for index137, value165 in ipairs(v874) do
    local v877 = index137
    local v878 = value165

    local v879 = f10("TextButton", {
    Size = UDim2.fromOffset(22, 22), BackgroundColor3 = Color3.fromRGB(v878[2], v878[3], v878[4]), Text = "", TextColor3 = Color3.fromRGB(24, 24, 26), Font = Enum.Font.GothamBold, TextSize = 7, AutoButtonColor = false, LayoutOrder = v877, }, v873)

    v879:SetAttribute("NoAccent", true)

    f9(v879, 11)
    f40(v879, v878[1])
    v875[v877] = v879

    v879.MouseButton1Click:Connect(function()
        v3.AccentRGB = v877 ~= 1 and { v878[2], v878[3], v878[4] } or nil
        f214(Color3.fromRGB(v878[2], v878[3], v878[4]))
        f219()
        f21("Accent: " .. v878[1])
    end)
end

f219()
end

do
    local v880 = f47(v90, "ABOUT & DIAGNOSTICS")
    local v881 = "--"
    pcall(function() v881 = version() end)

    local v882 = f10("Frame", {
    Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = f34(v880), }, v880)

    f15(v882, 2)

    f45(v882, "Script", "JordiHUB v7.4 Lite")
    f45(v882, "Roblox", tostring(v881))
    f45(v882, "Executor", "Unknown")
    f45(v882, "Place ID", tostring(game.PlaceId))

    local function f220()
        local v883 = f10("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = f34(v880), }, v880)

        f10("UIGridLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder, CellPadding = UDim2.fromOffset(8, 2), CellSize = UDim2.new(0.5, -4, 0, 20), }, v883)

        return v883
    end

f41(v880, "EXECUTOR FUNCTIONS")
local v884 = f220()
f41(v880, "PAGES")
local v885 = f220()
f46(v880, "A page marked FAILED did not load. Copy Diagnostics includes the error text.", 26)

local function f221()
    local v886 = pcall(function() return game.HttpGet ~= nil end)
    local v887 = pcall
    local v888 = setclipboard
    local v889 = v887(function() return virtualInputManager end)

    return {
    { "setclipboard", (v888 or toclipboard) ~= nil }, { "writefile", writefile ~= nil }, { "readfile", readfile ~= nil }, { "isfile", isfile ~= nil }, { "isfolder", isfolder ~= nil }, { "makefolder", makefolder ~= nil }, { "listfiles", (listfiles or listfile) ~= nil }, { "delfile", delfile ~= nil }, { "setfpscap", setfpscap ~= nil }, { "getfpscap", getfpscap ~= nil }, { "sethiddenprop", sethiddenproperty ~= nil }, { "gethiddenprop", gethiddenproperty ~= nil }, { "getgenv", getgenv ~= nil }, { "HttpGet", v886 }, { "VirtualInput", v889 }, }, {
    { "Overview", v3.OverviewError }, { "Players", v3.PlayerCenterError }, { "Server", v3.ServerFeatureError }, { "Boost", v3.BoostInitError }, { "Animation", v3.EmoteInitError }, { "Bundles", v3.BundleInitError }, { "Piano", v3.PianoInitError }, }
end

local function f222(p336)
    for index138, value166 in ipairs(p336:GetChildren()) do
        if value166:IsA("GuiObject") then
            value166:Destroy()
        end
end
end

function v3.RefreshDiagnostics()
    f222(v884)
    f222(v885)

    local v890, v891 = f221()

    for index139, value167 in ipairs(v890) do
        local v892 = f45(v884, value167[1], value167[2] and "Yes" or "No")
        v892.TextColor3 = value167[2] and v38.Green or v38.Red
    end

for index140, value168 in ipairs(v891) do
    local v893 = f45(v885, value168[1], value168[2] and "FAILED" or "OK")
    v893.TextColor3 = value168[2] and v38.Red or v38.Green
end
end

local function f223()
    local v894, v895 = f221()

    local v896 = {
    "JordiHUB v7.4 Lite - diagnostics", "Roblox: " .. tostring(v881), "Executor: Unknown", "Place ID: " .. tostring(game.PlaceId), "Rig: " .. (v3.Humanoid and v3.Humanoid.RigType.Name or "none"), "", "Executor functions:", }

    for index141, value169 in ipairs(v894) do
        table.insert(v896, "  " .. value169[1] .. ": " .. (value169[2] and "yes" or "NO"))
    end

table.insert(v896, "")
table.insert(v896, "Pages:")

for index142, value170 in ipairs(v895) do
    table.insert(v896, "  " .. value170[1] .. ": " .. (value170[2] and "FAILED - " .. tostring(value170[2]) or "ok"))
end

return table.concat(v896, "\n")
end

f54(v880, 32, {
{
"Copy Diagnostics", "primary", function()
    local v897 = f223()
    local v898 = setclipboard or toclipboard

    if not (v898 and pcall(v898, v897)) then
        print(v897)
    end
end, "Copy a report you can paste when asking for help", }, { "Refresh", "secondary", function() v3.RefreshDiagnostics() end }, })
end

do
    v3.RefreshDiagnostics()

    f10("TextLabel", {
    Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "JORDIHUB  •  v7.4 Lite  •  Running the script again replaces this copy. Everything is saved in the workspace/JordiHUB folder", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 10, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = f34(v90), }, v90)

    v3.Loader.Set("Loading piano...", 0.85)

    v3.PianoInitError = select(2, pcall(function()
        local piano = v87.Piano
        local v899, v900 = pcall(function() return virtualInputManager end)
        local v901

        if v899 and v900 then
            v901 = v900
        else
            warn("[AdminPanel] VirtualInputManager is not available in this executor - piano key presses will not work.")
            v901 = { SendKeyEvent = function() end }
        end

    local piano2 = v3.Folders.Piano

    if isfolder and makefolder then
        pcall(function()
            if not isfolder(piano2) then
                makefolder(piano2)
            end
    end)
end

f10("TextLabel", {
Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Text = "Piano Player", TextColor3 = v38.Text, Font = Enum.Font.GothamBold, TextSize = 21, TextXAlignment = Enum.TextXAlignment.Left, }, piano)

f10("TextLabel", {
Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 0, 28), BackgroundTransparency = 1, Text = "Auto-play MIDI files from workspace/" .. piano2 .. "/", TextColor3 = v38.SubText, Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, }, piano)

local v902 = f10("Frame", {
Position = UDim2.new(0, 0, 0, 54), Size = UDim2.new(1, 0, 1, -54), BackgroundTransparency = 1, }, piano)

local v903 = f10(
"Frame", { Size = UDim2.new(0.52, -6, 1, 0), BackgroundTransparency = 1 }, v902
)

local v904 = f10("Frame", {
Size = UDim2.new(0.48, -6, 1, 0), Position = UDim2.new(0.52, 6, 0, 0), BackgroundTransparency = 1, }, v902)

local v905 = f10("TextLabel", {
Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, TextColor3 = v38.SubText, Text = "No file selected", Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, }, v903)

local v906 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 112), Position = UDim2.new(0, 0, 0, 20), BackgroundColor3 = v38.Panel2, ClipsDescendants = true, BorderSizePixel = 0, }, v903)

f9(v906, "Card")
f14(v906, v38.Border, 1, 0.55)

local v907 = f10("Frame", {
Size = UDim2.new(1, 0, 1, -28), BackgroundTransparency = 1, ClipsDescendants = true, }, v906)

local v908 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 28), Position = UDim2.new(0, 0, 1, -28), BackgroundColor3 = v38.Panel, BorderSizePixel = 0, }, v906)

local v909 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 28), Position = UDim2.new(0, 0, 0, 138), BackgroundTransparency = 1, }, v903)

local v910 = f10("TextButton", {
Size = UDim2.new(1, 0, 0, 6), Position = UDim2.new(0, 0, 0, 4), BackgroundColor3 = v38.Input, Text = "", AutoButtonColor = false, }, v909)

f9(v910, 3)

local v911 = f10("Frame", {
Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = v38.Accent, BorderSizePixel = 0, }, v910)

f9(v911, 3)

local v912 = f10("Frame", {
Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = v38.Text, BorderSizePixel = 0, }, v910)

f9(v912, 7)
f14(v912, v38.Accent, 2, 0)

local v913 = f10("TextLabel", {
Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 1, -12), BackgroundTransparency = 1, TextColor3 = v38.Muted, Text = "00:00 / 00:00", Font = Enum.Font.GothamMedium, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Right, }, v909)

local v914 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 96), Position = UDim2.new(0, 0, 0, 170), BackgroundTransparency = 1, }, v903)

f10("TextLabel", {
Size = UDim2.new(0.48, 0, 0, 12), BackgroundTransparency = 1, TextColor3 = v38.SubText, Text = "Transpose", Font = Enum.Font.GothamSemibold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, }, v914)

f10("TextLabel", {
Size = UDim2.new(0.48, 0, 0, 12), Position = UDim2.new(0.52, 0, 0, 0), BackgroundTransparency = 1, TextColor3 = v38.SubText, Text = "Speed", Font = Enum.Font.GothamSemibold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, }, v914)

local v915 = f10("TextBox", {
Size = UDim2.new(0.48, 0, 0, 26), Position = UDim2.new(0, 0, 0, 16), BackgroundColor3 = v38.Input, TextColor3 = v38.Text, Text = "0", PlaceholderText = "0", Font = Enum.Font.GothamMedium, TextSize = 11, }, v914)

f9(v915, "Input")
f14(v915, v38.Border, 1, 0.3)

local v916 = f10("TextBox", {
Size = UDim2.new(0.48, 0, 0, 26), Position = UDim2.new(0.52, 0, 0, 16), BackgroundColor3 = v38.Input, TextColor3 = v38.Text, Text = "1.0", PlaceholderText = "1.0", Font = Enum.Font.GothamMedium, TextSize = 11, }, v914)

f9(v916, "Input")
f14(v916, v38.Border, 1, 0.3)

local v917 = f10("TextButton", {
Size = UDim2.new(0.3, -4, 0, 32), Position = UDim2.new(0.22, 0, 0, 52), BackgroundColor3 = v38.Accent, TextColor3 = Color3.fromRGB(24, 24, 26), Text = "Play", Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = false, }, v914)

f9(v917, "Button")
local v918 = f14(v917, v38.Border, 1, 1)
local v919 = "idle"
local f224

local function f225(text47)
    v919 = text47

    v917.Text = text47 == "playing" and "Pause" or text47 == "paused" and "Resume" or "Play"
    v917.BackgroundColor3 = f224()
    v917.TextColor3 = text47 == "playing" and v38.Text or Color3.fromRGB(24, 24, 26)

    v918.Transparency = text47 == "playing" and 0.55 or 1
end

function f224()
    return v919 == "playing" and v38.Card or v38.Accent
end

v917.MouseEnter:Connect(function()
    f12(v917, 0.12, { BackgroundColor3 = f224():Lerp(Color3.new(1, 1, 1), 0.12) }):Play()
end)

v917.MouseLeave:Connect(function() f12(v917, 0.12, { BackgroundColor3 = f224() }):Play() end)

local function f226(text48, udim22, udim23, textColor35, textSize3)
    local v920 = f10("TextButton", {
    Size = udim23, Position = udim22, BackgroundColor3 = v38.Card, TextColor3 = textColor35, Text = text48, Font = Enum.Font.GothamBold, TextSize = textSize3, AutoButtonColor = false, }, v914)

    f9(v920, "Button")
    f14(v920, v38.Border, 1, 0.55)
    return v920
end

local v921 = f226(
"Stop", UDim2.new(0.52, 0, 0, 52), UDim2.new(0.24, -4, 0, 32), v38.Red, 12
)

v921.MouseEnter:Connect(function()
    f12(v921, 0.12, { BackgroundColor3 = v38.Red, TextColor3 = Color3.new(1, 1, 1) }):Play()
end)

v921.MouseLeave:Connect(function()
    f12(v921, 0.12, { BackgroundColor3 = v38.Card, TextColor3 = v38.Red }):Play()
end)

local function f227(p337)
    p337.MouseEnter:Connect(function()
        f12(p337, 0.12, { BackgroundColor3 = v38.CardHover, TextColor3 = v38.Text }):Play()
    end)

p337.MouseLeave:Connect(function()
    f12(p337, 0.12, { BackgroundColor3 = v38.Card, TextColor3 = v38.SubText }):Play()
end)
end

local v922 = f226(
"Next ▶", UDim2.new(0.76, 0, 0, 52), UDim2.new(0.24, 0, 0, 32), v38.SubText, 12
)

f227(v922)

local v923 = f226(
"◀ Prev", UDim2.new(0, 0, 0, 52), UDim2.new(0.22, -4, 0, 32), v38.SubText, 11
)

f227(v923)

local v924 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = v38.Panel2, ClipsDescendants = true, BorderSizePixel = 0, }, v904)

f9(v924, "Card")
f14(v924, v38.Border, 1, 0.55)

local v925 = f10("TextLabel", {
Size = UDim2.new(1, -12, 0, 14), Position = UDim2.new(0, 6, 0, 2), BackgroundTransparency = 1, Text = "Preview: select a song", TextColor3 = v38.Muted, Font = Enum.Font.GothamMedium, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, }, v924)

local v926 = f10("Frame", {
Size = UDim2.new(1, 0, 1, -18), Position = UDim2.new(0, 0, 0, 18), BackgroundTransparency = 1, ClipsDescendants = true, }, v924)

local v927 = f10("TextBox", {
Size = UDim2.new(1, 0, 0, 28), Position = UDim2.new(0, 0, 0, 62), BackgroundColor3 = v38.Input, TextColor3 = v38.Text, PlaceholderText = "Search MIDI...", Text = "", PlaceholderColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 11, ClearTextOnFocus = false, }, v904)

f9(v927, "Input")
f14(v927, v38.Border, 1, 0.3)
f13(v927, 0, 0, 10, 10)

local v928 = f10("TextButton", {
Size = UDim2.new(1, 0, 0, 28), Position = UDim2.new(0, 0, 0, 96), BackgroundColor3 = v38.Card, TextColor3 = v38.SubText, Text = "Rescan Files", Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false, }, v904)

f9(v928, "Button")
f14(v928, v38.Border, 1, 0.55)
f227(v928)
local v929 = 1

local v930 = f10("Frame", {
Size = UDim2.new(1, 0, 1, -162), Position = UDim2.new(0, 0, 0, 130), BackgroundColor3 = v38.Panel2, ClipsDescendants = true, BorderSizePixel = 0, }, v904)

f9(v930, "Card")
f14(v930, v38.Border, 1, 0.55)
f15(v930, 4)
f13(v930, 6, 6, 6, 6)

local v931 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 26), Position = UDim2.new(0, 0, 1, -26), BackgroundTransparency = 1, }, v904)

local function f228(text49, udim24)
    local v932 = f10("TextButton", {
    Size = UDim2.new(0, 64, 1, 0), Position = udim24, BackgroundColor3 = v38.Card, TextColor3 = v38.SubText, Text = text49, Font = Enum.Font.GothamBold, TextSize = 11, AutoButtonColor = false, }, v931)

    f9(v932, "Button")
    f14(v932, v38.Border, 1, 0.55)
    f227(v932)
    return v932
end

local v933 = f228("◀ Prev", UDim2.new(0, 0, 0, 0))
local v934 = f228("Next ▶", UDim2.new(1, -64, 0, 0))

local v935 = f10("TextLabel", {
Size = UDim2.new(1, -136, 1, 0), Position = UDim2.new(0, 68, 0, 0), BackgroundTransparency = 1, Text = "Page 1 / 1", TextColor3 = v38.SubText, Font = Enum.Font.GothamBold, TextSize = 11, }, v931)

local v936 = {
["1"] = "One", ["2"] = "Two", ["3"] = "Three", ["4"] = "Four", ["5"] = "Five", ["6"] = "Six", ["7"] = "Seven", ["8"] = "Eight", ["9"] = "Nine", ["0"] = "Zero", ["!"] = "One", ["@"] = "Two", ["$"] = "Four", ["%"] = "Five", ["^"] = "Six", ["*"] = "Eight", ["("] = "Nine", }

local v937 = {
{ char = "1", isBlack = false }, { char = "!", isBlack = true }, { char = "2", isBlack = false }, { char = "@", isBlack = true }, { char = "3", isBlack = false }, { char = "4", isBlack = false }, { char = "$", isBlack = true }, { char = "5", isBlack = false }, { char = "%", isBlack = true }, { char = "6", isBlack = false }, { char = "^", isBlack = true }, { char = "7", isBlack = false }, { char = "8", isBlack = false }, { char = "*", isBlack = true }, { char = "9", isBlack = false }, { char = "(", isBlack = true }, { char = "0", isBlack = false }, { char = "q", isBlack = false }, { char = "Q", isBlack = true }, { char = "w", isBlack = false }, { char = "W", isBlack = true }, { char = "e", isBlack = false }, { char = "E", isBlack = true }, { char = "r", isBlack = false }, { char = "t", isBlack = false }, { char = "T", isBlack = true }, { char = "y", isBlack = false }, { char = "Y", isBlack = true }, { char = "u", isBlack = false }, { char = "i", isBlack = false }, { char = "I", isBlack = true }, { char = "o", isBlack = false }, { char = "O", isBlack = true }, { char = "p", isBlack = false }, { char = "P", isBlack = true }, { char = "a", isBlack = false }, { char = "s", isBlack = false }, { char = "S", isBlack = true }, { char = "d", isBlack = false }, { char = "D", isBlack = true }, { char = "f", isBlack = false }, { char = "g", isBlack = false }, { char = "G", isBlack = true }, { char = "h", isBlack = false }, { char = "H", isBlack = true }, { char = "j", isBlack = false }, { char = "J", isBlack = true }, { char = "k", isBlack = false }, { char = "l", isBlack = false }, { char = "L", isBlack = true }, { char = "z", isBlack = false }, { char = "Z", isBlack = true }, { char = "x", isBlack = false }, { char = "c", isBlack = false }, { char = "C", isBlack = true }, { char = "v", isBlack = false }, { char = "V", isBlack = true }, { char = "b", isBlack = false }, { char = "B", isBlack = true }, { char = "n", isBlack = false }, { char = "m", isBlack = false }, }

local count14 = 0

for index143, value171 in ipairs(v937) do
    if not value171.isBlack then
        count14 = count14 + 1
    end
end

local v938 = 1 / count14
local count15 = 0

for index144, value172 in ipairs(v937) do
    if not value172.isBlack then
        count15 = count15 + 1
        local v939 = (count15 - 1) * v938

        local v940 = f10("Frame", {
        Size = UDim2.new(v938, -1, 1, 0), Position = UDim2.new(v939, 0, 0, 0), BackgroundColor3 = v38.WhiteKey, ZIndex = 1, BorderSizePixel = 0, }, v908)

        f9(v940, 2)

        value172.data = {
        frame = v940, xPos = v939, width = v938, isBlack = false, }
    else
        local v941 = (count15 - 1) * v938 + v938 * 0.65

        local v942 = f10("Frame", {
        Size = UDim2.new(v938 * 0.7, 0, 0.6, 0), Position = UDim2.new(v941, 0, 0, 0), BackgroundColor3 = v38.BlackKey, ZIndex = 3, BorderSizePixel = 0, }, v908)

        f9(v942, 2)

        value172.data = {
        frame = v942, xPos = v941, width = v938 * 0.7, isBlack = true, }
    end
end

local v943 = #v937
local v944 = {}

for index145, value173 in ipairs(v937) do
    local v945 = v936[value173.char] or string.upper(value173.char)
    local v946, v947 = pcall(function() return Enum.KeyCode[v945] end)

    if v946 and v947 then
        v944[v947] = true
    end
end

v944[Enum.KeyCode.LeftShift] = true

local function f229(p338)
    v3.PianoInjecting = true
    v3.PianoInjectKey = p338
    v3.PianoInjectAt = os.clock()

    v901:SendKeyEvent(true, p338, false, game)
    v3.PianoInjecting = false
end

local function f230(p339, text50, udim25, p340, textColor36)
    local v948 = f10("TextButton", {
    Size = UDim2.new(0, p340, 1, 0), Position = udim25, BackgroundColor3 = v38.Input, TextColor3 = textColor36, Text = text50, Font = Enum.Font.GothamBold, TextSize = 9, AutoButtonColor = false, }, p339)

    f9(v948, 4)
    f14(v948, v38.Border, 1, 0.55)
    return v948
end

local function f231(p341)
    local fixedSecPerTick = p341.fixedSecPerTick
    local v949 = fixedSecPerTick or 0.5 / p341.division
    local v950 = 0
    local total5 = 0
    local v951 = {}
    local v952 = {}

    for index146, value174 in ipairs(p341.events) do
        total5 = total5 + (value174.tick - v950) * v949
        v950 = value174.tick

        if value174.kind == "tempo" then
            if not fixedSecPerTick then
                v949 = value174.usPerQuarter / 1000000 / p341.division
            end
    elseif value174.kind == "noteOn" then
        local v953 = value174.channel .. ":" .. value174.note
        v951[v953] = v951[v953] or {}
        table.insert(v951[v953], { startTime = total5, velocity = value174.velocity })
    elseif value174.kind == "noteOff" then
        local v954 = v951[value174.channel .. ":" .. value174.note]

        if v954 and #v954 > 0 then
            local v955 = table.remove(v954, 1)

            table.insert(v952, {
            startTime = v955.startTime, duration = math.max(total5 - v955.startTime, 0.03), note = value174.note, velocity = v955.velocity or 127, channel = value174.channel, })
        end
end
end

for key55, value175 in pairs(v951) do
    local note = tonumber(key55:match(":(%d+)$"))
    local v956 = tonumber(key55:match("^(%d+):"))

    for index147, value176 in ipairs(value175) do
        table.insert(v952, {
        startTime = value176.startTime, duration = 0.5, note = note, velocity = value176.velocity or 127, channel = v956 or 0, })
    end
end

table.sort(v952, function(p342, p343) return p342.startTime < p343.startTime end)

if #v952 > 0 and v952[1].startTime > 0 then
    local startTime = v952[1].startTime

    for index148, value177 in ipairs(v952) do
        value177.startTime = value177.startTime - startTime
    end
end

return v952
end

v3.PianoKeySet = v944

local function f232(note2, index149)
    local v957 = note2 + (index149 or 0)

    while v957 < 36 do
        v957 = v957 + 12
    end

while v957 >= 36 + v943 do
    v957 = v957 - 12
end

local v958 = v957 - 36 + 1

if v958 < 1 or v958 > v943 then
    return nil
end

return v937[v958]
end

local function f233(p344, index150)
    return string.byte(p344, index150) * 16777216 + string.byte(p344, index150 + 1) * 65536
    + string.byte(p344, index150 + 2) * 256 + string.byte(p344, index150 + 3)
end

local v959 = {}

local function f234(p345)
    p345.Visible = false
    table.insert(v959, p345)
end

local function f235()
    if #v959 > 0 then
        local v960 = table.remove(v959)
        v960.Visible = true
        return v960
    else
        local v961 = f10(
        "Frame", { BackgroundColor3 = v38.NoteWhite, ZIndex = 2, BorderSizePixel = 0 }, v907
        )

        f9(v961, 3)
        return v961
    end
end

local function f236()
    for key56, value178 in pairs(v907:GetChildren()) do
        if value178:IsA("Frame") and value178.Visible then
            f234(value178)
        end
end
end

local function f237(p346)
    v901:SendKeyEvent(false, p346, false, game)
end

local count16 = 0
local v962 = {}

local function f238(p347, index151)
    return string.byte(p347, index151) * 256 + string.byte(p347, index151 + 1)
end

local v963 = 0
local v964 = 4
local v965 = 38
local v966 = 160

local function f239(p348, text51)
    for index152, value179 in ipairs(v926:GetChildren()) do
        value179:Destroy()
    end

v925.Text = text51
v925.TextColor3 = p348 and v38.SubText or v38.Muted

if not p348 or #p348 == 0 then
    return
else
    local v967 = v965 / v964
    local v968 = tonumber(v915.Text) or 0
    local count17 = 0

    for index153, value180 in ipairs(p348) do
        if value180.startTime > v964 or count17 >= v966 then
            break
        elseif value180.channel ~= 9 then
            local v969 = f232(value180.note, v968)

            if v969 and v969.data then
                local v970 = math.max(value180.duration * v967, 2)

                f9(f10("Frame", {
                Size = UDim2.new(v969.data.width, 0, 0, v970), Position = UDim2.new(
                v969.data.xPos, 0, 0, v965 - value180.startTime * v967 - v970
                ), BackgroundColor3 = v969.data.isBlack and v38.NoteBlack or v38.NoteWhite, BorderSizePixel = 0, }, v926), 2)

                count17 = count17 + 1
            end
    end
end

return
end
end

local function f240(index154)
    if not index154 then
        return "--:--"
    else
        local v971 = math.max(0, math.floor(index154 + 0.5))
        return string.format("%d:%02d", math.floor(v971 / 60), v971 % 60)
    end
end

local function f241()
    return v55.Visible and not v3.Minimized and v91 == piano
end

local f242

local function f243(char, data3)
    local v972

    if not data3 then
        return
    else
        local v973 = v962[char]

        if v973 then
            v973.refCount = v973.refCount + 1
            f237(v973.keyCode)

            if v962[char] then
                if v973.isShifted then
                    f229(v973.keyCode)
                elseif v963 > 0 then
                    f237(Enum.KeyCode.LeftShift)
                    f229(v973.keyCode)
                    f229(Enum.KeyCode.LeftShift)
                else
                    f229(v973.keyCode)
                end

            v973.data.frame.BackgroundColor3 = v38.KeyActive
        end

    return
else
    v972 = v936[char] or string.upper(char)
    local v974, v975 = pcall(function() return Enum.KeyCode[v972] end)

    if not v974 or not v975 then
        return
    else
        data3.frame.BackgroundColor3 = v38.KeyActive
        local v976 = f242(char)

        if v976 then
            if v963 == 0 then
                f229(Enum.KeyCode.LeftShift)
            end

        v963 = v963 + 1
        f229(v975)
    elseif v963 > 0 then
        f237(Enum.KeyCode.LeftShift)
        f229(v975)
        f229(Enum.KeyCode.LeftShift)
    else
        f229(v975)
    end

v962[char] = {
keyCode = v975, refCount = 1, data = data3, isShifted = v976, }

return
end
end
end
end

function f242(p349)
    if not p349 then
        return false
    end

return p349:match("[%u!@$%%%^%*%(]") ~= nil
end

local function f244(p350)
    f236()

    if #p350 == 0 then
        return
    end

if not (v55.Visible and not v3.Minimized and v91 == piano) then
    return
else
    local y = v907.AbsoluteSize.Y

    if y <= 0 then
        y = 84
    end

for index155, value181 in ipairs(p350) do
    if value181.startTime > 2 then
        break
    elseif value181.channel ~= 9 then
        local v977 = f232(value181.note, tonumber(v915.Text) or 0)

        if v977 and v977.data then
            local v978 = math.max(value181.duration * 140, 6)
            local startTime2 = value181.startTime

            local v979 = f235()
            v979.Size = UDim2.new(v977.data.width, 0, 0, v978)
            v979.Position = UDim2.new(v977.data.xPos, 0, 0, y - startTime2 * 140 - v978)
            v979.BackgroundColor3 = v977.data.isBlack and v38.NoteBlack or v38.NoteWhite
        end
end
end

return
end
end

local function f245(key57)
    local v980 = v962[key57]

    if not v980 then
        return
    end

v980.refCount = v980.refCount - 1

if v980.refCount > 0 then
    return
else
    f237(v980.keyCode)

    local frame6 = v980.data.frame
    frame6.BackgroundColor3 = v980.data.isBlack and v38.BlackKey or v38.WhiteKey

    if v980.isShifted then
        v963 = math.max(0, v963 - 1)

        if v963 == 0 then
            f237(Enum.KeyCode.LeftShift)
        end
end

v962[key57] = nil
return
end
end

local function f246()
    for key58 in pairs(v962) do
        v962[key58].refCount = 1
        f245(key58)
    end

v963 = 0
f237(Enum.KeyCode.LeftShift)
end

local f247

local function f248(p351)
    local v981 = p351
    local v982 = type(v981) ~= "string" or #v981 < 14
    local v983, v984, v985

    if v982 then
        return nil, "File is empty or too small to be MIDI"
    else
        local v986 = string.find(v981, "MThd", 1, true)

        if not v986 then
            return nil, "Not a valid MIDI file (missing MThd header)"
        else
            if v986 > 1 then
                v981 = string.sub(v981, v986)
            end

        local v987 = f233(v981, 5)

        if v987 < 6 then
            v987 = 6
        end

    local v988 = f238(v981, 11)
    local v989 = f238(v981, 13)

    if v989 == 0 then
        v989 = 480
    end

local fixedSecPerTick2 = nil
local division = v989

if v989 >= 32768 then
    local v990 = 256 - math.floor(v989 / 256)
    local v991 = v989 % 256

    if v990 == 29 then
        v990 = 29.97
    end

if v990 <= 0 or v991 <= 0 then
    return nil, "Invalid SMPTE time division"
end

fixedSecPerTick2 = 1 / (v990 * v991)
division = 480
end

v983 = 9 + v987
local v992 = #v981
v984 = {}
v985 = 0
local count18 = 0

while v983 + 7 <= v992 and count18 < math.max(v988, 1) + 256 do
    local v993 = string.sub(v981, v983, v983 + 3)
    local v994 = v983 + 8 + f233(v981, v983 + 4)

    if v994 > v992 + 1 then
        v994 = v992 + 1
    end

if v993 == "MTrk" then
    count18 = count18 + 1

    local v995, v996 = pcall(function()
        local v997 = v983 + 8
        local total6 = 0
        local v998, v999

        while v997 < v994 do
            local v1000, v1001 = f247(v981, v997)
            total6 = total6 + v1000
            local v1002 = v1001
            local v1003 = string.byte(v981, v1002)

            if not v1003 then
                break
            elseif v1003 == 255 then
                local v1004 = v1002 + 1
                local v1005 = string.byte(v981, v1004)

                if not v1005 then
                    break
                else
                    local v1006, v1007 = f247(v981, v1004 + 1)

                    if v1005 == 81 and v1006 >= 3 and v1007 + 2 <= #v981 then
                        local v1008 = string.byte(v981, v1007) * 65536
                        + string.byte(v981, v1007 + 1) * 256 + string.byte(v981, v1007 + 2)

                        if v1008 > 0 then
                            v985 = v985 + 1

                            table.insert(v984, {
                            tick = total6, kind = "tempo", usPerQuarter = v1008, id = v985, })
                        end
                elseif v1005 == 47 then
                    break
                end

            v997 = v1007 + v1006
        end
elseif v1003 == 240 or v1003 == 247 then
    local v1009, v1010 = f247(v981, v1002 + 1)
    v997 = v1010 + v1009
    v998 = nil
elseif v1003 >= 241 then
    v997 = v1002 + 1

    if v1003 == 242 then
        v997 = v997 + 2
    elseif v1003 == 241 or v1003 == 243 then
        v997 = v997 + 1
    end
else
    if v1003 >= 128 then
        v999 = v1003
        v998 = v999
        v1002 = v1002 + 1
    else
        v999 = v998
    end

if not v999 then
    v997 = v1002 + 1
else
    local v1011 = v999 - v999 % 16
    local channel = v999 % 16
    local v1012 = string.byte(v981, v1002)

    if not v1012 then
        break
    else
        local v1013 = v1011 ~= 192
        v997 = v1002 + 1

        if v1013 and v1011 ~= 208 then
            local v1014 = string.byte(v981, v997)

            if not v1014 then
                break
            end

        local v1015 = v1011 == 144
        v997 = v997 + 1

        if v1015 or v1011 == 128 then
            v985 = v985 + 1

            if v1011 == 144 and v1014 > 0 then
                table.insert(v984, {
                tick = total6, kind = "noteOn", note = v1012, velocity = v1014, channel = channel, id = v985, })
            else
                table.insert(v984, {
                tick = total6, kind = "noteOff", note = v1012, channel = channel, id = v985, })
            end
    end
end
end
end
end
end
end)

if not v995 then
    warn("[AdminPanel/Piano] Track " .. count18 .. " ended early: " .. tostring(v996))
end
end

if v994 <= v983 then
    break
end

v983 = v994
end

if #v984 == 0 then
    return nil, "No playable events found in file"
end

table.sort(v984, function(p352, p353)
    if p352.tick ~= p353.tick then
        return p352.tick < p353.tick
    end

if p352.kind == "tempo" and p353.kind ~= "tempo" then
    return true
end

if p353.kind == "tempo" and p352.kind ~= "tempo" then
    return false
end

return p352.id < p353.id
end)

return { division = division, fixedSecPerTick = fixedSecPerTick2, events = v984 }
end
end
end

function f247(p354, p355)
    local v1016 = p355
    local v1017 = 0
    local v1018

    repeat
        v1018 = string.byte(p354, v1016)

        if not v1018 then
            error("readVarLen: unexpected end of data at position " .. v1016, 0)
        end

    v1016 = v1016 + 1
    v1017 = v1017 * 128 + v1018 % 128
until v1018 < 128

return v1017, v1016
end

local v1019 = {}

local function f249(key59)
    if v1019[key59] then
        return v1019[key59]
    elseif not readfile then
        return nil
    else
        local v1020, v1021 = pcall(readfile, key59)

        if not v1020 or not v1021 then
            return nil
        else
            local v1022, v1023 = pcall(f248, v1021)

            if not v1022 or not v1023 then
                return nil
            else
                local v1024 = 0

                for index156, value182 in ipairs((f231(v1023))) do
                    local v1025 = value182.startTime + value182.duration

                    if v1025 > v1024 then
                        v1024 = v1025
                    end
            end

        v1019[key59] = v1024
        return v1024
    end
end
end
end

local function f250(p356)
    local v1026 = math.clamp(p356, 0, 1)
    v911.Size = UDim2.new(v1026, 0, 1, 0)
    v912.Position = UDim2.new(v1026, 0, 0.5, 0)
end

local v1027 = {}

local function f251(p357)
    if listfiles then
        local v1028, v1029 = pcall(listfiles, p357)

        if v1028 then
            return v1029
        end
end

if listfile then
    local v1030, v1031 = pcall(listfile, p357)

    if v1030 then
        return v1031
    end

return nil
end

return nil
end

local count19 = 0
local v1032 = false
local v1033 = {}
local count20 = 0
local v1034 = { ".mid", ".midi", ".kar", ".rmi", ".smf", ".mds" }
local v1035 = { ".mid.rtx", ".midi.rtx", ".kar.rtx", ".rtx" }
local f252

local function f253(p358, p359)
    for index157, value183 in ipairs(p359) do
        if f252(p358, value183) then
            return value183
        end
end

return nil
end

function f252(p360, p361)
    return #p360 >= #p361 and string.sub(p360, -#p361) == p361
end

local function f254(value184)
    local v1036 = f253(string.lower(value184), v1035)

    if not v1036 then
        return nil
    else
        local v1037 = string.sub(value184, 1, #value184 - #v1036) .. ".mid"

        if isfile and isfile(v1037) then
            return v1037
        end

    if readfile and writefile then
        local v1038, v1039 = pcall(readfile, value184)

        if v1038 and v1039 then
            pcall(writefile, v1037, v1039)
            return v1037
        end

    return nil
end

return nil
end
end

local f255, v1040, v1041, v1042, v1043, v1044, f256

local function f257(path, name14, index158)
    f65("Delete #" .. tostring(index158) .. ' "' .. name14 .. '" from workspace/' .. piano2 .. "/?", function()
        if not delfile then
            v905.Text = "This executor has no delfile()"
            return
        end

    if not pcall(delfile, path) then
        v905.Text = "Could not delete " .. name14
        return
    end

if v1043 == path then
    v1043 = nil
    v1044 = nil
    f239(nil, "Preview: select a song")
end

if v1040 == path then
    if f255 then
        f255()
    end

v1040 = nil
v1041 = nil
v1042 = nil
end

for n = #v1027, 1, -1 do
    if v1027[n] == path then
        table.remove(v1027, n)
    end
end

v1019[path] = nil
v1033[path] = nil
f256()
v905.Text = "Deleted " .. name14
f21("Deleted " .. name14)
end, "Delete")
end

local function f258(p362, p363, p364)
    local v1045 = p364 or 0

    if v1045 > 6 then
        return
    else
        local v1046 = f251(p362)

        if not v1046 then
            return
        end

    for index159, value185 in ipairs(v1046) do
        if isfolder and pcall(isfolder, value185) and isfolder(value185) then
            f258(value185, p363, v1045 + 1)
        else
            local v1047 = string.lower(value185)

            if f253(v1047, v1035) then
                local v1048 = f254(value185)

                if v1048 then
                    p363[v1048] = true
                end
        elseif f253(v1047, v1034) then
            p363[value185] = true
        end
end
end

return
end
end

local function f259(key60)
    local v1049 = v1033[key60]

    if not (v1049 and v1049.Parent) then
        return
    else
        local v1050 = v1019[key60]

        v1049.Text = f240(v1050)
        v1049.TextColor3 = v1050 and v38.SubText or v38.Muted

        return
    end
end

local function f260()
    count20 = count20 + 1
    local v1051 = count20

    task.spawn(function()
        for index160, value186 in ipairs(v1027) do
            if v1051 ~= count20 then
                return
            elseif v1019[value186] == nil then
                while v3.PianoPlaying and v1051 == count20 do
                    task.wait(0.5)
                end

            if v1051 ~= count20 then
                return
            end

        pcall(f249, value186)
        f259(value186)
        v3.WaitCalm()
    end
end
end)
end

local function f261()
    if not (listfiles or listfile) then
        v905.Text = "No listfiles(): type exact file name in search + Enter"
        return
    else
        if isfolder and makefolder then
            pcall(function()
                if not isfolder(piano2) then
                    makefolder(piano2)
                end
        end)
end

v905.Text = "Scanning " .. piano2 .. "/ ..."
local v1052 = {}
f258(piano2, v1052)
v1027 = {}

for key61 in pairs(v1052) do
    table.insert(v1027, key61)
end

table.sort(v1027)
f256()

if #v1027 == 0 then
    v905.Text = "No MIDI files in workspace/" .. piano2 .. "/"
else
    v905.Text = "Found " .. #v1027 .. " files"
    f260()
end

return
end
end

local function f262()
end

local function f263(p365)
    local v1053 = math.max(0, math.floor(p365))
    return string.format("%02d:%02d", math.floor(v1053 / 60), v1053 % 60)
end

local v1054

function f256()
    for key62, value187 in pairs(v930:GetChildren()) do
        if value187:IsA("Frame") or value187:IsA("TextLabel") then
            value187:Destroy()
        end
end

v1054 = nil
v1033 = {}
local v1055 = string.lower(v927.Text or "")
local v1056 = {}

for index161, value188 in ipairs(v1027) do
    local match = value188:match("([^/\\]+)$") or value188

    if v1055 == "" or string.find(string.lower(match), v1055, 1, true) then
        table.insert(v1056, { index = index161, path = value188, name = match })
    end
end

local v1057 = math.max(1, math.ceil(#v1056 / 8))
v929 = math.clamp(v929, 1, v1057)
v935.Text = "Page " .. v929 .. " / " .. v1057
v933.Visible = v929 > 1
v934.Visible = v929 < v1057

if #v1056 == 0 then
    f10("TextLabel", {
    Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "No songs found", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 11, }, v930)

    return
else
    local v1058 = (v929 - 1) * 8 + 1
    local v1059 = math.min(v1058 + 8 - 1, #v1056)
    local v1060 = v1058 - 1

    while true do
        v1060 = 1 + v1060

        if not (v1059 >= v1060) then
            break
        end

    local v1061 = v1060
    local v1062 = v1056[v1061]
    local path2 = v1062.path
    local name15 = v1062.name
    local index162 = v1062.index

    local v1063 = f10("Frame", {
    LayoutOrder = v1061, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, BorderSizePixel = 0, }, v930)

    f10("TextLabel", {
    Size = UDim2.new(0, 24, 1, 0), BackgroundTransparency = 1, Text = tostring(index162) .. ".", TextColor3 = v38.Muted, Font = Enum.Font.GothamMedium, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Right, }, v1063)

    local v1064 = f10("TextButton", {
    Size = UDim2.new(1, -130, 1, 0), Position = UDim2.new(0, 26, 0, 0), BackgroundColor3 = v38.Card, TextColor3 = v38.SubText, Text = "  " .. name15, Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false, }, v1063)

    f9(v1064, 4)
    f14(v1064, v38.Accent, 1, 0.2)

    if path2 == v1040 then
        v1054 = v1064
        v1064.BackgroundColor3 = v38.Accent
        v1064.TextColor3 = Color3.fromRGB(24, 24, 26)
    end

local v1065 = v1033

v1065[path2] = f10("TextLabel", {
Size = UDim2.new(0, 44, 1, 0), Position = UDim2.new(1, -102, 0, 0), BackgroundTransparency = 1, Text = f240(v1019[path2]), TextColor3 = v1019[path2] and v38.SubText or v38.Muted, Font = Enum.Font.GothamMedium, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center, }, v1063)

local v1066 = f230(v1063, "+Q", UDim2.new(1, -56, 0, 0), 26, v38.Accent)

v1066.MouseEnter:Connect(function()
    f12(v1066, 0.12, {
    BackgroundColor3 = v38.Accent, TextColor3 = Color3.fromRGB(24, 24, 26), }):Play()
end)

v1066.MouseLeave:Connect(function()
    f12(v1066, 0.12, { BackgroundColor3 = v38.Input, TextColor3 = v38.Accent }):Play()
end)

v1066.MouseButton1Click:Connect(function() f262(path2, name15) end)

local v1067 = f230(v1063, "DEL", UDim2.new(1, -28, 0, 0), 28, v38.Red)

v1067.MouseEnter:Connect(function()
    f12(v1067, 0.12, {
    BackgroundColor3 = v38.Red, TextColor3 = Color3.new(1, 1, 1), }):Play()
end)

v1067.MouseLeave:Connect(function()
    f12(v1067, 0.12, { BackgroundColor3 = v38.Input, TextColor3 = v38.Red }):Play()
end)

v1067.MouseButton1Click:Connect(function() f257(path2, name15, index162) end)

v1064.MouseEnter:Connect(function()
    if v1064 ~= v1054 then
        f12(v1064, 0.12, {
        BackgroundColor3 = v38.CardHover, TextColor3 = v38.Text, }):Play()
    end
end)

v1064.MouseLeave:Connect(function()
    if v1064 ~= v1054 then
        f12(v1064, 0.12, { BackgroundColor3 = v38.Card, TextColor3 = v38.SubText }):Play()
    end
end)

v1064.MouseButton1Click:Connect(function()
    count19 = count19 + 1
    local v1068 = count19
    v905.Text = "Selecting: " .. name15 .. "..."

    if v1054 and v1054.Parent then
        v1054.BackgroundColor3 = v38.Card
        v1054.TextColor3 = v38.SubText
    end

v1054 = v1064

v1064.BackgroundColor3 = v38.Accent
v1064.TextColor3 = Color3.fromRGB(24, 24, 26)

task.delay(0.5, function()
    if v1068 ~= count19 then
        return
    else
        local v1069 = nil
        local v1070 = nil
        local v1071 = 0

        if readfile then
            local v1072, v1073 = pcall(readfile, path2)

            if v1072 and v1073 then
                local v1074, v1075, v1076 = pcall(f248, v1073)

                if v1074 and v1075 then
                    v1069 = f231(v1075)

                    for index163, value189 in ipairs(v1069) do
                        local v1077 = value189.startTime + value189.duration

                        if v1077 > v1071 then
                            v1071 = v1077
                        end
                end

            v1019[path2] = v1071
            f259(path2)
        else
            v1070 = tostring(v1074 and v1076 or v1075 or "preview unavailable")
        end
end
end

f239(v1069, "Preview: #" .. index162 .. " " .. name15 .. (v1069 and "  •  " .. f240(v1071) or ""))

if v1032 then
    v1043 = path2
    v1044 = v1069
    return
end

v1043 = nil
v1044 = nil
v1040 = path2
v1041 = v1069 and path2 or nil
v1042 = v1069

if v1069 then
    v905.Text = "Selected: #" .. index162 .. " " .. name15 .. "  •  " .. f240(v1071) .. " long"

    v913.Text = "00:00 / " .. f240(v1071)
    f244(v1069)
else
    v905.Text = "Selected: " .. name15 .. " (" .. (v1070 or "preview unavailable") .. ")"
end

return
end
end)
end)
end

return
end
end

v3.RefreshPianoFiles = f261

v927:GetPropertyChangedSignal("Text"):Connect(function()
    v929 = 1
    f256()
end)

local mouseButton1Click = v933.MouseButton1Click

local function f264()
    return v1040 and (v1040:match("([^/\\]+)$") or v1040) or "song"
end

mouseButton1Click:Connect(function()
    if v929 > 1 then
        v929 = v929 - 1
        f256()
    end
end)

v934.MouseButton1Click:Connect(function()
    v929 = v929 + 1
    f256()
end)

v927.FocusLost:Connect(function(p366)
    if not p366 or listfiles or listfile then
        return
    else
        local text52 = v927.Text

        if text52 == "" or not isfile then
            return
        else
            local v1078 = piano2 .. "/"

            for index164, value190 in ipairs({
            v1078 .. text52, v1078 .. text52 .. ".mid", v1078 .. text52 .. ".midi", }) do
                if isfile(value190) then
                    if not table.find(v1027, value190) then
                        table.insert(v1027, value190)
                    end

                v927.Text = ""
                f256()
                v905.Text = "Added " .. value190
                return
            end
    end

v905.Text = "File not found: " .. text52
return
end
end
end)

v928.MouseButton1Click:Connect(f261)
local v1079 = false
local v1080 = 0
local v1081 = 0
local v1082 = false
local v1083

local function f265(input18)
    local x4 = v910.AbsolutePosition.X
    local x5 = v910.AbsoluteSize.X

    if x5 <= 0 then
        return
    else
        local v1084 = math.clamp((input18.Position.X - x4) / x5, 0, 1)
        f250(v1084)

        if v1080 > 0 then
            local v1085 = v1084 * v1080
            v913.Text = f263(v1085) .. " / " .. f263(v1080)

            if v1082 then
                v1083 = v1085
            end
    end

return
end
end

v910.InputBegan:Connect(function(input19)
    if input19.UserInputType == Enum.UserInputType.MouseButton1
    or input19.UserInputType == Enum.UserInputType.Touch then
    v1082 = true
    f265(input19)
end
end)

f4(userInputService.InputChanged:Connect(function(input20)
    if v1082
    and (input20.UserInputType == Enum.UserInputType.MouseMovement
    or input20.UserInputType == Enum.UserInputType.Touch) then
    f265(input20)
end
end))

f4(userInputService.InputEnded:Connect(function(input21)
    if input21.UserInputType == Enum.UserInputType.MouseButton1
    or input21.UserInputType == Enum.UserInputType.Touch then
    v1082 = false
end
end))

local v1086 = {}
local count21 = 0
local v1087 = {}

local function f266(p367)
    if not p367 or v1087[#v1087] == p367 then
        return
    end

table.insert(v1087, p367)

if #v1087 > 50 then
    table.remove(v1087, 1)
end
end

local v1088 = false
local v1089 = 0
local v1090

function f255()
    v3.PianoPlaying = false
    count21 = count21 + 1

    if v1090 then
        v1090 = nil
    end

if not v1032 then
    return
end

v1032 = false
v1079 = false
v1083 = nil
count16 = count16 + 1
f246()
f236()
f250(0)
v913.Text = "00:00 / " .. f263(v1080)
f225("idle")
end

v921.MouseButton1Click:Connect(function()
    local v1091 = v1090
    f255()

    if v1091 then
        for i6 = #v1086, 1, -1 do
            if v1086[i6] == v1091 then
                table.remove(v1086, i6)
            end
    end

if v1040 == v1091 then
    v1040 = nil
    v1041 = nil
    v1042 = nil
end

v905.Text = "Stopped, removed from queue"
return
end

v905.Text = "Stopped"
end)

local f267
v922.MouseButton1Click:Connect(function() f267() end)
f40(v922, "Skip to the next song in the queue.")
local f268
v923.MouseButton1Click:Connect(function() f268() end)
f40(v923, "Restart the song, or go back to the previous one.")

local v1092 = f10("TextLabel", {
Size = UDim2.new(1, 0, 0, 12), Position = UDim2.new(0, 0, 0, 268), BackgroundTransparency = 1, Text = "QUEUE", TextColor3 = v38.SubText, Font = Enum.Font.GothamSemibold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, }, v903)

local v1093 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 24), Position = UDim2.new(0, 0, 0, 282), BackgroundTransparency = 1, }, v903)

local function f269(text53, udim26, udim27, textSize4)
    local v1094 = f10("TextButton", {
    Size = udim27, Position = udim26, Text = text53, Font = Enum.Font.GothamBold, TextSize = textSize4, TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false, }, v1093)

    f52(v1094, "secondary")
    return v1094
end

local v1095 = f269("Clear", UDim2.new(0, 0, 0, 0), UDim2.new(0.4, -4, 1, 0), 11)
local v1096 = f269("Shuffle", UDim2.new(0.4, 0, 0, 0), UDim2.new(0.3, -4, 1, 0), 10)
local v1097 = f269("Repeat", UDim2.new(0.7, 0, 0, 0), UDim2.new(0.3, 0, 1, 0), 10)

v1096.MouseButton1Click:Connect(function()
    v1088 = not v1088
    f53(v1096, v1088 and "primary" or "secondary")
    f21(v1088 and "Shuffle on" or "Shuffle off")
end)

v1097.MouseButton1Click:Connect(function()
    v1089 = (v1089 + 1) % 3
    v1097.Text = ({ "Repeat", "Repeat All", "Repeat 1" })[v1089 + 1]
    f53(v1097, v1089 == 0 and "secondary" or "primary")
    f21(({ "Repeat off", "Repeat all", "Repeat one" })[v1089 + 1])
end)

local v1098 = f10("ScrollingFrame", {
Size = UDim2.new(1, 0, 1, -316), Position = UDim2.new(0, 0, 0, 310), BackgroundColor3 = v38.Panel2, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageColor3 = v38.Muted, BorderSizePixel = 0, }, v903)

f9(v1098, "Card")
f14(v1098, v38.Border, 1, 0.55)
f15(v1098, 3)
f13(v1098, 5, 5, 5, 5)

local function f270(p368)
    for index165, value191 in ipairs(v1086) do
        if value191 == p368 then
            return index165
        end
end

return nil
end

local f271

function f370()
    for key63, value192 in pairs(v1098:GetChildren()) do
        if value192:IsA("Frame") or value192:IsA("TextLabel") then
            value192:Destroy()
        end
end

v1092.Text = #v1086 == 0 and "QUEUE" or "QUEUE (" .. #v1086 .. ")"

if #v1086 == 0 then
    f10("TextLabel", {
    Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "Empty - use +Q to add songs", TextColor3 = v38.Muted, Font = Enum.Font.Gotham, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, }, v1098)

    return
end

for index166, value193 in ipairs(v1086) do
    local v1099 = index166
    local v1100 = value193
    local match2 = v1100:match("([^/\\]+)$") or v1100
    local v1101 = v1100 == v1090

    if v1019[v1100] == nil then
        f249(v1100)
    end

local v1102 = f10("Frame", {
Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1, BorderSizePixel = 0, }, v1098)

local v1103 = v1101 and "▶"

f10("TextLabel", {
Size = UDim2.new(0, 18, 1, 0), BackgroundTransparency = 1, Text = v1103 or tostring(v1099), TextColor3 = v1101 and v38.Accent or v38.Muted, Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center, }, v1102)

f10("TextButton", {
Size = UDim2.new(1, -78, 1, 0), Position = UDim2.new(0, 20, 0, 0), BackgroundTransparency = 1, Text = match2, TextColor3 = v1101 and v38.Text or v38.SubText, Font = Enum.Font.Gotham, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, }, v1102).MouseButton1Click:Connect(function()
    if v1032 then
        f255()
    end

f271(v1099)
end)

f10("TextLabel", {
Size = UDim2.new(0, 32, 1, 0), Position = UDim2.new(1, -56, 0, 0), BackgroundTransparency = 1, Text = f240(v1019[v1100]), TextColor3 = v38.Muted, Font = Enum.Font.GothamMedium, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Center, }, v1102)

local v1104 = f10("TextButton", {
Size = UDim2.new(0, 22, 1, -4), Position = UDim2.new(1, -22, 0, 2), BackgroundColor3 = v38.Input, TextColor3 = v38.Red, Text = "✕", Font = Enum.Font.GothamBold, TextSize = 10, AutoButtonColor = false, }, v1102)

f9(v1104, 3)

v1104.MouseButton1Click:Connect(function()
    local v1105 = #v1086 - -1

    while true do
        v1105 = -1 + v1105

        if not (1 <= v1105 or false) then
            break
        end

    local v1106 = v1105

    if v1086[v1106] == v1100 then
        table.remove(v1086, v1106)
    end
end

if v1090 == v1100 then
    v1090 = nil
end
end)
end
end

function f262(p369, text54)
    local v1107 = text54

    if #v1107 > 20 then
        v1107 = string.sub(v1107, 1, 17) .. "..."
    end

if f270(p369) then
    v905.Text = text54 .. " is already in the queue"
    f21("Already queued: " .. v1107)
    return
end

table.insert(v1086, p369)

v905.Text = "Queued " .. text54 .. "  (" .. #v1086 .. " in queue)" .. (v1032 and " - plays after this song" or "")

f21("Queued (" .. #v1086 .. "): " .. v1107)
end

local f272

function f271(key64)
    count21 = count21 + 1

    while key64 <= #v1086 do
        local v1108 = v1086[key64]

        if not isfile or isfile(v1108) then
            v1090 = v1108
            v1040 = v1108
            v1041 = nil
            v1042 = nil
            v905.Text = "Playing queue #" .. key64 .. ": " .. (v1108:match("([^/\\]+)$") or v1108)

            if f272() then
                return
            end
    end

table.remove(v1086, key64)

if v1090 == v1108 then
    v1090 = nil
end
end

v1090 = nil
v905.Text = "Queue finished"
end

local v1109 = 0

local function f273()
    if os.clock() - v1109 < 2 then
        return
    end

v1109 = os.clock()
end

function f268()
    if v1032 and v1081 > 3 then
        v1083 = 0
        return
    else
        local v1110 = table.remove(v1087)

        if not v1110 then
            if v1032 then
                v1083 = 0
            end

        return
    end

if isfile and not isfile(v1110) then
    return
else
    local v1111 = v1032 and (v1090 or v1040) or nil

    if v1032 then
        f255()
    end

local v1112 = f270(v1110)

if v1112 then
    table.remove(v1086, v1112)
end

table.insert(v1086, 1, v1110)

if v1111 and v1111 ~= v1110 and not f270(v1111) then
    table.insert(v1086, 2, v1111)
end

f271(1)
return
end
end
end

function f267()
    local v1113

    if v1032 then
        v1113 = v1090
    else
        v1113 = v1040
    end

local v1114 = v1113
v1114 = v1113 and f270(v1113)

if v1114 then
    v1090 = nil
    f266(v1113)
    local v1115 = v1114 + 1

    if v1115 > #v1086 then
        v1115 = v1089 == 1 and 1 or #v1086 + 1
    end

if v1088 and #v1086 > 1 then
    while true do
        v1115 = math.random(1, #v1086)

        if v1115 ~= v1114 then
            break
        end
end
end

if v1032 then
    f255()
end

if v1115 <= #v1086 then
    f271(v1115)
end

return
end

if #v1086 > 0 then
    f266(v1113)

    if v1032 then
        f255()
    end

f271(v1088 and math.random(1, #v1086) or 1)
return
end

f273()
end

v1095.MouseButton1Click:Connect(function()
    count21 = count21 + 1

    if #v1086 == 0 then
        return
    end

v1086 = {}
v1090 = nil
v905.Text = "Queue cleared"
end)

function f272()
    if not v1040 then
        v905.Text = "Pick a MIDI file first"
        return false
    end

local v1116 = nil
local v1117

if v1042 and v1041 == v1040 then
    v1116 = v1042
    ::L15477721::

    if #v1116 == 0 then
        v905.Text = "No playable notes found"
        return false
    end

f236()
v1080 = v1116[#v1116].startTime + v1116[#v1116].duration
v1032 = true
v1079 = false
v3.PianoPlaying = true

if v3.CancelEmoteBind then
    v3.CancelEmoteBind()
end

count16 = count16 + 1
v1117 = count16
f225("playing")

task.spawn(function()
    v1081 = 0
    local v1118 = 1
    local v1119 = 1
    local v1120 = {}
    local v1121 = {}
    local v1122 = os.clock()
    local v1123 = 0
    local v1124 = tonumber(v916.Text) or 1

    if v1124 <= 0 then
        v1124 = 1
    end

while v1032 and count16 == v1117 do
    if v1083 then
        v1081 = v1083
        v1083 = nil
        f246()
        f236()
        v1121 = {}
        v1120 = {}
        v1118 = 1

        while v1118 <= #v1116 and v1116[v1118].startTime < v1081 do
            v1118 = v1118 + 1
        end

    v1119 = 1

    while v1119 <= #v1116
    and v1116[v1119].startTime + v1116[v1119].duration / (tonumber(v916.Text) or 1)
    < v1081 do
        v1119 = v1119 + 1
    end

v1122 = os.clock()
v1123 = v1081
end

if v1079 then
    runService.Heartbeat:Wait()
    v1122 = os.clock()
    v1123 = v1081
else
    local v1125 = tonumber(v916.Text) or 1

    if v1125 <= 0 then
        v1125 = 1
    end

if v1125 ~= v1124 then
    v1124 = v1125
    v1123 = v1081
    v1122 = os.clock()
end

v1081 = v1123 + (os.clock() - v1122) * v1125
local y2 = v907.AbsoluteSize.Y

if y2 <= 0 then
    y2 = 84
end

local v1126 = 140 * v1125
local v1127 = y2 / v1126
local v1128 = f241()

while v1119 <= #v1116 do
    local v1129 = v1116[v1119]

    if v1081 + v1127 >= v1129.startTime then
        if not (v1129.channel == 9) and v1128 then
            local v1130 = f232(v1129.note, tonumber(v915.Text) or 0)

            if v1130 and v1130.data then
                local v1131 = v1129.duration / v1125

                local v1132 = f235()

                v1132.BackgroundColor3 = v1130.data.isBlack and v38.NoteBlack
                or v38.NoteWhite

                table.insert(v1120, {
                frame = v1132, xPos = v1130.data.xPos, width = v1130.data.width, hitTime = v1129.startTime, endTime = v1129.startTime + v1131, height = math.max(v1129.duration * 140, 6), effectiveSpeed = v1126, dropHeight = y2, })
            end
    end

v1119 = v1119 + 1
else
    break
end
end

if not v1128 and #v1120 > 0 then
    for i7 = #v1120, 1, -1 do
        f234(v1120[i7].frame)
        table.remove(v1120, i7)
    end
end

while v1118 <= #v1116 do
    local v1133 = v1116[v1118]

    if v1081 >= v1133.startTime then
        local v1134 = v1133.channel == 9
        local velocity = v1133.velocity and v1133.velocity <= 2

        if not v1134 and not velocity then
            local v1135 = f232(v1133.note, tonumber(v915.Text) or 0)

            if v1135 and v1135.data then
                f243(v1135.char, v1135.data)

                table.insert(v1121, {
                time = v1133.startTime + v1133.duration / v1125, char = v1135.char, })
            end
    end

v1118 = v1118 + 1
else
    break
end
end

for i8 = #v1121, 1, -1 do
    if v1081 >= v1121[i8].time then
        f245(v1121[i8].char)
        table.remove(v1121, i8)
    end
end

if v1128 then
    local v1136 = #v1120 - -1

    while true do
        v1136 = -1 + v1136

        if not (1 <= v1136 or false) then
            break
        end

    local v1137 = v1136
    local v1138 = v1120[v1137]

    if v1081 >= v1138.endTime then
        f234(v1138.frame)
        table.remove(v1120, v1137)
    else
        v1138.frame.Position = UDim2.new(v1138.xPos, 0, 0, v1138.dropHeight
        - (v1138.hitTime - v1081) * v1138.effectiveSpeed - v1138.height)

        v1138.frame.Size = UDim2.new(v1138.width, 0, 0, v1138.height)
    end
end
end

if v1118 > #v1116 and #v1120 == 0 and #v1121 == 0 then
    break
end

runService.Heartbeat:Wait()

if not v1082 and v1080 > 0 then
    f250(v1081 / v1080)
    v913.Text = f263(v1081) .. " / " .. f263(v1080)
end
end
end

local v1139 = v1032 and count16 == v1117
local v1140 = v1040
local v1141 = v1140 ~= nil and v1090 == v1140

if count16 == v1117 then
    f255()
end

local v1142, v1143, v1144

if v1139 then
    f266(v1140)

    if v1089 == 2 and v1140 then
        count21 = count21 + 1
        v1144 = count21

        task.delay(0.3, function()
            if v1144 ~= count21 or v1032 then
                return
            end

        v1040 = v1140

        if v1141 then
            v1090 = v1140
        end

    f272()
end)

return
end

v1142 = 1

if v1141 then
    local v1145 = f270(v1140)

    if v1145 then
        v1142 = v1145 + 1

        if v1142 > #v1086 then
            v1142 = v1089 == 1 and 1 or #v1086 + 1
        end
end
end

if v1088 and #v1086 > 0 then
    v1142 = math.random(1, #v1086)
end

if v1142 <= #v1086 then
    count21 = count21 + 1
    v1143 = count21
    v905.Text = "Next song in " .. string.format("%.1f", 1.5) .. "s..."
    v913.Text = "00:00 / 00:00"

    task.delay(1.5, function()
        if v1143 ~= count21 then
            return
        end

    if v1032 then
        return
    end

f271(v1142)
end)
elseif v1141 then
end

return
end
end)

return true
elseif not readfile then
    v905.Text = "Executor has no readfile()"
    return false
else
    local v1146, v1147 = pcall(readfile, v1040)

    if not v1146 or not v1147 then
        v905.Text = "Failed to read file"
        return false
    else
        local v1148, v1149, v1150 = pcall(f248, v1147)

        if not v1148 or not v1149 then
            v905.Text = "Parse error: " .. tostring(v1150 or v1149)
            return false
        end

    v1116 = f231(v1149)
    goto L15477721
end
end
end

v917.MouseButton1Click:Connect(function()
    if not v1032 then
        count21 = count21 + 1

        if v1043 then
            v1040 = v1043
            v1041 = v1044 and v1043 or nil
            v1042 = v1044
            v1043 = nil
            v1044 = nil
        end

    if not v1040 and #v1086 > 0 then
        f271(1)
        return
    end

f272()
return
end

v1079 = not v1079
f225(v1079 and "paused" or "playing")

if v1079 then
    f246()
    v905.Text = "Paused: " .. f264()
else
    v905.Text = "Playing: " .. f264()
end
end)

function v3.PianoCleanup()
    if f255 then
        f255()
    end

v3.PianoPlaying = false
end
end))

if v3.PianoInitError then
    warn("[AdminPanel/Piano] Piano page failed to initialize: " .. tostring(v3.PianoInitError))
end

f4(runService.RenderStepped:Connect(function(delta4)
    if not f5() then
        return
    else
        local character17 = localPlayer.Character

        if not character17 then
            return
        else
            local humanoidRootPart2 = character17:FindFirstChild("HumanoidRootPart")
            local humanoid11 = character17:FindFirstChildOfClass("Humanoid")

            if v3.Fly then
                if humanoidRootPart2 then
                    local v1151, v1152 = v50.Ensure(humanoidRootPart2)
                    local currentCamera14 = workspace.CurrentCamera

                    if currentCamera14 then
                        local lookVector = currentCamera14.CFrame.LookVector
                        local rightVector = currentCamera14.CFrame.RightVector
                        local zero2 = Vector3.zero

                        if humanoid11 and humanoid11.MoveDirection.Magnitude > 0 then
                            local moveDirection = humanoid11.MoveDirection
                            local vector7 = Vector3.new(lookVector.X, 0, lookVector.Z)
                            local vector8 = Vector3.new(rightVector.X, 0, rightVector.Z)
                            local unit2 = vector7.Magnitude > 0 and vector7.Unit or Vector3.zero
                            local unit3 = vector8.Magnitude > 0 and vector8.Unit or Vector3.zero

                            zero2 = zero2
                            + (lookVector * moveDirection:Dot(unit2)
                            + rightVector * moveDirection:Dot(unit3))
                        end

                    if userInputService:IsKeyDown(Enum.KeyCode.Space)
                    or humanoid11 and humanoid11.Jump then
                    zero2 = zero2 + Vector3.yAxis
                end

            if userInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                zero2 = zero2 - Vector3.yAxis
            end

        local zero3 = Vector3.zero

        if zero2.Magnitude > 0 then
            zero3 = zero2.Unit * v3.CurrentFlySpeed
        end

    v50.Velocity = v50.Velocity:Lerp(zero3, 1 - math.exp(-v50.Smoothing * delta4))

    if v50.Velocity.Magnitude < 0.05 and zero3.Magnitude == 0 then
        v50.Velocity = Vector3.zero
    end

v1151.Velocity = v50.Velocity
local vector9 = Vector3.new(lookVector.X, 0, lookVector.Z)

if vector9.Magnitude > 0.01 then
    local unit4 = vector9.Unit
    local v1153 = math.max(v3.CurrentFlySpeed, 1)
    local dot2 = v50.Velocity:Dot(unit4)
    local v1154 = math.clamp(dot2 / v1153, -1, 1)
    local position4 = humanoidRootPart2.Position

    v1152.CFrame = CFrame.lookAt(position4, position4 + unit4)
    * CFrame.Angles(math.rad(-(v1154 * 20)), 0, 0)
end
end

if humanoid11 then
    humanoid11.PlatformStand = true
end
end
else
    if humanoidRootPart2 then
        v50.Remove(humanoidRootPart2)
    end

v50.Velocity = Vector3.zero

if humanoid11 then
    humanoid11.PlatformStand = false
end
end

if v3.GodMode and humanoid11 then
    humanoid11.MaxHealth = math.huge
    humanoid11.Health = math.huge
end

v3.Character = character17
v3.Humanoid = humanoid11
v3.RootPart = humanoidRootPart2

return
end
end
end))

local v1155 = { Character = nil, Parts = {}, Added = nil }
local f274

local function f275(character18)
    f274()
    v1155.Character = character18

    for index167, value194 in ipairs(character18:GetDescendants()) do
        if value194:IsA("BasePart") then
            table.insert(v1155.Parts, value194)
        end
end

v1155.Added = character18.DescendantAdded:Connect(function(descendant3)
    if descendant3:IsA("BasePart") then
        table.insert(v1155.Parts, descendant3)
    end
end)
end

function f274()
    if v1155.Added then
        v1155.Added:Disconnect()
        v1155.Added = nil
    end

v1155.Character = nil
table.clear(v1155.Parts)
end

f4(runService.Stepped:Connect(function()
    if not f5() then
        return
    elseif not v3.Noclip then
        if v1155.Character then
            f274()
        end

    return
else
    local character19 = localPlayer.Character

    if not character19 then
        return
    else
        if v1155.Character ~= character19 then
            f275(character19)
        end

    local parts = v1155.Parts
    local v1156 = #parts
    local v1157 = 1

    while v1157 <= v1156 do
        local v1158 = parts[v1157]

        if v1158.Parent then
            if v1158.CanCollide then
                v32[v1158] = true
                v1158.CanCollide = false
            end

        v1157 = v1157 + 1
    else
        parts[v1157] = parts[v1156]
        parts[v1156] = nil
        v1156 = v1156 - 1
    end
end

return
end
end
end))

v3.NoclipCleanup = f274
end

do
    f4(localPlayer.Idled:Connect(function()
        if not f5() or not v3.AntiAFK then
            return
        end

    pcall(function()
        virtualUser:CaptureController()
        virtualUser:ClickButton2(Vector2.new())
    end)
end))

f4(userInputService.JumpRequest:Connect(function()
    if not v3.InfiniteJump then
        return
    else
        local v1159 = f19(localPlayer)

        if v1159 then
            v1159:ChangeState(Enum.HumanoidStateType.Jumping)
        end

    return
end
end))

f4(getMouse.Button1Down:Connect(function()
    if not v3.ClickTP then
        return
    elseif v3.BindingClickTPKey then
        return
    elseif not userInputService:IsKeyDown(v3.ClickTPKey) then
        return
    elseif not getMouse.Target then
        return
    else
        local rootPart9 = v3.RootPart

        if rootPart9 then
            rootPart9.CFrame = CFrame.new(getMouse.Hit.Position + Vector3.new(0, 4, 0))
            * rootPart9.CFrame.Rotation
        end

    return
end
end))

f4(localPlayer.CharacterAdded:Connect(function(character20)
    v3.Noclip = false
    table.clear(v32)

    if v3.SetNoclipToggle then
        v3.SetNoclipToggle(false, false)
    end

task.wait(0.5)
f8(character20)

if v3.Fly then
    v50.Velocity = Vector3.zero
    local waitForChild11 = character20:WaitForChild("HumanoidRootPart", 5)

    if waitForChild11 then
        v50.Ensure(waitForChild11)
    end
end
end))

f4(players.PlayerAdded:Connect(function(player) end))
f4(players.PlayerRemoving:Connect(function(player2) end))

local function f276()
    local network = statsService:FindFirstChild("Network")
    local serverStatsItem = network and network:FindFirstChild("ServerStatsItem")
    local dataPing = serverStatsItem and serverStatsItem:FindFirstChild("Data Ping")

    if dataPing then
        local v1160, v1161 = pcall(function() return dataPing:GetValue() end)

        if v1160 and v1161 then
            return math.floor(v1161)
        end

    return nil
end

return nil
end

local v1162 = os.clock()
local v1163 = 0
local v1164 = 60
local v1165 = 0
local renderStepped = runService.RenderStepped

local function f277()
    if v3.Minimized then
        return
    end

v3.Minimized = true
f38()
f12(v56, 0.12, { Scale = 0.9 }):Play()

task.delay(0.12, function()
    if v3.Minimized then
        v55.Visible = false
    end
end)

v3.RefreshBubble()
end

f4(renderStepped:Connect(function()
    if not f5() then
        return
    else
        v1163 = v1163 + 1
        local v1166 = os.clock()

        if v1166 - v1162 >= 1 then
            v1164 = v1163
            v1163 = 0
            v1162 = v1166
        end

    if v3.Spectating and v3.SpectateTarget then
        local currentCamera15 = workspace.CurrentCamera
        local v1167 = f19(v3.SpectateTarget)

        if currentCamera15 and v1167 and currentCamera15.CameraSubject ~= v1167 then
            currentCamera15.CameraSubject = v1167
        end
end

if v1166 - v1165 < 0.25 then
    return
end

v1165 = v1166

if v3.Minimized then
    return
end

if v91 == overview then
    f24(v1164, f276(), #players:GetPlayers())
elseif v91 == players2 then
    f22(v1166)
elseif v91 == server then
end

return
end
end))

local function f278()
    if not v3.Minimized then
        return
    else
        v3.Minimized = false
        local v1168, v1169 = f26()

        local v1170, v1171 = f27(
        v1168 / 2, v1169 / 2, v55.Size.X.Offset, v55.Size.Y.Offset, false
        )

        v55.Position = UDim2.fromOffset(v1170, v1171)
        v55.Visible = true

        v56.Scale = 0.9
        f12(v56, 0.18, { Scale = 1 }):Play()
        v3.RefreshBubble()
        return
    end
end

v3.SliderHide = false
local v1172 = {}

local function f279(value195, key65)
    v1172[value195] = v1172[value195] or {}
    v1172[value195][key65] = value195[key65]
    value195[key65] = 1
end

function v3.BeginSliderHide(key66)
    if v3.Minimized or v3.SliderHide or not key66 then
        return
    else
        v3.SliderHide = true
        f38()
        local v1173 = { v55 }

        for index168, value196 in ipairs(v55:GetDescendants()) do
            table.insert(v1173, value196)
        end

    for index169, value197 in ipairs(v1173) do
        if value197 ~= key66 and not value197:IsDescendantOf(key66) then
            if value197:IsA("GuiObject") then
                f279(value197, "BackgroundTransparency")

                if value197:IsA("TextLabel") or value197:IsA("TextButton")
                or value197:IsA("TextBox") then
                f279(value197, "TextTransparency")
            elseif value197:IsA("ImageLabel") or value197:IsA("ImageButton") then
                f279(value197, "ImageTransparency")
            elseif value197:IsA("ScrollingFrame") then
                f279(value197, "ScrollBarImageTransparency")
            end
    elseif value197:IsA("UIStroke") then
        f279(value197, "Transparency")
    end
end
end

v1172[key66] = {
BackgroundColor3 = key66.BackgroundColor3, BackgroundTransparency = key66.BackgroundTransparency, }

key66.BackgroundColor3 = v38.Card
key66.BackgroundTransparency = 0.15

return
end
end

function v3.EndSliderHide()
    if not v3.SliderHide then
        return
    end

v3.SliderHide = false

for key67, value198 in pairs(v1172) do
    local v1174 = key67

    if v1174 and v1174.Parent then
        for key68, value199 in pairs(value198) do
            local v1175 = key68
            local v1176 = value199
            pcall(function() v1174[v1175] = v1176 end)
        end
end
end

table.clear(v1172)
end

v3.ShowPanel = f278
v3.HidePanel = f277

v60.MouseButton1Click:Connect(f277)
f28(v57, v55, false)
f30(v62, v38.Panel)

f4(userInputService.InputBegan:Connect(function(input22, p370)
    if not f5() then
        return
    elseif v3.BindingClickTPKey then
        if input22.UserInputType == Enum.UserInputType.Keyboard then
            v3.BindingClickTPKey = false
            local keyCode6 = input22.KeyCode

            if not (keyCode6 == Enum.KeyCode.Escape or keyCode6 == Enum.KeyCode.Unknown) then
                if v3.KeyOwner(keyCode6, "Click TP") then
                    f21(keyCode6.Name .. " is already used by " .. v3.KeyOwner(keyCode6, "Click TP"))
                else
                    v3.ClickTPKey = keyCode6
                    f21("Click Teleport: hold " .. keyCode6.Name .. " and left click")
                end
        end

    v3.UpdateClickTPKeyUI()
end

return
else
    if v3.BindingToggleKey and (v3.BindingKey or v3.BindingClickTPKey) then
        v3.BindingToggleKey = nil
        v3.RefreshToggleKeys()
    end

if v3.BindingToggleKey then
    if input22.UserInputType == Enum.UserInputType.Keyboard then
        local bindingToggleKey = v3.BindingToggleKey
        local keyCode7 = input22.KeyCode
        v3.BindingToggleKey = nil

        if not (keyCode7 == Enum.KeyCode.Unknown or keyCode7 == Enum.KeyCode.Escape) then
            if keyCode7 == Enum.KeyCode.Backspace then
                v3.ToggleKeys[bindingToggleKey] = nil
                f21(v3.ToggleLabels[bindingToggleKey] .. " key cleared")
            elseif v3.KeyOwner(keyCode7, v3.ToggleLabels[bindingToggleKey]) then
                f21(keyCode7.Name .. " is already used by " .. v3.KeyOwner(keyCode7, v3.ToggleLabels[bindingToggleKey]))
            else
                v3.ToggleKeys[bindingToggleKey] = keyCode7.Name
                f21(v3.ToggleLabels[bindingToggleKey] .. " key set to " .. keyCode7.Name)
            end
    end

v3.RefreshToggleKeys()
end

return
elseif v3.BindingKey then
    if input22.UserInputType == Enum.UserInputType.Keyboard then
        v3.BindingKey = false
        local v1177 = v3.KeyOwner(input22.KeyCode, "Menu Key")

        if v1177 then
            f21(input22.KeyCode.Name .. " is already used by " .. v1177)
        elseif input22.KeyCode ~= Enum.KeyCode.Escape
            and input22.KeyCode ~= Enum.KeyCode.Unknown then
            v3.MenuKey = input22.KeyCode

            if v3.PianoKeySet and v3.PianoKeySet[input22.KeyCode] then
                f21(v3.MenuKey.Name .. " is also a piano key - songs may briefly eat it. Tab or RightControl never collide.")
            else
                f21("Menu key set to " .. v3.MenuKey.Name)
            end
    end

v3.UpdateKeyUI()
end

return
else
    if v3.BindingEmote or v3.BindingFreecamKey or v3.BindingWaypointKey
    or v3.BindingWheelKey or v3.BindingPlayerKey or v3.BindingShiftLockKey then
    return
end

if p370 then
    return
end

if input22.KeyCode == v3.MenuKey then
    if v3.PianoInjecting then
        return
    end

if v3.PianoInjectKey == input22.KeyCode and os.clock() - v3.PianoInjectAt < 0.025 then
    return
elseif v3.Minimized then
    f278()
else
    f277()
end
end

if v3.PianoPlaying then
    return
end

for key69, value200 in pairs(v3.ToggleKeys) do
    if input22.KeyCode.Name == value200 then
        local v1178 = v3.ToggleTiles[key69]
        local on2 = v1178
        local v1179 = v3.ToggleApply[key69]

        if v1178 then
            on2 = v1179 and v1178:GetAttribute("On")
        end

    if on2 then
        v1179(not v3[key69])
    end

break
end
end

return
end
end
end))
end

do
    v61.MouseButton1Click:Connect(function()
        local currentCamera16 = workspace.CurrentCamera

        if currentCamera16 and v3.Humanoid then
            currentCamera16.CameraSubject = v3.Humanoid
        end

    f7()
    v33.AdminPanelCleanup = nil
    _G.AdminPanelCleanup = nil
end)

local v1180 = false

local function f280()
    local currentCamera17 = workspace.CurrentCamera

    if not currentCamera17 then
        return
    else
        local viewportSize2 = currentCamera17.ViewportSize

        local v1181 = math.clamp(
        math.min(viewportSize2.X / 380, viewportSize2.Y / 460), 0.55, math.max(v3.UIScale, 0.56)
        )

        v52.Scale = v1181
        local v1182 = viewportSize2.X / v1181
        local v1183 = viewportSize2.Y / v1181
        local v1184 = math.clamp(v1182 - 16, 300, 980)
        local v1185 = math.clamp(v1183 - 40, 340, 640)

        if v3.Fullscreen then
            v1185 = v1183
            v1184 = v1182
        end

    v3.Collapsed = v1184 < 560 or v3.IconsOnly == true
    local collapsed = v3.Collapsed and 52 or 156
    v3.Wide = v1184 - collapsed - 22 >= 500
    local v1186 = v1184 - collapsed - 22
    v3.Cols = v1186 >= 700 and 3 or v1186 >= 460 and 2 or 1
    v55.Size = UDim2.fromOffset(v1184, v1185)
    v81.Size = UDim2.new(0, collapsed, 1, -40)

    v84.Position = UDim2.new(0, collapsed, 0, 40)
    v84.Size = UDim2.new(1, -collapsed, 1, -40)

    v58.Visible = v1184 >= 600

    if not v1180 then
        v1180 = true
        v55.Position = UDim2.fromOffset(v1182 / 2, v1183 / 2)
    end

if v3.Fullscreen or v3.RecenterNext then
    v3.RecenterNext = false
    v55.Position = UDim2.fromOffset(v1182 / 2, v1183 / 2)
end

local v1187, v1188 = f27(
v55.Position.X.Offset, v55.Position.Y.Offset, v1184, v1185, false
)

v55.Position = UDim2.fromOffset(v1187, v1188)
v3.PlaceBubble()

for index170, value201 in ipairs(v53) do
end

return
end
end

if workspace.CurrentCamera then
    f4(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(f280))
end

v3.Relayout = f280
f280()

v3.FullscreenButton.MouseButton1Click:Connect(function()
    v3.Fullscreen = not v3.Fullscreen
    v3.RecenterNext = true
    v3.FullscreenButton.Text = v3.Fullscreen and "▣" or "□"

    f280()
    f21(v3.Fullscreen and "Full screen on" or "Full screen off")
end)

f66(overview)
f213(v3.Radius)
f215()
f216()

if v3.AccentRGB then
    f214(Color3.fromRGB(v3.AccentRGB[1], v3.AccentRGB[2], v3.AccentRGB[3]))
end
end

do
    v3.UpdateKeyUI()
    v3.Loader.Set("Loading script assets...", 0.93)

    local v1189 = false

    task.spawn(function()
        pcall(function() contentProvider:PreloadAsync(v51:GetDescendants()) end)
        v1189 = true
    end)

local v1190 = os.clock()

while not v1189 and os.clock() - v1190 < 8 do
    task.wait(0.1)
end

local v1191 = os.clock()

while v3.Assets.Active > 0 and os.clock() - v1191 < 5 do
    task.wait(0.1)
end

v3.WaitCalm(2)
v3.Loader.Set("Finishing...", 0.99)
v3.Loader.Finish()

task.wait(0.5)
end

if f5() then
    v51.Enabled = true
    f21("JordiHUB v7.4 Lite loaded •  press " .. v3.MenuKey.Name .. " to hide/show")
end
