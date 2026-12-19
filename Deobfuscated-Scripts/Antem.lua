-- This file was generated in Lua Land Hub | .gg/Zame2JAGDr | Powered by aiohttp Fetcher

local PlaceId = game.PlaceId

-- Localized Services
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")
local Workspace = game:GetService("Workspace")

-- Load Obsidian UI Library & Addons
local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

-- State tables for fast flag/option access
local togglesState = {}
local optionsState = {}

local function getToggle(name) return togglesState[name] == true end
local function getOption(name) return optionsState[name] end

-- Target User ID Check
local LOCAL_USER_ID = Players.LocalPlayer.UserId
local IS_AUTHORIZED_USER = (LOCAL_USER_ID == 4204239430)

-- Configure Obsidian Window
local Window = Library:CreateWindow({
    Title = "antem | Rooms & Doors",
    Footer = "antem Interface Suite",
    NotifySide = "Right",
    ShowCustomCursor = true
})

local Tabs = {
    Utilities = Window:AddTab("Utilities", "wrench"),
    Visuals = Window:AddTab("Visuals", "eye"),
    Charms = Window:AddTab("Charm Helpers", "sparkles"),
    Settings = Window:AddTab("Settings", "settings")
}

-- ==========================================
-- PROFILER SYSTEM (Restricted to User ID)
-- ==========================================
local profilerFrameAccum = {
    ["Speed Boost"] = 0,
    ["Player ESP"] = 0,
    ["Room ChildAdded Scan"] = 0,
    ["Entity/Locker Scans"] = 0,
    ["Font/Naming Rebuilds"] = 0,
    ["Color Picker Refreshes"] = 0
}

local function measureBlock(name, func)
    if not IS_AUTHORIZED_USER or not getToggle("EnableProfiling") then
        return func()
    end
    debug.profilebegin(name)
    local t0 = os.clock()
    local success, err = pcall(func)
    local dt = (os.clock() - t0) * 1000 -- to ms
    debug.profileend()
    profilerFrameAccum[name] = (profilerFrameAccum[name] or 0) + dt
    if not success then
        warn("Profiler Error in " .. name .. ": " .. tostring(err))
    end
end

-- ==========================================
-- SETTINGS TAB: PROFILER & FPS READOUT
-- ==========================================
local ProfilerGroup = Tabs.Settings:AddLeftGroupbox("Performance Profiler")

if IS_AUTHORIZED_USER then
    ProfilerGroup:AddToggle("EnableProfiling", { Text = "Enable Profiling", Default = false }):OnChanged(function(v)
        togglesState["EnableProfiling"] = v
    end)
else
    ProfilerGroup:AddLabel("Performance Profiler [Locked]")
end

local profileLabel1 = ProfilerGroup:AddLabel(IS_AUTHORIZED_USER and "1. [Off] 0.00 ms (0.0%)" or "1. Locked")
local profileLabel2 = ProfilerGroup:AddLabel(IS_AUTHORIZED_USER and "2. [Off] 0.00 ms (0.0%)" or "2. Locked")
local profileLabel3 = ProfilerGroup:AddLabel(IS_AUTHORIZED_USER and "3. [Off] 0.00 ms (0.0%)" or "3. Locked")

local fpsLabel = ProfilerGroup:AddLabel("FPS: 0 | Target: 0")

task.spawn(function()
    while true do
        task.wait(1)
        pcall(function()
            local currentFps = 0
            if getfps then
                currentFps = getfps()
            else
                currentFps = math.floor(1 / RunService.RenderStepped:Wait() + 0.5)
            end
            local targetFps = (getfpscap and getfpscap()) or 0
            fpsLabel:SetText(string.format("FPS: %d | Target Cap: %d", currentFps, targetFps))
        end)

        if IS_AUTHORIZED_USER and getToggle("EnableProfiling") then
            local sorted = {}
            for name, totalMs in pairs(profilerFrameAccum) do
                table.insert(sorted, { Name = name, Ms = totalMs })
            end
            table.sort(sorted, function(a, b) return a.Ms > b.Ms end)

            for k in pairs(profilerFrameAccum) do
                profilerFrameAccum[k] = 0
            end

            local frameBudgetMs = 16.67
            local function formatStat(entry)
                if not entry then return "[Idle] 0.00 ms (0.0%)" end
                local pct = (entry.Ms / frameBudgetMs) * 100
                return string.format("%s: %.2f ms (%.1f%%)", entry.Name, entry.Ms, pct)
            end

            profileLabel1:SetText("1. " .. formatStat(sorted[1]))
            profileLabel2:SetText("2. " .. formatStat(sorted[2]))
            profileLabel3:SetText("3. " .. formatStat(sorted[3]))
        elseif IS_AUTHORIZED_USER then
            profileLabel1:SetText("1. [Profiling Disabled]")
            profileLabel2:SetText("2. [Profiling Disabled]")
            profileLabel3:SetText("3. [Profiling Disabled]")
        end
    end
end)

-- Constants & Hash Sets
local ROOM_ESP_PRUNE_BACK = 2
local HAZARD_MARKERS = {
    redskull = "AntiA1",
    a90face = "AntiA90",
    darknesslocker = "AntiA50"
}
local ENTITY_NAMES = {
    monster = true,
    monster2 = true,
    Spirit = true,
    godhand = true,
    handdebris = true,
    ["???"] = true
}

