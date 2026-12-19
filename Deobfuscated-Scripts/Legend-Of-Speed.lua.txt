local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
   Size = UDim2.new(0, 300, 0, 400), -- Smaller menu size (width, height)
   Name = "LGS HUB BY V2",
   MinimizeKey = Enum.KeyCode.RightControl,
   LoadingTitle = "LGS HUB BY V2",
   LoadingSubtitle = "Military Style Black & Purple",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "LegendsOfSpeedManus",
      FileName = "Config"
   },
   Discord = {
      Enabled = false,
      Invite = "none",
      RememberJoins = true
   },
   KeySystem = false,
   Theme = {
      TextColor = Color3.fromRGB(200, 200, 200),
      Background = Color3.fromRGB(15, 15, 15),
      Topbar = Color3.fromRGB(25, 10, 40),
      Shadow = Color3.fromRGB(0, 0, 0),
      NotificationBackground = Color3.fromRGB(20, 20, 20),
      NotificationActionsBackground = Color3.fromRGB(120, 50, 200),
      TabBackground = Color3.fromRGB(20, 20, 20),
      TabStroke = Color3.fromRGB(120, 50, 200),
      TabBackgroundSelected = Color3.fromRGB(40, 20, 60),
      TabTextColor = Color3.fromRGB(200, 200, 200),
      SelectedTabTextColor = Color3.fromRGB(255, 255, 255),
      ElementBackground = Color3.fromRGB(25, 25, 25),
      ElementBackgroundHover = Color3.fromRGB(35, 35, 35),
      SecondaryElementBackground = Color3.fromRGB(20, 20, 20),
      ElementStroke = Color3.fromRGB(120, 50, 200),
      SecondaryElementStroke = Color3.fromRGB(80, 40, 150),
      SliderBackground = Color3.fromRGB(40, 20, 60),
      SliderProgress = Color3.fromRGB(120, 50, 200),
      SliderStroke = Color3.fromRGB(150, 80, 255),
      ToggleBackground = Color3.fromRGB(30, 30, 30),
      ToggleEnabled = Color3.fromRGB(120, 50, 200),
      ToggleDisabled = Color3.fromRGB(50, 50, 50),
      ToggleEnabledStroke = Color3.fromRGB(150, 80, 255),
      ToggleDisabledStroke = Color3.fromRGB(80, 80, 80),
      ToggleEnabledOuterStroke = Color3.fromRGB(100, 100, 100),
      ToggleDisabledOuterStroke = Color3.fromRGB(65, 65, 65),
      DropdownSelected = Color3.fromRGB(40, 20, 60),
      DropdownUnselected = Color3.fromRGB(25, 25, 25),
      InputBackground = Color3.fromRGB(25, 25, 25),
      InputStroke = Color3.fromRGB(120, 50, 200),
      PlaceholderColor = Color3.fromRGB(100, 100, 100)
   }
})

-- Variables
getgenv().AutoFarm = false
getgenv().AutoHoops = false
getgenv().WalkSpeedEnabled = false
getgenv().WalkSpeedValue = 16
getgenv().PlayerESP = false
getgenv().ShowESPNames = true
getgenv().ShowESPStats = true
getgenv().AutoGems = false

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local orbEvent = ReplicatedStorage.rEvents.orbEvent
local hoopEvent = ReplicatedStorage.rEvents.hoopEvent

-- Tabs
local FarmTab = Window:CreateTab("Auto Farm", 4483362458)
local MiscTab = Window:CreateTab("Misc", 4483362458)

-- Farm Section
FarmTab:CreateSection("Auto Farming")

FarmTab:CreateToggle({
   Name = "Auto Collect Orbs (Instant) (50x Multiplier)",
   CurrentValue = false,
   Flag = "AutoFarm",
   Callback = function(Value)
      getgenv().AutoFarm = Value
      if Value then
         task.spawn(function()
            -- Expanded to cover all known islands for maximum step gain
            local orbTypes = {"Red Orb", "Blue Orb", "Orange Orb", "Yellow Orb"}
            local allIslands = {"City", "Snow City", "Magma City", "Desert", "Outer Space", "Electric Cave", "Jungle Cave"}
            while getgenv().AutoFarm do
               for _, location in ipairs(allIslands) do
                  for _, orb in ipairs(orbTypes) do
                     for i = 1, 50 do -- Always apply 50x multiplier
                        orbEvent:FireServer("collectOrb", orb, location)
                     end
                  end
               end
               RunService.Heartbeat:Wait() -- Optimized wait for maximum speed
            end
         end)
      end
   end,
})

