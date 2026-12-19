local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/Library.lua"))()
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local IsUnloaded = false
local Connections = {}
local BaseParts = {}

local function TrackBaseParts(character)
    BaseParts = {}
    if character then
        for _, descendant in ipairs(character:GetDescendants()) do
            if descendant:IsA("BasePart") then
                table.insert(BaseParts, descendant)
            end
        end
        
        local connection = character.DescendantAdded:Connect(function(descendant)
            if descendant:IsA("BasePart") then
                table.insert(BaseParts, descendant)
            end
        end)
        table.insert(Connections, connection)
    end
end

if Player.Character then
    TrackBaseParts(Player.Character)
end

table.insert(Connections, Player.CharacterAdded:Connect(TrackBaseParts))

local function FindItemInHotbar(itemName)
    local PlayerGui = Player:FindFirstChild("PlayerGui")
    if PlayerGui then
        local Hotbar = PlayerGui:FindFirstChild("Hotbar")
        if Hotbar then
            local Slots = Hotbar:FindFirstChild("Slots")
            if Slots then
                for _, child in ipairs(Slots:GetChildren()) do
                    if child:IsA("Frame") and string.find(string.lower(child.Name), "invslot") then
                        local ItemNameLabel = child:FindFirstChild("ItemName")
                        if ItemNameLabel and itemName == ItemNameLabel.Text then
                            local slotNumber = tonumber(child.Name:match("%d+"))
                            return true, slotNumber
                        end
                    end
                end
            end
        end
    end
    return false, nil
end

local function FindItemInWorld(itemName)
    local Items = Workspace:FindFirstChild("Items")
    if Items then
        for _, item in pairs(Items:GetChildren()) do
            if item:IsA("Model") and itemName == item:GetAttribute("ItemName") then
                return true, item
            end
        end
    end
    return false, nil
end

local function RequestItemPickup(item)
    local Events = ReplicatedStorage:FindFirstChild("Events")
    if Events then
        local RequestItemPickup = Events:FindFirstChild("RequestItemPickup")
        if RequestItemPickup then
            RequestItemPickup:FireServer(item)
        end
    end
    return true
end

local function EquipItem(slot)
    local Events = ReplicatedStorage:FindFirstChild("Events")
    if Events then
        local RequestItemEquip = Events:FindFirstChild("RequestItemEquip")
        if RequestItemEquip then
            RequestItemEquip:FireServer("InvSlot" .. tostring(slot))
        end
    end
    return true
end

local function DropItem(slot)
    local Events = ReplicatedStorage:FindFirstChild("Events")
    if Events then
        local RequestItemDrop = Events:FindFirstChild("RequestItemDrop")
        if RequestItemDrop then
            RequestItemDrop:FireServer("InvSlot" .. tostring(slot))
        end
    end
    return true
end

local function ToggleCurrentItem()
    local Character = Player.Character
    if Character then
        for _, child in pairs(Character:GetChildren()) do
            if child:IsA("Model") and tonumber(child.Name) then
                if child:GetAttribute("Enabled") ~= true and child:FindFirstChild("Handle") then
                    local Events = ReplicatedStorage:FindFirstChild("Events")
                    if Events then
                        local ToggleItemState = Events:FindFirstChild("ToggleItemState")
                        if ToggleItemState then
                            ToggleItemState:FireServer(child)
                            return true, child
                        end
                    end
                end
            end
        end
    end
    return true, nil
end

local function TeleportToBaseCamp()
    pcall(function()
        local Map = Workspace:WaitForChild("Map", 5)
        if Map then
            local Rooms = Map:WaitForChild("Rooms", 5)
            if Rooms then
                local BaseCamp = Rooms:WaitForChild("Base Camp", 5)
                if BaseCamp then
                    local Pegboard = BaseCamp:WaitForChild("Pegboard", 5)
                    if Pegboard then
                        local Union = Pegboard:FindFirstChild("Union")
                        local HumanoidRootPart = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                        if Union and HumanoidRootPart then
                            HumanoidRootPart.CFrame = Union.CFrame + Vector3.new(0, 3, 0)
                        end
                    end
                end
            end
        end
    end)
end

local function EquipPhotoCamera()
    local found, slot = FindItemInHotbar("Photo Camera")
    if not found then
        local exists, item = FindItemInWorld("Photo Camera")
        if exists and item then
            RequestItemPickup(item)
            task.wait(0.5)
            local found2, slot2 = FindItemInHotbar("Photo Camera")
            if found2 then
                EquipItem(slot2)
                task.wait(0.5)
                return true
            end
        end
        return false
    end
    EquipItem(slot)
    task.wait(0.5)
    return true
end

local function HasAlreadyTakenPhoto(item)
    return item:GetAttribute("AlreadyTakenPhoto") == true
end

local SafePlatform = Workspace:FindFirstChild("Dem_SafePlat")
if not SafePlatform then
    SafePlatform = Instance.new("Part")
    SafePlatform.Name = "Dem_SafePlat"
    SafePlatform.Size = Vector3.new(50, 2, 50)
    SafePlatform.Position = Vector3.new(0, 1000, 0)
    SafePlatform.Anchored = true
    SafePlatform.Transparency = 0.5
    SafePlatform.Material = Enum.Material.Glass
    SafePlatform.Parent = Workspace
end

local Window = Library:CreateWindow({
    Title = "DemonologyHub V1.6",
    Center = true,
    AutoShow = true,
    TabPadding = 8,
    Footer = "DemonologyHub Official Release V1.6 - Made By Killerjeremy07"
})

Library.Notify = function(_, message, duration)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "DemonologyHub",
            Text = message,
            Duration = duration or 3
        })
    end)
end

local InfoTab = Window:AddTab("Ghost Info", "info")
local VisualsTab = Window:AddTab("Visuals & ESP", "eye")
local PlayerTab = Window:AddTab("Player Hacks", "user")
local PlayersTab = Window:AddTab("Players", "users")
local TrollTab = Window:AddTab("Items & Trolls", "hand")
local SettingsTab = Window:AddTab("Settings", "settings")

Library:Notify("Hub Loaded! Exact Evidence Tracker active.", 5)

local Evidence = {
    Handprints = false,
    Orbs = false,
    Wither = false,
    GhostWriting = false,
    HighestEMF = 0
}

