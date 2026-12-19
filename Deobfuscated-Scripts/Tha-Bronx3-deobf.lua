local Notify = loadstring(game:HttpGet("https://raw.githubusercontent.com/voidrzn/Notify-libary/refs/heads/main/Custom%20notifications"))()
local ObsidianLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/Library.lua"))()
local ThemeManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/main/addons/SaveManager.lua"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage= game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

local Window = ObsidianLibrary:CreateWindow({
    Title = "Axion ",
    Footer = "Free",
    Icon = "heart",
    NotifySide = "Left",
    ShowCustomCursor = true,
    Credits = {
        { Name = "Voidrzn" },
        { Name = "Thanks for vyylora for bypasser" },
        { Name = "and thank you for helping us <3" },
    },
})

local MainTab = Window:AddTab({ Title = "Main", Icon = "star" })
local BypassTab = Window:AddTab({ Title = "Bypasses", Icon = "shield" })
local AutoFarmTab = Window:AddTab({ Title = "AutoFarm", Icon = "tractor" })
local CombatTab = Window:AddTab({ Title = "Combat", Icon = "swords" })
local UISettingsTab= Window:AddTab({ Title = "UI Settings", Icon = "settings"})

local Toggles = ObsidianLibrary.Toggles
local Options = ObsidianLibrary.Options

local ESPBox = MainTab:AddLeftGroupbox("ESP")
local HitboxBox = MainTab:AddLeftGroupbox("Hitbox Expander")
local TeleportBox = MainTab:AddLeftGroupbox("Teleport")
local GunModsBox = MainTab:AddRightGroupbox("Gun Mods")
local GunDupeBox = MainTab:AddRightGroupbox("Gun Dupe")
local MenuBox = MainTab:AddRightGroupbox("Menu")
local DevsBox = MainTab:AddRightGroupbox("Developers")

DevsBox:AddLabel("Voidrzn")
DevsBox:AddLabel("Thanks for vyylora for bypasser")
DevsBox:AddLabel("and thank you for helping us <3")

MenuBox:AddButton("Unload", function()
    print("Unloaded!")
    Window:Destroy()
end)

local espConnections = {}
local espObjects = {}

local function createESP(player)
    if player == LocalPlayer then return end
    local function setupCharacter(character)
        if espObjects[player] then
            for _, obj in pairs(espObjects[player]) do
                if obj.Remove then
                    obj:Remove()
                elseif obj.Destroy then
                    obj:Destroy()
                end
            end
        end
        espObjects[player] = {}

        local boxHighlight = Instance.new("Highlight")
        boxHighlight.FillTransparency = 1
        boxHighlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        boxHighlight.Parent = character
        table.insert(espObjects[player], boxHighlight)

        local billboardGui = Instance.new("BillboardGui")
        billboardGui.Name = "PlayerESP"
        billboardGui.AlwaysOnTop = true
        billboardGui.StudsOffset = Vector3.new(0, 3, 0)
        billboardGui.Size = UDim2.new(0, 200, 0, 50)
        billboardGui.Parent = character:FindFirstChild("Head") or character

        local nameLabel = Instance.new("TextLabel")
        nameLabel.Name = "DistanceHoldingESP"
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextSize = 14
        nameLabel.RichText = true
        nameLabel.TextStrokeTransparency = 0
        nameLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
        nameLabel.TextColor3 = Color3.new(1, 1, 1)
        nameLabel.Font = Enum.Font.Gotham
        nameLabel.Size = UDim2.new(1, 0, 1, 0)
        nameLabel.Parent = billboardGui
        table.insert(espObjects[player], billboardGui)

        local tracer = Drawing.new("Line")
        tracer.Thickness = 1
        tracer.Color = Color3.fromRGB(255, 255, 255)
        tracer.Transparency = 1
        table.insert(espObjects[player], tracer)

        local conn
        conn = RunService.Heartbeat:Connect(function()
            local char = player.Character
            if not char or not char:IsDescendantOf(workspace) then
                conn:Disconnect()
                return
            end

            local humanoid = char:FindFirstChildOfClass("Humanoid")
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

            if not humanoid or not hrp or not myHRP then return end

            local hp = math.floor(humanoid.Health)
            local maxHp = math.floor(humanoid.MaxHealth)
            local dist = math.floor((hrp.Position - myHRP.Position).Magnitude)
            local hpColor = Color3.new(1 - hp / maxHp, hp / maxHp, 0)

            nameLabel.Text = string.format(
                '<b>%s</b> <font color="#%02x%02x%02x">HP: %d/%d</font> | %dm',
                player.Name,
                math.floor(hpColor.R * 255),
                math.floor(hpColor.G * 255),
                0,
                hp,
                maxHp,
                dist
            )

            local camera = workspace.CurrentCamera
            local screenPos, onScreen = camera:WorldToViewportPoint(hrp.Position)
            if onScreen and Toggles.ESPTracers and Toggles.ESPTracers.Value then
                tracer.From = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y)
                tracer.To = Vector2.new(screenPos.X, screenPos.Y)
                tracer.Visible = true
            else
                tracer.Visible = false
            end

            boxHighlight.Enabled = Toggles.ESPBox and Toggles.ESPBox.Value or false
            nameLabel.Enabled = Toggles.ESPEnabled and Toggles.ESPEnabled.Value or false
        end)
        table.insert(espConnections, conn)
    end

    if player.Character then
        setupCharacter(player.Character)
    end
    local charConn = player.CharacterAdded:Connect(setupCharacter)
    table.insert(espConnections, charConn)
