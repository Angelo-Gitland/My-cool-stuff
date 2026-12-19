-- This file was formatted and cleaned using SigmaBot gg/Zame2JAGDr | Stylua

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew", true))()
local Window = Library.CreateWindow(Library, "Mine a Mountain")
local Weight = 0

Window.AddBox(Window, {
    ["text"] = "Weight Minimum (Find)",
    ["flag"] = "box",
    ["value"] = "Set Value",
    ["callback"] = function(input)
        Weight = tonumber(input) or 0
    end
})

Window.AddButton(Window, {
    ["text"] = "Find Best Cash",
    ["flag"] = "button",
    ["callback"] = function()
        local player = game:GetService("Players").LocalPlayer
        local character = player.Character
        local rootPart = character and character:FindFirstChild("HumanoidRootPart")
        if not rootPart then return end

        local targetPrompt = nil
        local maxCash = -math.huge
        local minWeight = math.huge

        for _, crystal in pairs(workspace.Things.Crystals:GetDescendants()) do
            if crystal:IsA("ProximityPrompt") then
                local part = crystal.Parent
                if part:IsA("BasePart") then
                    local pWeight = part:GetAttribute("WeightKg")
                    local pValue = part:GetAttribute("Value")
                    if pWeight and pValue and pWeight <= Weight then
                        if pValue > maxCash or (pValue == maxCash and pWeight < minWeight) then
                            maxCash = pValue
                            minWeight = pWeight
                            targetPrompt = crystal
                        end
                    end
                end
            end
        end

        if targetPrompt then
            rootPart.CFrame = targetPrompt.Parent.CFrame + Vector3.new(0, 5, 0)
            task.wait(0.2)
            fireproximityprompt(targetPrompt)
        end
    end
})

Window.AddButton(Window, {
    ["text"] = "Anti Damage",
    ["flag"] = "button",
    ["callback"] = function()
        local lighting = game:GetService("Lighting")
        local player = game:GetService("Players").LocalPlayer
        local playerGui = player:FindFirstChild("PlayerGui")
        local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")

        if lighting:FindFirstChild("AirBlur") then
            lighting.AirBlur.Enabled = false
        end
        if playerGui then
            if playerGui:FindFirstChild("AirEffects") then playerGui.AirEffects.Enabled = false end
            if playerGui:FindFirstChild("AirUI") then playerGui.AirUI.Enabled = false end
        end
        if remotes then
            if remotes:FindFirstChild("FallDamage") then remotes.FallDamage:Destroy() end
            if remotes:FindFirstChild("FreezeDamage") then remotes.FreezeDamage:Destroy() end
        end
    end
})

local function StartSellLoop()
    task.spawn(function()
        while _G.Sell do
            task.wait(1)
            pcall(function()
                local player = game:GetService("Players").LocalPlayer
                if player.PlayerGui.ExplorerHud.BackpackPanel.Value.Text == "FULL!" then
                    local character = player.Character
                    local root = character:WaitForChild("HumanoidRootPart")
                    root.CFrame = workspace.Things.SellWorker.HumanoidRootPart.CFrame
                    task.wait(0.2)
                    game:GetService("ReplicatedStorage").Remotes.SellRequest:FireServer("all")
                end
            end)
        end
    end)
end

Window.AddToggle(Window, {
    ["text"] = "Sell All (FULL)",
    ["flag"] = "toggle",
    ["state"] = false,
    ["callback"] = function(state)
        _G.Sell = state
        if state then
            StartSellLoop()
        end
    end
})

local espData = {}

local function createESP(part)
    if espData[part] then return end
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 200, 0, 100)
    billboard.AlwaysOnTop = true
    billboard.MaxDistance = 200
    billboard.ExtentsOffset = Vector3.new(0, 1.5, 0)
    billboard.Parent = part

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.RobotoCondensed
    label.TextSize = 16
    label.RichText = true
    label.TextStrokeTransparency = 0
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.Text = string.format("<font color='rgb(0, 255, 34)'><b>[M] %s</b></font>\n<font color='rgb(165, 220, 255)'><b>%.1f kg</b></font>\n<font color='rgb(255, 220, 50)'><b>$%s</b></font>", 
        tostring(part:GetAttribute("TierName") or "Unknown"), 
        tonumber(part:GetAttribute("WeightKg") or 0), 
        tostring(part:GetAttribute("Value") or 0))
    label.Parent = billboard

    local highlight = Instance.new("Highlight")
    highlight.FillTransparency = 1
    highlight.OutlineColor = Color3.fromRGB(85, 200, 255)
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = part

    espData[part] = {Billboard = billboard, Highlight = highlight}
end

local function removeESP(part)
    if espData[part] then
        if espData[part].Billboard then espData[part].Billboard:Destroy() end
        if espData[part].Highlight then espData[part].Highlight:Destroy() end
        espData[part] = nil
    end
end

game:GetService("RunService").RenderStepped:Connect(function()
    if not _G.ESP then
        for part, _ in pairs(espData) do
            removeESP(part)
        end
        return
    end

    local player = game:GetService("Players").LocalPlayer
    local character = player.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return end
    local pos = character.HumanoidRootPart.Position

    for _, crystal in pairs(workspace.Things.Crystals:GetChildren()) do
        local basePart = crystal:IsA("BasePart") and crystal or crystal:FindFirstChildWhichIsA("BasePart")
        if basePart then
            if (basePart.Position - pos).Magnitude <= 200 then
                createESP(basePart)
            else
                removeESP(basePart)
            end
        end
    end
end)

Window.AddToggle(Window, {
    ["text"] = "Crystals ESP",
    ["flag"] = "toggle",
    ["state"] = false,
    ["callback"] = function(state)
        _G.ESP = state
    end
})

Window.AddButton(Window, {
    ["text"] = "Go Home",
    ["flag"] = "button",
    ["callback"] = function()
        game:GetService("ReplicatedStorage").Remotes.GoHome:FireServer("home")
    end
})

Window.AddLabel(Window, { ["text"] = "YouTube: Tora IsMe" })
Library.Init(Library)

game:GetService("UserInputService").JumpRequest:Connect(function()
    local character = game.Players.LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid:ChangeState("Jumping")
    end
end)

game:GetService("ProximityPromptService").PromptButtonHoldBegan:Connect(function(prompt)
    fireproximityprompt(prompt)
end)
