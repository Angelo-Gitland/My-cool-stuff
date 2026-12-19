--This file was generated with Lua Land Hub bot | https://discord.gg/QnSUdD4YP
local Env = getfenv()
local c = {}
local mel_1 = {...}
local mel_2 = true
local mel_3 = string.gmatch
local function mel_4(...)
    error("Tamper Detected!")
    return 
end
local mel_5 = false
local mel_6 = pcall(function(...)
    mel_5 = true
    return 
end)
local mel_7 = mel_6
if mel_6 then
    mel_7 = mel_5
end
local mel_8 = 1
local mel_9 = math.random
local mel_10 = table.concat
local function mel_11(...)
    while true do
        l1 = l2
        l2 = l1
        mel_4() 
    end
    return 
end
local mel_12 = table and table.unpack or unpack
local mel_13 = mel_9(3, 65)
local mel_14 = {
    pcall(function(...)
        return "h18" / (3960456 - "0duRbu6HzwCE" ^ 13737791) 
    end)
}
local mel_15 = mel_14[2]
local mel_16 = tonumber(mel_3(tostring(mel_15), ":(%d*):")())
for r = 1, mel_13 do
    r9 = r
    r10 = math.random(1, 100)
    r11 = mel_9(0, 255)
    r12 = mel_9(1, r10)
    r13 = mel_9(1, 2) == 1
    r14 = mel_15.gsub(mel_15, ":(%d*):", ":" .. tostring(mel_9(0, 10000)) .. ":")
    C = {
        pcall(function(...)
            if mel_9(1, 2) == 1 or r9 == mel_13 then
                mel_2 = mel_2 and mel_16 == tonumber(mel_3(tostring(({
                    pcall(function(...)
                        return "NZDVHR" / (12490217 - "pR" ^ 8924081) 
                    end)
                })[2]), ":(%d*):")())
            end
            if r13 then
                error(r14, 0)
            end
            mel_1 = {}
            for z = 1, r10 do
                mel_1[z] = mel_9(0, 255) 
            end
            mel_1[r12] = r11
            return mel_12(mel_1) 
        end)
    }
    if r13 then
        mel_2 = mel_2 and (pcall(function(...)
            if mel_9(1, 2) == 1 or r9 == mel_13 then
                mel_2 = mel_2 and mel_16 == tonumber(mel_3(tostring(({
                    pcall(function(...)
                        return "NZDVHR" / (12490217 - "pR" ^ 8924081) 
                    end)
                })[2]), ":(%d*):")())
            end
            if r13 then
                error(r14, 0)
            end
            mel_1 = {}
            for z = 1, r10 do
                mel_1[z] = mel_9(0, 255) 
            end
            mel_1[r12] = r11
            return mel_12(mel_1) 
        end) == false and C[2] == r14)
    end 