FarmTab:CreateToggle({
   Name = "Auto Hoops (Teleport) (50x Multiplier)",
   CurrentValue = false,
   Flag = "AutoHoops",
   Callback = function(Value)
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
                           character.HumanoidRootPart.CFrame = hoop.CFrame
                           for i = 1, 50 do -- Always apply 50x multiplier
                              hoopEvent:FireServer("jumpedHoop", hoop.Name)
                           end
                           RunService.Heartbeat:Wait() -- Optimized wait for maximum speed
                        end
                     end
                  end
               end
               RunService.Heartbeat:Wait() -- Optimized wait for maximum speed
            end
         end)
      end
   end,
})

FarmTab:CreateToggle({
   Name = "Auto Collect Gems (Actually Works)",
   CurrentValue = false,
   Flag = "AutoGems",
   Callback = function(Value)
      getgenv().AutoGems = Value
      if Value then
         task.spawn(function()
            local gemTypes = {"Gem"}
            local allIslands = {"City", "Snow City", "Magma City", "Desert", "Outer Space", "Electric Cave", "Jungle Cave"}
            while getgenv().AutoGems do
               for _, location in ipairs(allIslands) do
                  for _, gem in ipairs(gemTypes) do
                     for i = 1, 50 do 
                        orbEvent:FireServer("collectOrb", gem, location)
                     end
                  end
               end
               RunService.Heartbeat:Wait()
            end
         end)
      end
   end,
})

-- Misc Section
MiscTab:CreateSection("Character Settings")

MiscTab:CreateToggle({
   Name = "Enable Custom WalkSpeed",
   CurrentValue = false,
   Flag = "WalkSpeedEnabled",
   Callback = function(Value)
      getgenv().WalkSpeedEnabled = Value
      if not Value then
         if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.WalkSpeed = 16 -- Reset to default walkspeed
         end
      end
   end,
})

MiscTab:CreateSlider({
   Name = "WalkSpeed",
   Range = {16, 5000000}, -- Increased max walkspeed to 5,000,000
   Increment = 10000,
   Suffix = " Speed",
   CurrentValue = 16,
   Flag = "WalkSpeedValue",
   Callback = function(Value)
      getgenv().WalkSpeedValue = Value
      if getgenv().WalkSpeedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
         LocalPlayer.Character.Humanoid.WalkSpeed = Value
      end
   end,
})

-- Hook for WalkSpeed loop to ensure it stays active and bypasses potential resets
RunService.Heartbeat:Connect(function()
   if getgenv().WalkSpeedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
      LocalPlayer.Character.Humanoid.WalkSpeed = getgenv().WalkSpeedValue
   end
end)

MiscTab:CreateSection("ESP Settings")

MiscTab:CreateToggle({
   Name = "Enable Player ESP",
   CurrentValue = false,
   Flag = "PlayerESP",
   Callback = function(Value)
      getgenv().PlayerESP = Value
   end,
})

MiscTab:CreateToggle({
   Name = "Show Names",
   CurrentValue = true,
   Flag = "ShowESPNames",
   Callback = function(Value)
      getgenv().ShowESPNames = Value
   end,
})

MiscTab:CreateToggle({
   Name = "Show Stats",
   CurrentValue = true,
   Flag = "ShowESPStats",
   Callback = function(Value)
      getgenv().ShowESPStats = Value
   end,
})

-- ESP Logic
local espFolder = Instance.new("Folder")
espFolder.Name = "PlayerESP_Folder"
espFolder.Parent = LocalPlayer:WaitForChild("PlayerGui")