end

ESPBox:AddToggle("ESPEnabled", {
    Text = "Player ESP",
    Default = false,
    Callback = function(value)
        if value then
            for _, p in pairs(Players:GetPlayers()) do
                createESP(p)
            end
            Players.PlayerAdded:Connect(createESP)
        else
            for _, conn in pairs(espConnections) do
                conn:Disconnect()
            end
            espConnections = {}
            for _, objs in pairs(espObjects) do
                for _, obj in pairs(objs) do
                    if obj.Remove then
                        obj:Remove()
                    elseif obj.Destroy then
                        obj:Destroy()
                    end
                end
            end
            espObjects = {}
        end
    end
})

ESPBox:AddToggle("ESPBox", { Text = "Box ESP", Default = false })
ESPBox:AddToggle("ESPTracers", { Text = "Tracers", Default = false })

local hitboxConnections = {}
local hitboxParts = {}

HitboxBox:AddToggle("HitboxEnabled", {
    Text = "Hitbox Expander",
    Default = false,
    Callback = function(value)
        if value then
            local function expandHitboxes(character)
                local hrp = character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                local part = Instance.new("Part")
                part.Name = "HitboxPart"
                part.Size = getgenv().HitboxSize or Vector3.new(6, 6, 6)
                part.Color = getgenv().HitboxColor or Color3.fromRGB(255, 0, 0)
                part.Material = Enum.Material.SmoothPlastic
                part.Transparency = 0.5
                part.CanCollide = false
                part.Anchored = false
                part.Parent = character
                table.insert(hitboxParts, part)

                local weld = Instance.new("WeldConstraint")
                weld.Part0 = hrp
                weld.Part1 = part
                weld.Parent = hrp
            end

            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    expandHitboxes(p.Character)
                end
                p.CharacterAdded:Connect(function(char)
                    task.wait(0.5)
                    expandHitboxes(char)
                end)
            end
        else
            for _, part in pairs(hitboxParts) do
                if part and part.Parent then
                    part:Destroy()
                end
            end
            hitboxParts = {}
        end
    end
})

HitboxBox:AddSlider("HitboxSize", {
    Text = "Hitbox Size",
    Min = 1,
    Max = 20,
    Default = 6,
    Callback = function(v)
        getgenv().HitboxSize = Vector3.new(v, v, v)
    end
})

HitboxBox:AddColorPicker("HitboxColor", {
    Text = "Hitbox Color",
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(c)
        getgenv().HitboxColor = c
    end
})

local teleportTarget = nil
local teleportThread = nil

TeleportBox:AddDropdown("PlayerTeleportSelector", {
    Text = "Select Player",
    Values = {},
    Default = "",
    Callback = function(v)
        teleportTarget = v
    end,
})

local function refreshPlayerList()
    local names = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            table.insert(names, p.Name)
        end
    end
    Options.PlayerTeleportSelector:SetValues(names)
end

