-- Cracker tool By Lua Land V2

local genv = getgenv()
local fenv = getfenv()

game:IsLoaded()

local _call5 = game:GetService('Players')

_call5.RespawnTime = 0

local _call7 = game:GetService('CoreGui')
local _call11 = game:GetService('RunService')
local _call13 = game:GetService('UserInputService')
local _call15 = game:GetService('TweenService')

game:GetService('Lighting')
game:GetService('ReplicatedStorage')
game:GetService('HttpService')

local _LocalPlayer22 = game:GetService('Players').LocalPlayer

genv.VS = {}
genv.FVS = {}
genv.VIS_SETTERS = {}
genv.CurrentStealTargetPos = nil
genv.hasGrabbedAnimal = false

task.spawn(function(_25, _25_2, _25_3, _25_4)
    local _Character26 = _LocalPlayer22.Character

    _Character26:FindFirstChild('HumanoidRootPart')
    _Character26:FindFirstChildOfClass('Humanoid')

    return _Character26
end)

genv.playKiyoraIntro = function(_31, _31_2, _31_3)
    local _call33 = _LocalPlayer22:WaitForChild('PlayerGui')

    _call33:FindFirstChild('KiyoraDuelsIntro')
    _call33.KiyoraDuelsIntro:Destroy()

    local _call40 = Instance.new('ScreenGui')

    _call40.Name = 'KiyoraDuelsIntro'
    _call40.ResetOnSpawn = false
    _call40.DisplayOrder = 999999
    _call40.IgnoreGuiInset = true
    _call40.Parent = _call33

    local _call42 = Instance.new('Frame')

    _call42.Size = UDim2.new(1, 0, 1, 0)
    _call42.BackgroundColor3 = Color3.fromRGB(10, 5, 15)
    _call42.BackgroundTransparency = 0
    _call42.BorderSizePixel = 0
    _call42.Parent = _call40

    local _call48 = Instance.new('Frame')

    _call48.Size = UDim2.new(1, 0, 1, 0)
    _call48.BackgroundTransparency = 1
    _call48.Parent = _call40

    local _call52 = Instance.new('Frame')

    _call52.Size = UDim2.new(1, 0, 0, 2)
    _call52.Position = UDim2.new(0, 0, 0, -180)
    _call52.BackgroundTransparency = 0.5
    _call52.BorderSizePixel = 0
    _call52.Parent = _call48

    task.spawn(function()
        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call70 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call70:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call83 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call83:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call96 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call96:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call109 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call109:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call122 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call122:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call135 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call135:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call148 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call148:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call161 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call161:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call174 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call174:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call187 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call187:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call200 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call200:Play()
        task.wait(1.5)

        local _ = _call48.Parent

        _call52.Position = UDim2.new(0, 0, 0, -180)

        local _call213 = _call15:Create(_call52, TweenInfo.new(1.5, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0, 0, 1.2, 0),
        })

        _call213:Play()
        task.wait(1.5)

        local _ = _call48.Parent
        local _ = UDim2.new

        error('internal 579: <25ms: infinitelooperror>')
    end)

    local _call220 = Instance.new('Frame')

    _call220.Size = UDim2.new(1, 0, 0, 2)
    _call220.Position = UDim2.new(0, 0, 0, -260)
    _call220.BackgroundTransparency = 0.5
    _call220.BorderSizePixel = 0
    _call220.Parent = _call48

    task.spawn(function()
        local _ = _call48.Parent

        error('internal 579: <25ms: infinitelooperror>')
    end)

    local _call231 = Instance.new('Frame')

    _call231.Size = UDim2.new(1, 0, 0, 2)
    _call231.Position = UDim2.new(0, 0, 0, -340)
    _call231.BackgroundTransparency = 0.5
    _call231.BorderSizePixel = 0
    _call231.Parent = _call48

    task.spawn(function()
        error('internal 579: <25ms: infinitelooperror>')
    end)

    local _call241 = Instance.new('Frame')

    _call241.Size = UDim2.new(1, 0, 0, 2)
    _call241.Position = UDim2.new(0, 0, 0, -420)
    _call241.BackgroundTransparency = 0.5
    _call241.BorderSizePixel = 0
    _call241.Parent = _call48

    task.spawn(function()
        error('internal 579: <25ms: infinitelooperror>')
    end)

    local _call251 = Instance.new('Frame')

    _call251.Size = UDim2.new(1, 0, 0, 2)
    _call251.Position = UDim2.new(0, 0, 0, -500)
    _call251.BackgroundTransparency = 0.5
    _call251.BorderSizePixel = 0
    _call251.Parent = _call48

    task.spawn(function() end)

    local _call260 = Instance.new('Frame')

    _call260.Size = UDim2.new(1, 0, 0, 2)
    _call260.Position = UDim2.new(0, 0, 0, -580)
    _call260.BackgroundTransparency = 0.5
    _call260.BorderSizePixel = 0
    _call260.Parent = _call48

    task.spawn(function() end)

    local _call269 = Instance.new('TextLabel')

    _call269.Size = UDim2.new(0, 500, 0, 180)
    _call269.Position = UDim2.new(0, -600, 0.5, -90)
    _call269.BackgroundTransparency = 1
    _call269.Text = 'KIYORA'
    _call269.Font = Enum.Font.GothamBlack
    _call269.TextSize = 100
    _call269.TextColor3 = Color3.new(1, 1, 1)
    _call269.TextStrokeTransparency = 0.5
    _call269.TextTransparency = 0
    _call269.Parent = _call48

    local _call279 = Instance.new('TextLabel')

    _call279.Size = UDim2.new(0, 500, 0, 180)
    _call279.Position = UDim2.new(1, 100, 0.5, -90)
    _call279.BackgroundTransparency = 1
    _call279.Text = 'DUELS'
    _call279.Font = Enum.Font.GothamBlack
    _call279.TextSize = 100
    _call279.TextColor3 = Color3.new(0, 0, 0)
    _call279.TextStrokeTransparency = 0
    _call279.TextTransparency = 0
    _call279.Parent = _call48

    local _call289 = Instance.new('Frame')

    _call289.Size = UDim2.new(0, 0, 0, 4)
    _call289.Position = UDim2.new(0.5, 0, 0.65, 0)
    _call289.AnchorPoint = Vector2.new(0.5, 0)
    _call289.BorderSizePixel = 0
    _call289.Parent = _call48

    local _call297 = Instance.new('TextLabel')

    _call297.Size = UDim2.new(0, 400, 0, 30)
    _call297.Position = UDim2.new(0.5, -200, 0.68, 0)
    _call297.BackgroundTransparency = 1
    _call297.Text = 'PREMIUM V22 (INSTA GRAB) \u{1f608}'
    _call297.Font = Enum.Font.GothamBold
    _call297.TextSize = 16
    _call297.TextTransparency = 1
    _call297.Parent = _call48

    _call11.Heartbeat:Connect(function(_307, _307_2, _307_3, _307_4, _307_5, _307_6) end)
    task.spawn(function(_310, _310_2, _310_3) end)