local physicalPartCache = setmetatable({}, { __mode = "k" })
local a200EntityCache = setmetatable({}, { __mode = "k" })
local a40LockerCache = setmetatable({}, { __mode = "k" })
local redHoleColorCache = setmetatable({}, { __mode = "k" })
local markedHazards = setmetatable({}, { __mode = "k" })
local notifiedA400Rooms = setmetatable({}, { __mode = "k" })

local trackedRoomNums = {}
local trackedRoomSet = {}
local prunedRooms = {}

local function getPhysicalPart(instance)
    if not instance then return nil end
    if physicalPartCache[instance] ~= nil then return physicalPartCache[instance] end
    local res
    if instance:IsA("BasePart") or instance:IsA("UnionOperation") then
        res = instance
    elseif instance:IsA("Model") and instance.PrimaryPart then
        res = instance.PrimaryPart
    else
        local foundPart = instance:FindFirstChildWhichIsA("BasePart", true) or instance:FindFirstChildWhichIsA("UnionOperation", true)
        res = foundPart or instance
    end
    physicalPartCache[instance] = res
    return res
end

-- ==========================================
-- STRICT ENTITY CLASSIFICATION & NAMING
-- ==========================================
local function isA200Entity(monster2Instance)
    local res = false
    measureBlock("Entity/Locker Scans", function()
        if not monster2Instance then return end
        if a200EntityCache[monster2Instance] ~= nil then
            res = a200EntityCache[monster2Instance]
            return
        end
        for _, desc in ipairs(monster2Instance:GetDescendants()) do
            if desc:IsA("Sound") then
                local soundId = tostring(desc.SoundId)
                if string.find(soundId, "72060519168246") then
                    res = true
                    break
                end
            end
        end
        a200EntityCache[monster2Instance] = res
    end)
    return res
end

local function isA200Prime(monster2Instance)
    local res = false
    measureBlock("Entity/Locker Scans", function()
        if not monster2Instance then return end
        local mist = monster2Instance:FindFirstChild("mist", true)
        if mist then
            local particle = mist:IsA("ParticleEmitter") and mist or mist:FindFirstChildOfClass("ParticleEmitter")
            if particle then
                local colStr = tostring(particle.Color)
                if colStr == "0 0 0.3 1 0 1 0 0.3 1 0" or string.find(colStr, "0 0 0.3 1 0 1 0 0.3 1 0") then
                    res = true
                end
            end
        end
    end)
    return res
end

local function isA40Locker(locker)
    local res = false
    measureBlock("Entity/Locker Scans", function()
        if not locker then return end
        if a40LockerCache[locker] ~= nil then
            res = a40LockerCache[locker]
            return
        end
        for _, desc in ipairs(locker:GetDescendants()) do
            if desc.Name == "jack" or desc.Name == "Jack" then
                res = true
                break
            end
        end
        a40LockerCache[locker] = res
    end)
    return res
end

local function getA40DisplayName()
    local mode = getOption('ESP_EntityNaming') or 'Numbered'
    return mode == 'Official' and "Shell" or "A40"
end

local function getEntityDisplayName(obj)
    local mode = getOption('ESP_EntityNaming') or 'Numbered'
    local rawName = obj.Name

    if rawName == "monster" then
        return mode == 'Official' and "MultiMonster" or "A-60"
    elseif rawName == "monster2" then
        if isA200Entity(obj) then
            if isA200Prime(obj) then
                return mode == 'Official' and "Insidæ (Prime)" or "A-200 (Prime)"
            end
            return mode == 'Official' and "Insidæ" or "A-200"
        end
        return mode == 'Official' and "Happy Scribbles" or "A-120"
    elseif rawName == "Spirit" then
        return mode == 'Official' and "Pnevma" or "A-100"
    elseif rawName == "godhand" or rawName == "handdebris" then
        return mode == 'Official' and "Kalypto" or "A-250"
    elseif rawName == "???" then
        return mode == 'Official' and "Ambient Guardian" or "A-400"
    end

    return rawName
end

-- ==========================================
-- ESP HELPER WITH DYNAMIC FONT
-- ==========================================
local function addOfficialESP(object, color, text, withHighlight, maxDist)
    if not object then return end
    if withHighlight and not object:FindFirstChild("QYHighlight") then
        local hl = Instance.new("Highlight")
        hl.Parent = object
        hl.FillColor = color
        hl.OutlineTransparency = 1
        hl.DepthMode = Enum.HighlightDepthMode.Occluded
        hl.Name = "QYHighlight"
    end

    local physicalTarget = getPhysicalPart(object)
    if physicalTarget and not physicalTarget:FindFirstChild("QY") then
        local billboard = Instance.new("BillboardGui")
        billboard.AlwaysOnTop = true
        billboard.MaxDistance = maxDist or 150
        billboard.LightInfluence = 0
        billboard.Parent = physicalTarget
        billboard.Size = UDim2.new(0, 150, 0, 15)
        billboard.StudsOffset = Vector3.new(0, 1, 0)
        billboard.Name = "QY"

        local selectedFont = optionsState["ESP_Font"] and Enum.Font[optionsState["ESP_Font"]] or Enum.Font.SourceSansBold

        local textLabel = Instance.new("TextLabel")
        textLabel.Text = text
        textLabel.Font = selectedFont
        textLabel.TextSize = 14
        textLabel.TextColor3 = color
        textLabel.BackgroundTransparency = 1
        textLabel.Size = UDim2.new(1, 0, 1, 0)
        textLabel.Parent = billboard
        textLabel.Name = "QYText"
        textLabel.TextStrokeTransparency = 0
        textLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
    end
end