refreshPlayerList()
Players.PlayerAdded:Connect(refreshPlayerList)
Players.PlayerRemoving:Connect(refreshPlayerList)

TeleportBox:AddToggle("TeleportEnabled", {
    Text = "Teleport to Player",
    Default = false,
    Callback = function(value)
        if teleportThread then
            task.cancel(teleportThread)
            teleportThread = nil
        end
        if value then
            teleportThread = task.spawn(function()
                while Toggles.TeleportEnabled.Value do
                    local target = Players:FindFirstChild(teleportTarget)
                    if target and target.Character then
                        local hrp = target.Character:FindFirstChild("HumanoidRootPart")
                        local myChar = LocalPlayer.Character
                        local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
                        if hrp and myHRP then
                            myHRP.CFrame = hrp.CFrame * CFrame.new(0, 0, -3)
                        end
                    end
                    task.wait(0.1)
                end
            end)
        end
    end
})

TeleportBox:AddToggle("SpectateEnabled", {
    Text = "Spectate Player",
    Default = false,
    Callback = function(value)
        local camera = workspace.CurrentCamera
        if value then
            local target = Players:FindFirstChild(teleportTarget)
            if target and target.Character then
                local humanoid = target.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    camera.CameraSubject = humanoid
                end
            end
        else
            local myHumanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if myHumanoid then
                camera.CameraSubject = myHumanoid
            end
        end
    end
})

local GameBypassBox = BypassTab:AddLeftGroupbox("Game Bypasses")
local PlayerMovBox = BypassTab:AddRightGroupbox("Player Movement")

GameBypassBox:AddToggle("AntiFallToggle", {
    Text = "Anti-Fall Damage",
    Default = false,
    Callback = function(value)
        task.spawn(function()
            task.wait()
            local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
            local script = char:FindFirstChild("FallDamageRagdoll")
            if script then
                script.Disabled = value
            end
        end)
    end
})

GameBypassBox:AddToggle("AntiHungerToggle", {
    Text = "Anti-Hunger",
    Default = false,
    Callback = function(value)
        task.spawn(function()
            local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
            if playerGui then
                local frame = playerGui:FindFirstChild("Hunger")
                if frame then
                    local s = frame:FindFirstChild("HungerBarScript")
                    if s then
                        s.Disabled = value
                    end
                end
            end
        end)
    end
})

GameBypassBox:AddToggle("AntiSleepToggle", {
    Text = "Anti-Sleep",
    Default = false,
    Callback = function(value)
        task.spawn(function()
            task.wait()
        end)
    end
})

local noClipConn = nil
GameBypassBox:AddToggle("NoclipToggle", {
    Text = "No-Clip",
    Default = false,
    Callback = function(value)
        if noClipConn then
            noClipConn:Disconnect(); noClipConn = nil
        end
        if value then
            noClipConn = RunService.Stepped:Connect(function()
                local char = LocalPlayer.Character
                if not char then return end
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end)
        else
            local char = LocalPlayer.Character
            if char then
                for _, part in ipairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = true
                    end
                end
            end
        end
    end
})