end

local _ = Enum.KeyCode.V
local _ = Enum.KeyCode.F
local _ = Enum.KeyCode.E
local _ = Enum.KeyCode.Q
local _ = Enum.KeyCode.X

fenv.startSpeedBoost = function(_321, _321_2, _321_3) end
fenv.stopSpeedBoost = function(_322, _322_2) end

Vector3.new(-483.59, -5.04, 104.24)
Vector3.new(-483.51, -5.1, 18.89)
Vector3.new(-472.6, -7, 57.52)
Vector3.new(-472.65, -7, 95.69)
Vector3.new(-471.76, -7, 26.22)

fenv.teleportLeft = function(_333) end
fenv.teleportRight = function() end
fenv.executeSmartTP = function(_335) end
genv.tpDownManual = function(_336, _336_2, _336_3, _336_4, _336_5) end
fenv.startSpamBat = function(_337, _337_2, _337_3) end
fenv.stopSpamBat = function(_338, _338_2, _338_3) end

local _call340 = Instance.new('ScreenGui')

_call340.Name = 'KiyoraStealProgress'
_call340.ResetOnSpawn = false
_call340.DisplayOrder = 9999999
_call340.Parent = _call7

local _call342 = Instance.new('Frame', _call340)

_call342.Size = UDim2.new(0, 220, 0, 35)
_call342.Position = UDim2.new(0.5, -110, 0.75, 0)
_call342.BackgroundColor3 = Color3.fromRGB(15, 5, 25)
_call342.BackgroundTransparency = 0.2
_call342.BorderSizePixel = 0
_call342.Visible = false

