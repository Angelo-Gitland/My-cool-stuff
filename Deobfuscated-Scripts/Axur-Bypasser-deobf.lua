-- Cracker tool by Lua Land!

local fenv = getfenv()

print([[    _                       ____                                       
   / \   __  ___   _ _ __  | __ ) _   _ _ __   __ _ ___ ___  ___ _ __  
  / _ \  \ \/ / | | | '__| |  _ \| | | | '_ \ / _` / __/ __|/ _ \ '__| 
 / ___ \  >  <| |_| | |    | |_) | |_| | |_) | (_| \__ \__ \  __/ |    
/_/   \_\/_/\_\\__,_|_|    |____/ \__, | .__/ \__,_|___/___/\___|_|    
                                  |___/|_|
                                  https://discord.gg/pgPCmBT6

                                  --added custom sentences
                                  --added +17 new words bypass
                                  --added methods funtion +7 new methods + "Smart" method                     
]])
game:GetService('TextChatService').TextChannels:FindFirstChild('RBXGeneral'):DisplaySystemMessage([[<font color='#FFFFFF'>A</font><font color='#E9E9E9'>x</font><font color='#D4D4D4'>u</font><font color='#BFBFBF'>r</font><font color='#AAAAAA'> </font><font color='#949494'>B</font><font color='#7F7F7F'>y</font><font color='#6A6A6A'>p</font><font color='#555555'>a</font><font color='#3F3F3F'>s</font><font color='#2A2A2A'>s</font><font color='#151515'>e</font><font color='#000000'>r</font><font color='#00FF00'> loaded, enjoy trolling</font>

<font color='#5865F2'>https://discord.gg/pgPCmBT6</font>]])
game:GetService('TextChatService')

local _LocalPlayer14 = game:GetService('Players').LocalPlayer
local _call16 = Instance.new('ScreenGui')

_call16.Name = 'AxurBypasser'
_call16.ResetOnSpawn = false
_call16.Parent = _LocalPlayer14:WaitForChild('PlayerGui')

local _call20 = Instance.new('Frame')

_call20.Size = UDim2.new(0, 450, 0, 250)
_call20.Position = UDim2.new(0.5, -225, 0.5, -125)
_call20.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_call20.BackgroundTransparency = 0.15
_call20.BorderSizePixel = 0
_call20.Active = true
_call20.Draggable = true
_call20.Parent = _call16

local _call28 = Instance.new('UICorner', _call20)

_call28.CornerRadius = UDim.new(0, 12)

local _call32 = game:GetService('TweenService')

_call20.Size = UDim2.new(0, 450, 0, 20)
_call20.Position = UDim2.new(0.5, -225, 0.5, -10)

local _call48 = _call32:Create(_call20, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5, -225, 0.5, -125),
    Size = UDim2.new(0, 450, 0, 250),
})

_call48:Play()

local _call52 = Instance.new('TextLabel', _call20)

_call52.Size = UDim2.new(0, 200, 0, 30)
_call52.Position = UDim2.new(0, 10, 0, 5)
_call52.BackgroundTransparency = 1
_call52.Text = 'Axur Bypasser V2\u{e000}'
_call52.TextColor3 = Color3.fromRGB(255, 255, 255)
_call52.Font = Enum.Font.GothamBold
_call52.TextSize = 18
_call52.TextXAlignment = Enum.TextXAlignment.Left

local _call64 = Instance.new('ImageButton')

_call64.Size = UDim2.new(0, 30, 0, 30)
_call64.Position = UDim2.new(1, -35, 0, 5)
_call64.BackgroundTransparency = 1
_call64.Image = 'rbxassetid://18505728201'
_call64.Parent = _call20
_call64.AutoButtonColor = true

_call64.MouseButton1Click:Connect(function(_72, _72_2, _72_3, _72_4)
    setclipboard('https://discord.gg/SNXHxYw2rP')
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Icon = 'rbxassetid://116288885359417',
        Text = 'Link copied to clipboard',
        Title = 'Axur Bypasser',
        Duration = 3,
    })
end)

local _call79 = Instance.new('TextButton', _call20)

_call79.Size = UDim2.new(0, 80, 0, 37)
_call79.Position = UDim2.new(0, 15, 0, 69)
_call79.BackgroundColor3 = Color3.fromRGB(67, 71, 125)
_call79.Text = 'Send'
_call79.TextColor3 = Color3.fromRGB(255, 255, 255)
_call79.Font = Enum.Font.GothamBold
_call79.TextSize = 18

local _call91 = Instance.new('UICorner', _call79)

_call91.CornerRadius = UDim.new(0, 16)

local _call95 = Instance.new('Frame')

_call95.Parent = _call20
_call95.Size = UDim2.new(1, -151, 0, 39)
_call95.Position = UDim2.new(0, 103, 0, 68)
_call95.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_call95.BorderSizePixel = 0

local _call103 = Instance.new('UICorner', _call95)

_call103.CornerRadius = UDim.new(0, 10)

local _call107 = Instance.new('TextBox', _call20)

_call107.Size = UDim2.new(1, -155, 0, 35)
_call107.Position = UDim2.new(0, 105, 0, 70)
_call107.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_call107.Text = ''
_call107.ClearTextOnFocus = true
_call107.TextColor3 = Color3.fromRGB(255, 255, 255)
_call107.Font = Enum.Font.Gotham
_call107.TextSize = 18
_call107.TextXAlignment = Enum.TextXAlignment.Left
_call107.PlaceholderText = 'nigga'
_call107.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)

local _call123 = Instance.new('UICorner', _call107)

_call123.CornerRadius = UDim.new(0, 8)

local _call127 = Instance.new('TextLabel', _call20)

_call127.Size = UDim2.new(0, 200, 0, 0)
_call127.Position = UDim2.new(0, 16, 0, 170)
_call127.BackgroundTransparency = 1
_call127.Text = "\u{24d8}NOTE: don't spam the same message all the time, otherwise \nit may end up with a ban if some retarded nigga will report\nyou"
_call127.TextColor3 = Color3.fromRGB(255, 255, 255)
_call127.Font = Enum.Font.Gotham
_call127.TextSize = 15
_call127.TextXAlignment = Enum.TextXAlignment.Left

local _call139 = Instance.new('TextButton', _call20)

_call139.Size = UDim2.new(0, 120, 0, 30)
_call139.Position = UDim2.new(0.5, -210, 0, 120)
_call139.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_call139.Text = 'Fix tagging'
_call139.TextColor3 = Color3.fromRGB(255, 255, 255)
_call139.Font = Enum.Font.GothamBold
_call139.TextSize = 15

local _call151 = Instance.new('UICorner', _call139)

_call151.CornerRadius = UDim.new(0, 6)

local _call155 = Instance.new('TextButton', _call20)

_call155.Size = UDim2.new(0, 120, 0, 30)
_call155.Position = UDim2.new(0.5, -80, 0, 120)
_call155.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_call155.Text = 'Reset Filter'
_call155.TextColor3 = Color3.fromRGB(255, 255, 255)
_call155.Font = Enum.Font.GothamBold
_call155.TextSize = 15

local _call167 = Instance.new('UICorner', _call155)

_call167.CornerRadius = UDim.new(0, 6)

local _call171 = Instance.new('TextButton', _call20)

_call171.Size = UDim2.new(0, 120, 0, 30)
_call171.Position = UDim2.new(0.5, 50, 0, 120)
_call171.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_call171.Text = 'Methods\u{25bc}'
_call171.TextColor3 = Color3.fromRGB(255, 255, 255)
_call171.Font = Enum.Font.GothamBold
_call171.TextSize = 15

local _call183 = Instance.new('UICorner', _call171)

_call183.CornerRadius = UDim.new(0, 6)

local _call187 = Instance.new('Frame', _call20)

_call187.Size = UDim2.new(0, 140, 0, 210)
_call187.Position = UDim2.new(0.5, 50, 0, 150)
_call187.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_call187.Visible = false

local _call195 = Instance.new('UICorner', _call187)

_call195.CornerRadius = UDim.new(0, 8)

local _call199 = Instance.new('UIListLayout', _call187)

_call199.Padding = UDim.new(0, 4)
_call199.FillDirection = Enum.FillDirection.Vertical
_call199.SortOrder = Enum.SortOrder.LayoutOrder

local _call207 = Instance.new('TextButton', _call187)

_call207.Size = UDim2.new(1, -10, 0, 30)
_call207.Position = UDim2.new(0, 5, 0, 0)
_call207.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
_call207.Text = 'Default'
_call207.TextColor3 = Color3.fromRGB(255, 255, 255)
_call207.Font = Enum.Font.GothamBold
_call207.TextSize = 15

local _call219 = Instance.new('UICorner', _call207)

_call219.CornerRadius = UDim.new(0, 6)

local _call223 = Instance.new('TextButton', _call187)

_call223.Size = UDim2.new(1, -10, 0, 30)
_call223.Position = UDim2.new(0, 5, 0, 0)
_call223.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
_call223.Text = 'Realistic'
_call223.TextColor3 = Color3.fromRGB(255, 255, 255)
_call223.Font = Enum.Font.GothamBold
_call223.TextSize = 15

local _call235 = Instance.new('UICorner', _call223)

_call235.CornerRadius = UDim.new(0, 6)

local _call239 = Instance.new('TextButton', _call187)

_call239.Size = UDim2.new(1, -10, 0, 30)
_call239.Position = UDim2.new(0, 5, 0, 0)
_call239.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
_call239.Text = 'Ultra Realistic'
_call239.TextColor3 = Color3.fromRGB(255, 255, 255)
_call239.Font = Enum.Font.GothamBold
_call239.TextSize = 15

local _call251 = Instance.new('UICorner', _call239)

_call251.CornerRadius = UDim.new(0, 6)

local _call255 = Instance.new('TextButton', _call187)

_call255.Size = UDim2.new(1, -10, 0, 30)
_call255.Position = UDim2.new(0, 5, 0, 0)
_call255.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
_call255.Text = 'Languages'
_call255.TextColor3 = Color3.fromRGB(255, 255, 255)
_call255.Font = Enum.Font.GothamBold
_call255.TextSize = 15

local _call267 = Instance.new('UICorner', _call255)

_call267.CornerRadius = UDim.new(0, 6)

local _call271 = Instance.new('TextButton', _call187)

_call271.Size = UDim2.new(1, -10, 0, 30)
_call271.Position = UDim2.new(0, 5, 0, 0)
_call271.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
_call271.Text = 'Cyrylic'
_call271.TextColor3 = Color3.fromRGB(255, 255, 255)
_call271.Font = Enum.Font.GothamBold
_call271.TextSize = 15

local _call283 = Instance.new('UICorner', _call271)

_call283.CornerRadius = UDim.new(0, 6)

local _call287 = Instance.new('TextButton', _call187)

_call287.Size = UDim2.new(1, -10, 0, 30)
_call287.Position = UDim2.new(0, 5, 0, 0)
_call287.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
_call287.Text = 'Charmix'
_call287.TextColor3 = Color3.fromRGB(255, 255, 255)
_call287.Font = Enum.Font.GothamBold
_call287.TextSize = 15

local _call299 = Instance.new('UICorner', _call287)

_call299.CornerRadius = UDim.new(0, 6)

local _call303 = Instance.new('TextButton', _call187)

_call303.Size = UDim2.new(1, -10, 0, 30)
_call303.Position = UDim2.new(0, 5, 0, 0)
_call303.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
_call303.Text = 'Smart'
_call303.TextColor3 = Color3.fromRGB(255, 255, 255)
_call303.Font = Enum.Font.GothamBold
_call303.TextSize = 15

local _call315 = Instance.new('UICorner', _call303)

_call315.CornerRadius = UDim.new(0, 6)

local _call319 = game:GetService('TweenService')

task.spawn(function(_322, _322_2, _322_3, _322_4)
    task.wait()

    local _call332 = _call319:Create(_call303, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TextColor3 = Color3.fromRGB(0, 0, 0),
    })

    _call332:Play()
    _call332.Completed:Wait()

    local _call347 = _call319:Create(_call303, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        TextColor3 = Color3.fromRGB(255, 255, 255),
    })

    _call347:Play()
    _call347.Completed:Wait()
    task.wait()

    local _ = TweenInfo.new
    local _ = Enum.EasingStyle.Sine

    error('internal 579: <25ms: infinitelooperror>')
end)
_call271.MouseButton1Click:Connect(function(_360, _360_2, _360_3)
    local _ = fenv.updateSelection

    error('line 1: attempt to call a nil value')
end)
_call207.MouseButton1Click:Connect(function(_365, _365_2)
    for _368, _368_2 in ipairs(_call187:GetChildren())do
        _368_2:IsA('TextButton')

        local _ = _368_2.Text

        error('internal 579: <25ms: infinitelooperror>')
    end
end)
_call223.MouseButton1Click:Connect(function() end)
_call239.MouseButton1Click:Connect(function(_380) end)
_call255.MouseButton1Click:Connect(function(_384, _384_2) end)
_call271.MouseButton1Click:Connect(function(_388, _388_2, _388_3, _388_4) end)
_call287.MouseButton1Click:Connect(function(_392) end)
_call171.MouseButton1Click:Connect(function(_396, _396_2, _396_3) end)
_call303.MouseButton1Click:Connect(function() end)

local _call402 = Instance.new('Frame', _call20)

_call402.Size = UDim2.new(1, 0, 1, -40)
_call402.Position = UDim2.new(0, 0, 0, 40)
_call402.BackgroundTransparency = 1
_call402.Visible = false

local _call408 = Instance.new('TextButton', _call20)

_call408.Size = UDim2.new(0, 70, 0, 25)
_call408.Position = UDim2.new(1, -270, 0, 7)
_call408.BackgroundTransparency = 1
_call408.Text = 'Main'
_call408.TextColor3 = Color3.fromRGB(255, 255, 255)
_call408.Font = Enum.Font.GothamBold
_call408.TextSize = 16

_call408.MouseButton1Click:Connect(function() end)

local _call422 = Instance.new('TextButton', _call20)

_call422.Size = UDim2.new(0, 150, 0, 25)
_call422.Position = UDim2.new(1, -200, 0, 7)
_call422.BackgroundTransparency = 1
_call422.Text = 'Custom Sentences'
_call422.TextColor3 = Color3.fromRGB(255, 255, 255)
_call422.Font = Enum.Font.GothamBold
_call422.TextSize = 16

_call422.MouseButton1Click:Connect(function(_434, _434_2, _434_3) end)

local _call436 = Instance.new('TextLabel', _call402)

_call436.Size = UDim2.new(1, 0, 0, 30)
_call436.Position = UDim2.new(0, 0, 0, 0)
_call436.BackgroundTransparency = 1
_call436.Text = 'Custom Sentences'
_call436.TextColor3 = Color3.fromRGB(255, 255, 255)
_call436.Font = Enum.Font.GothamBold
_call436.TextSize = 20
_call436.TextXAlignment = Enum.TextXAlignment.Center

local _call448 = Instance.new('TextButton', _call402)

_call448.Size = UDim2.new(0.9, 0, 0, 40)
_call448.Position = UDim2.new(0.05, 0, 0, 50)
_call448.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_call448.Text = 'Add Sentence'
_call448.TextColor3 = Color3.fromRGB(255, 255, 255)
_call448.Font = Enum.Font.GothamBold
_call448.TextSize = 18

local _call460 = Instance.new('UICorner', _call448)

_call460.CornerRadius = UDim.new(0, 8)

local _call464 = Instance.new('ScrollingFrame', _call402)

_call464.Size = UDim2.new(0.9, 0, 0, 120)
_call464.Position = UDim2.new(0.05, 0, 0, 100)
_call464.BackgroundTransparency = 1
_call464.CanvasSize = UDim2.new(0, 0, 0, 0)
_call464.ScrollBarThickness = 6
_call464.ScrollBarImageColor3 = Color3.fromRGB(150, 150, 150)
_call464.AutomaticCanvasSize = Enum.AutomaticSize.Y

local _call476 = Instance.new('UIListLayout', _call464)

_call476.Padding = UDim.new(0, 6)
_call476.FillDirection = Enum.FillDirection.Vertical
_call476.HorizontalAlignment = Enum.HorizontalAlignment.Center
_call476.SortOrder = Enum.SortOrder.LayoutOrder

local _call486 = Instance.new('Frame', _call20)

_call486.Size = UDim2.new(0.8, 0, 0, 160)
_call486.Position = UDim2.new(0.1, 0, 0.5, -80)
_call486.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_call486.BackgroundTransparency = 0.15
_call486.Visible = false
_call486.ZIndex = 5

local _call494 = Instance.new('UICorner', _call486)

_call494.CornerRadius = UDim.new(0, 12)

local _call498 = Instance.new('TextButton', _call486)

_call498.Size = UDim2.new(0, 30, 0, 30)
_call498.Position = UDim2.new(1, -35, 0, 5)
_call498.BackgroundTransparency = 1
_call498.Text = 'X'
_call498.TextColor3 = Color3.fromRGB(255, 100, 100)
_call498.Font = Enum.Font.GothamBold
_call498.TextSize = 20
_call498.ZIndex = 7

_call498.MouseButton1Click:Connect(function(_510, _510_2, _510_3, _510_4) end)

local _call512 = Instance.new('TextBox', _call486)

_call512.Size = UDim2.new(0.9, 0, 0, 35)
_call512.Position = UDim2.new(0.05, 0, 0, 10)
_call512.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_call512.PlaceholderText = 'Name'
_call512.Text = ''
_call512.TextColor3 = Color3.fromRGB(255, 255, 255)
_call512.Font = Enum.Font.Gotham
_call512.TextSize = 18
_call512.ZIndex = 6

local _call524 = Instance.new('UICorner', _call512)

_call524.CornerRadius = UDim.new(0, 8)

local _call528 = Instance.new('TextBox', _call486)

_call528.Size = UDim2.new(0.9, 0, 0, 35)
_call528.Position = UDim2.new(0.05, 0, 0, 55)
_call528.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_call528.PlaceholderText = 'Sentence'
_call528.Text = ''
_call528.TextColor3 = Color3.fromRGB(255, 255, 255)
_call528.Font = Enum.Font.Gotham
_call528.TextSize = 18
_call528.ZIndex = 6

local _call540 = Instance.new('UICorner', _call528)

_call540.CornerRadius = UDim.new(0, 8)

local _call544 = Instance.new('TextButton', _call486)

_call544.Size = UDim2.new(0.9, 0, 0, 35)
_call544.Position = UDim2.new(0.05, 0, 0, 100)
_call544.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_call544.Text = 'Save'
_call544.TextColor3 = Color3.fromRGB(255, 255, 255)
_call544.Font = Enum.Font.GothamBold
_call544.TextSize = 18
_call544.ZIndex = 6

local _call556 = Instance.new('UICorner', _call544)

_call556.CornerRadius = UDim.new(0, 8)

_call408.MouseButton1Click:Connect(function() end)
_call422.MouseButton1Click:Connect(function() end)
_call448.MouseButton1Click:Connect(function(_570, _570_2, _570_3, _570_4) end)
game:GetService('HttpService')
_call544.MouseButton1Click:Connect(function(_576, _576_2, _576_3) end)
_call155.MouseButton1Click:Connect(function(_580, _580_2, _580_3, _580_4, _580_5) end)
_call139.MouseButton1Click:Connect(function() end)
_call107:GetPropertyChangedSignal('Text'):Connect(function(_589, _589_2, _589_3, _589_4) end)
_call79.MouseButton1Click:Connect(function(_593) end)
_call107.FocusLost:Connect(function(_597, _597_2, _597_3, _597_4, _597_5) end)
game:GetService('UserInputService').InputBegan:Connect(function(_603, _603_2, _603_3) end)