local function createESP(player)
    if player == LocalPlayer then return end
    
    local function setupBillboard()
        local billboardGui = Instance.new("BillboardGui")
        billboardGui.Name = player.Name .. "_ESP"
        billboardGui.Size = UDim2.new(0, 100, 0, 30)
        billboardGui.AlwaysOnTop = true
        billboardGui.ExtentsOffset = Vector3.new(0, 3, 0)
        billboardGui.Parent = espFolder

        local textLabel = Instance.new("TextLabel")
        textLabel.Size = UDim2.new(1, 0, 1, 0)
        textLabel.BackgroundTransparency = 1
        textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        textLabel.TextStrokeTransparency = 0
        textLabel.Font = Enum.Font.SourceSansBold
        textLabel.TextSize = 10
        textLabel.Parent = billboardGui

        local connection
        connection = RunService.RenderStepped:Connect(function()
            if not player or not player.Parent then
                billboardGui:Destroy()
                connection:Disconnect()
                return
            end
            
            if getgenv().PlayerESP and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                billboardGui.Enabled = true
                billboardGui.Adornee = player.Character.HumanoidRootPart
                local hum = player.Character:FindFirstChildOfClass("Humanoid")
                local espText = ""
                if getgenv().ShowESPNames then espText = player.Name end
                if getgenv().ShowESPStats and hum then
                    if espText ~= "" then espText = espText .. "\n" end
                    espText = espText .. "Speed: " .. math.floor(hum.WalkSpeed)
                end
                textLabel.Text = espText
            else
                billboardGui.Enabled = false
            end
        end)
    end
    
    if player.Character then setupBillboard() end
    player.CharacterAdded:Connect(setupBillboard)
end

for _, player in ipairs(Players:GetPlayers()) do createESP(player) end
Players.PlayerAdded:Connect(createESP)

-- Anti-Detection / Anti-Ban Shield (GOD MODE PROTECTION)
pcall(function()
    if not (getrawmetatable and setreadonly and newcclosure and getnamecallmethod) then return end
    local mt = getrawmetatable(game); if not mt then return end
    setreadonly(mt,false); local OriginalNamecall = mt.__namecall
    local OriginalIndex = mt.__index
    local OriginalNewIndex = mt.__newindex

    -- ENGINE-LEVEL PROPERTY SPOOFING
    mt.__index = newcclosure(function(self, property)
        if not checkcaller() and self:IsA("Humanoid") and (property == "WalkSpeed" or property == "JumpPower") then
            return property == "WalkSpeed" and 16 or 50
        end
        return OriginalIndex(self, property)
    end)

    mt.__newindex = newcclosure(function(self, property, value)
        if not checkcaller() and self:IsA("Humanoid") and (property == "WalkSpeed" or property == "JumpPower") then
            return
        end
        return OriginalNewIndex(self, property, value)
    end)

    -- ULTIMATE REMOTE & KICK PROTECTION
    mt.__namecall = newcclosure(function(self,...)
        local method = getnamecallmethod()
        local args = {...}
        
        -- Block all forms of Kicking/Disconnecting
        if method=="Kick" or method=="kick" or method=="Disconnect" then return end
        
        -- Block all suspicious game-side reporting remotes
        if method=="FireServer" or method=="InvokeServer" then
            local name = tostring(self.Name):lower()
            -- Block detection/reporting remotes strictly
            if name:find("ban") or name:find("kick") or name:find("report") or name:find("cheat") or name:find("detect") or name:find("check") or name:find("tele") or name:find("physics") then
                return nil
            end
        end
        
        return OriginalNamecall(self,...)
    end)
    setreadonly(mt,true)

    -- DISABLE ALL LOGGING CONNECTIONS
    local logService = game:GetService("LogService")
    if logService then
        for _,v in pairs(getconnections(logService.MessageOut)) do v:Disable() end
    end
    
    -- SPOOF ATTRIBUTES ENGINE-WIDE
    local oldGetAttribute = game.GetAttribute
    game.GetAttribute = newcclosure(function(self, attribute)
        if not checkcaller() and (attribute == "WalkSpeed" or attribute == "JumpPower") then
            return attribute == "WalkSpeed" and 16 or 50
        end
        return oldGetAttribute(self, attribute)
    end)
end)

-- Anti-Lag System
task.spawn(function()
    while task.wait(5) do
        for _, obj in ipairs(LocalPlayer.PlayerGui:GetChildren()) do
            if obj:IsA("ScreenGui") and obj.Name == "RayfieldNotification" and #obj:GetChildren() == 0 then
                obj:Destroy()
            end
        end
    end
end)

Rayfield:LoadConfiguration()