local _call350 = Instance.new('UICorner', _call342)

_call350.CornerRadius = UDim.new(0, 8)

local _call354 = Instance.new('UIStroke', _call342)

_call354.Color = Color3.fromRGB(150, 50, 255)
_call354.Thickness = 2

task.spawn(function(_359, _359_2, _359_3, _359_4) end)

local _call361 = Instance.new('Frame', _call342)

_call361.Size = UDim2.new(1, -10, 1, -10)
_call361.Position = UDim2.new(0, 5, 0, 5)
_call361.BackgroundColor3 = Color3.fromRGB(30, 10, 40)

local _call369 = Instance.new('UICorner', _call361)

_call369.CornerRadius = UDim.new(0, 6)

local _call373 = Instance.new('Frame', _call361)

_call373.Size = UDim2.new(0, 0, 1, 0)
_call373.BackgroundColor3 = Color3.fromRGB(200, 50, 255)

local _call379 = Instance.new('UICorner', _call373)

_call379.CornerRadius = UDim.new(0, 6)

local _call383 = Instance.new('TextLabel', _call342)

_call383.Size = UDim2.new(1, 0, 1, 0)
_call383.BackgroundTransparency = 1
_call383.Font = Enum.Font.GothamBlack
_call383.Text = 'GRABBING... 0%'
_call383.TextColor3 = Color3.new(1, 1, 1)
_call383.TextSize = 14
_call383.ZIndex = 2

require(game:GetService('ReplicatedStorage'):FindFirstChild('Datas'):FindFirstChild('Animals'))

fenv.startAutoSteal = function(_397, _397_2, _397_3, _397_4, _397_5) end
fenv.stopAutoSteal = function(_398, _398_2) end

Vector3.new(-473.04, -6.99, 29.71)
Vector3.new(-483.57, -5.1, 18.74)
Vector3.new(-475, -6.99, 26.43)
Vector3.new(-474.67, -6.94, 105.48)
Vector3.new(-472.49, -7, 90.62)
Vector3.new(-484.62, -5.1, 100.37)
Vector3.new(-475.08, -7, 93.29)
Vector3.new(-474.22, -6.96, 16.18)

fenv.startStealPath = function(_415, _415_2, _415_3, _415_4, _415_5) end
fenv.stopStealPath = function(_416, _416_2, _416_3) end
fenv.startSmartAutoPlay = function(_417, _417_2, _417_3) end
fenv.stopSmartAutoPlay = function(_418, _418_2, _418_3, _418_4, _418_5) end

_call11.Heartbeat:Connect(function(_422, _422_2, _422_3, _422_4, _422_5) end)

fenv.startFloat = function(_423, _423_2, _423_3, _423_4, _423_5) end
fenv.stopFloat = function(_424) end
fenv.startInfiniteJump = function(_425, _425_2, _425_3, _425_4, _425_5) end
fenv.stopInfiniteJump = function(_426, _426_2) end
fenv.startBatAimbot = function(_427, _427_2, _427_3, _427_4, _427_5) end
fenv.stopBatAimbot = function(_428, _428_2, _428_3, _428_4) end
fenv.startHitCircle = function(_429) end
fenv.stopHitCircle = function(_430) end

task.spawn(function(_433, _433_2, _433_3) end)
_LocalPlayer22.CharacterAdded:Connect(function(_437, _437_2, _437_3) end)

fenv.galaxyAdjustJump = function() end
fenv.startGalaxyMode = function(_439) end
fenv.stopGalaxyMode = function() end

_call11.Heartbeat:Connect(function(_444, _444_2) end)
_call13.InputBegan:Connect(function(_448, _448_2, _448_3) end)
_call13.InputEnded:Connect(function(_452, _452_2, _452_3, _452_4, _452_5, _452_6) end)
_LocalPlayer22.CharacterAdded:Connect(function(_456, _456_2, _456_3) end)

fenv.enableOptimizer = function() end
fenv.disableOptimizer = function() end
fenv.enableXRay = function(_459, _459_2, _459_3, _459_4, _459_5) end
fenv.disableXRay = function(_460) end
fenv.enablePurpleMoon = function() end
fenv.disablePurpleMoon = function(_462, _462_2, _462_3) end

_call7:FindFirstChild('KiyoraDuels')
_call7.KiyoraDuels:Destroy()

