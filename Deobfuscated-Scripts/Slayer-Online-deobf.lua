-- Cracker tool By Lua Land V2

local function u209()
    local u1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
    local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
    local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
    local v4 = u1
    local u5 = u1.CreateWindow(v4, {
        Title = 'SLAYER ONLINE \u{2551} NS HUB \u{2551}',
        SubTitle = 'Made By Nameless Scripts',
        TabWidth = 120,
        Size = UDim2.fromOffset(530, 350),
        Acrylic = false,
        Theme = 'Dark',
        Transparency = false,
        MinimizeKey = Enum.KeyCode.LeftControl,
    })
    local v6 = {}
    local v7 = u5

    v6.Main = u5.AddTab(v7, {
        Title = '\u{fffd}\u{fffd} CREDITS',
        Icon = 'scroll',
    })

    local v8 = u5

    v6.Settings = u5.AddTab(v8, {
        Title = '\u{fffd}\u{fffd} UI SETTINGS',
        Icon = 'settings',
    })

    local _ = u1.Options
    local v9 = u1

    u1.Notify(v9, {
        Title = 'Notification',
        Content = 'This is a notification',
        SubContent = 'SubContent',
        Duration = 5,
    })
    v6.Main:AddParagraph({
        Title = 'Script is Working!',
        Content = '',
    })
    v6.Main:AddParagraph({
        Title = 'Supported Devices',
        Content = '- Mobile\n- PC\n- Emulator',
    })
    v6.Main:AddParagraph({
        Title = 'Credits to : Nameless Scripts\nYoutube: Nameless Scripts\nDiscord: https://discord.gg/ZkptAdmFDg',
        Content = '',
    })

    local v10 = {}
    local v11 = u5

    v10.Main = u5.AddTab(v11, {
        Title = '\u{fffd}\u{fffd} AUTO FARM',
        Icon = 'swords',
    })

    v10.Main:AddSection('Settings', {})

    local _MyToggle = v10.Main:AddToggle('MyToggle', {
        Title = 'Auto Attack Fast',
        Default = false,
    })
    local u13 = false

    game:GetService('UserInputService')
    game:GetService('RunService')

    local u14 = game:GetService('Players').LocalPlayer:GetMouse()
    local _VirtualUser = game:GetService('VirtualUser')

    local function u16()
        _VirtualUser:CaptureController()
    end
    local function u17()
        _VirtualUser:ClickButton1((Vector2.new(u14.X, u14.Y - 50)))
    end
    local function u18()
        while u13 do
            u16()
            u17()
            wait(0.01)
        end
    end

    local v19 = _MyToggle

    _MyToggle.OnChanged(v19, function()
        u13 = _MyToggle.Value

        if u13 then
            u18()
        end
    end)
    v10.Main:AddSection('Enemy Select + Method', {})

    local u20 = false
    local u21 = nil
    local u22 = nil
    local u23 = {}
    local _Humanoid = game.Players.LocalPlayer.Character.Humanoid
    local _RunService = game:GetService('RunService')
    local _LocalPlayer = game.Players.LocalPlayer
    local _EnemyDropdown = v10.Main:AddDropdown('EnemyDropdown', {
        Title = 'Select an Enemy',
        Description = 'Tap Refresh Button Below Then Select an Enemy to Auto Farm',
        Values = u23,
        Multi = false,
        Default = 'SELECT AN ENEMY!',
    })
    local v28 = _EnemyDropdown

    _EnemyDropdown.OnChanged(v28, function(p29)
        u21 = p29

        print('Enemy Dropdown changed:', u21)
    end)
    v10.Main:AddDropdown('MethodDropdown', {
        Title = 'Select Farming Method',
        Description = 'Selected Method Will Be Use in Auto Farming',
        Values = {
            'Above',
            'Below',
            'Behind',
            'Tween',
            'Walk',
        },
        Multi = false,
        Default = 'SELECT A METHOD!',
    }):OnChanged(function(p30)
        u22 = p30
    end)

    local _MyToggle2 = v10.Main:AddToggle('MyToggle', {
        Title = 'Enable Farm Selected Enemy',
        Default = false,
        Description = 'Turn on this Toggle to Start Auto Farming',
    })

    local function u37(p32)
        local v33, v34, v35 = ipairs(game.Workspace.Npcs:GetChildren())

        while true do
            local v36

            v35, v36 = v33(v34, v35)

            if v35 == nil then
                break
            end
            if v36.Name == p32 and (v36:FindFirstChild('HumanoidRootPart') and (v36:FindFirstChild('Humanoid') and v36.Humanoid.Health > 0)) then
                return v36
            end
        end

        return nil
    end
    local function u49(p38, p39)
        local v40 = u20 and u37(p38)

        if v40 then
            local _HumanoidRootPart = game.Players.LocalPlayer.Character.HumanoidRootPart
            local v42 = Vector3.new(0, 5.7, 0)

            if p39 == 'Below' then
                local v43 = Vector3.new(0, -5.7, 0)
                local v44 = CFrame.Angles(math.rad(78), 0, 0)

                _HumanoidRootPart.CFrame = CFrame.new(v40.HumanoidRootPart.Position + v43) * v44
            elseif p39 == 'Behind' then
                local v45 = Vector3.new(0, 0, -6)
                local v46 = CFrame.Angles(0, math.rad(180), 0)

                _HumanoidRootPart.CFrame = CFrame.new(v40.HumanoidRootPart.Position + v45) * v46
            elseif p39 == 'Tween' then
                local v47 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

                game:GetService('TweenService'):Create(_HumanoidRootPart, v47, {
                    CFrame = v40.HumanoidRootPart.CFrame,
                }):Play()
            elseif p39 == 'Walk' then
                _Humanoid:MoveTo(v40.HumanoidRootPart.Position)
            else
                local v48 = CFrame.Angles(math.rad(-81), 0, 0)

                _HumanoidRootPart.CFrame = CFrame.new(v40.HumanoidRootPart.Position + v42) * v48
            end
        end
    end
    local function v51(p50)
        _Humanoid = p50:WaitForChild('Humanoid')

        wait(1)

        if u20 and (u21 and u22) then
            u49(u21, u22)
        end
    end

    _LocalPlayer.CharacterAdded:Connect(v51)

    local function u52()
        while true do
            if u20 and (u21 ~= '' and (u22 and _LocalPlayer.Character)) and (_LocalPlayer.Character:FindFirstChild('Humanoid') and _LocalPlayer.Character.Humanoid.Health > 0) then
                u49(u21, u22)
            end

            _RunService.Heartbeat:Wait()
        end
    end

    local v53 = _MyToggle2

    _MyToggle2.OnChanged(v53, function(p54)
        u20 = p54

        if u20 then
            spawn(u52)
        elseif _LocalPlayer.Character and (_LocalPlayer.Character:FindFirstChild('Humanoid') and _LocalPlayer.Character.Humanoid.Health > 0) then
            u49(u21, u22)
        end
    end)
    v10.Main:AddButton({
        Title = 'Refresh Enemies',
        Description = 'Refresh First to Get The Enemies',
        Callback = function()
            u23 = {}

            local v55, v56, v57 = ipairs(game.Workspace.Npcs:GetChildren())
            local v58 = {}

            while true do
                local v59

                v57, v59 = v55(v56, v57)

                if v57 == nil then
                    break
                end
                if v59:IsA('Model') and (v59:FindFirstChild('HumanoidRootPart') and not v59:IsA('Player')) and not (game.Players:GetPlayerFromCharacter(v59) or v58[v59.Name]) then
                    table.insert(u23, v59.Name)

                    v58[v59.Name] = true
                end
            end

            _EnemyDropdown:SetValues(u23)
        end,
    })

    local function v60()
        u20 = _MyToggle2.Value

        if u20 then
            spawn(u52)
        elseif _LocalPlayer.Character and (_LocalPlayer.Character:FindFirstChild('Humanoid') and _LocalPlayer.Character.Humanoid.Health > 0) then
            u49(u21, u22)
        end
    end

    local v61 = _MyToggle2

    _MyToggle2.OnChanged(v61, v60)
    v60()
    v10.Main:AddSection('All Enemies Farm', {})

    local u62 = false
    local u63 = false

    local function u72()
        local _huge = math.huge
        local _Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
        local v66, v67, v68 = pairs(game.Workspace.Npcs:GetChildren())
        local v69 = nil

        while true do
            local v70

            v68, v70 = v66(v67, v68)

            if v68 == nil then
                break
            end
            if v70:IsA('Model') and v70:FindFirstChild('HumanoidRootPart') then
                local _magnitude = (v70.HumanoidRootPart.Position - _Position).magnitude

                if _magnitude < _huge then
                    v69 = v70
                    _huge = _magnitude
                end
            end
        end

        return v69
    end
    local function u76(p73)
        if p73 and not p73:IsA('Player') then
            local _HumanoidRootPart2 = game.Players.LocalPlayer.Character.HumanoidRootPart

            offset = Vector3.new(0, -8, 0)

            local v75 = CFrame.Angles(math.rad(78), 0, 0)

            _HumanoidRootPart2.CFrame = CFrame.new(p73.HumanoidRootPart.Position + offset) * v75
        end
    end
    local function u77()
        if u62 and u63 then
            u76((u72()))
        end
    end

    local _MyToggle3 = v10.Main:AddToggle('MyToggle', {
        Title = 'Enable Farm All Enemies',
        Default = false,
    })

    local function v79()
        u62 = _MyToggle3.Value

        if u62 then
            u63 = true

            game:GetService('RunService').Heartbeat:Connect(u77)
        else
            u63 = false

            game:GetService('RunService'):UnbindFromRenderStep('TeleportationStep')
        end
    end

    local v80 = _MyToggle3

    _MyToggle3.OnChanged(v80, v79)
    v79()

    local v81 = {}
    local v82 = u5

    v81.Main = u5.AddTab(v82, {
        Title = '\u{fffd}\u{fffd} STATS',
        Icon = 'star',
    })

    local _MyToggle4 = v81.Main:AddToggle('MyToggle', {
        Title = 'Strenght',
        Default = false,
    })

    local function v84()
        while _MyToggle4.Value do
            game:GetService('ReplicatedStorage').ReplicatedStorage.Remotes.Interface:FireServer(unpack({
                'Statistics',
                'Add',
                'Strength',
                1,
            }))
            wait()
        end
    end

    local v85 = _MyToggle4

    _MyToggle4.OnChanged(v85, v84)
    v84()

    local _MyToggle5 = v81.Main:AddToggle('MyToggle', {
        Title = 'Habilities',
        Default = false,
    })

    local function v87()
        while _MyToggle5.Value do
            game:GetService('ReplicatedStorage').ReplicatedStorage.Remotes.Interface:FireServer(unpack({
                'Statistics',
                'Add',
                'Habilities',
                1,
            }))
            wait()
        end
    end

    local v88 = _MyToggle5

    _MyToggle5.OnChanged(v88, v87)
    v87()

    local _MyToggle6 = v81.Main:AddToggle('MyToggle', {
        Title = 'Stamina',
        Default = false,
    })

    local function v90()
        while _MyToggle6.Value do
            game:GetService('ReplicatedStorage').ReplicatedStorage.Remotes.Interface:FireServer(unpack({
                'Statistics',
                'Add',
                'Stamina',
                1,
            }))
            wait()
        end
    end

    local v91 = _MyToggle6

    _MyToggle6.OnChanged(v91, v90)
    v90()

    local _MyToggle7 = v81.Main:AddToggle('MyToggle', {
        Title = 'Health',
        Default = false,
    })

    local function v93()
        while _MyToggle7.Value do
            game:GetService('ReplicatedStorage').ReplicatedStorage.Remotes.Interface:FireServer(unpack({
                'Statistics',
                'Add',
                'Health',
                1,
            }))
            wait()
        end
    end

    local v94 = _MyToggle7

    _MyToggle7.OnChanged(v94, v93)
    v93()

    local v95 = {}
    local v96 = u5

    v95.Main = u5.AddTab(v96, {
        Title = '\u{fffd}\u{fffd} ESP',
        Icon = 'eye',
    })

    local _Players = game:GetService('Players')
    local _RunService2 = game:GetService('RunService')
    local _LocalPlayer2 = _Players.LocalPlayer
    local _ = workspace.CurrentCamera
    local u100 = false

    local function u102(p101)
        if p101 >= 1000000000 then
            return string.format('%.1fB', p101 / 1000000000)
        elseif p101 >= 1000000 then
            return string.format('%.1fM', p101 / 1000000)
        elseif p101 >= 1000 then
            return string.format('%.1fK', p101 / 1000)
        else
            return tostring(math.floor(p101))
        end
    end
    local function u110(p103)
        local _Character = p103.Character

        if _Character then
            local _PlayerESP = _Character:FindFirstChild('PlayerESP')

            if _PlayerESP then
                _PlayerESP:Destroy()
            end

            local _BillboardGui = Instance.new('BillboardGui')

            _BillboardGui.Name = 'PlayerESP'
            _BillboardGui.AlwaysOnTop = true
            _BillboardGui.Size = UDim2.new(0, 200, 0, 50)
            _BillboardGui.StudsOffset = Vector3.new(0, 3, 0)

            local _Frame = Instance.new('Frame')

            _Frame.Size = UDim2.new(1, 0, 1, 0)
            _Frame.BackgroundTransparency = 1
            _Frame.Parent = _BillboardGui

            local _TextLabel = Instance.new('TextLabel')

            _TextLabel.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.TextColor3 = Color3.new(1, 1, 0)
            _TextLabel.TextStrokeTransparency = 0
            _TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
            _TextLabel.Font = Enum.Font.SourceSansBold
            _TextLabel.TextScaled = true
            _TextLabel.Parent = _Frame
            _BillboardGui.Parent = _Character

            local _Humanoid2 = _Character:FindFirstChild('Humanoid')

            if _Humanoid2 then
                _Humanoid2.HealthChanged:Connect(function()
                    updateESP(p103, _TextLabel)
                end)
            end

            return _TextLabel
        end
    end
    local function u116(p111, p112)
        local _Character2 = p111.Character

        if _Character2 and (_Character2:FindFirstChild('HumanoidRootPart') and (_Character2:FindFirstChild('Humanoid') and _LocalPlayer2.Character)) and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
            local _Magnitude = (_Character2.HumanoidRootPart.Position - _LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude
            local v115 = u102(_Character2.Humanoid.Health)

            p112.Text = string.format('%s\nHealth: %s\nDistance: %.2f', p111.Name, v115, _Magnitude)
        else
            p112.Text = p111.Name .. '\nN/A'
        end
    end
    local function u121(p117, p118)
        local _Character3 = p117.Character
        local v120 = _Character3 and _Character3:FindFirstChild('PlayerESP')

        if v120 then
            v120.Enabled = p118
        end
    end
    local function u128()
        local v122 = _Players
        local v123, v124, v125 = pairs(v122:GetPlayers())

        while true do
            local v126

            v125, v126 = v123(v124, v125)

            if v125 == nil then
                break
            end
            if v126 ~= _LocalPlayer2 and v126.Character then
                local _PlayerESP2 = v126.Character:FindFirstChild('PlayerESP')

                if _PlayerESP2 then
                    _PlayerESP2:Destroy()
                end
            end
        end
    end
    local function u135()
        if u100 then
            local v129 = _Players
            local v130, v131, v132 = pairs(v129:GetPlayers())

            while true do
                local v133

                v132, v133 = v130(v131, v132)

                if v132 == nil then
                    break
                end
                if v133 ~= _LocalPlayer2 then
                    local _Character4 = v133.Character

                    if _Character4 then
                        u116(v133, (_Character4:FindFirstChild('PlayerESP') or u110(v133)).Frame.TextLabel)
                        u121(v133, true)
                    end
                end
            end
        end
    end

    local _MyToggle8 = v95.Main:AddToggle('MyToggle', {
        Title = 'Player ESP',
        Description = 'Only Work if Near to Players',
        Default = false,
    })

    local function v137()
        u100 = _MyToggle8.Value

        if u100 then
            u128()
            _RunService2:BindToRenderStep('PlayerESP', Enum.RenderPriority.Camera.Value, u135)
        else
            _RunService2:UnbindFromRenderStep('PlayerESP')
            u128()
        end
    end

    local v138 = _MyToggle8

    _MyToggle8.OnChanged(v138, v137)
    v137()

    local _Players2 = game:GetService('Players')
    local _RunService3 = game:GetService('RunService')
    local _ = _Players2.LocalPlayer
    local _ = workspace.CurrentCamera
    local u141 = false

    local function u143(p142)
        if p142:lower():find('demon') then
            return Color3.new(1, 0, 0)
        elseif p142:lower():find('civilian') or (p142:lower():find('guard') or p142:lower():find('bandit')) then
            return Color3.new(0, 1, 0)
        else
            return Color3.new(1, 1, 0)
        end
    end
    local function u149(p144)
        local _EnemyESP = p144:FindFirstChild('EnemyESP')

        if _EnemyESP then
            _EnemyESP:Destroy()
        end

        local _BillboardGui2 = Instance.new('BillboardGui')

        _BillboardGui2.Name = 'EnemyESP'
        _BillboardGui2.AlwaysOnTop = true
        _BillboardGui2.Size = UDim2.new(0, 200, 0, 50)
        _BillboardGui2.StudsOffset = Vector3.new(0, 3, 0)

        local _Frame2 = Instance.new('Frame')

        _Frame2.Size = UDim2.new(1, 0, 1, 0)
        _Frame2.BackgroundTransparency = 1
        _Frame2.Parent = _BillboardGui2

        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.TextColor3 = u143(p144.Name)
        _TextLabel2.TextStrokeTransparency = 0
        _TextLabel2.TextStrokeColor3 = Color3.new(0, 0, 0)
        _TextLabel2.Font = Enum.Font.SourceSansBold
        _TextLabel2.TextScaled = true
        _TextLabel2.Parent = _Frame2
        _BillboardGui2.Parent = p144

        return _TextLabel2
    end
    local function u152(p150, p151)
        p151.Text = p150.Name
    end
    local function u158()
        local v153, v154, v155 = ipairs(workspace.Npcs:GetChildren())
        local v156 = {}

        while true do
            local v157

            v155, v157 = v153(v154, v155)

            if v155 == nil then
                break
            end
            if v157:IsA('Model') and (v157.Name:lower():find('demon') or (v157.Name:lower():find('civilian') or (v157.Name:lower():find('guard') or v157.Name:lower():find('bandit')))) then
                table.insert(v156, v157)
            end
        end

        return v156
    end
    local function u164()
        if u141 then
            local v159 = u158()
            local v160, v161, v162 = ipairs(v159)

            while true do
                local v163

                v162, v163 = v160(v161, v162)

                if v162 == nil then
                    break
                end

                u152(v163, (v163:FindFirstChild('EnemyESP') or u149(v163)).Frame.TextLabel)
            end
        end
    end

    local _MyToggle9 = v95.Main:AddToggle('MyToggle', {
        Title = 'Enemy ESP',
        Default = false,
    })

    local function v166()
        u141 = _MyToggle9.Value

        if u141 then
            _RunService3:BindToRenderStep('EnemyESP', Enum.RenderPriority.Camera.Value, u164)
        else
            _RunService3:UnbindFromRenderStep('EnemyESP')
        end
    end

    local v167 = _MyToggle9

    _MyToggle9.OnChanged(v167, v166)
    v166()

    local v168 = {}
    local v169 = u5

    v168.Main = u5.AddTab(v169, {
        Title = '\u{fffd}\u{fffd} MISC',
        Icon = 'flame',
    })

    v168.Main:AddButton({
        Title = 'Server Hop',
        Description = 'This Will Move You to Another Server Fast',
        Callback = function()
            local u170 = 17083240635
            local _TeleportService = game:GetService('TeleportService')
            local _LocalPlayer3 = game:GetService('Players').LocalPlayer;

            (function()
                _TeleportService:Teleport(u170, _LocalPlayer3)
            end)()
        end,
    })

    local _ToogleAntiAFK = v168.Main:AddToggle('ToogleAntiAFK', {
        Title = 'Anti AFK',
        Default = false,
    })

    local function u177()
        local _Players3 = game:GetService('Players')
        local _VirtualUser2 = game:GetService('VirtualUser')

        local function u176()
            print('Status: 123')
        end

        _Players3.LocalPlayer.Idled:Connect(function()
            _VirtualUser2:CaptureController()
            _VirtualUser2:ClickButton2(Vector2.new())
            print('Best Scripter Nameless Scripts')
            wait(2)
            u176()
        end)
    end
    local function v178()
        if _ToogleAntiAFK.Value then
            u177()
        end
    end

    local v179 = _ToogleAntiAFK

    _ToogleAntiAFK.OnChanged(v179, v178)
    v178()

    local v180 = {}
    local v181 = u5

    v180.Main = u5.AddTab(v181, {
        Title = '\u{fffd}\u{fffd} MORE SOON..',
        Icon = 'box',
    })

    local _Keybind = v180.Main:AddKeybind('Keybind', {
        Title = 'KeyBind',
        Mode = 'Toggle',
        Default = 'K',
        Callback = function(p182)
            print('Keybind clicked!', p182)
        end,
        ChangedCallback = function(p183)
            print('Keybind changed!', p183)
        end,
    })
    local v185 = _Keybind

    _Keybind.OnClick(v185, function()
        local v186 = _Keybind

        print('Keybind clicked:', v186:GetState())
    end)

    local v187 = _Keybind

    _Keybind.OnChanged(v187, function()
        print('Keybind changed:', _Keybind.Value)
    end)
    task.spawn(function()
        while true do
            wait(1)

            if _Keybind:GetState() then
                print('Keybind is being held down')
            end
            if u1.Unloaded then
                return
            end
        end
    end)

    local v188 = _Keybind

    _Keybind.SetValue(v188, 'K', 'Toggle')

    local _Input = v180.Main:AddInput('Input', {
        Title = 'Input',
        Default = 'Default',
        Placeholder = 'Placeholder',
        Numeric = false,
        Finished = false,
        Callback = function(p189)
            print('Input changed:', p189)
        end,
    })
    local v191 = _Input

    _Input.OnChanged(v191, function()
        print('Input updated:', _Input.Value)
    end)
    v2:SetLibrary(u1)
    v3:SetLibrary(u1)
    v2:IgnoreThemeSettings()
    v2:SetIgnoreIndexes({})
    v3:SetFolder('FluentScriptHub')
    v2:SetFolder('FluentScriptHub/specific-game')
    v3:BuildInterfaceSection(v6.Settings)
    v2:BuildConfigSection(v6.Settings)

    local v192 = u5

    u5.SelectTab(v192, 1)

    local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
    local _UserInputService = game:GetService('UserInputService')
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'ToggleButtonGui'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.Parent = _PlayerGui

    local _ImageButton = Instance.new('ImageButton')

    _ImageButton.Name = 'ToggleButton'
    _ImageButton.Size = UDim2.new(0, 57, 0, 48)
    _ImageButton.Position = UDim2.new(0.1514671, 0, 0.15256618, 0)
    _ImageButton.Image = 'http://www.roblox.com/asset/?id=18470383829'
    _ImageButton.Parent = _ScreenGui
    Instance.new('UICorner').Parent = _ImageButton

    local function v197()
        u5:Minimize()
    end

    _ImageButton.MouseButton1Click:Connect(v197)

    local u198 = nil
    local u199 = nil
    local u200 = nil
    local u201 = nil

    local function u204(p202)
        local v203 = p202.Position - u200

        _ImageButton.Position = UDim2.new(u201.X.Scale, u201.X.Offset + v203.X, u201.Y.Scale, u201.Y.Offset + v203.Y)
    end

    _ImageButton.InputBegan:Connect(function(p205)
        if p205.UserInputType == Enum.UserInputType.MouseButton1 or p205.UserInputType == Enum.UserInputType.Touch then
            u198 = true
            u200 = p205.Position
            u201 = _ImageButton.Position

            p205.Changed:Connect(function()
                if p205.UserInputState == Enum.UserInputState.End then
                    u198 = false
                end
            end)
        end
    end)
    _ImageButton.InputChanged:Connect(function(p206)
        if p206.UserInputType == Enum.UserInputType.MouseMovement or p206.UserInputType == Enum.UserInputType.Touch then
            u199 = p206
        end
    end)
    _UserInputService.InputChanged:Connect(function(p207)
        if p207 == u199 and u198 then
            u204(p207)
        end
    end)

    local v208 = u1

    u1.Notify(v208, {
        Title = 'Made By : Nameless Scripts',
        Content = 'Dungeon Quest Script Loaded',
        Duration = 5,
    })
    v2:LoadAutoloadConfig()
end

local u210 = 'NSHUB/SavedKey.txt'
local _NSHUB = (KeyLibrary or loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/setup_obf.lua'))()).new('NSHUB')

AuthType = 'clientid'

local u212 = loadstring(game:HttpGet('https://raw.githubusercontent.com/hen56s2/qweqwe/main/123'))()
local v213 = u212
local v214 = u212.CreateWindow(v213, {
    Title = 'NS HUB | KEY SYSTEM',
    SubTitle = '',
    TabWidth = 120,
    Size = UDim2.fromOffset(350, 250),
    Acrylic = false,
    Theme = 'Darker',
    MinimizeKey = Enum.KeyCode.F15,
})
local v215 = {
    Main = v214:AddTab({
        Title = 'SUPPORT',
        Icon = 'message-circle',
    }),
}

v215.Main:AddParagraph({
    Title = 'Support Info',
    Content = 'If You Need Support/Suggestions About the Script Then DM Nameless Scripts',
})
v215.Main:AddButton({
    Title = 'Copy Discord Link',
    Callback = function()
        local v216 = 'https://discord.gg/ZkptAdmFDg'

        if setclipboard then
            setclipboard(v216)
        end
    end,
});
({
    Main = v214:AddTab({
        Title = 'INFO',
        Icon = 'info',
    }),
}).Main:AddParagraph({
    Title = 'How To Get Key',
    Content = '1. Tap KEY HERE tab then tap the Get Key\n2. Put the Key Link it Copied In Browser And Complete The Tasks\n3. Once You Got Your Key Execute the Script Again\n4. After than Put the Key In Input and then Tap Check Key To Open the Script',
})

local v217 = {
    Main = v214:AddTab({
        Title = 'KEY HERE',
        Icon = 'key',
    }),
}

local function u219(p218)
    u212:Notify({
        Title = '',
        Content = p218,
        Duration = 5,
    })
end
local function u221(p220)
    if p220 then
        if _NSHUB:verifyKey(p220) then
            if writefile then
                writefile(u210, p220)
            end

            u219('Valid Key!')
            wait(1)
            u209()
            print('\u{fffd}\u{fffd} Valid Key')

            return true
        end

        u219('Invalid Key!')
        print('\u{fffd}\u{fffd} Invalid Key')
    end
end

if readfile and writefile then
    local _, v222 = pcall(function()
        if isfile(u210) == true then
            u219('Checking Saved Key...')

            if u221((readfile(u210))) then
                print('\u{fffd}\u{fffd} Save Key')
            else
                u219('Get New Key Or Buy Premium')
                print('\u{fffd}\u{fffd} Save Key')
                delfile(u210)
            end
        end
    end)

    if v222 then
        u219('Failed To Check Saved Key')
        warn(v222)
    end
end

v217.Main:AddInput('Input', {
    Title = '',
    Default = '',
    Placeholder = 'PUT YOUR KEY',
    Numeric = false,
    Finished = false,
    Callback = function(p223)
        keyTextbox = p223
    end,
})
v217.Main:AddButton({
    Title = 'CHECK KEY',
    Description = '',
    Callback = function()
        u221(keyTextbox)
    end,
})
v217.Main:AddButton({
    Title = 'GET KEY',
    Description = '',
    Callback = function()
        _NSHUB:copyGetKeyURL()
        u219(_NSHUB:getKeyURL())
    end,
})