end
local mel_17 = mel_2 and 0 == 0
if mel_17 then
    mel_14 = {}
    r17 = math.floor
    r18 = 0
    r19 = 2
    r20 = {}
    h = 0
    for Y = 1, 256 do
        mel_14[Y] = Y 
    end
    mel_15 = #mel_14 == 0
    Y = table.remove(mel_14, math.random(1, #mel_14))
    r20[Y] = string.char(Y - 1)
    if #mel_14 == 0 then
        r21 = {}
        r23 = {}
        r16 = setmetatable({}, {
            ["__index"] = r23,
            ["__metatable"] = nil
        })
        z = game
        r24 = z.GetService(z, "Players")
        A = game
        A.GetService(A, "RunService")
        A = game
        r25 = A.GetService(A, "UserInputService")
        mel_6 = game
        mel_6.GetService(mel_6, "CoreGui")
        mel_6 = game
        mel_6.GetService(mel_6, "TweenService")
        mel_6 = game
        r26 = mel_6.GetService(mel_6, "HttpService")
        if setclipboard then
            setclipboard("https://discord.gg/ntekRucax")
        else
            if toclipboard then
                toclipboard("https://discord.gg/ntekRucax")
            end
            local function r27(arg1_2, ...)
                mel_1 = arg1_2
                mel_7 = mel_1
                k = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
                if mel_1 then
                    for F = 1, mel_1 do
                        M = math.random(1, #k)
                        J = J .. string.sub(k, M, M) 
                    end
                    return ""
                else
                    mel_7 = math.random(10, 20)
                end 
            end
            h = mel_6.GetService(mel_6, "CoreGui")
            O = h.GetChildren
            S = {
                O(h)
            }
            mel_15 = O[2]
            mel_14 = O[1]
            for Y, S in ipairs(y(S)) do
                f = Y
                mel_10 = c[k]
                if S.IsA(S, "ScreenGui") and S.GetAttribute(S, "ALZ_Engine") then
                    S.Destroy(S)
                end 
            end
            xb[3] = 33797950324090
            mel_14 = Instance.new("ScreenGui")
            mel_14.Name = r27()
            mel_14.Parent = h
            mel_14.ResetOnSpawn = false
            mel_14.SetAttribute(mel_14, "ALZ_Engine", true)
            xb[1] = 14177412717001
            r28 = Instance.new("UIListLayout")
            mel_14.IgnoreGuiInset = true
            r29 = r24.LocalPlayer
            r30 = workspace.CurrentCamera
            xb[2] = "\\\xdb,\x0e\xf4\xad~\xfeF"
            xb[1] = r15(xb[2], xb[3])
            r31 = {
                ["AimbotEnabled"] = false,
                ["AimbotFOV"] = 100,
                ["WallCheck"] = true,
                ["Smoothness"] = 1,
                ["TargetPart"] = "Head",
                ["HitboxSize"] = 2,
                ["HitboxTransparency"] = 0.5,
                ["TriggerbotEnabled"] = false,
                ["RageBot"] = false,
                ["WalkSpeed"] = 16,
                ["CFrameSpeed"] = 0,
                ["JumpPower"] = 50,
                ["NoClip"] = false,
                ["InfiniteJump"] = false,
                ["TeamCheckMode"] = "None",
                ["CrosshairEnabled"] = false,
                ["CrosshairStyle"] = "Dot",
                ["CrosshairColor"] = Color3.fromRGB(255, 255, 255),
                ["ESPBoxes"] = false,
                ["ESPChams"] = false,
                ["ESPTracers"] = false,
                ["ESPNames"] = false,
                ["ESPDistance"] = false,
                ["ESPColor"] = Color3.fromRGB(255, 0, 100),
                ["SpinBot"] = false,
                ["SpinSpeed"] = 40,
                ["BangEnabled"] = false,
                ["BangTarget"] = "None",
                ["BangSpeed"] = 30,
                ["DerpHead"] = false,
                ["MatrixLean"] = false,
                ["LayDown"] = false,
                ["AirWalk"] = false,
                ["FaceTarget"] = false,
                ["BulletTracers"] = false,
                ["ReloadTimer"] = false,
                [r16[r15(",0+E`\xbf\x99?\x11>l\xbf\xf0a", xb[1])]] = false,
                [r16[xb[1]]] = 70
            }
            r32 = {
                ["Border"] = Color3.fromRGB(255, 255, 255),
                ["BorderTransparency"] = .35,
                ["Text"] = Color3.fromRGB(255, 255, 255),
                ["TextMuted"] = Color3.fromRGB(160, 160, 170),
                ["Accent"] = Color3.fromRGB(140, 90, 255),
                ["Background"] = Color3.fromRGB(12, 12, 14),
                ["BackgroundOpacity"] = .65,
                ["DropdownBg"] = Color3.fromRGB(15, 15, 18)
            }
            r33 = {}
            r34 = Instance.new("Frame")
            r34.Name = r27()
            r34.Size = UDim2.new(.9, 0, .82, 0)
            r34.Position = UDim2.new(.05, 0, .14, 0)
            r34.BackgroundTransparency = 1
            r34.Parent = mel_14
            P = Instance.new("Frame")
            P.Name = r27()
            P.Size = UDim2.new(1, 0, 0, 32)
            P.BackgroundTransparency = 1
            P.Parent = r34
            C = Instance.new("TextButton")
            C.Name = r27()
            C.Size = UDim2.new(0, 90, 1, 0)
            C.BackgroundColor3 = r32.Background
            C.BackgroundTransparency = r32.BackgroundOpacity
            C.Text = "Config"
            C.TextColor3 = r32.Text
            C.Font = Enum.Font.Code
            C.TextSize = 13
            C.Parent = P
            d = Instance.new("UIStroke")
            d.Color = r32.Border
            d.Transparency = r32.BorderTransparency
            d.Thickness = 1
            d.Parent = C
            r35 = Instance.new("Frame")
            r35.Name = r27()
            r35.Size = UDim2.new(1, 0, 0, 90)
            r35.Position = UDim2.new(0, 0, 1, 4)
            r35.BackgroundColor3 = r32.DropdownBg
            r35.BackgroundTransparency = .1
            r35.Visible = false
            r35.ZIndex = 10
            r35.Parent = C
            jD = Instance.new("UIStroke")
            jD.Color = r32.Border
            jD.Transparency = r32.BorderTransparency
            jD.Thickness = 1
            jD.Parent = r35
            W = Instance.new("UIListLayout")
            W.SortOrder = Enum.SortOrder.LayoutOrder
            W.Parent = r35
            r36 = Instance.new("TextBox")
            r36.Name = r27()
            r36.Size = UDim2.new(0, 220, 1, 0)
            r36.Position = UDim2.new(0.5, -110, 0, 0)
            r36.BackgroundColor3 = r32.Background
            r36.BackgroundTransparency = r32.BackgroundOpacity
            r36.PlaceholderText = "Search Modules..."
            r36.PlaceholderColor3 = r32.TextMuted
            r36.Text = ""
            r36.TextColor3 = r32.Text
            r36.Font = Enum.Font.Code
            r36.TextSize = 13
            r36.Parent = P
            yD = Instance.new("UIStroke")
            yD.Color = r32.Border
            yD.Transparency = r32.BorderTransparency
            yD.Thickness = 1
            yD.Parent = r36
            wD = Instance.new("TextLabel")
            wD.Name = r27()
            wD.Position = UDim2.new(0, 95, 0, 0)
            wD.Size = UDim2.new(0.5, -210, 1, 0)
            wD.BackgroundTransparency = 1
            wD.Text = "MADE BY ALZ\xe2\x98\x86"
            wD.TextColor3 = r32.Accent
            wD.Font = Enum.Font.Code
            wD.TextSize = 12
            wD.TextXAlignment = Enum.TextXAlignment.Center
            wD.Parent = P
            nD = Instance.new("TextButton")
            nD.Name = r27()
            nD.Size = UDim2.new(0, 60, 1, 0)
            nD.Position = UDim2.new(1, -60, 0, 0)
            nD.BackgroundColor3 = r32.Background
            nD.BackgroundTransparency = r32.BackgroundOpacity
            nD.Text = "BY ALZ"
            nD.TextColor3 = r32.Accent
            nD.Font = Enum.Font.Code
            nD.TextSize = 11
            nD.Parent = P
            pD = Instance.new("UIStroke")
            pD.Color = r32.Border
            pD.Transparency = r32.BorderTransparency
            pD.Thickness = 1
            pD.Parent = nD
            r37 = Instance.new("ScrollingFrame")
            r37.Name = r27()
            r37.Size = UDim2.new(1, 0, 1, -45)
            r37.Position = UDim2.new(0, 0, 0, 45)
            r37.BackgroundTransparency = 1
            r37.BorderSizePixel = 0
            r37.CanvasSize = UDim2.new(0, 0, 0, 0)
            r37.ScrollBarThickness = 2
            r37.ScrollBarImageColor3 = r32.Border
            r37.Parent = r34
            r28.FillDirection = Enum.FillDirection.Horizontal
            r28.SortOrder = Enum.SortOrder.LayoutOrder
            r28.Padding = UDim.new(0, 10)
            r28.Parent = r37
            local function r38(...)
                J = r37
                k = J[2]
                z = J[3]
                for z, mel_8 in ipairs(J.GetChildren(J)) do
                    A = z
                    if mel_8.IsA(mel_8, "Frame") and mel_8.Visible then
                        mel_1 = 0 + mel_8.Size.X.Offset + r28.Padding.Offset
                    end 
                end
                r37.CanvasSize = UDim2.new(0, 0 + 20, 0, 0)
                return 
            end
            uD = r36
            cD = uD.GetPropertyChangedSignal(uD, "Text")
            cD.Connect(cD, function(...)
                mel_11 = 34930766790537
                A = r15
                mel_1 = string.lower(r36[r16[A("\x1aTG\t", mel_11)]])
                J = r33
                k = A[2]
                J = A[1]
                for z, mel_8 in ipairs(J) do
                    A = z
                    if mel_1 == "" then
                        mel_8.Instance.Visible = true
                    end
                    if string.find(string.lower(mel_8.Text), mel_1) then
                        mel_8.Instance.Visible = true
                    else
                        mel_8.Instance.Visible = false
                    end 
                end
                A = r37
                mel_8 = {
                    A.GetChildren(A)
                }
                z = A[2]
                k = A[1]
                for J, mel_8 in ipairs(y(mel_8)) do
                    A = J
                    f = r15("\xbe\xd2\x1f\xf5\x95", 28117724754725)
                    mel_11 = mel_8.IsA(mel_8, r16[f])
                    mel_6 = mel_11
                    if mel_11 then
                        mel_6 = string.find(mel_8.Name, "_Col")
                    end
                    if mel_6 then
                        mel_6 = mel_8.FindFirstChildOfClass(mel_8, "ScrollingFrame")
                        if mel_6 then
                            mel_14 = mel_6.GetChildren
                            h = mel_14[3]
                            M = mel_14[2]
                            for h, mel_14 in ipairs(mel_14(mel_6)) do
                                f = h
                                mel_10 = Env[a]
                                if (mel_14.IsA(mel_14, "TextButton") or mel_14.IsA(mel_14, "Frame")) and mel_14.Visible then
                                    mel_11 = true
                                else
                                    
                                end 
                            end
                        end
                        f = string.lower(r36[r16[A("\x1aTG\t", mel_11)]]) == ""
                        if f then
                            mel_8.Visible = f
                            mel_10 = false
                        else
                            M = mel_10
                        end
                    end 
                end
                r38()
                return 
            end)
            local function uD(arg1_3, arg2_3, ...)
                mel_1 = arg1_3
                z = Instance.new("Frame")
                z.Name = mel_1 .. "_Col_" .. r27(4)
                z.Size = UDim2.new(0, 160, 1, -5)
                z.BackgroundColor3 = r32.Background
                z.BackgroundTransparency = r32.BackgroundOpacity
                mel_7 = arg2_3
                z.LayoutOrder = mel_7
                z.Parent = r37
                J = Instance.new("UIStroke")
                J.Color = r32.Border
                J.Transparency = r32.BorderTransparency
                J.Thickness = 1
                J.Parent = z
                A = Instance.new("TextLabel")
                A.Size = UDim2.new(1, 0, 0, 28)
                A.BackgroundTransparency = 1
                A.Text = string.upper(mel_1)
                A.TextColor3 = r32.Text
                A.Font = Enum.Font.Code
                A.TextSize = 13
                A.Parent = z
                mel_8 = Instance.new("ScrollingFrame")
                mel_8.Size = UDim2.new(1, -6, 1, -32)
                mel_8.Position = UDim2.new(0, 3, 0, 30)
                mel_8.BackgroundTransparency = 1
                mel_8.BorderSizePixel = 0
                mel_8.ScrollBarThickness = 0
                mel_8.Parent = z
                mel_6 = Instance.new("UIListLayout")
                mel_6.SortOrder = Enum.SortOrder.LayoutOrder
                mel_6.Padding = UDim.new(0, 4)
                mel_6.HorizontalAlignment = Enum.HorizontalAlignment.Center
                mel_6.Parent = mel_8
                return mel_8 
            end
            cD = {
                ["FUN"] = uD("Fun", 1),
                ["GENERAL"] = uD("General", 2),
                ["VISUALS"] = uD("Visuals", 3),
                ["MOVEMENT"] = uD("Movement", 4),
                ["UTILITY"] = uD("Utility", 5),
                ["COMBAT"] = uD("Combat", 6)
            }
            local function XD(arg1_4, arg2_4, arg3_4, arg4_4, arg5_4, arg6_4, arg7_4, ...)
                A = arg5_4
                r39 = arg2_4
                r40 = arg3_4
                r41 = arg4_4
                r42 = arg6_4
                r43 = arg7_4
                mel_11 = Instance.new("Frame")
                mel_11.Name = r27()
                mel_11.Size = UDim2.new(1, -4, 0, 38)
                mel_11.BackgroundTransparency = 1
                mel_7 = arg1_4
                mel_11.Parent = mel_7
                r44 = Instance.new("TextLabel")
                r44.Size = UDim2.new(1, 0, 0, 18)
                r44.BackgroundTransparency = 1
                r44.Text = r39 .. ": " .. tostring(A)
                r44.TextColor3 = r32.TextMuted
                r44.Font = Enum.Font.Code
                r44.TextSize = 11
                r44.Parent = mel_11
                r45 = Instance.new("TextButton")
                r45.Name = r27()
                r45.Size = UDim2.new(1, -10, 0, 4)
                r45.Position = UDim2.new(0, 5, 0, 22)
                r45.BackgroundColor3 = r32.Border
                r45.BackgroundTransparency = 0.5
                r45.Text = ""
                r45.Parent = mel_11
                r46 = Instance.new("Frame")
                r46.Size = UDim2.new((A - r40) / (r41 - r40), 0, 1, 0)
                r46.BackgroundColor3 = r32.Accent
                r46.BorderSizePixel = 0
                r46.Parent = r45
                local function r47(arg1_5, ...)
                    k = math.clamp((arg1_5.Position.X - r45.AbsolutePosition.X) / r45.AbsoluteSize.X, 0, 1)
                    r46.Size = UDim2.new(k, 0, 1, 0)
                    z = math.floor(r40 + k * (r41 - r40))
                    r44.Text = r39 .. ": " .. tostring(z)
                    r31[r42] = z
                    r43(z)
                    return 
                end
                r48 = false
                mel_10 = r45.InputBegan
                mel_10.Connect(mel_10, function(arg1_6, ...)
                    mel_1 = arg1_6
                    if mel_1.UserInputType == Enum.UserInputType.MouseButton1 or mel_1.UserInputType == Enum.UserInputType.Touch then
                        r48 = true
                        r47(mel_1)
                    end
                    return 
                end)
                mel_10 = r25.InputChanged
                mel_10.Connect(mel_10, function(arg1_7, ...)
                    mel_1 = arg1_7
                    if r48 and mel_1.UserInputType == Enum.UserInputType.MouseMovement then
                        r47(mel_1)
                    end
                    return 
                end)
                mel_10 = r25.InputEnded
                mel_10.Connect(mel_10, function(arg1_8, ...)
                    mel_1 = arg1_8
                    if mel_1.UserInputType == Enum.UserInputType.MouseButton1 or mel_1.UserInputType == Enum.UserInputType.Touch then
                        r48 = false
                    end
                    return 
                end)
                table.insert(r33, {
                    ["Instance"] = mel_11,
                    ["Text"] = r39,
                    ["Update"] = function(arg1_9, ...)
                        mel_1 = arg1_9
                        r46.Size = UDim2.new(math.clamp((mel_1 - r40) / (r41 - r40), 0, 1), 0, 1, 0)
                        r44.Text = r39 .. ": " .. tostring(mel_1)
                        return 
                    end,
                    ["Type"] = "Slider",
                    ["Key"] = r42
                })
                return 
            end
            local function kD(arg1_10, arg2_10, arg3_10, arg4_10, arg5_10, ...)
                z = arg3_10
                r49 = arg4_10
                k = arg2_10
                r50 = arg5_10
                mel_8 = Instance.new("Frame")
                mel_8.Name = r27()
                mel_8.Size = UDim2.new(1, -4, 0, 44)
                mel_8.BackgroundTransparency = 1
                mel_7 = arg1_10
                mel_8.Parent = mel_7
                mel_6 = Instance.new("TextLabel")
                mel_6.Size = UDim2.new(1, 0, 0, 16)
                mel_6.BackgroundTransparency = 1
                mel_7 = k
                mel_6.Text = mel_7
                mel_6.TextColor3 = r32.TextMuted
                mel_6.Font = Enum.Font.Code
                mel_6.TextSize = 11
                mel_6.Parent = mel_8
                r51 = Instance.new("TextButton")
                r51.Name = r27()
                r51.Size = UDim2.new(1, 0, 0, 24)
                r51.Position = UDim2.new(0, 0, 0, 18)
                r51.BackgroundColor3 = r32.DropdownBg
                mel_10 = r51
                mel_10.Text = z[1] or "None"
                r51.TextColor3 = r32.Text
                r51.Font = Enum.Font.Code
                r51.TextSize = 12
                r51.Parent = mel_8
                a = Instance.new("UIStroke")
                a.Color = r32.Border
                a.Transparency = r32.BorderTransparency
                a.Thickness = 1
                a.Parent = r51
                r52 = Instance.new("Frame")
                r52.Name = r27()
                r52.Size = UDim2.new(1, 0, 0, math.clamp(#z * 24, 24, 120))
                r52.Position = UDim2.new(0, 0, 1, 2)
                r52.BackgroundColor3 = r32.DropdownBg
                r52.Visible = false
                r52.ZIndex = 20
                r52.Parent = r51
                h = Instance.new("UIListLayout")
                h.Parent = r52
                r53 = Instance.new("ScrollingFrame")
                r53.Size = UDim2.new(1, 0, 1, 0)
                r53.BackgroundTransparency = 1
                r53.BorderSizePixel = 0
                r53.ScrollBarThickness = 2
                r53.Parent = r52
                h.Parent = r53
                local function mel_14(arg1_11, ...)
                    mel_1 = arg1_11
                    J = r53
                    A = {
                        J.GetChildren(J)
                    }
                    z = J[3]
                    J = J[1]
                    for z, mel_8 in J, ipairs(y(A)) do
                        A = z
                        if mel_8.IsA(mel_8, "TextButton") then
                            mel_8.Destroy(mel_8)
                        end 
                    end
                    mel_10 = ipairs
                    z = A[2]
                    J = A[3]
                    for J, mel_8 in mel_10(mel_1) do
                        A = J
                        r54 = mel_8
                        mel_6 = Instance.new("TextButton")
                        mel_6.Name = r27()
                        mel_6.Size = UDim2.new(1, 0, 0, 24)
                        mel_6.BackgroundTransparency = 1
                        mel_6.Text = r54
                        mel_6.TextColor3 = r32.TextMuted
                        mel_6.Font = Enum.Font.Code
                        mel_6.TextSize = 11
                        mel_6.ZIndex = 21
                        mel_6.Parent = r53
                        mel_10 = mel_6.MouseButton1Click
                        mel_10.Connect(mel_10, function(...)
                            r51.Text = r54
                            r52.Visible = false
                            r31[r49] = r54
                            r50(r54)
                            return 
                        end) 
                    end
                    r52.Size = UDim2.new(1, 0, 0, math.clamp(#mel_1 * 24, 24, 120))
                    r53.CanvasSize = UDim2.new(0, 0, 0, #mel_1 * 24)
                    return 
                end
                mel_14(z)
                mel_10 = r51.MouseButton1Click
                mel_10.Connect(mel_10, function(...)
                    r52.Visible = not r52.Visible
                    return 
                end)
                table.insert(r33, {
                    ["Instance"] = mel_8,
                    ["Text"] = k,
                    ["Update"] = function(arg1_12, ...)
                        r51.Text = tostring(arg1_12)
                        return 
                    end,
                    ["Type"] = "Dropdown",
                    ["Key"] = r49
                })
                return mel_14, r51 
            end
            local function gD(arg1_13, arg2_13, arg3_13, arg4_13, ...)
                r55 = arg2_13
                r56 = arg3_13
                r57 = arg4_13
                r58 = Instance.new("TextButton")
                r58.Name = r27()
                r58.Size = UDim2.new(1, -4, 0, 26)
                r58.BackgroundTransparency = 1
                r58.Text = r55 .. ": OFF"
                r58.TextColor3 = r32.TextMuted
                r58.Font = Enum.Font.Code
                r58.TextSize = 12
                mel_8 = arg1_13
                r58.Parent = mel_8
                local function r59(arg1_14, ...)
                    mel_1 = arg1_14
                    mel_10 = r58
                    if mel_1 then
                        mel_8 = ": ON"
                    end
                    mel_10 = mel_10
                    mel_10 = mel_10
                    mel_10.Text = r55 .. (mel_1 or ": OFF")
                    mel_10 = r58
                    mel_10 = mel_10
                    if mel_1 then
                        mel_10 = mel_10
                        mel_10.TextColor3 = mel_1 and r32.Accent
                        return
                    else
                        k = r32.TextMuted
                    end 
                end
                mel_10 = r58.MouseButton1Click
                mel_10.Connect(mel_10, function(...)
                    r31[r56] = not r31[r56]
                    r59(r31[r56])
                    r57(r31[r56])
                    return 
                end)
                table.insert(r33, {
                    ["Instance"] = r58,
                    ["Text"] = r55,
                    ["Update"] = r59,
                    ["Type"] = "Toggle",
                    ["Key"] = r56
                })
                return 
            end
            local function r60(...)
                z = r33
                k = 67[3]
                mel_1 = 67[2]
                for k, A in ipairs("ipairs") do
                    mel_8 = r31[A.Key]
                    if mel_8 ~= nil then
                        A.Update(mel_8)
                    end 
                end
                return 
            end
            local function AD(arg1_15, ...)
                r61 = arg1_15
                r62 = Instance.new("TextButton")
                r62.Name = r27()
                r62.Size = UDim2.new(1, 0, 0, 30)
                r62.BackgroundTransparency = 1
                r62.Text = " " .. r61
                r62.TextColor3 = r32.TextMuted
                r62.Font = Enum.Font.Code
                r62.TextSize = 12
                r62.TextXAlignment = Enum.TextXAlignment.Left
                r62.ZIndex = 11
                r62.Parent = r35
                mel_10 = r62.MouseEnter
                mel_10.Connect(mel_10, function(...)
                    r62.TextColor3 = r32.Text
                    return 
                end)
                mel_10 = r62.MouseLeave
                mel_10.Connect(mel_10, function(...)
                    r62.TextColor3 = r32.TextMuted
                    return 
                end)
                mel_10 = r62.MouseButton1Click
                mel_10.Connect(mel_10, function(...)
                    r35.Visible = false
                    if r61 == "Save" then
                        r63()
                    else
                        if r61 == "Default" then
                            z = r31
                            mel_1 = J[2]
                            k = J[3]
                            for k, A in pairs(mel_7) do
                                if type(r31[k]) == "boolean" then
                                    r60[k] = false
                                else
                                    if type(r31[k]) == "number" then
                                        if k == "WalkSpeed" then
                                            r60[k] = 16
                                        else
                                            if k == "JumpPower" then
                                                r60[k] = 50
                                            else
                                                if k == "CameraFOV" then
                                                    r60[k] = 70
                                                else
                                                    r60[k] = 0
                                                end
                                            end
                                        end
                                    else
                                        if type(r31[k]) == "string" then
                                            r31[k] = "None"
                                        end
                                    end
                                end 
                            end
                            r31.TargetPart = "Head"
                            r31.AimbotFOV = 100
                            r31.Smoothness = 1
                            r31.HitboxSize = 2
                            r31.HitboxTransparency = 0.5
                            r31.CrosshairColor = Color3.fromRGB(255, 255, 255)
                            r31.CrosshairStyle = "Dot"
                            r31.ESPColor = Color3.fromRGB(255, 0, 100)
                            r31.SpinSpeed = 40
                            r31.BangSpeed = 30
                            r60()
                        else
                            if r61 == "Rage" then
                                r31.RageBot = true
                                r31.AimbotEnabled = true
                                r31.HitboxSize = 25
                                r31.HitboxTransparency = .6
                                r31.NoClip = true
                                r31.InfiniteJump = true
                                r31.WalkSpeed = 120
                                r60()
                            end
                            return
                        end
                    end 
                end)
                return 
            end
            local function r63(...)
                if writefile then
                    mel_10 = r26
                    writefile("ALZ_Config.json", mel_10.JSONEncode(mel_10, r31))
                end
                return 
            end
            AD("Default")
            AD("Rage")
            AD("Save")
            xD = C.MouseButton1Click
            xD.Connect(xD, function(...)
                r35.Visible = not r35.Visible
                return 
            end)
            gD(cD.COMBAT, "Aimbot", "AimbotEnabled", function(arg1_16, ...)
                mel_1 = arg1_16
                return 
            end)
            gD(cD.COMBAT, "Ragebot", "RageBot", function(arg1_17, ...)
                mel_1 = arg1_17
                return 
            end)
            kD(cD.COMBAT, "Target Part", {
                "Head",
                "HumanoidRootPart",
                "Torso"
            }, "TargetPart", function(arg1_18, ...)
                mel_1 = arg1_18
                return 
            end)
            gD(cD.COMBAT, "Wall Check", "WallCheck", function(arg1_19, ...)
                mel_1 = arg1_19
                return 
            end)
            kD(cD.COMBAT, "Team Filter", {
                "None",
                "Teammate Icon Check"
            }, "TeamCheckMode", function(arg1_20, ...)
                mel_1 = arg1_20
                return 
            end)
            XD(cD.COMBAT, "FOV Size", 30, 400, 100, "AimbotFOV", function(arg1_21, ...)
                mel_1 = arg1_21
                return 
            end)
            XD(cD.COMBAT, "Smoothness", 1, 10, 1, "Smoothness", function(arg1_22, ...)
                mel_1 = arg1_22
                return 
            end)
            XD(cD.COMBAT, "Hitbox Expander", 2, 100, 2, "HitboxSize", function(arg1_23, ...)
                mel_1 = arg1_23
                return 
            end)
            gD(cD.COMBAT, "Triggerbot", "TriggerbotEnabled", function(arg1_24, ...)
                mel_1 = arg1_24
                return 
            end)
            gD(cD.GENERAL, "Bullet Tracers", "BulletTracers", function(arg1_25, ...)
                mel_1 = arg1_25
                return 
            end)
            gD(cD.GENERAL, "Reload Overlay", "ReloadTimer", function(arg1_26, ...)
                mel_1 = arg1_26
                return 
            end)
            gD(cD.GENERAL, "Performance HUD", "PerformanceHUD", function(arg1_27, ...)
                mel_1 = arg1_27
                return 
            end)
            XD(cD.GENERAL, "Field Of View", 50, 120, 70, "CameraFOV", function(arg1_28, ...)
                mel_1 = arg1_28
                return 
            end)
            gD(cD.FUN, "Spinbot", "SpinBot", function(arg1_29, ...)
                mel_1 = arg1_29
                return 
            end)
            XD(cD.FUN, "Spin Speed", 10, 150, 40, "SpinSpeed", function(arg1_30, ...)
                mel_1 = arg1_30
                return 
            end)
            gD(cD.FUN, "Bang", "BangEnabled", function(arg1_31, ...)
                mel_1 = arg1_31
                return 
            end)
            eD = {
                kD(cD.FUN, "Target Selection", {
                    "None"
                }, "BangTarget", function(arg1_32, ...)
                    mel_1 = arg1_32
                    return 
                end)
            }
            r64 = kD(cD.FUN, "Target Selection", {
                "None"
            }, "BangTarget", function(arg1_33, ...)
                mel_1 = arg1_33
                return 
            end)
            r65 = eD[2]
            gD(cD.FUN, "Head Spin", "DerpHead", function(arg1_34, ...)
                mel_1 = arg1_34
                return 
            end)
            gD(cD.FUN, "Lean", "MatrixLean", function(arg1_35, ...)
                mel_1 = arg1_35
                return 
            end)
            gD(cD.FUN, "Lay Down", "LayDown", function(arg1_36, ...)
                mel_1 = arg1_36
                return 
            end)
            gD(cD.FUN, "Float", "AirWalk", function(arg1_37, ...)
                mel_1 = arg1_37
                return 
            end)
            gD(cD.FUN, "Look At Target", "FaceTarget", function(arg1_38, ...)
                mel_1 = arg1_38
                return 
            end)
            local function ND(...)
                mel_1 = {
                    "None"
                }
                J = r24
                z = J[3]
                J = J[1]
                for z, mel_8 in J, ipairs(J.GetPlayers(J)) do
                    A = z
                    if mel_8 ~= r29 then
                        table.insert({
                            "None"
                        }, mel_8.Name)
                    end 
                end
                r64(mel_1)
                if not table.find(mel_1, r31.BangTarget) then
                    r31.BangTarget = "None"
                    if r65 then
                        r65.Text = "None"
                    end
                end
                return 
            end
            BD = r24.PlayerAdded
            BD.Connect(BD, ND)
            BD = r24.PlayerRemoving
            BD.Connect(BD, ND)
            task.spawn(ND)
            gD(cD.VISUALS, "Box ESP", "ESPBoxes", function(arg1_39, ...)
                mel_1 = arg1_39
                return 
            end)
            gD(cD.VISUALS, "Chams", "ESPChams", function(arg1_40, ...)
                mel_1 = arg1_40
                return 
            end)
            gD(cD.VISUALS, "Tracers", "ESPTracers", function(arg1_41, ...)
                mel_1 = arg1_41
                return 
            end)
            gD(cD.VISUALS, "Names", "ESPNames", function(arg1_42, ...)
                mel_1 = arg1_42
                return 
            end)
            gD(cD.VISUALS, "Distance", "ESPDistance", function(arg1_43, ...)
                mel_1 = arg1_43
                return 
            end)
            kD(cD.VISUALS, "ESP Theme", {
                "Magenta",
                "Cyan",
                "Green",
                "White"
            }, "ESPColor", function(arg1_44, ...)
                mel_1 = arg1_44
                if mel_1 == "Magenta" then
                    r31.ESPColor = Color3.fromRGB(255, 0, 100)
                else
                    if mel_1 == "Cyan" then
                        r31.ESPColor = Color3.fromRGB(0, 255, 255)
                    else
                        if arg1_44 == "Green" then
                            r31.ESPColor = Color3.fromRGB(0, 255, 0)
                        else
                            if arg1_44 == "White" then
                                r31.ESPColor = Color3.fromRGB(255, 255, 255)
                            end
                            return
                        end
                    end
                end 
            end)
            XD(cD.MOVEMENT, "Speed", 16, 500, 16, "WalkSpeed", function(arg1_45, ...)
                mel_1 = arg1_45
                return 
            end)
            XD(cD.MOVEMENT, "CFrame Speed", 0, 100, 0, "CFrameSpeed", function(arg1_46, ...)
                mel_1 = arg1_46
                return 
            end)
            XD(cD.MOVEMENT, "Jump Power", 50, 200, 50, "JumpPower", function(arg1_47, ...)
                mel_1 = arg1_47
                return 
            end)
            gD(cD.MOVEMENT, "Noclip", "NoClip", function(arg1_48, ...)
                mel_1 = arg1_48
                return 
            end)
            gD(cD.MOVEMENT, "Infinite Jump", "InfiniteJump", function(arg1_49, ...)
                mel_1 = arg1_49
                return 
            end)
            gD(cD.UTILITY, "Crosshair", "CrosshairEnabled", function(arg1_50, ...)
                mel_1 = arg1_50
                return 
            end)
            kD(cD.UTILITY, "Crosshair Style", {
                "Dot",
                "Cross",
                "\xe2\x98\x86"
            }, "CrosshairStyle", function(arg1_51, ...)
                mel_1 = arg1_51
                return 
            end)
            kD(cD.UTILITY, "Crosshair Color", {
                "White",
                "Cyan",
                "Green",
                "Magenta"
            }, "CrosshairColor", function(arg1_52, ...)
                mel_1 = arg1_52
                if mel_1 == "White" then
                    r31.CrosshairColor = Color3.fromRGB(255, 255, 255)
                else
                    if mel_1 == "Cyan" then
                        r31.CrosshairColor = Color3.fromRGB(0, 255, 255)
                    else
                        if arg1_52 == "Green" then
                            r31.CrosshairColor = Color3.fromRGB(0, 255, 0)
                        else
                            if arg1_52 == "Magenta" then
                                r31.CrosshairColor = Color3.fromRGB(255, 0, 255)
                            end
                            return
                        end
                    end
                end 
            end)
            r66 = {}
            local function r67(arg1_53, arg2_53, ...)
                mel_8 = r15("\xf0\xb0\xd2", 31190191765692)
                z = Drawing[r16[mel_8]](arg1_53)
                A = mel_8[3]
                mel_8 = mel_8[1]
                for A, mel_11 in mel_8, pairs(arg2_53) do
                    z[A] = mel_11 
                end
                table.insert(r66, z)
                return z 
            end
            r68 = r67("Circle", {
                ["Color"] = r32.Accent,
                ["Thickness"] = 1,
                ["NumSides"] = 64,
                ["Filled"] = false,
                ["Visible"] = false
            })
            r69 = r67("Text", {
                ["Size"] = 18,
                ["Center"] = true,
                ["Outline"] = true,
                ["Visible"] = false
            })
            r70 = r67("Line", {
                ["Thickness"] = 1,
                ["Visible"] = false
            })
            r71 = r67("Line", {
                ["Thickness"] = 1,
                ["Visible"] = false
            })
            r72 = {}
            fD = r24.PlayerAdded
            fD.Connect(fD, function(arg1_54, ...)
                mel_1 = arg1_54
                if r72[mel_1] then
                    return
                end
                k = {
                    ["BoxOutline"] = r67("Square", {
                        ["Thickness"] = 3,
                        ["Filled"] = false,
                        ["Color"] = Color3.fromRGB(0, 0, 0),
                        ["Transparency"] = .8,
                        ["Visible"] = false
                    }),
                    ["Box"] = r67("Square", {
                        ["Thickness"] = 1,
                        ["Filled"] = false,
                        ["Visible"] = false
                    }),
                    ["HealthBarBg"] = r67("Square", {
                        ["Thickness"] = 1,
                        ["Filled"] = true,
                        ["Color"] = Color3.fromRGB(25, 25, 25),
                        ["Visible"] = false
                    }),
                    ["HealthBar"] = r67("Square", {
                        ["Thickness"] = 1,
                        ["Filled"] = true,
                        ["Visible"] = false
                    }),
                    ["TracerOutline"] = r67("Line", {
                        ["Thickness"] = 3,
                        ["Color"] = Color3.fromRGB(0, 0, 0),
                        ["Transparency"] = .8,
                        ["Visible"] = false
                    }),
                    ["Tracer"] = r67("Line", {
                        ["Thickness"] = 1,
                        ["Visible"] = false
                    }),
                    ["NameTag"] = r67("Text", {
                        ["Size"] = 13,
                        ["Center"] = true,
                        ["Outline"] = true,
                        ["Visible"] = false
                    }),
                    ["Cham"] = Instance.new("Highlight")
                }
                k.Cham.Name = r27()
                k.Cham.FillColor = r31.ESPColor
                k.Cham.FillTransparency = 0.5
                k.Cham.OutlineColor = Color3.fromRGB(255, 255, 255)
                k.Cham.OutlineTransparency = .2
                k.Cham.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                k.Cham.Enabled = false
                if mel_1.Character then
                    k.Cham.Parent = mel_1.Character
                end
                r72[mel_1] = k
                return 
            end)
            fD = r24.PlayerRemoving
            fD.Connect(fD, function(arg1_55, ...)
                mel_1 = arg1_55
                if r72[mel_1] then
                    A = r72
                    J = A[mel_1]
                    k = A[2]
                    J = A[1]
                    for z, mel_8 in pairs(J) do
                        A = z
                        if typeof(mel_8) == "Instance" then
                            mel_8.Destroy(mel_8)
                        else
                            mel_8.Remove(mel_8)
                        end 
                    end
                    r72[mel_1] = nil
                end
                return 
            end)
            oD = r24
            hD = oD[2]
            aD = oD[3]
            for aD, oD in ipairs(oD.GetPlayers(oD)) do
                fD = aD
                if oD ~= r29 then
                    (function(arg1_56, ...)
                        mel_1 = arg1_56
                        if c[vD][mel_1] then
                            return
                        end
                        k = {
                            ["BoxOutline"] = c[BD]("Square", {
                                ["Thickness"] = 3,
                                ["Filled"] = false,
                                ["Color"] = Color3.fromRGB(0, 0, 0),
                                ["Transparency"] = .8,
                                ["Visible"] = false
                            }),
                            ["Box"] = c[BD]("Square", {
                                ["Thickness"] = 1,
                                ["Filled"] = false,
                                ["Visible"] = false
                            }),
                            ["HealthBarBg"] = c[BD]("Square", {
                                ["Thickness"] = 1,
                                ["Filled"] = true,
                                ["Color"] = Color3.fromRGB(25, 25, 25),
                                ["Visible"] = false
                            }),
                            ["HealthBar"] = c[BD]("Square", {
                                ["Thickness"] = 1,
                                ["Filled"] = true,
                                ["Visible"] = false
                            }),
                            ["TracerOutline"] = c[BD]("Line", {
                                ["Thickness"] = 3,
                                ["Color"] = Color3.fromRGB(0, 0, 0),
                                ["Transparency"] = .8,
                                ["Visible"] = false
                            }),
                            ["Tracer"] = c[BD]("Line", {
                                ["Thickness"] = 1,
                                ["Visible"] = false
                            }),
                            ["NameTag"] = c[BD]("Text", {
                                ["Size"] = 13,
                                ["Center"] = true,
                                ["Outline"] = true,
                                ["Visible"] = false
                            }),
                            ["Cham"] = Instance.new("Highlight")
                        }
                        k.Cham.Name = r27()
                        k.Cham.FillColor = r31.ESPColor
                        k.Cham.FillTransparency = 0.5
                        k.Cham.OutlineColor = Color3.fromRGB(255, 255, 255)
                        k.Cham.OutlineTransparency = .2
                        k.Cham.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        k.Cham.Enabled = false
                        if mel_1.Character then
                            k.Cham.Parent = mel_1.Character
                        end
                        c[vD][mel_1] = k
                        return 
                    end)(oD)
                end 
            end
            r73 = {}
            task.spawn(function(...)
                while true do
                    J = r24
                    z = J[3]
                    J = J[1]
                    for z, mel_8 in J, ipairs(J.GetPlayers(J)) do
                        A = z
                        if mel_8 ~= r29 and (mel_8.Character and (2.FindFirstChild(2, "HumanoidRootPart") and 2.FindFirstChild(2, "TeammateIconPart"))) then
                            ({})[mel_8] = true
                        end 
                    end
                    r73 = {}
                    task.wait(0.5) 
                end
                return 
            end)
            local function r74(arg1_57, ...)
                if r31.TeamCheckMode == "None" then
                    return true
                end
                if r31.TeamCheckMode == "Teammate Icon Check" then
                    return not r73[arg1_57]
                end
                return true 
            end
            local function r75(arg1_58, ...)
                mel_1 = arg1_58
                if not r31.WallCheck then
                    return true
                end
                k = r30.CFrame.Position
                A = RaycastParams.new()
                A.FilterDescendantsInstances = {
                    r29.Character,
                    mel_1.Parent
                }
                A.FilterType = Enum.RaycastFilterType.Exclude
                mel_10 = workspace
                return mel_10.Raycast(mel_10, k, mel_1.Position - k, A) == nil 
            end
            local function r76(...)
                k = r31.AimbotFOV
                z = r30.ViewportSize / 2
                mel_8 = r24
                J = mel_8[2]
                A = mel_8[3]
                mel_8 = "ipairs"
                for A, mel_11 in ipairs(mel_8.GetPlayers(mel_8)) do
                    mel_6 = A
                    Y = r16
                    mel_10 = Env[mel_7]
                    if mel_11 ~= c[Y] and (mel_11.Character and Y.FindFirstChild(Y, r31.TargetPart == "UpperTorso" and "UpperTorso" or r31.TargetPart)) then
                        mel_10 = r74
                        if mel_10(mel_11) then
                            M = mel_11.Character[mel_14 == mel_15 and "UpperTorso" or r31.TargetPart]
                            mel_10 = r30
                            mel_15 = {
                                mel_10.WorldToViewportPoint(mel_10, M.Position)
                            }
                            f = mel_15[2]
                            h = mel_10.WorldToViewportPoint(mel_10, M.Position)
                            if f then
                                r75(M)
                            end
                            if f then
                                mel_14 = (Vector2.new(h.X, h.Y) - r30[r16[r15("\xf8T\x9bC\xe0\xf8\x1d,\x90\x1c\x81\xaa", a)]] / 2).Magnitude
                                mel_10 = mel_14 < r31.AimbotFOV
                                if mel_10 then
                                    mel_10 = (Vector2.new(h.X, h[r16[m]]) - z)[mel_15]
                                    k = mel_14
                                    mel_1 = mel_11.Character[a]
                                end
                            end
                        end
                    end 
                end
                return nil 
            end
            local function r77(...)
                k = math.huge
                A = r24
                z = A[2]
                A = A[1]
                for J, mel_6 in ipairs(A.GetPlayers(A)) do
                    mel_8 = J
                    mel_15 = r16
                    mel_10 = ipairs
                    if mel_6 ~= r29 and (mel_6.Character and mel_15.FindFirstChild(mel_15, r31.TargetPart == "UpperTorso" and "UpperTorso" or r31.TargetPart)) then
                        if r74(mel_6) then
                            M = mel_6.Character[f == mel_14 and "UpperTorso" or r31.TargetPart].Position - r30.CFrame.Position
                            mel_10 = (M.Magnitude and M) < math.huge
                        end
                    end 
                end
                return nil 
            end
            YD = r25.JumpRequest
            YD.Connect(YD, function(...)
                mel_7 = r31.InfiniteJump and r29.Character
                if mel_7 then
                    mel_10 = r29.Character
                    mel_7 = mel_10.FindFirstChildOfClass(mel_10, "Humanoid")
                    mel_7.ChangeState(mel_7, Enum.HumanoidStateType.Jumping)
                end
                return 
            end)
            r78 = 0
            r79 = 0
            r80 = 1
            YD = A.GetService(A, "RunService").RenderStepped
            YD.Connect(YD, function(...)
                mel_1 = r30.ViewportSize / 2
                k = mel_1
                r68.Position = k
                r68.Radius = r31.AimbotFOV
                mel_10 = r68
                mel_10.Visible = r31.AimbotEnabled and not r31.RageBot
                r30.FieldOfView = r31.CameraFOV
                A = r15("f\xa3)\x04\x18\x85G\xdc;\xfdI\x18\x14\t\xc4\xf3", 5125156161874)
                if r31[r16[A]] then
                    if r31.CrosshairStyle == "Dot" or r31.CrosshairStyle == "\xe2\x98\x86" then
                        r70.Visible = false
                        r71.Visible = false
                        r69.Position = r30.ViewportSize / 2 - Vector2.new(0, r69.TextBounds.Y / 2)
                        z = mel_10
                        r69.Color = z
                        mel_10 = r69
                        mel_10 = mel_10
                        mel_10 = mel_10
                        mel_10.Text = r31.CrosshairStyle == "Dot" and "." or r31.CrosshairStyle
                        r69.Visible = true
                    else
                        if r31.CrosshairStyle == "Cross" then
                            r69.Visible = false
                            r70.From = mel_1 - Vector2.new(10, 0)
                            r70.To = mel_1 + Vector2.new(10, 0)
                            z = mel_10
                            r70.Color = z
                            r70.Visible = true
                            r71.From = mel_1 - Vector2.new(0, 10)
                            r71.To = mel_1 + Vector2.new(0, 10)
                            r71.Color = k
                            r71.Visible = true
                        end
                    end
                else
                    r69.Visible = false
                    r70.Visible = false
                    r71.Visible = false
                end
                J = r72
                J = A[1]
                k = A[2]
                for z, mel_8 in pairs(J) do
                    mel_6 = z.Character
                    if mel_6 then
                        mel_11 = mel_6.FindFirstChild(mel_6, "HumanoidRootPart")
                    end
                    if mel_6 then
                        a = mel_6.FindFirstChild(mel_6, "Head")
                    end
                    M = mel_6
                    if mel_6 then
                        M = mel_6.FindFirstChildOfClass(mel_6, "Humanoid")
                    end
                    if mel_6 then
                        if mel_6 then
                            if mel_6 then
                                D = mel_6.Health > 0
                                if D then
                                    r = r74(z)
                                end
                                mel_10 = A[r16[r15("vh@\xc5\xa1\x81\x8f\xe4k", f)]]
                                mel_15 = D
                            end
                            mel_10 = A[r16[r15("vh@\xc5\xa1\x81\x8f\xe4k", f)]]
                            f = mel_6
                        end
                        mel_10 = A[r16[r15("vh@\xc5\xa1\x81\x8f\xe4k", f)]]
                        h = a
                    end
                    if mel_6 then
                        mel_10 = r30
                        h = mel_10.WorldToViewportPoint(mel_10, mel_6.Position)
                        if r31.ESPChams then
                            if mel_8.Cham.Parent ~= mel_6 then
                                mel_8.Cham.Parent = mel_10
                            end
                            mel_8.Cham.FillColor = r31.ESPColor
                            mel_8.Cham.Enabled = true
                        else
                            mel_8.Cham.Enabled = false
                        end
                        if mel_15[2] then
                            mel_10 = r30
                            mel_14 = mel_10.WorldToViewportPoint(mel_10, mel_6.Position + Vector3.new(0, 0.5, 0))
                            mel_10 = r30
                            Y = math.abs(mel_14.Y - mel_10.WorldToViewportPoint(mel_10, mel_6.Position - Vector3.new(0, 3, 0)).Y)
                            r = Y / 1.5
                            if r31.ESPBoxes then
                                mel_8.BoxOutline.Size = Vector2.new(r, Y)
                                mel_8.BoxOutline.Position = Vector2.new(h.X - r / 2, mel_14.Y)
                                mel_8.BoxOutline.Visible = true
                                mel_8.Box.Size = Vector2.new(r, Y)
                                mel_8.Box.Position = Vector2.new(h.X - r / 2, mel_14.Y)
                                mel_8.Box.Color = r31.ESPColor
                                mel_8.Box.Visible = true
                                T = math.clamp(mel_6.Health / mel_6.MaxHealth, 0, 1)
                                D = Y * T
                                S = Vector2.new(h.X - r / 2 - 6, mel_14.Y)
                                mel_8.HealthBarBg.Size = Vector2.new(2, Y)
                                m = Vector2.new(h.X - r / 2 - 6, mel_14.Y)
                                mel_8.HealthBarBg.Position = m
                                mel_8.HealthBarBg.Visible = true
                                mel_8.HealthBar.Size = Vector2.new(2, D)
                                mel_8.HealthBar.Position = S + Vector2.new(0, Y - D)
                                mel_8.HealthBar.Color = Color3.fromRGB(255 - 255 * T, 255 * T, 0)
                                mel_8.HealthBar.Visible = true
                            else
                                mel_8.Box.Visible = false
                                mel_8.BoxOutline.Visible = false
                                mel_8.HealthBar.Visible = false
                                mel_8.HealthBarBg.Visible = false
                            end
                            if r31.ESPTracers then
                                mel_8.TracerOutline.From = Vector2.new(r30.ViewportSize.X / 2, r30.ViewportSize.Y)
                                mel_8.TracerOutline.To = Vector2.new(h.X, h.Y)
                                mel_8.TracerOutline.Visible = true
                                mel_8.Tracer.From = Vector2.new(r30.ViewportSize.X / 2, r30.ViewportSize.Y)
                                mel_8.Tracer.To = Vector2.new(h.X, h.Y)
                                mel_8.Tracer.Color = r31.ESPColor
                                mel_8.Tracer.Visible = true
                            else
                                mel_8.Tracer.Visible = false
                                mel_8.TracerOutline.Visible = false
                            end
                            if r31.ESPNames or r31.ESPDistance then
                                if r31.ESPNames then
                                    T = "" .. z.Name
                                end
                                if r31.ESPDistance then
                                    mel_10 = mel_10
                                    mel_10 = mel_10
                                    mel_10 = mel_10
                                    mel_10 = mel_10
                                    T = "" .. (r31.ESPNames and " [" or "") .. math.floor((r30.CFrame.Position - mel_6.Position).Magnitude) .. " studs" .. (r31.ESPNames and "]" or "")
                                end
                                m = ""
                                mel_8.NameTag.Text = m
                                mel_8.NameTag.Position = Vector2.new(mel_10.WorldToViewportPoint(mel_10, mel_6.Position).X, mel_14.Y - 15)
                                mel_8.NameTag.Color = r31.ESPColor
                                mel_8.NameTag.Visible = true
                            else
                                mel_8.NameTag.Visible = false
                            end
                        else
                            mel_8.Box.Visible = false
                            mel_8.BoxOutline.Visible = false
                            mel_8.HealthBar.Visible = false
                            mel_8.HealthBarBg.Visible = false
                            mel_8.Tracer.Visible = false
                            mel_8.TracerOutline.Visible = false
                            mel_8.NameTag.Visible = false
                        end
                    else
                        mel_8.Cham.Enabled = false
                        mel_8.Box.Visible = false
                        mel_8.BoxOutline.Visible = false
                        mel_8.HealthBar.Visible = false
                        mel_8.HealthBarBg.Visible = false
                        mel_8.Tracer.Visible = false
                        mel_8.TracerOutline.Visible = false
                        mel_8.NameTag.Visible = false
                    end 
                end
                if r31.RageBot then
                    z = r77()
                    if z then
                        r30.CFrame = CFrame.new(r30.CFrame.Position, z.Position)
                    end
                else
                    if r31.AimbotEnabled then
                        z = r76()
                        if z then
                            mel_8 = r30.CFrame
                            r30.CFrame = mel_8.Lerp(mel_8, CFrame.new(r30.CFrame.Position, z.Position), 1 / r31.Smoothness)
                        end
                    end
                    z = pairs
                    J = r29.Character
                    if J then
                        J = r29.Character
                        k = J.FindFirstChildOfClass(J, "Humanoid")
                    end
                    mel_10 = z
                    if J then
                        k = r29.Character
                        z = k.FindFirstChildOfClass(k, "Humanoid")
                        k = r29.Character
                        J = k.FindFirstChild(k, "HumanoidRootPart")
                        z.UseJumpPower = true
                        z.WalkSpeed = r31.WalkSpeed
                        z.JumpPower = r31.JumpPower
                        mel_8 = r31.CFrameSpeed > 0
                        k = 360
                        if mel_8 then
                            if J then
                                mel_8 = k.FindFirstChildOfClass(k, "Humanoid").MoveDirection.Magnitude > 0
                            end
                            mel_10 = z
                            k = J
                        end
                        if k then
                            J.CFrame = J.CFrame + z.MoveDirection * r31.CFrameSpeed / 10
                        end
                        r78 = (r78 + r31.SpinSpeed) % 360
                        mel_10 = z
                        if r31.BangEnabled and r31.BangTarget ~= "None" then
                            A = r24
                            M = r16
                            mel_8 = A.FindFirstChild(A, r31.BangTarget)
                            if mel_8 then
                                M = mel_8.Character
                                A = M and M.FindFirstChild(M, "HumanoidRootPart")
                                mel_10 = mel_10
                            end
                            mel_10 = mel_8
                            if mel_8 then
                                A = mel_8.Character.HumanoidRootPart
                                r79 = r79 + r31.BangSpeed * .05 * r80
                                if r79 >= 2.5 then
                                    r80 = -1
                                else
                                    if r79 <= 0.5 then
                                        r80 = 1
                                    end
                                    k.FindFirstChild(k, "HumanoidRootPart").CFrame = mel_8.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, r79)
                                end
                            end
                        else
                            mel_8 = mel_10
                            M = r31.FaceTarget
                            mel_10 = mel_8
                            if M and r31.BangTarget ~= "None" then
                                A = r24
                                mel_8 = A.FindFirstChild(A, r31.BangTarget)
                                if mel_8 then
                                    mel_14 = mel_8.Character
                                    if mel_14 then
                                        mel_14 = A.FindFirstChild(A, h[f]).Character
                                        h = mel_14.FindFirstChild(mel_14, "HumanoidRootPart")
                                    end
                                    mel_10 = mel_10
                                    A = mel_14
                                end
                                mel_10 = mel_8
                                if mel_8 then
                                    J.CFrame = CFrame.new(J.Position, Vector3.new(mel_8.Character.HumanoidRootPart.Position.X, J.Position.Y, mel_8.Character.HumanoidRootPart.Position.mel_14))
                                end
                            else
                                M = r31.SpinBot
                                A = "Character"
                                if M then
                                    k.FindFirstChild(k, "HumanoidRootPart")
                                end
                                mel_10 = mel_10
                                if A then
                                    J.CFrame = CFrame.new(J.Position) * CFrame.Angles(0, math.rad(r78), 0)
                                end
                                A = r29.Character
                                mel_8 = A.FindFirstChild(A, "Neck", true)
                                A = r29.Character
                                mel_14 = r15
                                M = A.FindFirstChild(A, "Waist", true)
                                if mel_8 then
                                    mel_10 = mel_10
                                    A = mel_8.IsA(mel_8, "Motor10") or mel_8.IsA(mel_8, "Motor6D")
                                end
                                mel_10 = mel_10
                                if mel_8 then
                                    A = "C0"
                                    mel_14 = r31.DerpHead and CFrame.new(mel_8.C0.Position) * CFrame.Angles(math.rad(r78 * 2), math.rad(r78 * 4), 0)
                                    mel_10 = mel_10
                                    h = mel_14
                                    if mel_14 then
                                        A.FindFirstChild(A, "Neck", true).C0 = mel_14
                                        mel_10 = mel_10
                                        if M then
                                            mel_10 = f
                                            A = M.IsA(M, "Motor10") or M.IsA(M, "Motor6D")
                                        end
                                        mel_10 = mel_10
                                        if M then
                                            A = "C0"
                                            f = h
                                            mel_14 = r31.MatrixLean and CFrame.new(A.FindFirstChild(A, r16[mel_15], f).C0.Position) * CFrame.Angles(math.rad(-65), 0, 0)
                                            h = mel_14
                                            mel_10 = h
                                            if mel_14 then
                                                mel_10 = h
                                                A.FindFirstChild(A, r16[mel_15], f).C0 = mel_14
                                                h = mel_10
                                                f = r31.LayDown
                                                A = r31.AirWalk
                                                if f then
                                                    k.FindFirstChild(k, "HumanoidRootPart")
                                                end
                                                mel_10 = h
                                                if A then
                                                    J.CFrame = J.CFrame * CFrame.Angles(math.rad(-90), 0, 0)
                                                end
                                                f = r31.AirWalk
                                                if f then
                                                    k.FindFirstChild(k, "HumanoidRootPart")
                                                end
                                                mel_10 = mel_10
                                                if f then
                                                    mel_10 = mel_10
                                                    if not r81 or not r81.Parent then
                                                        r81 = Instance.new("Part")
                                                        r81.Name = r27()
                                                        r81.Size = Vector3.new(6, 0.5, 6)
                                                        r81.Transparency = 1
                                                        r81.Anchored = true
                                                        r81.CanCollide = true
                                                        r81.Parent = workspace
                                                    end
                                                    r81.CFrame = CFrame.new(J.Position.X, J.Position.Y - 3.25, J.Position.mel_14)
                                                else
                                                    if r81 then
                                                        A = r81
                                                        A.Destroy(A)
                                                    end
                                                    f = r24
                                                    J = f[1]
                                                    mel_8 = f[2]
                                                    for M, f in ipairs(f.GetPlayers(f)) do
                                                        z = M
                                                        Y = f ~= r29
                                                        if Y then
                                                            T = f.Character
                                                            if T then
                                                                T = f.Character
                                                                Y = T.FindFirstChild(T, "HumanoidRootPart")
                                                            end
                                                            mel_10 = h
                                                            mel_14 = T
                                                        end
                                                        mel_10 = h
                                                        if Y then
                                                            mel_14 = f.Character.HumanoidRootPart
                                                            Y = r
                                                            r = r31.HitboxSize > 2
                                                            mel_15 = r31.NoClip
                                                            if r then
                                                                r74(f)
                                                            end
                                                            mel_10 = Y
                                                            if mel_15 then
                                                                mel_14.Size = Vector3.new(r31.HitboxSize, r31.HitboxSize, r31.HitboxSize)
                                                                mel_14.Transparency = r31.HitboxTransparency
                                                                mel_14.CanCollide = false
                                                            else
                                                                mel_14.Size = Vector3.new(2, 2, 1)
                                                                mel_14.Transparency = 1
                                                                mel_14.CanCollide = true
                                                            end
                                                            mel_10 = mel_10
                                                            if r31.NoClip and r29.Character then
                                                                S = r29.Character
                                                                Y = S[1]
                                                                r = S[2]
                                                                for T, S in ipairs(S.GetChildren(S)) do
                                                                    mel_15 = T
                                                                    if S.IsA(S, "BasePart") then
                                                                        S.CanCollide = false
                                                                    end 
                                                                end
                                                            end
                                                        end 
                                                    end
                                                    return
                                                end
                                            else
                                                h = CFrame.new(A.FindFirstChild(A, r16[mel_15], f).C0.Position)
                                            end
                                        end
                                    else
                                        h = CFrame.new(A.FindFirstChild(A, "Neck", true).C0.Position)
                                    end
                                end
                            end
                        end
                    end
                end 
            end)
            YD = r37.ChildAdded
            YD.Connect(YD, r38)
            task.spawn(r38)
            HD = P.InputBegan
            HD.Connect(HD, function(arg1_59, ...)
                r86 = arg1_59
                z = r86.UserInputType
                if z == Enum.UserInputType.MouseButton1 or r86.UserInputType == Enum.UserInputType.Touch then
                    r82 = true
                    r84 = r86.Position
                    r85 = r34.Position
                    z = r86.Changed
                    z.Connect(z, function(...)
                        if r86.UserInputState == Enum.UserInputState.End then
                            r82 = false
                        end
                        return 
                    end)
                end
                return 
            end)
            HD = P.InputChanged
            HD.Connect(HD, function(arg1_60, ...)
                mel_1 = arg1_60
                if mel_1.UserInputType == Enum.UserInputType.MouseMovement or mel_1.UserInputType == Enum.UserInputType.Touch then
                    mel_10 = arg1_60
                    r83 = mel_10
                end
                return 
            end)
            HD = r25.InputChanged
            HD.Connect(HD, function(arg1_61, ...)
                mel_1 = arg1_61
                if mel_1 == r83 and r82 then
                    k = mel_1.Position - r84
                    r34.Position = UDim2.new(r85.X.Scale, r85.X.Offset + k.X, r85.Y.Scale, r85.Y.Offset + k.Y)
                end
                return 
            end)
            r87 = true
            HD = nD.MouseButton1Click
            HD.Connect(HD, function(...)
                mel_10 = not r87
                r87 = mel_10
                r37.Visible = r87
                mel_7 = r34
                mel_1 = "Size"
                mel_8 = r87
                if mel_8 then
                    J = UDim2.new(.9, 0, .82, 0)
                end
                mel_10 = mel_10
                if mel_8 then
                    mel_10 = mel_10
                    r34.Size = mel_8
                    if not r87 then
                        r35.Visible = false
                    end
                    return
                else
                    k = UDim2.new(.9, 0, 0, 32)
                end 
            end)
            HD = r25.InputBegan
            HD.Connect(HD, function(arg1_62, arg2_62, ...)
                if not arg2_62 and arg1_62.KeyCode == Enum.KeyCode.RightShift then
                    r34.Visible = not r34.Visible
                end
                return 
            end)
            task.spawn(function(...)
                if isfile and isfile("ALZ_Config.json") then
                    z = {
                        pcall(function(...)
                            mel_10 = r26
                            return mel_10.JSONDecode(mel_10, readfile("ALZ_Config.json")) 
                        end)
                    }
                    mel_1 = z[2]
                    k = pcall(function(...)
                        mel_10 = r26
                        return mel_10.JSONDecode(mel_10, readfile("ALZ_Config.json")) 
                    end)
                    if k then
                        mel_7 = type(mel_1) == "table"
                    end
                    if k then
                        z = 65[2]
                        J = 65[3]
                        A = "pairs"
                        for J, mel_6 in pairs(mel_1) do
                            c[O][J] = mel_6 
                        end
                        c[zD]()
                    end
                end
                return 
            end)
            return
        end
    end
end
return (function(...)
    while true do
        l1 = l2
        l2 = l1
        mel_4() 
    end
    return 
end)()
