-- Cracker Tool By Lua Land V2

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local screenGui = Instance.new("ScreenGui", game.CoreGui)
screenGui.ResetOnSpawn = false

local mainFrame = Instance.new("Frame", screenGui)
mainFrame.AnchorPoint = Vector2.new(0, 0.5)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.Size = UDim2.new(0, 0, 0, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
mainFrame.BackgroundTransparency = 1

Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke", mainFrame)
stroke.Color = Color3.fromRGB(60, 60, 70)

local dragBar = Instance.new("Frame", mainFrame)
dragBar.Size = UDim2.new(1, 0, 0, 40)
dragBar.BackgroundTransparency = 1

local titleLabel = Instance.new("TextLabel", dragBar)
titleLabel.Text = "Official Rivals Aimbot"
titleLabel.Size = UDim2.new(1, 0, 1, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Font = Enum.Font.GothamSemibold
titleLabel.TextSize = 20
titleLabel.TextColor3 = Color3.fromRGB(235, 235, 235)

local subtitleLabel = Instance.new("TextLabel", mainFrame)
subtitleLabel.Text = "Best Script In The Game"
subtitleLabel.Position = UDim2.new(0, 0, 0, 40)
subtitleLabel.Size = UDim2.new(1, 0, 0, 20)
subtitleLabel.BackgroundTransparency = 1
subtitleLabel.Font = Enum.Font.Gotham
subtitleLabel.TextSize = 14
subtitleLabel.TextColor3 = Color3.fromRGB(140, 140, 150)

local keyBox = Instance.new("TextBox", mainFrame)
keyBox.PlaceholderText = "Enter key..."
keyBox.Position = UDim2.new(0, 0, 0.45, 0)
keyBox.Size = UDim2.new(0.8, 0, 0, 38)
keyBox.BackgroundColor3 = Color3.fromRGB(28, 28, 32)
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 14
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0, 8)

local function showNotification(message)
    local notifFrame = Instance.new("Frame", screenGui)
    notifFrame.Size = UDim2.new(0, 220, 0, 40)
    notifFrame.Position = UDim2.new(1, 250, 1, -60)
    notifFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    notifFrame.AnchorPoint = Vector2.new(1, 1)
    Instance.new("UICorner", notifFrame).CornerRadius = UDim.new(0, 8)

    local notifText = Instance.new("TextLabel", notifFrame)
    notifText.Size = UDim2.new(1, -10, 1, 0)
    notifText.Position = UDim2.new(0, 10, 0, 0)
    notifText.BackgroundTransparency = 1
    notifText.Text = message
    notifText.Font = Enum.Font.Gotham
    notifText.TextSize = 14
    notifText.TextColor3 = Color3.fromRGB(220, 220, 235)
    notifText.TextXAlignment = Enum.TextXAlignment.Left

    TweenService:Create(notifFrame, TweenInfo.new(0.4), {
        Position = UDim2.new(1, -20, 1, -60)
    }):Play()

    task.wait(2)

    TweenService:Create(notifFrame, TweenInfo.new(0.4), {
        Position = UDim2.new(1, 250, 1, -60)
    }):Play()

    task.wait(0.4)
    notifFrame:Destroy()
end

local function createButton(text, position)
    local btn = Instance.new("TextButton", mainFrame)
    btn.Text = text
    btn.Size = UDim2.new(0.35, 0, 0, 36)
    btn.Position = position
    btn.BackgroundColor3 = Color3.fromRGB(40, 120, 200)
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.25), {
            BackgroundColor3 = Color3.fromRGB(60, 140, 220)
        }):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.25), {
            BackgroundColor3 = Color3.fromRGB(40, 120, 200)
        }):Play()
    end)

    return btn
end

local executeBtn = createButton("Execute", UDim2.new(0.1, 0, 0.7, 0))
local copyBtn = createButton("Copy", UDim2.new(0.55, 0, 0.7, 0))

local dragging, dragStart, startPos

dragBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

TweenService:Create(mainFrame, TweenInfo.new(0.8), {
    BackgroundTransparency = 0
}):Play()

TweenService:Create(mainFrame, TweenInfo.new(0.8, Enum.EasingStyle.Quint), {
    Position = UDim2.new(0, 420, 0, 230)
}):Play()

local particleContainer = Instance.new("Frame", mainFrame)
particleContainer.Size = UDim2.new(1, 0, 1, 0)
particleContainer.BackgroundTransparency = 1
particleContainer.ClipsDescendants = true

for _ = 1, 20 do
    task.spawn(function()
        while true do
            local particle = Instance.new("Frame", particleContainer)
            particle.Size = UDim2.new(0, 2, 0, 2)
            particle.BackgroundColor3 = Color3.fromRGB(200, 200, 255)
            particle.Position = UDim2.new(math.random(), 0, 1, 0)
            particle.BackgroundTransparency = 0.4

            local tween = TweenService:Create(particle, TweenInfo.new(math.random(3, 6)), {
                Position = UDim2.new(math.random(), 0, 0, 0),
                BackgroundTransparency = 1
            })
            tween:Play()
            tween.Completed:Wait()
            particle:Destroy()
        end
    end)
end

local CORRECT_KEY = "RivalsNexo123"

executeBtn.MouseButton1Click:Connect(function()
    if keyBox.Text == CORRECT_KEY then
        showNotification("Correct Key")

        TweenService:Create(mainFrame, TweenInfo.new(0.4), {
            Position = UDim2.new(0, 0, 0, 0),
            BackgroundTransparency = 1
        }):Play()

        task.wait(0.4)
        mainFrame:Destroy()

        loadstring(game:HttpGet(
            "https://rawscripts.net/raw/RIVALS-BEST-WORKING-AIMBOT-FOR-112806",
            true
        ))()

    else
        keyBox.Text = ""
        keyBox.PlaceholderText = "Enter key..."
        showNotification("Wrong Key!")
    end
end)

copyBtn.MouseButton1Click:Connect(function()
    setclipboard("https://discord.com/invite/hAHhBVCu4S")
    showNotification("Key Link Copied")
end)