local function removeOfficialESP(object)
    if object then
        local hl = object:FindFirstChild("QYHighlight")
        if hl then hl:Destroy() end
        
        local physicalTarget = getPhysicalPart(object)
        if physicalTarget then
            local bb = physicalTarget:FindFirstChild("QY")
            if bb then bb:Destroy() end
        end
    end
end

local function isRedHoleColor(color)
    if redHoleColorCache[color] ~= nil then return redHoleColorCache[color] end
    local r = math.floor(color.R * 255 + 0.5)
    local g = math.floor(color.G * 255 + 0.5)
    local b = math.floor(color.B * 255 + 0.5)

    local res = (math.abs(r - 117) <= 5 and math.abs(g) <= 5 and math.abs(b) <= 5)
    redHoleColorCache[color] = res
    return res
end

local function createAntiHolePlatform(mesh)
    if mesh:FindFirstChild("AntiHolePlatform") then return end

    local platform = Instance.new("Part")
    platform.Name = "AntiHolePlatform"
    platform.Size = Vector3.new(18, 7, 18)
    platform.Material = Enum.Material.Plastic
    platform.TopSurface = Enum.SurfaceType.Smooth
    platform.BottomSurface = Enum.SurfaceType.Smooth
    platform.Color = optionsState["AntiHole_Color"] or Color3.fromRGB(255, 0, 0)
    platform.Anchored = true
    platform.CanCollide = true
    platform.Transparency = 0.8
    platform.CFrame = mesh.CFrame + Vector3.new(0, 28, 0)
    platform.Parent = mesh
end

local function playSound(soundId, vol)
    pcall(function()
        local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://" .. tostring(soundId)
        sound.Volume = vol or 0.1
        sound.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
        sound:Play()
        Debris:AddItem(sound, 3)
    end)
end

local function playNotifSound(audioType)
    if audioType == "error" then playSound(2390695935, 0.1)
    elseif audioType == "normal" then playSound(4590662766, 0.1)
    elseif audioType == "alert" then playSound(6176997734, 0.1)
    elseif audioType == "pnev" then playSound(8509804480, 0.1) end
end

local function notify(title, desc, duration)
    pcall(function()
        Library:Notify(title .. ": " .. desc, duration or 3)
    end)
end

if setclipboard and not IS_AUTHORIZED_USER then
    setclipboard("https://discord.gg/BKYptggySt")
end

if PlaceId == 5865058321 then
    playNotifSound("error")
    notify("antem", IS_AUTHORIZED_USER and "ERROR: You are at the menu! Please join a live match." or "ERROR: You are at the menu! Please join a live match. [Discord link copied]", 5)

    local LobbyGroup = Tabs.Utilities:AddLeftGroupbox("Lobby Status")
    LobbyGroup:AddLabel("Main Game Required: Please join a live match.")