GameBypassBox:AddToggle("InfJumpToggle", {
    Text = "Infinite Jump",
    Default = false,
    Callback = function(value)
        getgenv().InfJump = value
        if value then
            local conn
            conn = game:GetService("UserInputService").JumpRequest:Connect(function()
                if not Toggles.InfJumpToggle.Value then
                    conn:Disconnect(); return
                end
                local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        end
    end
})

local walkSpeedConn = nil
PlayerMovBox:AddToggle("WalkSpeedToggle", {
    Text = "Walk Speed",
    Default = false,
    Callback = function(value)
        if walkSpeedConn then
            walkSpeedConn:Disconnect(); walkSpeedConn = nil
        end
        local function applySpeed(char)
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.WalkSpeed = value and (Options.WalkSpeedSlider and Options.WalkSpeedSlider.Value or 16) or 16
            end
        end
        if value then
            local char = LocalPlayer.Character
            if char then applySpeed(char) end
            walkSpeedConn = LocalPlayer.CharacterAdded:Connect(function(c)
                task.wait(0.1)
                applySpeed(c)
            end)
        else
            local char = LocalPlayer.Character
            if char then
                local h = char:FindFirstChildOfClass("Humanoid")
                if h then h.WalkSpeed = 16 end
            end
        end
    end
})

PlayerMovBox:AddSlider("WalkSpeedSlider", {
    Text = "Speed Value",
    Min = 16,
    Max = 200,
    Default = 50,
    Callback = function(v)
        if Toggles.WalkSpeedToggle.Value then
            local char = LocalPlayer.Character
            local h = char and char:FindFirstChildOfClass("Humanoid")
            if h then h.WalkSpeed = v end
        end
    end
})

GameBypassBox:AddToggle("FullbrightToggle", {
    Text = "Fullbright",
    Default = false,
    Callback = function(value)
        local lighting = game:GetService("Lighting")
        if value then
            lighting.Brightness = 2
            lighting.OutdoorAmbient = Color3.new(1, 1, 1)
            lighting.Ambient = Color3.new(1, 1, 1)
        else
            lighting.Brightness = 1
            lighting.OutdoorAmbient = Color3.new(0.5, 0.5, 0.5)
            lighting.Ambient = Color3.new(0, 0, 0)
        end
    end
})

local ConstructBox = AutoFarmTab:AddLeftGroupbox("ConstructionFarm")
local InfMoneyBox = AutoFarmTab:AddLeftGroupbox("Inf Money")
local ATMBox = AutoFarmTab:AddRightGroupbox("ATM")
local IceFruitBox = AutoFarmTab:AddRightGroupbox("IceFruit Sell")

local constructThread = nil
ConstructBox:AddToggle("ConstructionFarm", {
    Text = "Construction Farm",
    Default = false,
    Callback = function(value)
        if constructThread then
            task.cancel(constructThread); constructThread = nil
        end
        if not value then return end
        constructThread = task.spawn(function()
            while Toggles.ConstructionFarm.Value do
                local stuff = workspace:FindFirstChild("ConstructionStuff")
                if stuff then
                    local prompt = stuff:FindFirstChildOfClass("ProximityPrompt")
                    if prompt then
                        prompt.HoldDuration = 0
                        prompt.Enabled = true
                        fireproximityprompt(prompt)
                        task.wait(0.5)
                    end
                    for _, name in ipairs({"Wall1 Prompt3","Wall2 Prompt","Wall3 Prompt","Wall4 Prompt2"}) do
                        local wallPrompt = stuff:FindFirstChild(name)
                        if wallPrompt then
                            local p = wallPrompt:FindFirstChildOfClass("ProximityPrompt")
                            if p then
                                p.HoldDuration = 0
                                fireproximityprompt(p)
                                task.wait(0.5)
                            end
                        end
                    end
                    local quitPrompt = stuff:FindFirstChild("Quit Job")
                    if quitPrompt then
                        local p = quitPrompt:FindFirstChildOfClass("ProximityPrompt")
                        if p then
                            p.HoldDuration = 0
                            stuff:SetPrimaryPartCFrame(CFrame.new(Vector3.new(0, 0, 0)))
                            fireproximityprompt(p)
                        end
                    end
                end
                task.wait(1)
            end
        end)
    end
})

local studioThread = nil
InfMoneyBox:AddToggle("StudioAutoFarm", {
    Text = "Studio AutoFarm",
    Default = false,
    Callback = function(value)
        if studioThread then
            task.cancel(studioThread); studioThread = nil
        end
        if not value then return end
        studioThread = task.spawn(function()
            while Toggles.StudioAutoFarm.Value do
                local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local hrp = char:WaitForChild("HumanoidRootPart")
                for _, name in ipairs({"StudioPay","StudioPay1","StudioPay2","StudioPay3"}) do
                    local payNode = workspace:FindFirstChild(name)
                    if payNode then
                        hrp.CFrame = payNode.CFrame
                        task.wait(0.5)
                        local money = payNode:FindFirstChild("Money")
                        if money then
                            for _, prompt in ipairs(payNode:GetDescendants()) do
                                if prompt:IsA("ProximityPrompt") and prompt:FindFirstChild("StudioMoney1") then
                                    local ok, err = pcall(fireproximityprompt, prompt)
                                end
                            end
                        end
                    end
                    task.wait(0.3)
                end
                local found = false
                for _, name in ipairs({"StudioPay","StudioPay1","StudioPay2","StudioPay3"}) do
                    if workspace:FindFirstChild(name) then found = true; break end
                end
                if not found then
                    Notify({
                        Title = "No Money Found",
                        Description = "No money left, try again later.",
                        Time = 5,
                    })
                end
                task.wait(1)
            end
        end)
    end
})

local promptFarmThread = nil
local promptFarmConn = nil
InfMoneyBox:AddToggle("PromptFarm", {
    Text = "Auto-Interact All Prompts",
    Default = false,
    Callback = function(value)
        if prompts then
            task.cancel(prompts); prompts = nil
        end
        if prompts then
            prompts:Disconnect(); prompts = nil
        end
        if not value then return end
        local function farmPrompt(prompt)
            if prompt:IsA("ProximityPrompt") then
                prompt.HoldDuration = 0
                prompt.MaxActivationDistance = 999
                pcall(fireproximityprompt, prompt)
            end
        end
        prompts = task.spawn(function()
            while Toggles.PromptFarm.Value do
                for _, obj in ipairs(workspace:GetDescendants()) do
                    farmPrompt(obj)
                    task.wait()
                end
                task.wait(0.5)
            end
        end)
        promptFarmConn = workspace.DescendantAdded:Connect(function(obj)
            if Toggles.PromptFarm.Value then
                farmPrompt(obj)
            end
        end)
    end
})

ATMBox:AddButton("Auto Withdraw $90K", function()
    task.spawn(function()
        ReplicatedStorage:WaitForChild("BankAction"):FireServer("with", 90000)
        Notify({
            Title = "Auto Withdraw",
            Description = "Withdrew $90K automatically",
            Time = 4,
        })
    end)
end)

ATMBox:AddButton("Drop $10K", function()
    task.spawn(function()
        ReplicatedStorage:WaitForChild("BankProcessRemote"):InvokeServer("Drop", 10000)
        Notify({
            Title = "Money Drop",
            Description = "Dropped $10K",
            Time = 4,
        })
    end)
end)

ATMBox:AddButton("Deposit $30K", function()
    task.spawn(function()
        ReplicatedStorage:WaitForChild("BankAction"):FireServer("depo", 30000)
    end)
end)

ATMBox:AddTextbox("CustomWithdraw", {
    Text = "Withdraw amount",
    Default = "",
    Callback = function(text)
        local amount = tonumber(text)
        if amount then
            ReplicatedStorage:WaitForChild("BankAction"):FireServer("with", amount)
        else
            print("Invalid input for withdrawal.")
        end
    end
})

ATMBox:AddTextbox("CustomDeposit", {
    Text = "Deposit amount",
    Default = "",
    Callback = function(text)
        local amount = tonumber(text)
        if amount then
            ReplicatedStorage:WaitForChild("BankAction"):FireServer("depo", amount)
        else
            print("Invalid input for deposit.")
        end
    end
})

local iceFruitThread = nil
IceFruitBox:AddToggle("IceFruitSell", {
    Text = "Auto Sell Ice Fruit",
    Default = false,
    Callback = function(value)
        if iceFruitThread then
            task.cancel(iceFruitThread); iceFruitThread = nil
        end
        if not value then return end
        iceFruitThread = task.spawn(function()
            while Toggles.IceFruitSell.Value do
                local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local hrp = char:WaitForChild("HumanoidRootPart")
                hrp.CFrame = CFrame.new(Vector3.new(0, 0, 0))
                task.wait(0.5)
                for _, itemName in ipairs({"FijiWater","FreshWater","Ice-Fruit Cupz","Ice-Fruit Bag"}) do
                    local ok, err = pcall(function()
                        ReplicatedStorage:WaitForChild("ExoticShopRemote"):InvokeServer(itemName)
                    end)
                    task.wait(0.3)
                end
                for _, obj in ipairs(workspace:GetDescendants()) do
                    if obj.Name == "IceFruit Sell" then
                        local prompt = obj:FindFirstChildWhichIsA("ProximityPrompt")
                        if prompt then
                            prompt.HoldDuration = 0
                            prompt.Enabled = true
                            fireproximityprompt(prompt)
                        end
                    end
                end
                task.wait(1)
            end
        end)
    end
})

local GUNSBox = CombatTab:AddLeftGroupbox("GUNS")
local CarBox = CombatTab:AddRightGroupbox("Car Bypasses")

CarBox:AddButton("Steal Nearest Car", function()
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local civCars = workspace:FindFirstChild("CivCars")
    if not civCars then
        warn("CivCars folder not found!")
        return
    end

    local closestCar, closestDist = nil, math.huge
    for _, car in ipairs(civCars:GetChildren()) do
        if car:IsA("Model") then
            local seat = car:FindFirstChild("DriveSeat") or car:FindFirstChildWhichIsA("VehicleSeat")
            if seat and not seat.Occupant then
                local dist = (seat.Position - hrp.Position).Magnitude
                if dist < closestDist then
                    closestDist = dist
                    closestCar = car
                end
            end
        end
    end

    if not closestCar then
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "No Car Found",
            Text = " Could not find any empty car nearby!",
            Duration = 4,
        })
        return
    end

    local primaryPart = closestCar.PrimaryPart or closestCar:FindFirstChildWhichIsA("BasePart")
    if not primaryPart then
        warn("Car has no usable PrimaryPart!")
        return
    end

    local offset = primaryPart:GetExtentsSize()
    local spawnPos = hrp.Position + hrp.CFrame.LookVector * 5
    closestCar:SetPrimaryPartCFrame(CFrame.new(spawnPos + Vector3.new(0, offset.Y / 2, 0)))
    task.wait(0.5)

    local seat = closestCar:FindFirstChild("DriveSeat") or closestCar:FindFirstChildWhichIsA("VehicleSeat")
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid and seat then
        humanoid:Sit(seat)
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Car Stolen",
            Text = " Nearest empty car has been stolen!",
            Duration = 4,
        })
    end