local _call469 = Instance.new('ScreenGui')

_call469.Name = 'KiyoraDuels'
_call469.ResetOnSpawn = false
_call469.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_call469.DisplayOrder = 9999999
_call469.Parent = _call7

local _call473 = Color3.fromRGB(150, 50, 255)

Color3.fromRGB(90, 20, 180)

local _call479 = Color3.fromRGB(15, 5, 25)
local _call489 = Instance.new('UICorner')

_call489.CornerRadius = UDim.new(0, 16)

local _call491 = Instance.new('UIStroke')

_call491.Thickness = 2.5
_call491.Color = _call473

local _call493 = Instance.new('Frame')

_call493.BackgroundColor3 = Color3.fromRGB(15, 5, 25)
_call493.ClipsDescendants = true
_call493.BackgroundTransparency = 0.35
_call493.Position = UDim2.new(0.5, -100, 1, -120)
_call493.Parent = _call469
_call493.ZIndex = 50
_call493.BorderSizePixel = 0
_call493.Size = UDim2.new(0, 200, 0, 40)
_call489.Parent = _call493
_call491.Parent = _call493

local _ = _call493.UIStroke

task.spawn(function(_497, _497_2, _497_3, _497_4, _497_5) end)

local _call505 = Instance.new('TextLabel')

_call505.ZIndex = 52
_call505.Font = Enum.Font.GothamBlack
_call505.BackgroundTransparency = 1
_call505.Position = UDim2.new(0, 0, 0, 0)
_call505.Parent = _call493
_call505.Text = 'kiyora on top \u{1f608}'
_call505.TextSize = 18
_call505.Size = UDim2.new(1, 0, 1, 0)

task.spawn(function() end)
task.spawn(function(_511, _511_2, _511_3) end)

local _call523 = Instance.new('UICorner')

_call523.CornerRadius = UDim.new(0, 16)

local _call525 = Instance.new('TextButton')

_call525.TextColor3 = Color3.new(1, 1, 1)
_call525.Parent = _call469
_call525.Text = 'KYO'
_call525.BackgroundTransparency = 0.25
_call525.BorderSizePixel = 0
_call525.Font = Enum.Font.GothamBlack
_call525.Name = 'KYOMinimize'
_call525.Position = UDim2.new(0, 15, 0, 50)
_call525.BackgroundColor3 = _call479
_call525.ZIndex = 100
_call525.TextSize = 18
_call525.Size = UDim2.new(0, 55, 0, 55)
_call523.Parent = _call525

local _call527 = Instance.new('UIStroke')

_call527.Thickness = 2.5
_call527.Parent = _call525

task.spawn(function(_530, _530_2, _530_3, _530_4, _530_5) end)
task.spawn(function(_533) end)
_call525.InputBegan:Connect(function(_537, _537_2, _537_3) end)
_call13.InputChanged:Connect(function(_541, _541_2, _541_3) end)

local _call551 = Instance.new('UICorner')

_call551.CornerRadius = UDim.new(0, 16)

local _call553 = Instance.new('UIStroke')

_call553.Thickness = 3
_call553.Color = _call473

local _call555 = Instance.new('Frame')

_call555.Visible = false
_call555.ClipsDescendants = true
_call555.Parent = _call469
_call555.AnchorPoint = Vector2.new(0.5, 0.5)
_call555.BackgroundTransparency = 0.25
_call555.Name = 'MainPanel'
_call555.Position = UDim2.new(0.5, 0, 0.5, 0)
_call555.BackgroundColor3 = _call479
_call555.ZIndex = 200
_call555.BorderSizePixel = 0
_call555.Size = UDim2.new(0, 440, 0, 360)
_call551.Parent = _call555
_call553.Parent = _call555

local _ = _call555.UIStroke

task.spawn(function(_559, _559_2, _559_3, _559_4, _559_5) end)

local _call561 = Instance.new('UIScale')

_call561.Scale = 0
_call561.Parent = _call555

local _call575 = ColorSequence.new({
    [1] = ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 2, 20)),
    [2] = ColorSequenceKeypoint.new(0.5, Color3.fromRGB(25, 8, 45)),
    [3] = ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 2, 30)),
})
local _call577 = Instance.new('UIGradient')

_call577.Color = _call575
_call577.Parent = _call555
_call577.Rotation = 45