task.spawn(function()
    while not IsUnloaded do
        task.wait(0.5)
        
        local handprints = false
        local orbs = false
        local wither = false
        local ghostWriting = false
        local highestEMF = 0
        
        local descendants = Workspace:GetDescendants()
        for _, descendant in ipairs(descendants) do
            if descendant:IsA("BasePart") then
                local name = descendant.Name
                
                if name == "Handprint1" or name == "Handprint2" or name == "Footprint" or name == "Footprint1" then
                    handprints = true
                end
                
                if name == "GhostOrb" then
                    orbs = true
                end
                
                if name == "Petals" and descendant.Color == Color3.new(0, 0, 0) then
                    wither = true
                end
                
                if descendant.Parent and descendant.Parent.Name == "Indicators" and descendant.Material == Enum.Material.Neon then
                    local emfValue = tonumber(name)
                    if emfValue and highestEMF < emfValue then
                        highestEMF = emfValue
                    end
                end
            elseif descendant:IsA("Decal") then
                local model = descendant:FindFirstAncestorWhichIsA("Model")
                if model and model:GetAttribute("ItemName") == "Spirit Book" and descendant.Texture ~= "" then
                    ghostWriting = true
                end
            end
        end
        
        Evidence.Handprints = handprints
        Evidence.Orbs = orbs
        Evidence.Wither = wither
        Evidence.GhostWriting = ghostWriting
        Evidence.HighestEMF = highestEMF
    end
end)

local Map = Workspace:FindFirstChild("Map")
local Rooms = Map and Map:FindFirstChild("Rooms")

local function GetTemperature()
    local temp = 100
    local room
    
    if Rooms then
        for _, child in ipairs(Rooms:GetChildren()) do
            if child:GetAttribute("Temperature") ~= nil and temp > child:GetAttribute("Temperature") then
                temp = child:GetAttribute("Temperature")
                room = child
            end
        end
    end
    
    return temp, room
end

local function GetHandprints()
    return Evidence.Handprints
end

local function GetOrbs()
    return Evidence.Orbs
end

local function GetHighestEMF()
    return Evidence.HighestEMF
end

local function GetWither()
    return Evidence.Wither
end

local function GetGhostWriting()
    return Evidence.GhostWriting
end

local function GetSpiritBox()
    local Ghost = Workspace:FindFirstChild("Ghost")
    if Ghost then
        if Ghost:GetAttribute("SpiritBox") == true or Ghost:GetAttribute("EvidenceSpiritBox") == true then
            return true
        end
    end
    
    local PlayerGui = Player:FindFirstChild("PlayerGui")
    if PlayerGui then
        local Subtitles = PlayerGui:FindFirstChild("Subtitles")
        if Subtitles then
            local Holder = Subtitles:FindFirstChild("Holder")
            if Holder then
                local TextLabel = Holder:FindFirstChild("TextLabel")
                if TextLabel then
                    local text = TextLabel.Text:lower():gsub("<[^>]+>", ""):match("^%s*(.-)%s*$")
                    if text and text ~= "" then
                        local responses = {
                            "far", "here", "away", "adult", "child", "old", "young",
                            "kill", "die", "death", "hate", "leave", "friendly",
                            "nothing", "behind", "hurt", "catch", "elder", "attack"
                        }
                        for _, response in ipairs(responses) do
                            if text == response then
                                return true
                            end
                        end
                    end
                end
            end
        end
    end
    
    return false
end

local InfoLeftGroup = InfoTab:AddLeftGroupbox("Live Ghost Data")
local DifficultyLabel = InfoLeftGroup:AddLabel("Difficulty: Unknown")
local GhostLabel = InfoLeftGroup:AddLabel("Ghost: Waiting for ghost...")
local RoomLabel = InfoLeftGroup:AddLabel("Current room: ...")

local InfoRightGroup = InfoTab:AddRightGroupbox("Evidence Tracker")
local TemperatureLabel = InfoRightGroup:AddLabel("Temperature: 0°C")
local EMFLabel = InfoRightGroup:AddLabel("EMF level: 0")
local SpiritBoxLabel = InfoRightGroup:AddLabel("Spirit Box: No")
local GhostWritingLabel = InfoRightGroup:AddLabel("Ghost Writing: No")
local OrbLabel = InfoRightGroup:AddLabel("Ghost Orb: No")
local HandprintLabel = InfoRightGroup:AddLabel("Handprints: No")
local LaserLabel = InfoRightGroup:AddLabel("Laser Projector: No")
local WitherLabel = InfoRightGroup:AddLabel("Wither: No")

local UpdateDelay = 0.5
InfoRightGroup:AddSlider("UpdateDelay", {
    Text = "Scanner Speed (Seconds)",
    Default = 0.5,
    Min = 0.1,
    Max = 5,
    Rounding = 1
}):OnChanged(function(value)
    UpdateDelay = value
end)

local CurrentTemperature = 100

task.spawn(function()
    while not IsUnloaded do
        task.wait(UpdateDelay)
        
        pcall(function()
            local Ghost = Workspace:FindFirstChild("Ghost")
            DifficultyLabel:SetText("Difficulty: " .. tostring(Workspace:GetAttribute("Difficulty") or "Unknown"))
            
            if Ghost then
                local hunting = Ghost:GetAttribute("Hunting")
                local favoriteRoom = Ghost:GetAttribute("FavoriteRoom") or "Unknown"
                local currentRoom = Ghost:GetAttribute("CurrentRoom") or "Unknown"
                local age = Ghost:GetAttribute("Age") or "?"
                local gender = Ghost:GetAttribute("Gender") or "?"
                
                if hunting == true then
                    GhostLabel:SetText("Ghost(HUNTING): " .. gender .. " | Age: " .. tostring(age) .. " | Fav room: " .. favoriteRoom)
                else
                    GhostLabel:SetText("Ghost: " .. gender .. " | Age: " .. tostring(age) .. " | Fav room: " .. favoriteRoom)
                end
                
                RoomLabel:SetText("Current room: " .. currentRoom)
                
                if Ghost:GetAttribute("InLaser") then
                    LaserLabel:SetText("Laser Projector: Yes ✅")
                end
            else
                GhostLabel:SetText("Ghost: Waiting for ghost...")
                RoomLabel:SetText("Current room: N/A")
            end
            
            local temp, room = GetTemperature()
            if temp and room and temp < CurrentTemperature then
                CurrentTemperature = temp
                TemperatureLabel:SetText(string.format("Temperature: %.1f°C (%s)", CurrentTemperature, tostring(room.Name)))
                
                if CurrentTemperature < 0 then
                    TemperatureLabel:SetText(string.format("Temperature: %.1f°C (%s) ✅", CurrentTemperature, tostring(room.Name)))
                end
            end
            
            if GetHandprints() then
                HandprintLabel:SetText("Handprints: Yes ✅")
            end
            
            if GetOrbs() then
                OrbLabel:SetText("Ghost Orb: Yes ✅")
            end
            
            if GetWither() then
                WitherLabel:SetText("Wither: Yes ✅")
            end
            
            if GetSpiritBox() then
                SpiritBoxLabel:SetText("Spirit Box: Yes ✅")
            end
            
            if GetGhostWriting() then
                GhostWritingLabel:SetText("Ghost Writing: Yes ✅")
            end
            
            local emf = GetHighestEMF()
            if emf == 5 then
                EMFLabel:SetText("EMF level: 5 ✅")
            else
                EMFLabel:SetText("EMF level: " .. tostring(emf))
            end
        end)
    end
end)