end)

CarBox:AddButton("Unlock All Cars", function()
    local civCars = workspace:FindFirstChild("CivCars")
    if not civCars then
        warn("No CivCars found in workspace!")
        return
    end
    for _, car in ipairs(civCars:GetChildren()) do
        if car:IsA("Model") then
            local seat = car:FindFirstChild("DriveSeat")
            if seat then
                seat.Disabled = false
            end
        end
    end
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Car Unlocker",
        Text = " All cars have been unlocked!",
        Duration = 4,
    })
end)

CarBox:AddButton("Damage All Cars", function()
    local char = LocalPlayer.Character
    local tool = char and char:FindFirstChildWhichIsA("Tool")
    if not tool then
        Notify({
            Title = "Car Damager",
            Description = "You need to equip a tool to make it work",
            Time = 4
        })
        return
    end
    for _, car in ipairs(workspace:WaitForChild("CivCars"):GetChildren()) do
        local hl = Instance.new("Highlight")
        hl.FillColor = Color3.fromRGB(255, 0, 0)
        hl.OutlineColor = Color3.fromRGB(255, 0, 0)
        hl.Parent = car
        game:GetService("Debris"):AddItem(hl, 1)
        pcall(function()
            ReplicatedStorage:FindFirstChild("InflictCar"):InvokeServer("damage", car)
        end)
    end
end)

CarBox:AddButton("Teleport to Owned Car", function()
    local char = LocalPlayer.Character
    local hrp = char and char:WaitForChild("HumanoidRootPart")
    if not hrp then return end
    local civCars = workspace:FindFirstChild("CivCars")
    if not civCars then warn("CivCars folder not found!"); return end

    for _, car in ipairs(civCars:GetChildren()) do
        local ownerTag = car:FindFirstChild("Owner")
        if ownerTag and ownerTag:IsA("StringValue") and ownerTag.Value == LocalPlayer.Name then
            hrp.CFrame = car:GetModelCFrame() + Vector3.new(0, 3, 0)
            return
        end
    end
    warn("No owned car found!")
end)

ThemeManager:SetLibrary(ObsidianLibrary)
SaveManager:SetLibrary(ObsidianLibrary)
ThemeManager:ApplyToTab(UISettingsTab)
SaveManager:ApplyToTab(UISettingsTab)
SaveManager:LoadAutoloadConfig()

local KeybindFrame = LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("KeybindFrame")
if KeybindFrame then
    KeybindFrame.Visible = true
end