local _call581 = Instance.new('Frame')

_call581.Parent = _call555
_call581.ZIndex = 201
_call581.BackgroundTransparency = 1
_call581.Size = UDim2.new(1, 0, 1, 0)

task.spawn(function(_584, _584_2) end)

local _call592 = Instance.new('TextLabel')

_call592.TextColor3 = Color3.fromRGB(200, 100, 255)
_call592.Parent = _call555
_call592.Text = 'kiyora duel on top\u{1f608}'
_call592.Font = Enum.Font.GothamBlack
_call592.BackgroundTransparency = 1
_call592.Position = UDim2.new(0, 0, 0, 2)
_call592.ZIndex = 205
_call592.TextSize = 20
_call592.Size = UDim2.new(1, 0, 0, 45)

local _call610 = ColorSequence.new({
    [1] = ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
    [2] = ColorSequenceKeypoint.new(0.3, Color3.new(0, 1, 0)),
    [3] = ColorSequenceKeypoint.new(0.6, Color3.new(0, 0, 1)),
    [4] = ColorSequenceKeypoint.new(1, Color3.new(1, 0, 1)),
})
local _call612 = Instance.new('UIGradient')

_call612.Color = _call610
_call612.Parent = _call592

task.spawn(function(_615) end)
_call592.InputBegan:Connect(function(_619, _619_2, _619_3) end)
_call13.InputChanged:Connect(function(_623, _623_2) end)

local _call629 = Instance.new('Frame')

_call629.BackgroundTransparency = 1
_call629.Position = UDim2.new(0, 10, 0, 45)
_call629.Parent = _call555
_call629.ZIndex = 205
_call629.Size = UDim2.new(1, -20, 0, 30)

local _call641 = Instance.new('UIListLayout')

_call641.VerticalAlignment = Enum.VerticalAlignment.Center
_call641.FillDirection = Enum.FillDirection.Horizontal
_call641.HorizontalAlignment = Enum.HorizontalAlignment.Center
_call641.Parent = _call629
_call641.Padding = UDim.new(0, 5)
_call641.SortOrder = Enum.SortOrder.LayoutOrder

local _call647 = Instance.new('Frame')

_call647.BackgroundTransparency = 1
_call647.Position = UDim2.new(0, 10, 0, 80)
_call647.Parent = _call555
_call647.ZIndex = 205
_call647.Size = UDim2.new(1, -20, 1, -85)

local _call651 = Instance.new('ScrollingFrame')

_call651.Visible = true
_call651.BackgroundTransparency = 1
_call651.Parent = _call647
_call651.ScrollBarThickness = 0
_call651.BorderSizePixel = 0
_call651.Size = UDim2.new(1, 0, 1, 0)

local _call655 = Instance.new('ScrollingFrame')

_call655.Visible = false
_call655.BackgroundTransparency = 1
_call655.Parent = _call647
_call655.ScrollBarThickness = 0
_call655.BorderSizePixel = 0
_call655.Size = UDim2.new(1, 0, 1, 0)

local _call659 = Instance.new('ScrollingFrame')

_call659.Visible = false
_call659.BackgroundTransparency = 1
_call659.Parent = _call647
_call659.ScrollBarThickness = 0
_call659.BorderSizePixel = 0
_call659.Size = UDim2.new(1, 0, 1, 0)

local _call667 = Instance.new('UIGridLayout')

_call667.Parent = _call651
_call667.SortOrder = Enum.SortOrder.LayoutOrder
_call667.CellSize = UDim2.new(0, 134, 0, 40)
_call667.CellPadding = UDim2.new(0, 6, 0, 6)

_call651:FindFirstChildOfClass('UIGridLayout'):GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function(_674, _674_2) end)

local _call682 = Instance.new('UIGridLayout')

_call682.Parent = _call655
_call682.SortOrder = Enum.SortOrder.LayoutOrder
_call682.CellSize = UDim2.new(0, 134, 0, 40)
_call682.CellPadding = UDim2.new(0, 6, 0, 6)

_call655:FindFirstChildOfClass('UIGridLayout'):GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function(_689, _689_2) end)
UDim2.new(0, 134, 0, 40)
UDim2.new(0, 6, 0, 6)

local _ = Enum.SortOrder.LayoutOrder

error('internal 579: <25ms: infinitelooperror>')