local ESPGroup = VisualsTab:AddLeftGroupbox("ESP Settings")

local GhostESPObjects = {}
local GhostRevealEnabled = false
local GhostESPEnabled = false
local ItemESPEnabled = false
local HandESPEnabled = false
local PlayerESPEnabled = false

local function UpdateGhostESP()
    for _, obj in pairs(GhostESPObjects) do
        pcall(function()
            obj:Destroy()
        end)
    end
    GhostESPObjects = {}
    
    if GhostESPEnabled then
        local Ghost = Workspace:FindFirstChild("Ghost")
        if Ghost then
            local BillboardGui = Instance.new("BillboardGui")
            local TextLabel = Instance.new("TextLabel")
            local Highlight = Instance.new("Highlight")
            
            table.insert(GhostESPObjects, BillboardGui)
            table.insert(GhostESPObjects, Highlight)
            
            BillboardGui.Parent = CoreGui
            BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            BillboardGui.Active = true
            BillboardGui.AlwaysOnTop = true
            BillboardGui.Size = UDim2.new(0, 60, 0, 60)
            BillboardGui.LightInfluence = 0
            BillboardGui.Brightness = 1
            BillboardGui.Adornee = Ghost
            
            TextLabel.Parent = BillboardGui
            TextLabel.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            TextLabel.BackgroundTransparency = 1
            TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
            TextLabel.BorderSizePixel = 0
            TextLabel.Size = UDim2.new(1, 0, 1, 0)
            TextLabel.Font = Enum.Font.SourceSans
            TextLabel.Text = "Ghost"
            TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
            TextLabel.TextScaled = true
            TextLabel.TextSize = 14
            TextLabel.TextWrapped = true
            TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            TextLabel.TextStrokeTransparency = 0
            
            Highlight.Parent = CoreGui
            Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            Highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
            Highlight.FillTransparency = 1
            Highlight.OutlineTransparency = 0
            Highlight.Adornee = Ghost
        end
    end
end

local GhostRevealParts = {}

local function UpdateGhostReveal()
    local Ghost = Workspace:FindFirstChild("Ghost")
    if not Ghost then
        GhostRevealParts = {}
        return
    end
    
    if #GhostRevealParts == 0 then
        for _, descendant in ipairs(Ghost:GetDescendants()) do
            if descendant:IsA("BasePart") then
                table.insert(GhostRevealParts, descendant)
            end
        end
    end
    
    for _, part in ipairs(GhostRevealParts) do
        if GhostRevealEnabled then
            part.LocalTransparencyModifier = 0
            part.Transparency = 0
        else
            part.LocalTransparencyModifier = 0
        end
    end
end

local ItemESPObjects = {}

local function UpdateItemESP()
    for _, obj in pairs(ItemESPObjects) do
        pcall(function()
            obj:Destroy()
        end)
    end
    ItemESPObjects = {}
    
    if ItemESPEnabled then
        for _, descendant in pairs(Workspace:GetDescendants()) do
            if descendant:IsA("Model") and descendant:GetAttribute("ItemName") ~= nil then
                local BillboardGui = Instance.new("BillboardGui")
                local TextLabel = Instance.new("TextLabel")
                local Highlight = Instance.new("Highlight")
                
                table.insert(ItemESPObjects, BillboardGui)
                table.insert(ItemESPObjects, Highlight)
                
                BillboardGui.Name = "ItemBil"
                BillboardGui.Adornee = descendant
                BillboardGui.Parent = CoreGui
                BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                BillboardGui.Active = true
                BillboardGui.AlwaysOnTop = true
                BillboardGui.Size = UDim2.new(0, 100, 0, 40)
                BillboardGui.LightInfluence = 0
                BillboardGui.Brightness = 1
                
                TextLabel.Parent = BillboardGui
                TextLabel.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                TextLabel.BackgroundTransparency = 1
                TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                TextLabel.BorderSizePixel = 0
                TextLabel.Size = UDim2.new(1, 0, 1, 0)
                TextLabel.Font = Enum.Font.SourceSans
                TextLabel.Text = descendant:GetAttribute("ItemName")
                TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                TextLabel.TextScaled = true
                TextLabel.TextSize = 14
                TextLabel.TextWrapped = true
                TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                TextLabel.TextStrokeTransparency = 0
                
                Highlight.Name = "ItemEsp"
                Highlight.Parent = CoreGui
                Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                Highlight.OutlineColor = Color3.fromRGB(255, 170, 0)
                Highlight.FillTransparency = 1
                Highlight.OutlineTransparency = 0
                Highlight.Adornee = descendant
            end
        end
    end
end

local HandESPObjects = {}