elseif PlaceId == 12208518151 then
    playNotifSound("normal")
    notify("antem", IS_AUTHORIZED_USER and ("Welcome " .. Players.LocalPlayer.DisplayName .. "! Thanks for executing antem!") or ("Welcome " .. Players.LocalPlayer.DisplayName .. "! Thanks for executing antem! [Discord link copied]"), 3)

    local player = Players.LocalPlayer
    local character = player.Character or player.CharacterAdded:Wait()
    local rootPart = character:WaitForChild("HumanoidRootPart")
    
    player.CharacterAdded:Connect(function(newChar)
        character = newChar
    end)

    local light = Instance.new("PointLight")
    light.Name = "FakeLight"
    light.Range = 60
    light.Brightness = 1.5
    light.Enabled = false
    light.Parent = rootPart

    local function processHazardMarker(v)
        local toggle = HAZARD_MARKERS[v.Name]
        if not toggle then return end
        if not getToggle(toggle) then return end
        if markedHazards[v] then return end
        markedHazards[v] = true
        task.delay(1, function()
            if v and v.Parent and markedHazards[v] then
                v.Name = "antem claimed"
            end
        end)
    end

    ReplicatedStorage.ChildAdded:Connect(processHazardMarker)

    local function checkExistingMarkers()
        for _, v in ipairs(ReplicatedStorage:GetChildren()) do
            processHazardMarker(v)
        end
    end

    local notifiedPreA250 = false

    Workspace.ChildAdded:Connect(function(v)
        local name = v.Name
        if name == "monster" and getToggle('RemoveA60') then
            task.wait()
            v:Destroy()
            return
        end

        if ENTITY_NAMES[name] then
            if name == "monster" then
                if getToggle('NotifA60') then
                    playNotifSound("alert")
                    notify("ENTITY ALERT", "A-60 has spawned!", 5)
                end
            elseif name == "Spirit" then
                if getToggle('NotifA100') then
                    playNotifSound("alert")
                    notify("ENTITY ALERT", "A-100 has spawned!", 5)
                end
            elseif name == "monster2" then
                if getToggle('NotifA120A200') then
                    playNotifSound("alert")
                    notify("ENTITY ALERT", "A-120 & A-200 has spawned!", 5)
                end
            elseif name == "godhand" then
                if getToggle('NotifA250') then
                    playNotifSound("alert")
                    notify("ENTITY ALERT", "A-250 has spawned!", 5)
                end
            elseif name == "???" then
                if getToggle('NotifA666') then
                    playNotifSound("alert")
                    notify("ENTITY ALERT", "A-666 has spawned!", 5)
                end
            elseif name == "handdebris" then
                if getToggle('NotifPreA250') and not notifiedPreA250 then
                    notifiedPreA250 = true
                    playNotifSound("alert")
                    notify("Pre A-250", "A250 is rumbling...", 4)
                end
            end
            if getToggle('ESP_Entity') then
                addOfficialESP(v, optionsState["ESP_Entity_Color"] or Color3.fromRGB(255, 50, 50), getEntityDisplayName(v), true, 150)
            end
        end
    end)

    Workspace.ChildRemoved:Connect(function(v)
        if v.Name == "handdebris" then
            notifiedPreA250 = false
        end
    end)

    -- Populate Utilities Tab
    local NotifierGroup = Tabs.Utilities:AddLeftGroupbox("Entity Notifiers")
    NotifierGroup:AddToggle("NotifPreA250", { Text = "Pre A-250", Default = false }):OnChanged(function(v) togglesState["NotifPreA250"] = v end)
    NotifierGroup:AddToggle("NotifA60", { Text = "A-60", Default = false }):OnChanged(function(v) togglesState["NotifA60"] = v end)
    NotifierGroup:AddToggle("NotifA40", { Text = "A-40", Default = false }):OnChanged(function(v) togglesState["NotifA40"] = v end)
    NotifierGroup:AddToggle("NotifA100", { Text = "A-100", Default = false }):OnChanged(function(v) togglesState["NotifA100"] = v end)
    NotifierGroup:AddToggle("NotifA120A200", { Text = "A-120 & A-200", Default = false }):OnChanged(function(v) togglesState["NotifA120A200"] = v end)
    NotifierGroup:AddToggle("NotifA250", { Text = "A-250", Default = false }):OnChanged(function(v) togglesState["NotifA250"] = v end)
    NotifierGroup:AddToggle("NotifA400", { Text = "A-400", Default = false }):OnChanged(function(v) togglesState["NotifA400"] = v end)
    NotifierGroup:AddDropdown("A400DetectType", { Values = { 'Mild', 'Professional', 'Both' }, Default = 3, Multi = false, Text = "A-400 Detection Type" }):OnChanged(function(v) optionsState["A400DetectType"] = v end)
    NotifierGroup:AddToggle("NotifA666", { Text = "A-666", Default = false }):OnChanged(function(v) togglesState["NotifA666"] = v end)

    local LifeSaversGroup = Tabs.Utilities:AddLeftGroupbox("Life Savers")
    LifeSaversGroup:AddToggle("EnableBetterHiding", { Text = "Enable Better Hiding", Default = false }):OnChanged(function(v) togglesState["EnableBetterHiding"] = v end)

    local AntiHazardsGroup = Tabs.Utilities:AddRightGroupbox("Anti-Hazards")
    AntiHazardsGroup:AddToggle("RemoveA60", { Text = "Anti A-60", Default = false }):OnChanged(function(v) togglesState["RemoveA60"] = v end)
    AntiHazardsGroup:AddToggle("RemoveA400", { Text = "Anti A-400", Default = false }):OnChanged(function(v) togglesState["RemoveA400"] = v end)
    
    local antiHoleToggle = AntiHazardsGroup:AddToggle("RemoveHole", { Text = "Anti Hole", Default = false })
    antiHoleToggle:OnChanged(function(v) togglesState["RemoveHole"] = v end)
    antiHoleToggle:AddColorPicker("AntiHole_Color", { Default = Color3.fromRGB(255, 0, 0), Title = "Anti Hole Color" }):OnChanged(function(col)
        measureBlock("Color Picker Refreshes", function()
            optionsState["AntiHole_Color"] = col
            local roomsFolder = Workspace:FindFirstChild("rooms")
            if roomsFolder then
                for _, roomNum in ipairs(trackedRoomNums) do
                    local room = roomsFolder:FindFirstChild(tostring(roomNum))
                    if room then
                        for _, child in ipairs(room:GetChildren()) do
                            if child:IsA("MeshPart") and isRedHoleColor(child.Color) then
                                local plat = child:FindFirstChild("AntiHolePlatform")
                                if plat then plat.Color = col end
                            end
                        end
                    end
                end
            end
        end)
    end)

    AntiHazardsGroup:AddToggle("AntiA90", { Text = "Anti A-90", Default = false }):OnChanged(function(v) togglesState["AntiA90"] = v checkExistingMarkers() end)
    AntiHazardsGroup:AddToggle("AntiA50", { Text = "Anti A-50", Default = false }):OnChanged(function(v) togglesState["AntiA50"] = v checkExistingMarkers() end)
    AntiHazardsGroup:AddToggle("AntiA1", { Text = "Anti A-1", Default = false }):OnChanged(function(v) togglesState["AntiA1"] = v checkExistingMarkers() end)

    local PlayerGroup = Tabs.Utilities:AddRightGroupbox("Player")
    local speedVal = 22
    PlayerGroup:AddToggle("EnableSpeed", { Text = "Speed Boost", Default = false }):OnChanged(function(v) togglesState["EnableSpeed"] = v end)
    PlayerGroup:AddSlider("SpeedSlider", { Text = "Speed Value", Default = 22, Min = 16, Max = 120, Increment = 1 }):OnChanged(function(v)
        speedVal = v
        optionsState["SpeedSlider"] = v
    end)

    local SlothGroup = Tabs.Charms:AddLeftGroupbox("Sloth Charm (MOBILE ONLY)")
    SlothGroup:AddToggle("DisableSprintMobile", { Text = "Disable sprint button", Default = false }):OnChanged(function(enabled)
        togglesState["DisableSprintMobile"] = enabled
        local playerGui = player:FindFirstChild("PlayerGui")
        local mainGui = playerGui and playerGui:FindFirstChild("MainGui")
        if enabled then
            local msprint = mainGui and mainGui:FindFirstChild("msprint")
            if msprint then msprint.Parent = ReplicatedStorage end
        else
            local msprint = ReplicatedStorage:FindFirstChild("msprint")
            if msprint and mainGui then msprint.Parent = mainGui end
        end
    end)

    local BlindFaithGroup = Tabs.Charms:AddRightGroupbox("Blind Faith Charm (MOBILE ONLY)")
    BlindFaithGroup:AddToggle("DisableFlashlightMobile", { Text = "Disable flashlight button", Default = false }):OnChanged(function(enabled)
        togglesState["DisableFlashlightMobile"] = enabled
        local playerGui = player:FindFirstChild("PlayerGui")
        local mainGui = playerGui and playerGui:FindFirstChild("MainGui")
        if enabled then
            local mflash = mainGui and mainGui:FindFirstChild("mflash")
            if mflash then mflash.Parent = ReplicatedStorage end
        else
            local mflash = ReplicatedStorage:FindFirstChild("mflash")
            if mflash and mainGui then mflash.Parent = mainGui end
        end
    end)

    -- ==========================================
    -- ROOM DISPATCHER & ESP SYSTEMS
    -- ==========================================
    local roomsFolder = Workspace:FindFirstChild("rooms")

    local function removeRoomESP(room)
        if prunedRooms[room] then return end
        prunedRooms[room] = true
        for _, desc in ipairs(room:GetDescendants()) do
            if desc.Name == "QY" or desc.Name == "QYHighlight" or desc.Name == "QYText" then
                pcall(function() desc:Destroy() end)
            end
        end
    end

    local function pruneOldRoomESP()
        local len = #trackedRoomNums
        local cutoff = len - ROOM_ESP_PRUNE_BACK
        if cutoff <= 0 then return end
        for i = 1, cutoff do
            local roomNum = trackedRoomNums[i]
            if roomsFolder then
                local room = roomsFolder:FindFirstChild(tostring(roomNum))
                if room and not prunedRooms[room] then
                    removeRoomESP(room)
                end
            end
        end
    end

    local function checkRoomForA400(room)
        if not room or prunedRooms[room] then return end
        if notifiedA400Rooms[room] then return end
        if not getToggle('NotifA400') then return end

        local count = 0
        for _, desc in ipairs(room:GetChildren()) do
            if desc:IsA("Model") and desc.Name == "battery" then
                count = count + 1
            end
        end
        if count == 2 or count == 3 then
            notifiedA400Rooms[room] = true
            playNotifSound("alert")
            notify("ENTITY ALERT", "A-400 anomaly detected (multiple batteries)!", 5)
        end
    end

    local notifiedA400Lockers = setmetatable({}, { __mode = "k" })

    local function processRoomElement(room, child, roomNum)
        if prunedRooms[room] then return end

        if child.Name == "door" then
            if getToggle('ESP_Doors') then
                local doorPart = child:WaitForChild("door", 1) or child:FindFirstChildWhichIsA("BasePart", true) or child
                local text = roomNum and ("Door [ " .. tostring(roomNum + 1) .. " ]") or "Door"
                addOfficialESP(doorPart, optionsState["ESP_Doors_Color"] or Color3.fromRGB(0, 255, 255), text, true, 150)
            end
        elseif child.Name == "hidelocker" or child.Name == "cabint wood" then
            task.spawn(function()
                task.wait(0.5)
                if not child or not child.Parent then return end

                local isA40 = isA40Locker(child)
                if isA40 then
                    if getToggle('NotifA40') and not notifiedA40Lockers[child] then
                        notifiedA40Lockers[child] = true
                        playNotifSound("alert")
                        notify("ENTITY ALERT", getA40DisplayName() .. " is hiding in a locker!", 5)
                    end
                end

                if getToggle('ESP_Lockers') then
                    local lockerDoor = child:WaitForChild("door", 1) or child:FindFirstChild("door", true)
                    if lockerDoor then
                        local col = isA40 and Color3.fromRGB(255, 0, 0) or (optionsState["ESP_Lockers_Color"] or Color3.fromRGB(0, 150, 255))
                        local txt = isA40 and ("[ " .. getA40DisplayName() .. " ]") or "Locker"
                        addOfficialESP(lockerDoor, col, txt, true, 150)
                    end
                end
            end)
        elseif child.Name == "hidetable" or child.Name == "table" then
            if getToggle('ESP_Tables') then
                local targetUnion = child:WaitForChild("UnionOperation", 1) or child:FindFirstChildWhichIsA("UnionOperation", true) or child
                addOfficialESP(targetUnion, optionsState["ESP_Tables_Color"] or Color3.fromRGB(150, 150, 255), "Table", true, 150)
            end
        elseif child:IsA("Model") and child.Name == "battery" and not child:FindFirstChild("flashlight") then
            if getToggle('ESP_Battery') then
                local batPart = child:WaitForChild("battery", 1) or child:FindFirstChild("battery", true) or child
                addOfficialESP(batPart, optionsState["ESP_Battery_Color"] or Color3.fromRGB(255, 255, 0), "Battery", true, 150)
            end
        elseif child:IsA("MeshPart") and isRedHoleColor(child.Color) then
            if getToggle('RemoveHole') then
                createAntiHolePlatform(child)
            end
        end
    end

    if roomsFolder then
        for _, room in ipairs(roomsFolder:GetChildren()) do
            local num = tonumber(room.Name)
            if num and not trackedRoomSet[num] then
                trackedRoomSet[num] = true
                table.insert(trackedRoomNums, num)
            end
            checkRoomForA400(room)
            for _, child in ipairs(room:GetChildren()) do
                processRoomElement(room, child, num)
            end
        end
        table.sort(trackedRoomNums)
        pruneOldRoomESP()

        roomsFolder.ChildAdded:Connect(function(room)
            measureBlock("Room ChildAdded Scan", function()
                local num = tonumber(room.Name)
                if num then
                    if not trackedRoomSet[num] then
                        trackedRoomSet[num] = true
                        table.insert(trackedRoomNums, num)
                        table.sort(trackedRoomNums)
                        pruneOldRoomESP()
                    end
                end

                checkRoomForA400(room)

                room.ChildAdded:Connect(function(child)
                    processRoomElement(room, child, num)
                end)

                for _, child in ipairs(room:GetChildren()) do
                    processRoomElement(room, child, num)
                end
            end)
        end)

        roomsFolder.ChildRemoved:Connect(function(room)
            local num = tonumber(room.Name)
            if num and trackedRoomSet[num] then
                trackedRoomSet[num] = nil
                for idx, val in ipairs(trackedRoomNums) do
                    if val == num then
                        table.remove(trackedRoomNums, idx)
                        break
                    end
                end
            end
            prunedRooms[room] = nil
            notifiedA400Rooms[room] = nil
        end)
    end

    Workspace.rooms.DescendantAdded:Connect(function(obj)
        if obj.Name == "FakeLight" then
            local char = player.Character
            local rPart = char and char:FindFirstChild("HumanoidRootPart")
            if rPart and obj.Parent == rPart then
                obj.Enabled = getToggle('FakeHeadlight')
            end
        end
    end)

    RunService.RenderStepped:Connect(function(p114)
        local hum = character and character:FindFirstChildOfClass("Humanoid")
        local hrp = character and character:FindFirstChild("HumanoidRootPart")
        if not hum or hum.Health <= 0 or not hrp or hrp.Anchored then return end

        if getToggle('EnableSpeed') and not hum.Sit then
            local moveDirection = hum.MoveDirection
            if moveDirection.Magnitude >= 0.05 then
                measureBlock("Speed Boost", function()
                    local cframeSpeed3 = speedVal or 22
                    local v228 = math.max(0, cframeSpeed3 - hum.WalkSpeed)

                    if v228 > 0 then
                        local v229 = moveDirection.Unit * v228 * math.min(p114, 0.033333333333333)
                        hrp.CFrame = hrp.CFrame + v229
                    end
                end)
            end
        end
    end)

    local VisualTrackingGroup = Tabs.Visuals:AddLeftGroupbox("Visual Tracking")
    
    VisualTrackingGroup:AddDropdown("ESP_Font", {
        Values = { 'SourceSansBold', 'SourceSans', 'Roboto', 'RobotoMono', 'GothamBold', 'Code', 'Arcade' },
        Default = 1,
        Multi = false,
        Text = "ESP Font"
    }):OnChanged(function(v)
        measureBlock("Font/Naming Rebuilds", function()
            optionsState["ESP_Font"] = v
            local selectedFont = Enum.Font[v] or Enum.Font.SourceSansBold

            for _, obj in ipairs(Workspace:GetChildren()) do
                if ENTITY_NAMES[obj.Name] then
                    local targetPart = getPhysicalPart(obj)
                    local bb = targetPart and targetPart:FindFirstChild("QY")
                    local txt = bb and bb:FindFirstChild("QYText")
                    if txt and txt:IsA("TextLabel") then txt.Font = selectedFont end
                end
            end

            if roomsFolder then
                local len = #trackedRoomNums
                local cutoff = math.max(1, len - ROOM_ESP_PRUNE_BACK)
                for i = cutoff, len do
                    local room = roomsFolder:FindFirstChild(tostring(trackedRoomNums[i]))
                    if room then
                        for _, desc in ipairs(room:GetDescendants()) do
                            local physicalTarget = getPhysicalPart(desc)
                            local bb = physicalTarget and physicalTarget:FindFirstChild("QY")
                            local txt = bb and bb:FindFirstChild("QYText")
                            if txt and txt:IsA("TextLabel") then txt.Font = selectedFont end
                        end
                    end
                end
            end
        end)
    end)

    VisualTrackingGroup:AddDropdown("ESP_EntityNaming", {
        Values = { 'Numbered', 'Official' },
        Default = 1,
        Multi = false,
        Text = "Entity Naming Mode"
    }):OnChanged(function(v)
        measureBlock("Font/Naming Rebuilds", function()
            optionsState["ESP_EntityNaming"] = v
            for _, obj in ipairs(Workspace:GetChildren()) do
                if ENTITY_NAMES[obj.Name] then
                    local targetPart = getPhysicalPart(obj)
                    local bb = targetPart and targetPart:FindFirstChild("QY")
                    local textLabel = bb and bb:FindFirstChild("QYText")
                    if textLabel then textLabel.Text = getEntityDisplayName(obj) end
                end
            end
        end)
    end)

    local entityEspToggle = VisualTrackingGroup:AddToggle("ESP_Entity", { Text = "Entity ESP", Default = false })
    entityEspToggle:OnChanged(function(enabled)
        togglesState["ESP_Entity"] = enabled
        local col = optionsState["ESP_Entity_Color"] or Color3.fromRGB(255, 50, 50)
        for _, obj in ipairs(Workspace:GetChildren()) do
            if ENTITY_NAMES[obj.Name] then
                removeOfficialESP(obj)
                if enabled then
                    addOfficialESP(obj, col, getEntityDisplayName(obj), true, 150)
                end
            end
        end
    end)
    entityEspToggle:AddColorPicker("ESP_Entity_Color", { Default = Color3.fromRGB(255, 50, 50), Title = "Entity ESP Color" }):OnChanged(function(col)
        measureBlock("Color Picker Refreshes", function()
            optionsState["ESP_Entity_Color"] = col
            for _, desc in ipairs(Workspace:GetChildren()) do
                if ENTITY_NAMES[desc.Name] then
                    local hl = desc:FindFirstChild("QYHighlight")
                    if hl then hl.FillColor = col end
                    local targetPart = getPhysicalPart(desc)
                    local t = targetPart and targetPart:FindFirstChild("QY") and targetPart.QY:FindFirstChild("QYText")
                    if t then t.TextColor3 = col end
                end
            end
        end)
    end)

    local doorEspToggle = VisualTrackingGroup:AddToggle("ESP_Doors", { Text = "Door ESP", Default = false })
    doorEspToggle:OnChanged(function(enabled)
        togglesState["ESP_Doors"] = enabled
        if roomsFolder and enabled then
            for _, roomNum in ipairs(trackedRoomNums) do
                local room = roomsFolder:FindFirstChild(tostring(roomNum))
                if room and not prunedRooms[room] then
                    for _, obj in ipairs(room:GetChildren()) do
                        if obj.Name == "door" then
                            processRoomElement(room, obj, roomNum)
                        end
                    end
                end
            end
        elseif roomsFolder and not enabled then
            for _, room in ipairs(roomsFolder:GetChildren()) do
                for _, obj in ipairs(room:GetChildren()) do
                    if obj.Name == "door" then
                        local doorPart = obj:FindFirstChild("door") or obj
                        removeOfficialESP(doorPart)
                    end
                end
            end
        end
    end)

    local lockerEspToggle = VisualTrackingGroup:AddToggle("ESP_Lockers", { Text = "Locker ESP", Default = false })
    lockerEspToggle:OnChanged(function(enabled)
        togglesState["ESP_Lockers"] = enabled
        if roomsFolder and enabled then
            for _, roomNum in ipairs(trackedRoomNums) do
                local room = roomsFolder:FindFirstChild(tostring(roomNum))
                if room and not prunedRooms[room] then
                    for _, obj in ipairs(room:GetChildren()) do
                        if obj.Name == "hidelocker" or obj.Name == "cabint wood" then
                            processRoomElement(room, obj, roomNum)
                        end
                    end
                end
            end
        elseif roomsFolder and not enabled then
            for _, room in ipairs(roomsFolder:GetChildren()) do
                for _, obj in ipairs(room:GetChildren()) do
                    if obj.Name == "hidelocker" or obj.Name == "cabint wood" then
                        local lockerDoor = obj:FindFirstChild("door")
                        if lockerDoor then removeOfficialESP(lockerDoor) end
                    end
                end
            end
        end
    end)

    local tableEspToggle = VisualTrackingGroup:AddToggle("ESP_Tables", { Text = "Table ESP", Default = false })
    tableEspToggle:OnChanged(function(enabled)
        togglesState["ESP_Tables"] = enabled
        if roomsFolder and enabled then
            for _, roomNum in ipairs(trackedRoomNums) do
                local room = roomsFolder:FindFirstChild(tostring(roomNum))
                if room and not prunedRooms[room] then
                    for _, obj in ipairs(room:GetChildren()) do
                        if obj.Name == "hidetable" or obj.Name == "table" then
                            processRoomElement(room, obj, roomNum)
                        end
                    end
                end
            end
        elseif roomsFolder and not enabled then
            for _, room in ipairs(roomsFolder:GetChildren()) do
                for _, obj in ipairs(room:GetChildren()) do
                    if obj.Name == "hidetable" or obj.Name == "table" then
                        local targetUnion = obj:FindFirstChildWhichIsA("UnionOperation", true) or obj
                        removeOfficialESP(targetUnion)
                    end
                end
            end
        end
    end)

    local batteryEspToggle = VisualTrackingGroup:AddToggle("ESP_Battery", { Text = "Battery ESP", Default = false })
    batteryEspToggle:OnChanged(function(enabled)
        togglesState["ESP_Battery"] = enabled
        if roomsFolder and enabled then
            for _, roomNum in ipairs(trackedRoomNums) do
                local room = roomsFolder:FindFirstChild(tostring(roomNum))
                if room and not prunedRooms[room] then
                    for _, obj in ipairs(room:GetChildren()) do
                        if obj:IsA("Model") and obj.Name == "battery" then
                            processRoomElement(room, obj, roomNum)
                        end
                    end
                end
            end
        elseif roomsFolder and not enabled then
            for _, room in ipairs(roomsFolder:GetChildren()) do
                for _, obj in ipairs(room:GetChildren()) do
                    if obj:IsA("Model") and obj.Name == "battery" then
                        local batPart = obj:FindFirstChild("battery") or obj
                        removeOfficialESP(batPart)
                    end
                end
            end
        end
    end)

    local playerEspToggle = VisualTrackingGroup:AddToggle("ESP_Player", { Text = "Player ESP", Default = false })
    local PlayerESPConnection
    local playerEspActive = false
    local noPlayerTimer = 0

    local function updatePlayerESPState()
        local otherPlayersCount = #Players:GetPlayers() - 1
        if otherPlayersCount <= 0 then
            if playerEspActive then
                playerEspActive = false
                if PlayerESPConnection then PlayerESPConnection:Disconnect() end
            end
        else
            if not playerEspActive and getToggle("ESP_Player") then
                playerEspActive = true
                local playerEspAccum = 0
                local lastTextValues = {}
                local lastColorValues = {}

                PlayerESPConnection = RunService.RenderStepped:Connect(function(dt)
                    measureBlock("Player ESP", function()
                        playerEspAccum = playerEspAccum + dt
                        if playerEspAccum < 0.1 then return end
                        playerEspAccum = 0

                        local espColor = optionsState["ESP_Player_Color"] or Color3.fromRGB(0, 255, 0)
                        for _, p in ipairs(Players:GetPlayers()) do
                            if p ~= player then
                                local char = p.Character
                                local head = char and char:FindFirstChild("Head")
                                local hum = char and char:FindFirstChildOfClass("Humanoid")
                                if head and hum and hum.Health > 0 then
                                    local bb = head:FindFirstChild("AntemPlayerESP")
                                    if not bb then
                                        bb = Instance.new("BillboardGui")
                                        bb.Name = "AntemPlayerESP"
                                        bb.AlwaysOnTop = true
                                        bb.MaxDistance = 250
                                        bb.LightInfluence = 0
                                        bb.Size = UDim2.new(0, 150, 0, 30)
                                        bb.StudsOffset = Vector3.new(0, 2.5, 0)
                                        bb.Parent = head

                                        local selectedFont = optionsState["ESP_Font"] and Enum.Font[optionsState["ESP_Font"]] or Enum.Font.SourceSansBold
                                        local txt = Instance.new("TextLabel")
                                        txt.Name = "QYText"
                                        txt.Size = UDim2.new(1, 0, 1, 0)
                                        txt.BackgroundTransparency = 1
                                        txt.Font = selectedFont
                                        txt.TextSize = 14
                                        txt.TextStrokeTransparency = 0
                                        txt.TextStrokeColor3 = Color3.new(0, 0, 0)
                                        txt.Parent = bb
                                    end
                                    local txt = bb:FindFirstChild("QYText")
                                    if txt then
                                        local newText = p.Name .. " | " .. math.clamp(math.floor((hum.Health / hum.MaxHealth) * 100 + 0.5), 0, 100) .. "%"
                                        if lastTextValues[p] ~= newText then
                                            lastTextValues[p] = newText
                                            txt.Text = newText
                                        end
                                        if lastColorValues[p] ~= espColor then
                                            lastColorValues[p] = espColor
                                            txt.TextColor3 = espColor
                                        end
                                    end
                                end
                            end
                        end
                    end)
                end)
            end
        end
    end

    playerEspToggle:OnChanged(function(enabled)
        togglesState["ESP_Player"] = enabled
        if enabled then
            updatePlayerESPState()
        else
            if PlayerESPConnection then PlayerESPConnection:Disconnect() end
            playerEspActive = false
            for _, p in ipairs(Players:GetPlayers()) do
                local char = p.Character
                local head = char and char:FindFirstChild("Head")
                if head then
                    local bb = head:FindFirstChild("AntemPlayerESP")
                    if bb then bb:Destroy() end
                end
            end
        end
    end)

    Players.PlayerAdded:Connect(function(newPlayer)
        playNotifSound("normal")
        notify("Player Joined", newPlayer.Name .. " has entered the session!", 4)
        noPlayerTimer = 0
        updatePlayerESPState()
    end)

    Players.PlayerRemoving:Connect(function()
        updatePlayerESPState()
    end)

    task.spawn(function()
        while true do
            task.wait(1)
            if #Players:GetPlayers() - 1 <= 0 then
                noPlayerTimer = noPlayerTimer + 1
                if noPlayerTimer >= 35 and playerEspToggle then
                    if PlayerESPConnection then PlayerESPConnection:Disconnect() end
                    playerEspActive = false
                    togglesState["ESP_Player"] = false
                    noPlayerTimer = 0
                end
            else
                noPlayerTimer = 0
            end
        end
    end)

    local LightingGroup = Tabs.Visuals:AddRightGroupbox("Lighting")
    LightingGroup:AddToggle("FakeHeadlight", { Text = "Fake Headlight", Default = false }):OnChanged(function(Value)
        togglesState["FakeHeadlight"] = Value
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root and root:FindFirstChild("FakeLight") then
            root.FakeLight.Enabled = Value
        end
    end)
    
    LightingGroup:AddButton("Full Bright", function()
        Lighting.Ambient = Color3.new(1, 1, 1)
        Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
        Lighting.ColorShift_Top = Color3.new(1, 1, 1)
        notify("Lighting", "Full Bright Enabled", 2)
    end)

    ThemeManager:SetLibrary(Library)
    SaveManager:SetLibrary(Library)
    SaveManager:IgnoreThemeSettings()
    SaveManager:SetIgnoreIndexes({})
    ThemeManager:ApplyToTab(Tabs.Settings)
    SaveManager:BuildConfigSection(Tabs.Settings)

else
    playNotifSound("error")
    notify("Error", IS_AUTHORIZED_USER and "WRONG GAME! Please join Rooms & Doors!" or "WRONG GAME! Please join Rooms & Doors! [Discord copied]", 8.5)

    local Window = Library:CreateWindow({ Title = 'antem | Error', Footer = "Unsupported Game" })
    local Tab = Window:AddTab("Unsupported", "alert-triangle")
    Tab:AddButton("Copy Discord Invite", function()
        if setclipboard then setclipboard("https://discord.gg/BKYptggySt") notify("Discord", "Discord link copied to clipboard.", 2) end
    end)
end