local function UpdateHandESP()
    for _, obj in pairs(HandESPObjects) do
        pcall(function()
            obj:Destroy()
        end)
    end
    HandESPObjects = {}
    
    if HandESPEnabled then
        local Handprints = Workspace:FindFirstChild("Handprints")
        if Handprints then
            for _, part in ipairs(Handprints:GetDescendants()) do
                if part:IsA("BasePart") then
                    local BillboardGui = Instance.new("BillboardGui")
                    table.insert(HandESPObjects, BillboardGui)
                    
                    BillboardGui.Name = "HandprintsBil"
                    BillboardGui.Parent = CoreGui
                    BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                    BillboardGui.Active = true
                    BillboardGui.AlwaysOnTop = true
                    BillboardGui.Size = UDim2.new(1, 0, 1, 0)
                    BillboardGui.LightInfluence = 0
                    BillboardGui.Brightness = 1
                    BillboardGui.Adornee = part
                    BillboardGui.StudsOffset = Vector3.new(0, 1, 0)
                    
                    local clone
                    for _, child in pairs(part:GetDescendants()) do
                        if child:IsA("ImageLabel") then
                            clone = child:Clone()
                        end
                    end
                    
                    if clone then
                        clone.Parent = BillboardGui
                        clone.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                        clone.BackgroundTransparency = 1
                        clone.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        clone.BorderSizePixel = 0
                        clone.ImageTransparency = 0
                        clone.Size = UDim2.new(1, 0, 1, 0)
                    end
                end
            end
        end
        
        local orb
        for _, descendant in ipairs(Workspace:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Name == "GhostOrb" then
                orb = descendant
                descendant.Transparency = 0
                break
            end
        end
        
        if orb then
            local BillboardGui = Instance.new("BillboardGui")
            local TextLabel = Instance.new("TextLabel")
            local Highlight = Instance.new("Highlight")
            
            table.insert(HandESPObjects, BillboardGui)
            table.insert(HandESPObjects, Highlight)
            
            BillboardGui.Name = "OrbBil"
            BillboardGui.Parent = CoreGui
            BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            BillboardGui.Active = true
            BillboardGui.AlwaysOnTop = true
            BillboardGui.Size = UDim2.new(3, 0, 3, 0)
            BillboardGui.LightInfluence = 0
            BillboardGui.Brightness = 1
            BillboardGui.Adornee = orb
            BillboardGui.StudsOffset = Vector3.new(0, 1, 0)
            
            TextLabel.Parent = BillboardGui
            TextLabel.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            TextLabel.BackgroundTransparency = 1
            TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
            TextLabel.BorderSizePixel = 0
            TextLabel.Size = UDim2.new(1, 0, 1, 0)
            TextLabel.Font = Enum.Font.SourceSans
            TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            TextLabel.TextScaled = true
            TextLabel.TextSize = 14
            TextLabel.TextWrapped = true
            TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            TextLabel.TextStrokeTransparency = 0
            TextLabel.Text = "Orb"
            
            Highlight.Name = "OrbEsp"
            Highlight.Parent = CoreGui
            Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
            Highlight.FillTransparency = 1
            Highlight.OutlineTransparency = 0
            Highlight.Adornee = orb
        end
    end
end

local function UpdatePlayerESP()
    if PlayerESPEnabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character then
                local HumanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
                if HumanoidRootPart then
                    local PlrBil = HumanoidRootPart:FindFirstChild("PlrBil")
                    local PlrEsp = HumanoidRootPart:FindFirstChild("PlrEsp")
                    
                    if player:GetAttribute("Dead") == true then
                        for _, descendant in pairs(player.Character:GetDescendants()) do
                            if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
                                descendant.Transparency = 0
                            end
                            if descendant.Name == "PlrBil" then
                                local TextLabel = descendant:FindFirstChild("TextLabel")
                                if TextLabel then
                                    TextLabel.Text = player.DisplayName .. "(Dead)"
                                end
                            end
                        end
                    end
                    
                    if not PlrBil and not PlrEsp then
                        local BillboardGui = Instance.new("BillboardGui")
                        local TextLabel = Instance.new("TextLabel")
                        local Highlight = Instance.new("Highlight")
                        
                        BillboardGui.Name = "PlrBil"
                        BillboardGui.Parent = HumanoidRootPart
                        BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                        BillboardGui.Active = true
                        BillboardGui.AlwaysOnTop = true
                        BillboardGui.Size = UDim2.new(0, 100, 0, 40)
                        BillboardGui.LightInfluence = 0
                        BillboardGui.Brightness = 1
                        BillboardGui.Adornee = HumanoidRootPart
                        
                        TextLabel.Parent = BillboardGui
                        TextLabel.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                        TextLabel.BackgroundTransparency = 1
                        TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        TextLabel.BorderSizePixel = 0
                        TextLabel.Size = UDim2.new(1, 0, 1, 0)
                        TextLabel.Font = Enum.Font.SourceSans
                        TextLabel.TextColor3 = Color3.fromRGB(0, 170, 255)
                        TextLabel.TextScaled = true
                        TextLabel.TextSize = 14
                        TextLabel.TextWrapped = true
                        TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                        TextLabel.TextStrokeTransparency = 0
                        TextLabel.Text = player.DisplayName
                        
                        Highlight.Name = "PlrEsp"
                        Highlight.Parent = HumanoidRootPart
                        Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        Highlight.OutlineColor = Color3.fromRGB(0, 170, 255)
                        Highlight.FillTransparency = 1
                        Highlight.OutlineTransparency = 0
                        Highlight.Adornee = player.Character
                    end
                end
            end
        end
        return
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character then
            local HumanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
            if HumanoidRootPart then
                local PlrBil = HumanoidRootPart:FindFirstChild("PlrBil")
                local PlrEsp = HumanoidRootPart:FindFirstChild("PlrEsp")
                if PlrBil then PlrBil:Destroy() end
                if PlrEsp then PlrEsp:Destroy() end
            end
        end
    end
end

task.spawn(function()
    local Handprints = Workspace:WaitForChild("Handprints", 10)
    if Handprints then
        local connection = Handprints.ChildAdded:Connect(function()
            if HandESPEnabled and not IsUnloaded then
                UpdateHandESP()
            end
        end)
        table.insert(Connections, connection)
    end
end)

task.spawn(function()
    while not IsUnloaded do
        task.wait(1)
        if PlayerESPEnabled then
            UpdatePlayerESP()
        end
        if GhostESPEnabled and #GhostESPObjects == 0 then
            UpdateGhostESP()
        end
    end
end)

ESPGroup:AddToggle("GhostReveal", {
    Text = "Reveal Ghost Model permanently",
    Default = false
}):OnChanged(function(enabled)
    GhostRevealEnabled = enabled
    if enabled then
        task.spawn(function()
            while GhostRevealEnabled and not IsUnloaded do
                task.wait(0.1)
                UpdateGhostReveal()
            end
        end)
        Library:Notify("Ghost Reveal Enabled!", 2)
        return
    end
    Library:Notify("Ghost Reveal Disabled!", 2)
end)

ESPGroup:AddToggle("GhostESP", {
    Text = "Ghost ESP",
    Default = false
}):OnChanged(function(enabled)
    GhostESPEnabled = enabled
    UpdateGhostESP()
end)

ESPGroup:AddToggle("ItemESP", {
    Text = "Item ESP",
    Default = false
}):OnChanged(function(enabled)
    ItemESPEnabled = enabled
    UpdateItemESP()
end)

ESPGroup:AddToggle("HandESP", {
    Text = "Handprints & Orb ESP",
    Default = false
}):OnChanged(function(enabled)
    HandESPEnabled = enabled
    UpdateHandESP()
end)

ESPGroup:AddToggle("PlayerESP", {
    Text = "Player ESP",
    Default = false
}):OnChanged(function(enabled)
    PlayerESPEnabled = enabled
    UpdatePlayerESP()
end)

local LightingGroup = VisualsTab:AddRightGroupbox("Lighting")
local OriginalAmbient = Lighting.Ambient
local OriginalOutdoorAmbient = Lighting.OutdoorAmbient

LightingGroup:AddToggle("FB", {
    Text = "Fullbright",
    Default = false
}):OnChanged(function(enabled)
    if enabled then
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        Lighting.FogEnd = 999999
        Lighting.GlobalShadows = false
        return
    end
    Lighting.Ambient = OriginalAmbient
    Lighting.OutdoorAmbient = OriginalOutdoorAmbient
    Lighting.GlobalShadows = true
end)

local MovementGroup = PlayerTab:AddLeftGroupbox("Movement & Collisions")

local ForceWalkspeedEnabled = false
local CFrameSpeed = 0.5
local Walkspeed = 16

MovementGroup:AddSlider("NW", {
    Text = "Humanoid Walkspeed",
    Default = 16,
    Min = 16,
    Max = 100,
    Rounding = 0
}):OnChanged(function(value)
    Walkspeed = value
    local Character = Player.Character
    if Character then
        local Humanoid = Character:FindFirstChild("Humanoid")
        if Humanoid then
            Character.Humanoid.WalkSpeed = Walkspeed
        end
    end
end)

MovementGroup:AddToggle("CFW", {
    Text = "Force Walkspeed (CFrame Bypass)",
    Default = false
}):OnChanged(function(enabled)
    ForceWalkspeedEnabled = enabled
end)

MovementGroup:AddSlider("CFS", {
    Text = "CFrame Speed",
    Default = 0.5,
    Min = 0.1,
    Max = 3,
    Rounding = 1
}):OnChanged(function(value)
    CFrameSpeed = value
end)

local NoClipEnabled = false
MovementGroup:AddToggle("NC", {
    Text = "No Clip (Walk through walls)",
    Default = false
}):OnChanged(function(enabled)
    NoClipEnabled = enabled
end)

local SteppedConnection = RunService.Stepped:Connect(function()
    if IsUnloaded then
        SteppedConnection:Disconnect()
        return
    end
    
    pcall(function()
        local Character = Player.Character
        if Character then
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
            local Humanoid = Character:FindFirstChild("Humanoid")
            
            if Humanoid then
                if Humanoid.WalkSpeed ~= Walkspeed then
                    Humanoid.WalkSpeed = Walkspeed
                end
                
                if ForceWalkspeedEnabled then
                    local MoveDirection = Humanoid.MoveDirection
                    if MoveDirection.Magnitude > 0 and HumanoidRootPart then
                        HumanoidRootPart.CFrame = HumanoidRootPart.CFrame + MoveDirection * CFrameSpeed
                    end
                end
                
                if NoClipEnabled then
                    for _, part in ipairs(BaseParts) do
                        if part.CanCollide then
                            part.CanCollide = false
                        end
                    end
                end
            end
        end
    end)
end)

table.insert(Connections, SteppedConnection)

local SurvivalGroup = PlayerTab:AddRightGroupbox("Survival & Utilities")

local SafeCFrame = nil
SurvivalGroup:AddToggle("HP", {
    Text = "Hunt Protection (Safe Zone)",
    Default = false
}):OnChanged(function(enabled)
    local Character = Player.Character
    if Character then
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
        if HumanoidRootPart then
            if enabled then
                SafeCFrame = HumanoidRootPart.CFrame
                HumanoidRootPart.CFrame = SafePlatform.CFrame + Vector3.new(0, 5, 0)
                Library:Notify("Safe in the sky!", 3)
                return
            end
            if SafeCFrame then
                HumanoidRootPart.CFrame = SafeCFrame
            end
            Library:Notify("Back on the ground.", 3)
        end
    end
end)

local AutoEscapeEnabled = false
SurvivalGroup:AddToggle("AEH", {
    Text = "Auto Escape Hunt (TP Base Camp)",
    Default = false
}):OnChanged(function(enabled)
    AutoEscapeEnabled = enabled
    if enabled then
        local connection = Workspace.DescendantAdded:Connect(function(descendant)
            if AutoEscapeEnabled and descendant:IsA("Sound") and descendant.Name == "Hunt" then
                TeleportToBaseCamp()
                Library:Notify("Ghost is hunting! Escaped to Base Camp.", 3)
            end
        end)
        table.insert(Connections, connection)
    end
end)

local InfiniteStaminaEnabled = false
SurvivalGroup:AddToggle("InfStamina", {
    Text = "Infinite Stamina",
    Default = false
}):OnChanged(function(enabled)
    InfiniteStaminaEnabled = enabled
    if enabled then
        task.spawn(function()
            while InfiniteStaminaEnabled and not IsUnloaded do
                task.wait(0.1)
                local maxStamina = Workspace:GetAttribute("MaxStamina") or 100
                Player:SetAttribute("Stamina", maxStamina)
            end
        end)
        Library:Notify("Infinite Stamina Enabled!", 2)
        return
    end
    Library:Notify("Infinite Stamina Disabled!", 2)
end)

SurvivalGroup:AddButton({
    Text = "TP Ghost Favorite Room",
    Tooltip = "Teleports you directly to the ghost's favorite room. FIXED!",
    Func = function()
        local Ghost = Workspace:FindFirstChild("Ghost")
        if Ghost then
            local favoriteRoom = Ghost:GetAttribute("FavoriteRoom") or Ghost:GetAttribute("Room")
            if favoriteRoom then
                local Map2 = Workspace:FindFirstChild("Map")
                if Map2 then
                    local Rooms2 = Map2:FindFirstChild("Rooms")
                    if Rooms2 then
                        local FavoriteRoomObj = Rooms2:FindFirstChild(favoriteRoom)
                        if FavoriteRoomObj then
                            local target = FavoriteRoomObj:IsA("BasePart") and FavoriteRoomObj or FavoriteRoomObj:FindFirstChildWhichIsA("BasePart", true)
                            if target then
                                local HumanoidRootPart = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                                if HumanoidRootPart then
                                    HumanoidRootPart.CFrame = target.CFrame + Vector3.new(0, 4, 0)
                                    Library:Notify("Teleported to: " .. favoriteRoom, 3)
                                    return
                                end
                            else
                                local HumanoidRootPart = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                                if HumanoidRootPart then
                                    HumanoidRootPart.CFrame = FavoriteRoomObj:GetPivot() + Vector3.new(0, 4, 0)
                                    Library:Notify("Teleported to Pivot of: " .. favoriteRoom, 3)
                                    return
                                end
                            end
                        end
                    end
                end
            end
        end
        Library:Notify("No Ghost or Favorite Room found yet!", 3)
    end
})

SurvivalGroup:AddButton({
    Text = "Reset Ambient (Fix Lighting)",
    Tooltip = "Fires the local ResetAmbient event to fix buggy night vision/lighting.",
    Func = function()
        pcall(function()
            local ResetAmbient = Player.PlayerScripts.Events:FindFirstChild("ResetAmbient")
            if ResetAmbient then
                ResetAmbient:Fire()
                Library:Notify("Ambient reset!", 3)
            end
        end)
    end
})

local PlayersGroup = PlayersTab:AddLeftGroupbox("Player Teleporter")

local PlayerDropdown = PlayersGroup:AddDropdown("PlayerDrop", {
    Values = { "Waiting for players..." },
    Default = 1,
    Multi = false,
    Text = "Select a Player"
})

local PlayerList = {}

PlayersGroup:AddButton({
    Text = "Refresh Player List",
    Func = function()
        local options = {}
        PlayerList = {}
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= Player then
                table.insert(options, player.DisplayName .. " (@" .. player.Name .. ")")
                table.insert(PlayerList, player)
            end
        end
        if #options == 0 then
            table.insert(options, "No other players")
        end
        PlayerDropdown:SetValues(options)
        Library:Notify("Player list refreshed!", 2)
    end
})

PlayersGroup:AddButton({
    Text = "Teleport to Player",
    Func = function()
        local index = table.find(PlayerDropdown.Values, PlayerDropdown.Value)
        local targetPlayer = PlayerList[index]
        if targetPlayer and targetPlayer.Character then
            local targetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
            if targetRoot then
                local HumanoidRootPart = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
                if HumanoidRootPart then
                    HumanoidRootPart.CFrame = targetRoot.CFrame + Vector3.new(0, 3, 0)
                    Library:Notify("Teleported to " .. targetPlayer.DisplayName, 2)
                    return
                end
            end
        end
        Library:Notify("Error: Player not found or dead.", 2)
    end
})

local ItemsGroup = TrollTab:AddLeftGroupbox("Item Manager")

local ItemDropdown = ItemsGroup:AddDropdown("ItemDrop", {
    Values = { "Waiting for map..." },
    Default = 1,
    Multi = false,
    Text = "Select an Item"
})

local ItemPositions = {}
local ItemNames = {}

local function GetItemNameFromPrompt(prompt)
    local parent = prompt.Parent
    local parentName = parent.Name
    
    if tonumber(parentName) then
        for _, child in ipairs(parent:GetChildren()) do
            if not ({ItemPrompt = true, Handle = true, Part = true, MeshPart = true, Frame = true, Screen = true, Base = true, Bottom = true, Lid = true, RootPart = true, DecalHolder = true})[child.Name] and (child:IsA("BasePart") or child:IsA("Model")) then
                if child.Name ~= "Unknown Item" then
                    return child.Name
                end
            end
        end
    end
    
    if parentName == "Part" or parentName == "MeshPart" or tonumber(parentName) then
        if prompt.ObjectText and prompt.ObjectText ~= "" and prompt.ObjectText ~= "Pick up" then
            return prompt.ObjectText
        end
    end
    
    if parentName ~= "Part" and parentName ~= "MeshPart" then
        return parentName
    end
    
    return "Unknown Item"
end

ItemsGroup:AddButton({
    Text = "Refresh List (Scan Map)",
    Func = function()
        ItemNames = {}
        ItemPositions = {}
        local count = 1
        
        local containers = {
            Workspace:FindFirstChild("Items"),
            Workspace:FindFirstChild("CursedPossessionHolder"),
            Workspace:FindFirstChild("Interactables")
        }
        
        for _, container in ipairs(containers) do
            if container then
                for _, descendant in ipairs(container:GetDescendants()) do
                    if descendant:IsA("ProximityPrompt") and descendant.Parent then
                        local itemName = GetItemNameFromPrompt(descendant)
                        local displayName = tostring(count) .. ". " .. itemName
                        local position
                        
                        if descendant.Parent:IsA("BasePart") then
                            position = descendant.Parent.Position
                        elseif descendant.Parent:IsA("Model") and descendant.Parent.PrimaryPart then
                            position = descendant.Parent.PrimaryPart.Position
                        elseif descendant.Parent:IsA("Model") then
                            position = descendant.Parent:GetPivot().Position
                        end
                        
                        if position then
                            table.insert(ItemNames, displayName)
                            table.insert(ItemPositions, position)
                            count = count + 1
                        end
                    end
                end
            end
        end
        
        if #ItemNames == 0 then
            table.insert(ItemNames, "No items found")
        end
        
        ItemDropdown:SetValues(ItemNames)
        Library:Notify("List Refreshed! " .. #ItemPositions .. " items found.", 2)
    end
})

ItemsGroup:AddButton({
    Text = "Teleport to Selected Item",
    Func = function()
        local index = table.find(ItemNames, ItemDropdown.Value)
        local position = ItemPositions[index]
        local HumanoidRootPart = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        if HumanoidRootPart and position then
            HumanoidRootPart.CFrame = CFrame.new(position) + Vector3.new(0, 3, 0)
            Library:Notify("Teleported!", 2)
        end
    end
})

local IsDumpingItems = false

ItemsGroup:AddButton({
    Text = "Dump & Place Items Near Ghost (OS)",
    Tooltip = "Drops Crosses, EMF, Books, Lasers exactly on the ghost.",
    Func = function()
        local Ghost = Workspace:FindFirstChild("Ghost")
        if Ghost and Ghost:GetAttribute("Hunting") == true or IsDumpingItems == true then
            Library:Notify("Cannot perform this action now!", 3)
            return
        end
        
        local Character = Player.Character
        if Character and Ghost then
            Character:PivotTo(Ghost:GetPivot())
        end
        
        task.wait(0.1)
        EquipItem(1)
        task.wait(0.1)
        DropItem(1)
        task.wait(0.1)
        EquipItem(1)
        task.wait(0.1)
        DropItem(1)
        task.wait(0.1)
        EquipItem(1)
        task.wait(0.1)
        DropItem(1)
        task.wait(0.2)
        
        local found, item = FindItemInWorld("Cross")
        if found then RequestItemPickup(item) end
        task.wait(0.35)
        
        local found2, item2 = FindItemInWorld("Cross")
        if found2 then RequestItemPickup(item2) end
        task.wait(0.35)
        
        local found3, item3 = FindItemInWorld("Flower Pot")
        if found3 then RequestItemPickup(item3) end
        task.wait(0.5)
        
        EquipItem(1)
        task.wait(0.35)
        ToggleCurrentItem()
        task.wait(0.35)
        DropItem(1)
        task.wait(0.35)
        EquipItem(1)
        task.wait(0.35)
        ToggleCurrentItem()
        task.wait(0.35)
        DropItem(1)
        task.wait(0.35)
        EquipItem(1)
        task.wait(0.35)
        ToggleCurrentItem()
        task.wait(0.35)
        DropItem(1)
        task.wait(0.5)
        
        local found4, item4 = FindItemInWorld("Laser Projector")
        if found4 then RequestItemPickup(item4) end
        task.wait(0.35)
        
        local found5, item5 = FindItemInWorld("EMF Reader")
        if found5 then RequestItemPickup(item5) end
        task.wait(0.35)
        
        local found6, item6 = FindItemInWorld("Spirit Book")
        if found6 then RequestItemPickup(item6) end
        task.wait(0.5)
        
        EquipItem(1)
        task.wait(0.6)
        ToggleCurrentItem()
        task.wait(0.5)
        DropItem(1)
        task.wait(0.35)
        EquipItem(1)
        task.wait(0.6)
        ToggleCurrentItem()
        task.wait(0.5)
        DropItem(1)
        task.wait(0.35)
        EquipItem(1)
        task.wait(0.35)
        ToggleCurrentItem()
        task.wait(0.35)
        DropItem(1)
        task.wait(0.35)
        
        TeleportToBaseCamp()
        Library:Notify("Items dumped at Ghost!", 4)
    end
})

local PhotoGroup = TrollTab:AddRightGroupbox("Auto Photography")
local PhotoTaken = false

PhotoGroup:AddButton({
    Text = "Take Ghost Photo",
    Tooltip = "Uses OS Logic with Hardcoded CFrame",
    Func = function()
        if PhotoTaken == false then
            if EquipPhotoCamera() then
                local Ghost = Workspace:WaitForChild("Ghost", 3)
                if Ghost and Ghost:GetAttribute("Hunting") == true then
                    Library:Notify("Cannot take photo during hunt!", 3)
                    return
                end
                
                local photoData = {
                    CFrame.new(-20.164939880371, -26.565225601196, -79.070724487305, -0.58158814907074, 0.0078266635537148, 0.81344610452652, 0.031323242932558, 0.99942767620087, 0.012779034674168, -0.81288051605225, 0.032911874353886, -0.58150047063828),
                    {
                        Stars = 3,
                        Type = "Ghost",
                        Object = Ghost,
                        Reward = 24
                    }
                }
                
                local TakePhotoWithCamera = ReplicatedStorage:WaitForChild("Events"):WaitForChild("TakePhotoWithCamera")
                TakePhotoWithCamera:FireServer(unpack(photoData))
                Library:Notify("📸 Ghost Photo taken!", 3)
                task.wait(1)
                return
            end
            Library:Notify("Could not equip Photo Camera!", 3)
            return
        end
        Library:Notify("A photo of the ghost has already been taken!", 3)
    end
})

local Photo3StarTaken = false

PhotoGroup:AddButton({
    Text = "Take 3 Stars Evidence Photo",
    Tooltip = "Finds Burnt Cross/Interactable -> TPs -> Snaps Photo -> TPs back",
    Func = function()
        local Ghost = Workspace:FindFirstChild("Ghost")
        if Ghost and Ghost:GetAttribute("Hunting") == true then
            Library:Notify("Cannot take photo during hunt!", 3)
            return
        end
        
        if Photo3StarTaken == false and EquipPhotoCamera() then
            local target
            local photoType
            
            local Items = Workspace:FindFirstChild("Items")
            if Items then
                for _, child in pairs(Items:GetChildren()) do
                    if child:GetAttribute("DisplayName") == "Burnt Cross" and not HasAlreadyTakenPhoto(child) then
                        child:SetAttribute("AlreadyTakenPhoto", true)
                        target = child
                        photoType = "BurntCross"
                        Player.Character.HumanoidRootPart.CFrame = child:GetPivot() * CFrame.new(0, 1, 0)
                        break
                    end
                end
            end
            
            if photoType == nil and target == nil then
                local Interactables = Workspace:FindFirstChild("Interactables")
                if Interactables then
                    for _, child in pairs(Interactables:GetChildren()) do
                        if child:GetAttribute("PhotoRewardAvailable") == true and not HasAlreadyTakenPhoto(child) then
                            child:SetAttribute("AlreadyTakenPhoto", true)
                            target = child
                            photoType = "Interaction"
                            Player.Character.HumanoidRootPart.CFrame = child:GetPivot() * CFrame.new(0, 1, 0)
                            break
                        end
                    end
                end
            end
            
            if photoType == "BurntCross" and target then
                local photoData = {
                    Workspace.CurrentCamera.CFrame,
                    {
                        Stars = 3,
                        Type = "BurntCross",
                        Object = target,
                        Reward = 12
                    }
                }
                local TakePhotoWithCamera = ReplicatedStorage.Events:WaitForChild("TakePhotoWithCamera")
                TakePhotoWithCamera:FireServer(unpack(photoData))
                Library:Notify("📸 3 Star Burnt Cross Photo Taken!", 3)
            end
            
            if photoType == "Interaction" and target then
                local photoData = {
                    Workspace.CurrentCamera.CFrame,
                    {
                        Stars = 3,
                        Type = "Interaction",
                        Object = target,
                        Reward = 8
                    }
                }
                local TakePhotoWithCamera = ReplicatedStorage.Events:WaitForChild("TakePhotoWithCamera")
                TakePhotoWithCamera:FireServer(unpack(photoData))
                Library:Notify("📸 3 Star Interaction Photo Taken!", 3)
            end
            
            if target == nil and photoType == nil then
                Library:Notify("There's nothing to take a photo of!", 3)
            end
            
            task.wait(1)
            TeleportToBaseCamp()
            task.wait(1)
        end
    end
})

local TrollGroup = TrollTab:AddRightGroupbox("Troll / Exploits")

local LightsOn = false

local function ToggleAllLights(state)
    local Rooms = Workspace:WaitForChild("Map"):WaitForChild("Rooms")
    for _, room in pairs(Rooms:GetChildren()) do
        if state ~= room:GetAttribute("LightsOn") then
            ReplicatedStorage:WaitForChild("Events"):WaitForChild("UseLightSwitch"):FireServer(room)
        end
    end
end

TrollGroup:AddButton({
    Text = "Toggle All Lights (OS)",
    Func = function()
        if LightsOn == false then
            LightsOn = true
            ToggleAllLights(LightsOn)
        else
            LightsOn = false
            ToggleAllLights(LightsOn)
        end
        Library:Notify("Toggled all lights!", 3)
    end
})

TrollGroup:AddButton({
    Text = "Turn On Fuse (Power)",
    Func = function()
        local Events = ReplicatedStorage:FindFirstChild("Events")
        if Events then
            local ToggleFuseBox = Events:FindFirstChild("ToggleFuseBox")
            if ToggleFuseBox then
                ToggleFuseBox:FireServer()
                Library:Notify("Power/FuseBox activated via Remote!", 3)
            end
        end
    end
})

TrollGroup:AddButton({
    Text = "Shoot Ghost (Salt Shotgun)",
    Tooltip = "Fires the Salt Shotgun at the ghost.",
    Func = function()
        local Ghost = Workspace:FindFirstChild("Ghost")
        if not Ghost then
            Library:Notify("Ghost not found!", 3)
            return
        end
        
        local leftArm = Ghost:FindFirstChild("Left Arm")
        if not leftArm then
            Library:Notify("Ghost arm not found!", 3)
            return
        end
        
        ReplicatedStorage.Events.FireSaltShotgun:FireServer(leftArm, leftArm.Position, Vector3.new(0, 1, 0))
        Library:Notify("Salt Shotgun Fired!", 2)
    end
})

local AutoSpiritBoxEnabled = false
local SpiritBoxTimer = tick()

TrollGroup:AddToggle("AutoSpiritBox", {
    Text = "Auto Ask Spirit Box (OS)",
    Default = false
}):OnChanged(function(enabled)
    AutoSpiritBoxEnabled = enabled
    if not enabled then
        task.wait(0.2)
        TeleportToBaseCamp()
    end
end)

task.spawn(function()
    while not IsUnloaded do
        task.wait(0.1)
        if AutoSpiritBoxEnabled then
            local Ghost = Workspace:FindFirstChild("Ghost")
            local Character = Player.Character
            
            if Character and Ghost and Ghost:GetAttribute("Hunting") ~= true then
                Character:PivotTo(Ghost:GetPivot() * CFrame.new(0, 0, 10))
            elseif Character then
                TeleportToBaseCamp()
            end
            
            local timeSinceLastAsk = tick() - SpiritBoxTimer
            if timeSinceLastAsk > 0.5 and Ghost and Ghost:GetAttribute("Hunting") ~= true then
                SpiritBoxTimer = tick()
                
                local found, slot = FindItemInHotbar("Spirit Box")
                if not found then
                    local exists, item = FindItemInWorld("Spirit Box")
                    if exists and item then
                        RequestItemPickup(item)
                        task.wait(0.35)
                        ToggleCurrentItem()
                        task.wait(0.5)
                        local found2, slot2 = FindItemInHotbar("Spirit Box")
                        if found2 then
                            EquipItem(slot2)
                            task.wait(0.5)
                            local questions = {
                                "Are you far away?",
                                "Are you near?",
                                "Where are you?",
                                "What do you want?",
                                "When did you cross over?",
                                "Are you in the room with me?"
                            }
                            ReplicatedStorage.Events:WaitForChild("AskSpiritBoxFromUI"):FireServer(questions[math.random(1, #questions)])
                        end
                    end
                else
                    EquipItem(slot)
                    task.wait(0.35)
                    ToggleCurrentItem()
                    task.wait(0.35)
                    local questions = {
                        "Are you far away?",
                        "Are you near?",
                        "Where are you?",
                        "What do you want?",
                        "When did you cross over?",
                        "Are you in the room with me?"
                    }
                    ReplicatedStorage.Events:WaitForChild("AskSpiritBoxFromUI"):FireServer(questions[math.random(1, #questions)])
                end
            end
        end
    end
end)

task.spawn(function()
    task.wait(30)
    if not IsUnloaded then
        for _, descendant in pairs(Workspace:GetDescendants()) do
            if descendant:IsA("Model") and descendant.Name == "ExitDoor" and descendant:GetAttribute("DoorClosed") ~= false then
                local Events = ReplicatedStorage:FindFirstChild("Events")
                if Events then
                    local ClientChangeDoorState = Events:FindFirstChild("ClientChangeDoorState")
                    if ClientChangeDoorState then
                        ClientChangeDoorState:FireServer(descendant:WaitForChild("Door"))
                        return
                    end
                end
            end
        end
    end
end)

local SettingsGroup = SettingsTab:AddLeftGroupbox("Menu Settings")

local MobileToggle = Instance.new("ScreenGui")
MobileToggle.Name = "DemHub_MobileToggle"
MobileToggle.Parent = CoreGui
MobileToggle.ResetOnSpawn = false

local MobileButton = Instance.new("TextButton")
MobileButton.Parent = MobileToggle
MobileButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MobileButton.BackgroundTransparency = 0.2
MobileButton.Position = UDim2.new(0.5, -25, 0, 10)
MobileButton.Size = UDim2.new(0, 50, 0, 50)
MobileButton.Font = Enum.Font.GothamBold
MobileButton.Text = "HUB"
MobileButton.TextColor3 = Color3.fromRGB(255, 0, 0)
MobileButton.TextSize = 16
MobileButton.BorderSizePixel = 0
MobileButton.AutoButtonColor = true

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MobileButton

local isDragging = false
local dragStart = nil
local buttonPosition = nil

MobileButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDragging = true
        dragStart = input.Position
        buttonPosition = MobileButton.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                isDragging = false
            end
        end)
    end
end)

MobileButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragStart = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragStart and isDragging then
        local delta = input.Position - dragStart
        MobileButton.Position = UDim2.new(
            buttonPosition.X.Scale,
            buttonPosition.X.Offset + delta.X,
            buttonPosition.Y.Scale,
            buttonPosition.Y.Offset + delta.Y
        )
    end
end)

local mobileConnection = MobileButton.MouseButton1Click:Connect(function()
    Window:Toggle()
end)
table.insert(Connections, mobileConnection)

SettingsGroup:AddButton({
    Text = "Unload Hub Completely",
    Func = function()
        IsUnloaded = true
        
        if MobileToggle then
            MobileToggle:Destroy()
        end
        
        if SafePlatform then
            SafePlatform:Destroy()
        end
        
        for _, connection in ipairs(Connections) do
            if connection then
                connection:Disconnect()
            end
        end
        
        for _, obj in pairs(ItemESPObjects) do
            pcall(function()
                obj:Destroy()
            end)
        end
        
        for _, obj in pairs(HandESPObjects) do
            pcall(function()
                obj:Destroy()
            end)
        end
        
        for _, obj in pairs(GhostESPObjects) do
            pcall(function()
                obj:Destroy()
            end)
        end
        
        Lighting.Ambient = OriginalAmbient
        Lighting.OutdoorAmbient = OriginalOutdoorAmbient
        Lighting.GlobalShadows = true
        
        Window:Unload()
        
        task.spawn(function()
            if Player.Character then
                local Humanoid = Player.Character:FindFirstChild("Humanoid")
                if Humanoid then
                    Humanoid.WalkSpeed = 16
                end
            end
        end)
    end
})

SettingsGroup:AddButton({
    Text = "Load Infinite Yield",
    Func = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
    end
})

SettingsGroup:AddLabel("Menu Hide/Show is hardcoded to: RightShift")
SettingsGroup:AddLabel("Mobile: Use the draggable \"HUB\" button")

local toggleConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if IsUnloaded then
        toggleConnection:Disconnect()
        return
    end
    
    if not gameProcessed and input.KeyCode == Enum.KeyCode.RightShift then
        Window:Toggle()
    end
end)
table.insert(Connections, toggleConnection)

Window:SetWatermark("DemonologyHub Official Release V1.6 - Made By Killerjeremy07")
Window:Load()
