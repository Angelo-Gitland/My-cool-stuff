-- This file was generated at discord.gg/syncrypt

local t1 = {}
local v2 = unpack or table.unpack
t1.value1 = nil
t1.value1 = hookmetamethod(game, "__index", function(p1, p2)
    if p1 == workspace and p2 == "GetServerTimeNow" then
        return DateTime.now().UnixTimestamp
    end

    return t1.value1(p1, p2)
end)
if not game:IsLoaded() then
    game.Loaded:Wait()
end
t1.value2 = game:GetService("Players")
t1.value3 = game:GetService("RunService")
game:GetService("TweenService")
t1.value4 = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
t1.value5 = t1.value2.LocalPlayer
while not t1.value5 do
    t1.value2:GetPropertyChangedSignal("LocalPlayer"):Wait()
    t1.value5 = t1.value2.LocalPlayer
end
local s1 = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
t1.value6 = loadstring(game:HttpGet(s1 .. "Library.lua"))()
local v5 = loadstring(game:HttpGet(s1 .. "addons/ThemeManager.lua"))()
local v6 = loadstring(game:HttpGet(s1 .. "addons/SaveManager.lua"))()
t1.value7 = t1.value6.Options
t1.value8 = t1.value6.Toggles
t1.value6.ForceCheckbox = false
t1.value6.ShowToggleFrameInKeybinds = true
t1.value6.ShowCustomCursor = false
t1.value6:SetNotifySide("Left")
local function v7(p3, p4)
    local value6 = t1.value6
    local str = tostring(p3)
    local Notify = value6.Notify
    local v62 = p4 or 10

    Notify(value6, {
		Title = "◈ Veyra Hub",
		Description = str,
		Time = v62
	})
end
t1.value9 = false
t1.value10 = 10
t1.value11 = Color3.fromRGB(0, 255, 0)
t1.value12 = 0.8
t1.value13 = false
t1.value14 = Color3.fromRGB(255, 0, 0)
t1.value15 = false
t1.value16 = Color3.fromRGB(255, 255, 0)
t1.value17 = 0
t1.value18 = false
t1.value19 = false
t1.value20 = 1
t1.value21 = false
t1.value22 = false
t1.value23 = false
t1.value24 = false
t1.value25 = false
t1.value26 = false
t1.value27 = false
t1.value28 = false
t1.value29 = 1.35
t1.value30 = false
t1.value31 = 1
t1.value32 = false
t1.value33 = false
t1.value34 = false
t1.value35 = false
t1.value36 = true
t1.value37 = true
t1.value38 = false
t1.value39 = 0
t1.value40 = 0
t1.value41 = nil
t1.value42 = nil
t1.value43 = nil
t1.value44 = nil
t1.value45 = nil
t1.value46 = 0
t1.value47 = 0
t1.value48 = 0
t1.value49 = {}
local zero = Vector3.zero
t1.value50 = {
	enabled = false,
	side = "Auto",
	reach = "All",
	drift = zero,
	steer = nil,
	lean = 0,
	aimed = false
}
t1.value51 = false
t1.value52 = {
	range = 10,
	stamp = 0,
	gap = 0.35,
	lastBallId = nil,
	firedFor = {},
	connections = {}
}
local t2 = {
	enabled = false,
	move = "Auto",
	netRange = 9,
	lateral = 14,
	reach = 16,
	delay = 0.05,
	cooldown = 0.5,
	autoJump = true,
	firing = false,
	lastFire = 0
}
t1.value53 = nil
t1.value54 = t2
t1.value55 = nil
t1.value56 = {
	dir = nil,
	expiry = 0
}
t1.value57 = nil
t1.value58 = false
t1.value59 = "Style"
t1.value60 = 1
t1.value61 = ""
t1.value62 = true
t1.value63 = ""
t1.value64 = true
t1.value65 = 0.35
t1.value66 = false
t1.value67 = 0
t1.value68 = nil
t1.value69 = nil
t1.value70 = nil
t1.value71 = nil
t1.value53 = nil
t1.value57 = false
t1.value55 = 0
function t1.value72()
    t1.value22 = false
    lockedTeamPosition = nil
    lockedTeamCFrame = nil
    yPositionHistory = {}
end
function t1.value73(p5)
    if t1.value53 then
        t1.value53:Disconnect()
        t1.value53 = nil
    end

    local v66 = p5 and p5:FindFirstChildOfClass("Humanoid")

    if not v66 then
        return
    end

    t1.value53 = v66.Died:Connect(function()
        if not t1.value21 then
            return
        end

        if t1.value57 then
            return
        end

        if tick() - t1.value55 < 5 then
            return
        end

        t1.value55 = tick()
        t1.value57 = true
        pcall(function()
            t1.value4:TeleportToPlaceInstance(game.PlaceId, game.JobId, t1.value5)
        end)
    end)
end
if t1.value5.Character then
    t1.value73(t1.value5.Character)
end
t1.value5.CharacterAdded:Connect(function(character)
    t1.value73(character)
end)
t1.value74 = nil
t1.value75 = false
t1.value74 = 0
function t1.value76()
    while t1.value75 do
        t1.value3.RenderStepped:Wait()

        local Character = t1.value5.Character

        if Character and Character:FindFirstChild("HumanoidRootPart") then
            local MoveDirection = Character.Humanoid.MoveDirection

            if MoveDirection.Magnitude > 0 then
                Character.HumanoidRootPart.CFrame = Character.HumanoidRootPart.CFrame + MoveDirection * t1.value74 / 10
            end
        end
    end
end
function t1.value77()
    local huge = math.huge
    local v69
    local v70 = t1.value5.Character and t1.value5.Character:FindFirstChild("HumanoidRootPart")
    if not v70 then
        return nil
    end
    for _, child in ipairs(workspace:GetChildren()) do
        if child:IsA("Model") and child.Name:find("CLIENT_BALL") or child.Name:match("^CLIENT_BALL_%d+$") then
            local BasePart = child:FindFirstChildWhichIsA("BasePart")

            if BasePart then
                local Magnitude = (BasePart.Position - v70.Position).Magnitude

                if Magnitude < huge then
                    v69 = BasePart
                    huge = Magnitude
                end
            end
        end
    end

    return v69, huge
end
function t1.value50.physics()
    local ok, result = pcall(require, game:GetService("ReplicatedStorage").Common.Physics)

    return ok and result or nil
end
function t1.value50.bounds()
    local v79 = t1.value50.physics()

    if v79 and v79._getCourtlines then
        local ok, result = pcall(v79._getCourtlines)

        if ok then
            ok = result and result:IsA("BasePart")
        end

        if ok then
            return result.Position, result.Size * 0.5, result.Position.Y
        end
    end

    local Map = workspace:FindFirstChild("Map")
    local v83 = Map and Map:FindFirstChild("Court")

    if v83 then
        return v83.Position, v83.Size * 0.5 - Vector3.new(1, 0, 1), v83.Position.Y + v83.Size.Y * 0.5
    end

    return nil
end
function t1.value50.trackBall(p6, p7, p8)
    if p8 <= 0 then
        return
    end

    t1.value50.drift = (p6.Position - p7) / p8
end
function t1.value50.origin()
    local v87 = t1.value77()
    local v88 = t1.value5.Character and t1.value5.Character:FindFirstChild("HumanoidRootPart")

    if not v87 then
        return v88 and v88.Position or Vector3.zero
    end

    local v89 = not v88
    local drift = t1.value50.drift

    if not v89 then
        v89 = typeof(drift) ~= "Vector3" or drift.Magnitude < 1
    end

    if v89 then
        return v87.Position
    end

    local v91 = v87.Position - v88.Position
    local v92 = drift - v88.AssemblyLinearVelocity
    local v93 = v92:Dot(v92)

    if v93 < 1 then
        return v87.Position
    end

    local v94 = math.clamp(-v91:Dot(v92) / v93, 0, 0.45)

    return v87.Position + drift * v94
end
local function v10()
    local v95 = t1.value5.Character and t1.value5.Character:FindFirstChild("HumanoidRootPart")
    local v96, v97, v98 = t1.value50.bounds()
    if not v95 or not v96 then
        return nil
    end
    local v99 = math.max(v97.X - 2, 1)
    local v100 = math.max(v97.Z - 2, 1)
    local Map = workspace:FindFirstChild("Map")
    local v102 = Map and Map:FindFirstChild("BallCollideOnly")
    local v103 = v102 and v102:FindFirstChild("Net")
    local v104 = v103 and v103.Position.Z or v96.Z
    local v105 = t1.value5.Team and t1.value5.Team:GetAttribute("Index")
    local v106 = if v105 ~= 1 then if v105 ~= 2 then not (v104 > v95.Position.Z) and -1 or 1 else -1 else 1
    local v107 = v96.Z + v106 * v100
    local v108 = v96.X + v106 * v99
    local v109 = v96.X - v106 * v99
    local v110 = t1.value50.origin()
    local v111 = v97.Z / 3
    local v112 = 1 - math.clamp(math.abs(v95.Position.Z - v104) / v111, 0, 1)
    t1.value50.lean = v112
    local v113 = v96.Z + v106 * v100 * 0.3
    local reach = t1.value50.reach
    local v115 = reach == "Nearest" or reach ~= "Back" and v112 > 0
    local side = t1.value50.side
    if side == "Left" then
        return Vector3.new(v108, v98, v115 and v113 or v107)
    end
    if side == "Right" then
        return Vector3.new(v109, v98, v115 and v113 or v107)
    end
    local t3 = {}
    if reach ~= "Nearest" then
        t3[#t3 + 1] = {
			at = Vector3.new(v108, v98, v107),
			reward = 0
		}
        t3[#t3 + 1] = {
			at = Vector3.new(v109, v98, v107),
			reward = 0
		}
    end
    if v115 then
        t3[#t3 + 1] = {
			at = Vector3.new(v108, v98, v113),
			reward = 0.45 * v112
		}

        local v118 = #t3 + 1
        local vector3 = Vector3.new(v109, v98, v113)
        local v120 = 0.45 * v112

        t3[v118] = {
			at = vector3,
			reward = v120
		}
    end
    if #t3 == 0 then
        return Vector3.new(v108, v98, v107)
    end
    local CurrentCamera = workspace.CurrentCamera
    local v122 = CurrentCamera and CurrentCamera.CFrame.LookVector or v95.CFrame.LookVector
    local vector3 = Vector3.new(v122.X, 0, v122.Z)
    if vector3.Magnitude < 0.01 then
        return t3[1].at
    end
    local Unit = vector3.Unit
    local t4 = {}
    for _, player in ipairs(t1.value2:GetPlayers()) do
        if player ~= t1.value5 and not t1.value5.Team or player.Team ~= t1.value5.Team then
            local v128 = player.Character and player.Character:FindFirstChild("HumanoidRootPart")

            if v128 then
                t4[#t4 + 1] = Vector3.new(v128.Position.X, v98, v128.Position.Z)
            end
        end
    end
    local v129
    local at
    for _, v in ipairs(t3) do
        local vector3_2 = Vector3.new(v.at.X - v110.X, 0, v.at.Z - v110.Z)

        if vector3_2.Magnitude > 0.01 then
            local n1 = 60

            for _, v3 in ipairs(t4) do
                local Magnitude = (v3 - v.at).Magnitude

                if Magnitude < n1 then
                    n1 = Magnitude
                end
            end

            local v138 = math.min(n1, 45) / 45 + v.reward + vector3_2.Unit:Dot(Unit) * 0.3

            if not v129 or v129 < v138 then
                v129 = v138
                at = v.at
            end
        end
    end

    return at or t3[1].at
end
function t1.value50.facing()
    local v139 = v10()

    if not v139 then
        return nil
    end

    local v140 = t1.value50.origin()
    local vector3 = Vector3.new(v139.X - v140.X, 0, v139.Z - v140.Z)
    local v142 = t1.value5.Character and t1.value5.Character:FindFirstChild("HumanoidRootPart")

    if v142 then
        local Map = workspace:FindFirstChild("Map")
        local v144 = Map and Map:FindFirstChild("BallCollideOnly")
        local v145 = v144 and v144:FindFirstChild("Net")
        local v146 = v145 and v145.Position.Z

        if v146 then
            local v147 = not (v146 < v142.Position.Z) and -1 or 1

            if vector3.Z * v147 >= 0 then
                vector3 = Vector3.new(v139.X - v142.Position.X, 0, v139.Z - v142.Position.Z)
            end

            if vector3.Z * v147 >= 0 then
                vector3 = Vector3.new(vector3.X, 0, -v147 * math.max(math.abs(vector3.Z), 1))
            end
        end
    end

    if vector3.Magnitude < 0.01 then
        return nil
    end

    return vector3.Unit
end
local JumpRequest = UserInputService.JumpRequest
t1.value78 = nil
JumpRequest:Connect(function()
    local Character = t1.value5.Character

    if not Character then
        return
    end

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return
    end

    if t1.value50.enabled then
        local v150 = t1.value77()
        local v151 = v150 and v150.Position
        local elapsed = os.clock()

        task.defer(function()
            task.wait(0.03)

            if v150 and (v151 and v150.Parent) then
                t1.value50.trackBall(v150, v151, os.clock() - elapsed)
            end

            local v716 = t1.value50.facing()

            if v716 and v716.Magnitude > 0 then
                t1.value50.steer = v716
                HumanoidRootPart.CFrame = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart.Position + v716.Unit)
            end
        end)

        return
    end

    if t1.value33 then
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            Humanoid.Jump = true
        end
    end

    if not t1.value27 then
        return
    end

    local CurrentCamera = workspace.CurrentCamera

    if not CurrentCamera then
        return
    end

    local LookVector = CurrentCamera.CFrame.LookVector
    local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if vector3.Magnitude > 0 then
        HumanoidRootPart.CFrame = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart.Position + vector3.Unit)
    end
end)
spawn(function()
    while true do
        if t1.value75 then
            t1.value76()
        else
            wait(0.1)
        end
    end
end)
t1.value79 = {}
t1.value80 = nil
t1.value80 = 0
function t1.value81()
    local timestamp = tick()

    if timestamp - t1.value80 < 0.5 then
        return #t1.value79 >= 20
    end

    t1.value80 = timestamp

    local Character = t1.value5.Character

    if not Character then
        t1.value79 = {}

        return false
    end

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        t1.value79 = {}

        return false
    end

    local PositionY = HumanoidRootPart.Position.Y

    table.insert(t1.value79, PositionY)

    if #t1.value79 > 20 then
        table.remove(t1.value79, 1)
    end

    if #t1.value79 >= 20 then
        for _, v in pairs(t1.value79) do
            if math.abs(v - -1.8135988712311) < 0.1 then
                return false
            end
        end

        return true
    end

    return false
end
t1.value78 = 0
function t1.value82()
    local Character = t1.value5.Character

    if not Character then
        return
    end

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return
    end

    local State = Humanoid:GetState()

    if State == Enum.HumanoidStateType.Jumping or State == Enum.HumanoidStateType.Freefall then
        return
    end

    for _, child in pairs(workspace:GetChildren()) do
        if not (child.Name:find("CLIENT_BALL") and child:IsA("Model")) or not child:FindFirstChildWhichIsA("BasePart") then
            continue
        end

        local ExtendedHitbox = child:FindFirstChild("ExtendedHitbox")

        if ExtendedHitbox and ExtendedHitbox.Color == Color3.fromRGB(0, 255, 0) and (HumanoidRootPart.Position - ExtendedHitbox.Position).Magnitude <= 2 + ExtendedHitbox.Size.X / 2 then
            if tick() - t1.value78 < 0.35 then
                return
            end

            t1.value78 = tick()

            local VirtualInputManager = game:GetService("VirtualInputManager")

            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
            wait(0.05)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)

            return
        end
    end
end
spawn(function()
    while true do
        if t1.value23 then
            pcall(function()
                t1.value82()
            end)
        end

        wait(0.1)
    end
end)
t1.value83 = nil
t1.value84 = nil
t1.value83 = nil
t1.value85 = false
t1.value86 = nil
function t1.value87()
    if not t1.value21 or t1.value84 then
        return
    end

    local Character = t1.value5.Character

    if Character and Character:FindFirstChild("HumanoidRootPart") then
        local HumanoidRootPart = Character.HumanoidRootPart
        local HumanoidRootPartPosition = HumanoidRootPart.Position
        local _ = HumanoidRootPart.CFrame
        local HumanoidRootPartPositionZ = HumanoidRootPartPosition.Z

        if math.abs(HumanoidRootPartPositionZ - -11.018206596375) < 0.5 then
            wait(5)

            if Character and Character:FindFirstChild("HumanoidRootPart") then
                local HumanoidRootPartPosition2 = Character.HumanoidRootPart.Position

                if math.abs(HumanoidRootPartPosition2.Z - -11.018206596375) < 0.5 then
                    t1.value84 = HumanoidRootPartPosition2
                    t1.value83 = Character.HumanoidRootPart.CFrame

                    return
                end
            end
        elseif math.abs(HumanoidRootPartPositionZ - 12.981904029846) < 0.5 then
            wait(5)

            if Character and Character:FindFirstChild("HumanoidRootPart") then
                local HumanoidRootPartPosition3 = Character.HumanoidRootPart.Position

                if math.abs(HumanoidRootPartPosition3.Z - 12.981904029846) < 0.5 then
                    t1.value84 = HumanoidRootPartPosition3
                    t1.value83 = Character.HumanoidRootPart.CFrame
                end
            end
        end
    end
end
function t1.value88()
    if not t1.value84 or not t1.value83 then
        return
    end

    local Character = t1.value5.Character

    if Character and Character:FindFirstChild("HumanoidRootPart") then
        Character.HumanoidRootPart.CFrame = t1.value83
    end
end
spawn(function()
    while true do
        if t1.value21 and not t1.value84 then
            t1.value87()
        end

        wait(0.5)
    end
end)
t1.value89 = game:GetService("ReplicatedStorage")
local ok, result = pcall(function()
    return t1.value89:WaitForChild("Packages"):WaitForChild("_Index"):WaitForChild("sleitnick_knit@1.7.0"):WaitForChild("knit"):WaitForChild("Services")
end)
t1.value90 = result
if ok then
    ok = t1.value90
end
if ok then
    local GameService = t1.value90:WaitForChild("GameService", 10)

    if GameService then
        local RF = GameService:WaitForChild("RF", 5)

        if RF then
            t1.value86 = RF:WaitForChild("Serve", 5)
        end
    end
else
    local ok2, result2 = pcall(function()
        return t1.value89:WaitForChild("Packages"):WaitForChild("_Index"):WaitForChild("sleitnick_knit@1.7.0"):WaitForChild("knit"):WaitForChild("Services"):WaitForChild("GameService"):WaitForChild("RF"):WaitForChild("Serve")
    end)

    if ok2 and result2 then
        t1.value86 = result2
    end
end
pcall(function()
    local v179 = t1.value90 or game:GetService("ReplicatedStorage"):WaitForChild("Packages"):WaitForChild("_Index"):WaitForChild("sleitnick_knit@1.7.0"):WaitForChild("knit"):WaitForChild("Services")
    local BallService = v179:FindFirstChild("BallService")
    local v181 = BallService and BallService:FindFirstChild("RF")

    if v181 then
        t1.value41 = v181:FindFirstChild("Jump")
        t1.value42 = v181:FindFirstChild("Interact")
    end

    local AbilityService = v179:FindFirstChild("AbilityService")
    local v183 = AbilityService and AbilityService:FindFirstChild("RF")

    if v183 then
        t1.value43 = v183:FindFirstChild("UseAbility")
    end

    local GameService = v179:FindFirstChild("GameService")
    local v185 = GameService and GameService:FindFirstChild("RF")

    if v185 then
        t1.value44 = v185:FindFirstChild("RegisterMoved")
    end
end)
t1.value91 = nil
t1.value91 = nil
t1.value92 = nil
t1.value93 = nil
function t1.value93()
    if t1.value91 then
        return t1.value91
    end

    pcall(function()
        local Content = game:GetService("ReplicatedStorage"):FindFirstChild("Content")

        if Content then
            local ActionBypass = Content:FindFirstChild("ActionBypass")

            if ActionBypass and ActionBypass:IsA("ModuleScript") then
                t1.value91 = require(ActionBypass)
            end
        end
    end)

    return t1.value91
end
function t1.value94(p9, p10)
    local v205 = t1.value93()

    if not v205 then
        return nil
    end

    local ok3, result3 = pcall(function()
        if v205.computeBypassParams then
            return v205.computeBypassParams(p9, p10)
        end

        return nil
    end)

    if ok3 and result3 then
        t1.value92 = result3

        return result3
    end

    pcall(function()
        if v205._buildClientParams then
            local _buildClientParams = v205._buildClientParams
            local v720 = p10
            local v721 = _buildClientParams(p9, v720)

            if v721 then
                t1.value92 = v721

                return v721
            end
        end
    end)

    return t1.value92
end
function t1.value95(p11)
    if not p11 then
        return nil
    end

    local num = tonumber(tostring(p11.Name):match("(%d+)"))

    if num then
        return num
    end

    local v188 = p11:GetAttribute("BallId") or p11:GetAttribute("Id")

    return tonumber(v188)
end
function t1.value96(p12, p13, p14)
    local n2 = 3

    if p14 and p14:IsA("BasePart") then
        n2 = math.max(p14.Size.X, p14.Size.Y, p14.Size.Z) * 0.5
    elseif t1.value9 and (t1.value10 and t1.value10 > 0) then
        n2 = math.max(t1.value10 * 0.5, 2)
    end

    local Magnitude = (p12 - p13).Magnitude

    if n2 <= Magnitude then
        return 0
    end

    local v194 = math.max(n2, 0.01)
    local _math = math
    local v196 = 1 - Magnitude / v194

    return _math.clamp(v196, 0, 1)
end
function t1.value97(p15)
    local LookVector = p15.CFrame.LookVector
    local CurrentCamera = workspace.CurrentCamera

    if t1.value26 and CurrentCamera then
        LookVector = CurrentCamera.CFrame.LookVector
    end

    if t1.value50.enabled then
        local v200 = t1.value50.steer or t1.value50.facing()

        if typeof(v200) == "Vector3" and v200.Magnitude > 0.2 then
            LookVector = Vector3.new(v200.X, 0, v200.Z).Unit
        end
    end

    if t1.value56.dir and os.clock() < t1.value56.expiry then
        LookVector = t1.value56.dir
    end

    local vector3 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if vector3.Magnitude < 0.05 then
        vector3 = Vector3.new(p15.CFrame.LookVector.X, 0, p15.CFrame.LookVector.Z)
    end

    local v202 = if not (vector3.Magnitude > 0.05) then Vector3.new(0, 0, -1) else vector3.Unit

    return LookVector.Unit, v202
end
t1.value98 = nil
function t1.value98(p16, p17, p18, p19, p20)
    local v216, v217 = t1.value97(p17)
    local n3 = 1

    if p16 == "Spike" or p16 == "spike" then
        if t1.value30 then
            n3 = math.clamp(tonumber(t1.value31) or 1, 0, 1)
        end

        if t1.value36 and p19 then
            local v219 = t1.value96(p17.Position, (p20 or p19).Position, p20)

            if v219 >= 0.35 then
                n3 = 1
            elseif v219 > 0 then
                n3 = math.max(n3, 0.7 + v219 * 0.3)
            end
        end
    end

    local t5 = {
		Action = p16,
		Charge = n3,
		LookVector = v216,
		TiltDirection = v217,
		MoveDirection = v217,
		From = "Client",
		SpecialCharge = 1E-06
	}
    local v221 = t1.value95(p18)

    if v221 then
        t5.BallId = v221
    end

    if t1.value92 then
        for k, v in pairs(t1.value92) do
            local v224 = k

            if t5[v224] == nil then
                t5[v224] = v
            end
        end
    end

    task.spawn(function()
        t1.value94(p16, {
			Player = t1.value5,
			Action = p16,
			BallId = v221
		})
    end)

    return t5
end
function t1.value99(p21, p22, p23, p24, p25)
    if not t1.value37 or not t1.value42 then
        return false
    end

    return (pcall(function()
        local v722 = t1.value98(p21, p22, p23, p24, p25)

        if t1.value42:IsA("RemoteFunction") then
            t1.value42:InvokeServer(v722)

            return
        end

        t1.value42:FireServer(v722)
    end))
end
function t1.value100()
    pcall(function()
        if t1.value41 then
            if t1.value41:IsA("RemoteFunction") then
                t1.value41:InvokeServer()
            else
                t1.value41:FireServer()
            end
        end

        if t1.value44 then
            pcall(function()
                if t1.value44:IsA("RemoteFunction") then
                    t1.value44:InvokeServer("Jump")

                    return
                end

                t1.value44:FireServer("Jump")
            end)
        end
    end)
end
function t1.value101()
    if not t1.value38 then
        return
    end

    if tick() - t1.value40 < 1.5 then
        return
    end

    if not t1.value43 then
        return
    end

    tick()
    pcall(function()
        if t1.value43:IsA("RemoteFunction") then
            t1.value43:InvokeServer()

            return
        end

        t1.value43:FireServer()
    end)
end
t1.value102 = {
	RequestBan = true,
	SetFlag = true,
	ProccessActionBypasses = true,
	ProcessActionBypasses = true,
	PlayerBanned = true,
	RequestPartyKick = true
}
t1.value103 = nil
t1.value103 = hookmetamethod(game, "__namecall", newcclosure(function(p26, ...)
    local v231 = getnamecallmethod()
    local v232 = select("#", ...)
    local t6 = { ... }

    if v231 == "InvokeServer" or v231 == "FireServer" then
        local s2 = ""
        pcall(function()
            s2 = tostring(p26.Name or "")
        end)
        if t1.value102[s2] then
            return
        end
        pcall(function()
            if t1.value26 and (s2 == "Interact" and type(t6[1]) == "table") then
                local v723 = t6[1]
                local CurrentCamera = workspace.CurrentCamera

                if CurrentCamera and v723.LookVector ~= nil then
                    local LookVector = CurrentCamera.CFrame.LookVector
                    local v726 = typeof(v723.LookVector) == "Vector3" and v723.LookVector.Y
                    local _Vector3 = Vector3
                    local v728 = v726 or 0
                    local v729 = _Vector3.new(LookVector.X, v728, LookVector.Z)

                    if v729.Magnitude > 0.001 then
                        v723.LookVector = v729.Unit
                    end
                end
            end
        end)
        pcall(function()
            if s2 == "Interact" and type(t6[1]) == "table" then
                local v730 = t6[1]
                local str = tostring(v730.Action or "")

                if str == "Spike" or str == "spike" then
                    if t1.value30 then
                        local v732 = tonumber(t1.value31) or 1

                        if v732 < 0 then
                            v732 = 0
                        end

                        if v732 > 1 then
                            v732 = 1
                        end

                        v730.Charge = v732
                    end

                    if t1.value36 then
                        v730.Charge = 1

                        if v730.SpecialCharge == nil or (tonumber(v730.SpecialCharge) or 0) < 1E-06 then
                            v730.SpecialCharge = 1E-06
                        end
                    end

                    if t1.value34 then
                        v730.Charge = 1
                        v730.SpecialCharge = 1
                    end

                    if t1.value50.enabled and typeof(t1.value50.steer) == "Vector3" then
                        local vector3 = Vector3.new(t1.value50.steer.X, 0, t1.value50.steer.Z)

                        if vector3.Magnitude > 0.01 then
                            local Unit = (vector3.Unit - Vector3.new(0, 0.35, 0)).Unit

                            v730.LookVector = Unit

                            if v730.Direction ~= nil then
                                v730.Direction = Unit
                            end
                        end
                    end

                    if t1.value56.dir and os.clock() < t1.value56.expiry then
                        v730.LookVector = t1.value56.dir

                        if v730.Direction ~= nil then
                            v730.Direction = t1.value56.dir
                        end
                    end
                end
            end
        end)
        pcall(function()
            if t1.value19 and (s2 == "Serve" and t6[2] ~= nil) then
                t6[2] = t1.value20
            end
        end)
        pcall(function()
            if t1.value86 and (t1.value21 and (t1.value84 and p26 == t1.value86)) then
                t1.value85 = true
                task.spawn(function()
                    task.wait(2)

                    if t1.value85 then
                        t1.value88()
                    end
                end)
            end
        end)
    end

    return t1.value103(p26, unpack(t6, 1, v232))
end))
t1.value104 = false
t1.value105 = nil
t1.value105 = {
	"ask_snapaple",
	"llotiiee",
	"Vezire123",
	"astratoka",
	"SneakyTiki1",
	"StarlightStarbrighht",
	"7Stxqr3",
	"xToruz",
	"koalacoco345",
	"Chrisdaman1122",
	"LebronjamesEl7a2e2ee",
	"PineCrumb",
	"HeyCrafted",
	"Dondred02",
	"Place_Reboot",
	"noahrepublic",
	"KumagawasFiction",
	"T0tallyN0tATr0ll",
	"Protori",
	"BarDowned",
	"GoodSirVolleyball"
}
function t1.value106(p27)
    for _, v in pairs(t1.value105) do
        local lower = v.lower

        if p27:lower() == lower(v) then
            return true
        end
    end

    return false
end
t1.value107 = nil
function t1.value107()
    for _, player in pairs(t1.value2:GetPlayers()) do
        if player ~= t1.value5 and t1.value106(player.Name) then
            t1.value5:Kick("Veyra Hub: Moderator detected. Safety kick activated.")

            return true
        end
    end

    return false
end
spawn(function()
    while true do
        if t1.value104 then
            t1.value107()
        end

        wait(2)
    end
end)
t1.value2.PlayerAdded:Connect(function(player)
    local value104 = t1.value104

    if value104 then
        value104 = t1.value106(player.Name)
    end

    if value104 then
        t1.value5:Kick("Veyra Hub: Moderator " .. player.Name .. " joined. Safety kick activated.")
    end
end)
t1.value108 = nil
t1.value109 = nil
t1.value110 = nil
function t1.value111()
    pcall(function()
        local Services = game:GetService("ReplicatedStorage"):WaitForChild("Packages", 4):WaitForChild("_Index", 4):WaitForChild("sleitnick_knit@1.7.0", 4):WaitForChild("knit", 4):WaitForChild("Services", 4)
        local StyleService = Services:FindFirstChild("StyleService")
        local AbilityService = Services:FindFirstChild("AbilityService")

        if StyleService and StyleService:FindFirstChild("RF") then
            t1.value108 = StyleService.RF:FindFirstChild("SelectChance")
        end

        if AbilityService and AbilityService:FindFirstChild("RF") then
            t1.value109 = AbilityService.RF:FindFirstChild("SelectChance")
        end

        for _, v in ipairs({
			"StyleService",
			"AbilityService"
		}) do
            local v4 = Services:FindFirstChild(v)
            local v752 = v4 and v4:FindFirstChild("RE")

            if v752 then
                local PlayRollCutscene = v752:FindFirstChild("PlayRollCutscene")

                if PlayRollCutscene and PlayRollCutscene:IsA("RemoteEvent") then
                    PlayRollCutscene.OnClientEvent:Connect(function()
                    end)
                end

                local UltraRolled = v752:FindFirstChild("UltraRolled")

                if UltraRolled and UltraRolled:IsA("RemoteEvent") then
                    UltraRolled.OnClientEvent:Connect(function()
                    end)
                end
            end
        end
    end)
end
spawn(function()
    t1.value111()
end)
t1.value112 = nil
function t1.value112()
    pcall(function()
        local Services = game:GetService("ReplicatedStorage").Packages._Index["sleitnick_knit@1.7.0"].knit.Services
        local StyleService = Services:FindFirstChild("StyleService")
        local AbilityService = Services:FindFirstChild("AbilityService")

        if StyleService and StyleService:FindFirstChild("RF") then
            t1.value68 = StyleService.RF:FindFirstChild("Roll")
            t1.value70 = StyleService.RF:FindFirstChild("SelectSlot")

            if not t1.value108 then
                t1.value108 = StyleService.RF:FindFirstChild("SelectChance")
            end
        end

        if AbilityService and AbilityService:FindFirstChild("RF") then
            t1.value69 = AbilityService.RF:FindFirstChild("Roll")
            t1.value71 = AbilityService.RF:FindFirstChild("SelectSlot")

            if not t1.value109 then
                t1.value109 = AbilityService.RF:FindFirstChild("SelectChance")
            end
        end
    end)
end
spawn(function()
    task.wait(2)
    t1.value112()
end)
function t1.value113()
    local t7 = {
		name = "",
		rarity = ""
	}

    pcall(function()
        local PlayerGui = t1.value5:FindFirstChild("PlayerGui")

        if not PlayerGui then
            return
        end

        local v759 = string.lower(t1.value61 or "")
        local GetDescendants = PlayerGui.GetDescendants

        for _, v in pairs(GetDescendants(PlayerGui)) do
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                local lower = string.lower
                local t8 = { tostring(v.Text or "") }
                local v765 = lower(v2(t8))

                if v765:find("secret", 1, true) then
                    t7.rarity = "Secret"
                elseif v765:find("godly", 1, true) then
                    t7.rarity = "Godly"
                elseif v765:find("legendary", 1, true) then
                    t7.rarity = "Legendary"
                elseif v765:find("ultra", 1, true) then
                    t7.rarity = "Ultra"
                elseif v765:find("evo", 1, true) then
                    t7.rarity = "Evo"
                end

                if v759 ~= "" and v765:find(v759, 1, true) then
                    t7.name = t1.value61
                end
            end
        end
    end)

    return t7
end
t1.value114 = nil
function t1.value114()
    if t1.value66 then
        return
    end

    if tick() - t1.value67 < t1.value65 then
        return
    end

    tick()
    t1.value112()
    pcall(function()
        if t1.value59 == "Style" and t1.value70 then
            t1.value70:InvokeServer(t1.value60)

            return
        end

        if t1.value59 == "Ability" and t1.value71 then
            t1.value71:InvokeServer(t1.value60)
        end
    end)
    pcall(function()
        if t1.value61 ~= "" then
            if t1.value59 == "Style" and t1.value108 then
                pcall(function()
                    t1.value108:InvokeServer(t1.value61)
                end)
                pcall(function()
                    t1.value108:InvokeServer()
                end)

                return
            end

            if t1.value59 == "Ability" and t1.value109 then
                pcall(function()
                    t1.value109:InvokeServer(t1.value61)
                end)
                pcall(function()
                    t1.value109:InvokeServer()
                end)
            end
        end
    end)

    local u298 = false

    pcall(function()
        if t1.value59 == "Style" and t1.value68 then
            if t1.value64 then
                t1.value68:InvokeServer(true)
            else
                t1.value68:InvokeServer()
            end

            u298 = true

            return
        end

        if t1.value59 == "Ability" and t1.value69 then
            if t1.value64 then
                t1.value69:InvokeServer(true)
            else
                t1.value69:InvokeServer()
            end

            u298 = true
        end
    end)
    task.delay(0.12, function()
    end)
    task.delay(0.55, function()
        local v766 = t1.value113()

        if t1.value62 and (t1.value61 ~= "" and v766.name ~= "") then
            t1.value58 = false

            local v767 = "Auto Spin stopped — got target: " .. tostring(v766.name)
            local value6 = t1.value6
            local str = tostring(v767)

            value6:Notify({
				Title = "◈ Veyra Hub",
				Description = str,
				Time = 6
			})
        end

        if t1.value63 ~= "" and v766.rarity ~= "" and string.lower(v766.rarity) == string.lower(t1.value63) then
            t1.value58 = false

            local v770 = "Auto Spin stopped — rarity: " .. tostring(v766.rarity)
            local value6 = t1.value6
            local str = tostring(v770)

            value6:Notify({
				Title = "◈ Veyra Hub",
				Description = str,
				Time = 6
			})
        end
    end)

    if u298 then
    end
end
spawn(function()
    while true do
        if t1.value58 then
            pcall(t1.value114)
            task.wait((math.max(0.12, t1.value65)))
        else
            task.wait(0.4)
        end
    end
end)
function t1.value110()
    if not t1.value28 then
        return
    end

    local Character = t1.value5.Character

    if not Character then
        return
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return
    end

    local v252 = 7.2 * t1.value29
    local v253 = 50 * t1.value29

    pcall(function()
        if Humanoid.UseJumpPower then
            Humanoid.JumpPower = v253

            return
        end

        Humanoid.JumpHeight = v252

        if Humanoid.JumpHeight == 0 then
            Humanoid.JumpPower = v253
        end
    end)
end
spawn(function()
    while true do
        if t1.value28 then
            pcall(t1.value110)
            wait(0.2)
        else
            wait(0.4)
        end
    end
end)
t1.value115 = {}
t1.value116 = {}
function t1.value117()
    if not t1.value21 then
        return
    end

    local v256 = workspace:FindFirstChild("Volleyball Lobby")

    if v256 then
        local Interactables = v256:FindFirstChild("Interactables")

        if Interactables then
            local Portal = Interactables:FindFirstChild("Portal")

            if Portal then
                local InnerCylinder = Portal:FindFirstChild("InnerCylinder")

                if InnerCylinder then
                    t1.value5.Character:SetPrimaryPartCFrame(InnerCylinder.CFrame)

                    local n4 = 0

                    while n4 < 10 do
                        local Interface = t1.value5.PlayerGui:FindFirstChild("Interface")

                        if Interface then
                            local TeamSelection = Interface:FindFirstChild("TeamSelection")

                            if TeamSelection and TeamSelection.Visible then
                                local t9 = {
									{
										team = 1,
										position = 1
									},
									{
										team = 1,
										position = 2
									},
									{
										team = 1,
										position = 3
									},
									{
										team = 2,
										position = 1
									},
									{
										team = 2,
										position = 2
									},
									{
										team = 2,
										position = 3
									}
								}

                                for _, v in pairs(t9) do
                                    local v266 = TeamSelection:FindFirstChild((tostring(v.team)))

                                    if not v266 then
                                        continue
                                    end

                                    local TeamHolder = v266:FindFirstChild("TeamHolder")

                                    if TeamHolder then
                                        local t10 = { tostring(v.position) }
                                        local v269 = TeamHolder:FindFirstChild(v2(t10))

                                        if not v269 then
                                            continue
                                        end

                                        local Headshot = v269:FindFirstChild("Headshot")
                                        local v271 = not Headshot

                                        if not v271 then
                                            v271 = not Headshot.Image or (Headshot.Image == "" or Headshot.Image == "rbxasset://textures/ui/GuiImagePlaceholder.png")
                                        end

                                        if not v271 then
                                            continue
                                        end

                                        local AbsolutePosition = v269.AbsolutePosition
                                        local AbsoluteSize = v269.AbsoluteSize
                                        local v274 = AbsolutePosition.X + AbsoluteSize.X / 2
                                        local v275 = AbsolutePosition.Y + AbsoluteSize.Y / 2
                                        local VirtualInputManager = game:GetService("VirtualInputManager")

                                        VirtualInputManager:SendMouseButtonEvent(v274, v275, 0, true, game, 1)
                                        wait(0.1)
                                        VirtualInputManager:SendMouseButtonEvent(v274, v275, 0, false, game, 1)
                                        wait(3)

                                        local VirtualInputManager2 = game:GetService("VirtualInputManager")

                                        VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.LeftShift, false, game)
                                        wait(0.05)
                                        VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode.LeftShift, false, game)
                                        t1.value22 = true
                                        spawn(function()
                                            local g741
                                            while t1.value22 and t1.value21 do
                                                local VirtualInputManager3 = game:GetService("VirtualInputManager")
                                                VirtualInputManager3:SendMouseButtonEvent(0, 0, 0, true, game, 1)
                                                wait(0.05)
                                                VirtualInputManager3:SendMouseButtonEvent(0, 0, 0, false, game, 1)
                                                wait(0.05)
                                                local BasePart
                                                local v737, v738, v739 = pairs(workspace:GetChildren())
                                                local v740
                                                repeat
                                                    v739, v740 = v737(v738, v739)

                                                    if not v739 then
                                                        g741 = true
                                                    end

                                                    if g741 then
                                                        break
                                                    end
                                                until v740.Name:find("CLIENT_BALL") and v740:IsA("Model")
                                                if not g741 then
                                                    BasePart = v740:FindFirstChildWhichIsA("BasePart")
                                                end
                                                g741 = false
                                                if BasePart and (t1.value5.Character and t1.value5.Character:FindFirstChild("HumanoidRootPart")) then
                                                    local HumanoidRootPart = t1.value5.Character.HumanoidRootPart
                                                    local BasePartPosition = BasePart.Position
                                                    local HumanoidRootPartPosition = HumanoidRootPart.Position
                                                    local v745 = CFrame.new(BasePartPosition.X, HumanoidRootPartPosition.Y, HumanoidRootPartPosition.Z) * HumanoidRootPart.CFrame - HumanoidRootPart.Position

                                                    t1.value5.Character:SetPrimaryPartCFrame(v745)
                                                end
                                                wait(0.05)
                                            end
                                        end)

                                        return
                                    end
                                end

                                if not false then
                                    t1.value5:Kick("Veyra Hub: All positions occupied. Finding new server...")

                                    return
                                end
                            end
                        end

                        wait(0.5)
                        n4 += 0.5
                    end
                end
            end
        end
    end
end
spawn(function()
    while true do
        if t1.value21 then
            local v278 = t1.value81()

            wait(1)

            if v278 then
                v278 = not t1.value81()
            end

            if v278 then
                t1.value22 = false
                wait(2)
            end
        end

        wait(0.5)
    end
end)
spawn(function()
    local n5 = 0

    while true do
        if t1.value21 then
            local PlayerGui = game:GetService("Players").LocalPlayer.PlayerGui

            if PlayerGui then
                local Interface = PlayerGui:FindFirstChild("Interface")

                if Interface then
                    local RoundOverStats = Interface:FindFirstChild("RoundOverStats")

                    if RoundOverStats and RoundOverStats.Visible and tick() - n5 > 1 then
                        n5 = tick()
                        pcall(function()
                            RoundOverStats.Visible = false
                        end)
                        t1.value72()
                        spawn(function()
                            wait(0.5)

                            if t1.value21 and not t1.value22 then
                                t1.value117()
                            end
                        end)
                    end
                end
            end
        end

        wait(1)
    end
end)
spawn(function()
    while true do
        if t1.value21 and not t1.value22 then
            local Character = t1.value5.Character
            local v344 = Character and Character:FindFirstChildOfClass("Humanoid")

            if not Character or (not v344 or v344.Health <= 0) then
                t1.value22 = false
                t1.value5.CharacterAdded:Wait()
                wait(1)
            else
                t1.value117()
            end
        end

        wait(3)
    end
end)
local function v18(p28)
    if p28.Team then
        return p28.Team
    end

    return nil
end
function t1.value118(p29)
    local Character = p29.Character

    if not Character then
        return false
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")
    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

    if Humanoid and HumanoidRootPart then
        local State = Humanoid:GetState()

        if State == Enum.HumanoidStateType.Jumping or State == Enum.HumanoidStateType.Freefall then
            return true
        end

        if HumanoidRootPart.AssemblyLinearVelocity.Y > 5 then
            return true
        end
    end

    return false
end
function t1.value119(p30)
    local Character = p30.Character

    if not Character then
        return
    end

    if t1.value115[p30] then
        t1.value115[p30]:Destroy()
        t1.value115[p30] = nil
    end

    local Highlight = Instance.new("Highlight")

    Highlight.Name = "JumpESP"
    Highlight.Adornee = Character
    Highlight.FillColor = t1.value14
    Highlight.OutlineColor = t1.value14
    Highlight.FillTransparency = 0.5
    Highlight.OutlineTransparency = 0
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    Highlight.Parent = Character
    t1.value115[p30] = Highlight
end
function t1.value120(p31)
    if t1.value115[p31] then
        t1.value115[p31]:Destroy()
        t1.value115[p31] = nil
    end
end
function t1.value121(p32)
    local Character = p32.Character

    if not Character then
        return
    end

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    local Head = Character:FindFirstChild("Head")

    if not HumanoidRootPart or not Head then
        return
    end

    if t1.value116[p32] then
        if t1.value116[p32].Line then
            t1.value116[p32].Line:Destroy()
        end

        if t1.value116[p32].Point then
            t1.value116[p32].Point:Destroy()
        end

        t1.value116[p32] = nil
    end

    local Unit = HumanoidRootPart.CFrame.LookVector.Unit
    local Part = Instance.new("Part")

    Part.Name = "PredictLine"
    Part.Anchored = true
    Part.CanCollide = false
    Part.Material = Enum.Material.Neon
    Part.Color = t1.value16
    Part.Size = Vector3.new(0.2, 0.2, t1.value17)
    Part.Transparency = 0.3

    local v335 = Head.Position + Vector3.new(0, 1, 0)
    local v336 = v335 + Unit * t1.value17
    local v337 = (v335 + v336) / 2

    Part.CFrame = CFrame.lookAt(v337, v336)
    Part.Parent = workspace

    local Part2 = Instance.new("Part")

    Part2.Name = "PredictPoint"
    Part2.Anchored = true
    Part2.CanCollide = false
    Part2.Material = Enum.Material.Neon
    Part2.Color = t1.value16
    Part2.Size = Vector3.new(1, 1, 1)
    Part2.Shape = Enum.PartType.Ball
    Part2.Transparency = 0.3
    Part2.Position = v336
    t1.value116[p32] = {
		Line = Part,
		Point = Part2
	}
end
function t1.value122(p33)
    local Character = p33.Character

    if not Character then
        return
    end

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    local v356 = not HumanoidRootPart
    local Head = Character:FindFirstChild("Head")

    if not v356 then
        v356 = not Head
    end

    if v356 then
        return
    end

    if t1.value116[p33] then
        local Unit = HumanoidRootPart.CFrame.LookVector.Unit
        local v359 = Head.Position + Vector3.new(0, 1, 0)
        local v360 = v359 + Unit * t1.value17
        local v361 = (v359 + v360) / 2

        if t1.value116[p33].Line then
            t1.value116[p33].Line.Size = Vector3.new(0.2, 0.2, t1.value17)
            t1.value116[p33].Line.CFrame = CFrame.lookAt(v361, v360)
            t1.value116[p33].Line.Color = t1.value16
        end

        if t1.value116[p33].Point then
            t1.value116[p33].Point.Position = v360
            t1.value116[p33].Point.Color = t1.value16
        end
    end
end
function t1.value123(p34)
    if t1.value116[p34] then
        if t1.value116[p34].Line then
            t1.value116[p34].Line:Destroy()
        end

        if t1.value116[p34].Point then
            t1.value116[p34].Point:Destroy()
        end

        t1.value116[p34] = nil
    end
end
function t1.value124()
    for _, v in pairs(t1.value115) do
        if v then
            v:Destroy()
        end
    end

    t1.value115 = {}
end
function t1.value125()
    for _, v in pairs(t1.value116) do
        if v then
            if v.Line then
                v.Line:Destroy()
            end

            if v.Point then
                v.Point:Destroy()
            end
        end
    end

    t1.value116 = {}
end
function t1.value126()
    local v235 = t1.value10 or 0
    local v236 = v235 < 4

    if v236 then
        v236 = t1.value51 or (t1.value23 or (t1.value24 or t1.value32))
    end

    if v236 then
        v235 = 10
    end

    if v235 <= 0 then
        return
    end

    for _, child in pairs(workspace:GetChildren()) do
        local str = tostring(child.Name or "")

        if str:find("CLIENT_BALL") or str:find("BALL") and child:IsA("Model") then
            local BasePart = child:FindFirstChildWhichIsA("BasePart")

            if not BasePart then
                for _, descendant in pairs(child:GetDescendants()) do
                    if descendant:IsA("BasePart") and descendant.Name ~= "ExtendedHitbox" then
                        BasePart = descendant

                        break
                    end
                end
            end

            if BasePart then
                local ExtendedHitbox = child:FindFirstChild("ExtendedHitbox")

                if ExtendedHitbox and ExtendedHitbox:IsA("BasePart") then
                    ExtendedHitbox.Size = Vector3.new(v235, v235, v235)
                    ExtendedHitbox.Color = t1.value11
                    ExtendedHitbox.Transparency = t1.value12
                    ExtendedHitbox.Material = Enum.Material.ForceField
                    ExtendedHitbox.CanCollide = false
                    ExtendedHitbox.CanTouch = true
                    ExtendedHitbox.CFrame = BasePart.CFrame
                else
                    local Part = Instance.new("Part")

                    Part.Name = "ExtendedHitbox"
                    Part.Size = Vector3.new(v235, v235, v235)
                    Part.Transparency = t1.value12
                    Part.Color = t1.value11
                    Part.Material = Enum.Material.ForceField
                    Part.CanCollide = false
                    Part.CanTouch = true
                    Part.Massless = true
                    Part.Anchored = false
                    Part.Shape = Enum.PartType.Ball
                    Part.CFrame = BasePart.CFrame
                    Part.Parent = child

                    local WeldConstraint = Instance.new("WeldConstraint")

                    WeldConstraint.Part0 = BasePart
                    WeldConstraint.Part1 = Part
                    WeldConstraint.Parent = Part
                end
            end
        end
    end
end
function t1.value127()
    for _, child in pairs(workspace:GetChildren()) do
        if child.Name:find("CLIENT_BALL") and child:IsA("Model") then
            local ExtendedHitbox = child:FindFirstChild("ExtendedHitbox")

            if ExtendedHitbox then
                ExtendedHitbox:Destroy()
            end
        end
    end
end
function t1.value128()
    local PlayerGui = t1.value5.PlayerGui

    if not PlayerGui then
        return
    end

    local Interface = PlayerGui:FindFirstChild("Interface")

    if not Interface then
        return
    end

    local Game = Interface:FindFirstChild("Game")

    if not Game then
        return
    end

    local Power = Game:FindFirstChild("Power")

    if not Power or not Power.Visible then
        return
    end

    local Arrow = Power:FindFirstChild("Arrow")
    local v284 = not Arrow
    local ExtraPower = Power:FindFirstChild("ExtraPower")

    if not v284 then
        v284 = not ExtraPower
    end

    if v284 then
        return
    end

    local AbsolutePosition = Arrow.AbsolutePosition
    local AbsoluteSize = Arrow.AbsoluteSize
    local AbsolutePosition2 = ExtraPower.AbsolutePosition
    local AbsoluteSize2 = ExtraPower.AbsoluteSize
    local v290 = AbsolutePosition.X + AbsoluteSize.X / 2
    local AbsolutePosition2X = AbsolutePosition2.X
    local v292 = AbsolutePosition2.X + AbsoluteSize2.X

    if AbsolutePosition2X <= v290 and (v290 <= v292 and (AbsolutePosition.Y < AbsolutePosition2.Y + AbsoluteSize2.Y and AbsolutePosition.Y + AbsoluteSize.Y > AbsolutePosition2.Y)) then
        local VirtualInputManager = game:GetService("VirtualInputManager")
        local v294 = AbsolutePosition.Y + AbsoluteSize.Y / 2

        VirtualInputManager:SendMouseButtonEvent(v290, v294, 0, true, game, 1)
        wait(0.05)
        VirtualInputManager:SendMouseButtonEvent(v290, v294, 0, false, game, 1)
    end
end
t1.value129 = {
	"spike",
	"set",
	"bump",
	"dive",
	"attack",
	"hit",
	"smash",
	"receive",
	"toss",
	"kill"
}
function t1.value130(p35)
    if not p35 then
        return false
    end

    local s3 = ""

    pcall(function()
        local Animation = p35.Animation

        if Animation then
            s3 = string.lower(tostring(Animation.Name or "") .. " " .. tostring(Animation.AnimationId or ""))
        end

        s3 ..= " " .. string.lower((tostring(p35.Name or "")))
    end)

    local v364, v365, v366 = ipairs(t1.value129)

    repeat
        local v367

        v366, v367 = v364(v365, v366)

        if not v366 then
            local v368 = s3:find("jump", 1, true)

            if not v368 then
                v368 = s3:find("fall", 1, true)

                if not v368 then
                    v368 = s3:find("run", 1, true) or (s3:find("walk", 1, true) or s3:find("idle", 1, true))
                end
            end

            if v368 then
                return false
            end

            return false
        end
    until s3:find(v367, 1, true)

    return true
end
function t1.value131(p36)
    if not p36 then
        return
    end

    local Humanoid = p36:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return
    end

    local Animator = Humanoid:FindFirstChildOfClass("Animator")

    if not Animator then
        return
    end

    pcall(function()
        for _, v in pairs(Animator:GetPlayingAnimationTracks()) do
            local v778 = v

            if t1.value130(v778) then
                pcall(function()
                    v778:Stop(0)
                    v778:Destroy()
                end)
            end
        end
    end)
end
function t1.value132(p37)
    if t1.value45 then
        pcall(function()
            t1.value45:Disconnect()
        end)
        t1.value45 = nil
    end

    if not p37 then
        return
    end

    local Humanoid = p37:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return
    end

    local v374 = Humanoid:FindFirstChildOfClass("Animator") or Humanoid:WaitForChild("Animator", 3)

    if not v374 then
        return
    end

    v374.AnimationPlayed:Connect(function(animation)
        if not t1.value35 then
            return
        end

        if t1.value130(animation) then
            pcall(function()
                animation:Stop(0)
            end)
        end
    end)
end
function t1.value133()
    local Character = t1.value5.Character

    if Character then
        t1.value132(Character)
    end
end
function t1.value134()
    if t1.value45 then
        pcall(function()
            t1.value45:Disconnect()
        end)
        t1.value45 = nil
    end
end
t1.value5.CharacterAdded:Connect(function(character)
    if t1.value35 then
        task.defer(function()
            t1.value132(character)
        end)
    end
end)
spawn(function()
    while true do
        if t1.value35 then
            pcall(function()
                t1.value131(t1.value5.Character)
            end)
            wait(0.08)
        else
            wait(0.35)
        end
    end
end)
local function v19()
    if not t1.value32 then
        return
    end
    if tick() - t1.value39 < 0.18 then
        return
    end
    local Character = t1.value5.Character
    if not Character then
        return
    end
    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")
    if not HumanoidRootPart or not Humanoid then
        return
    end
    tick()
    local u409
    if t1.value50.enabled then
        u409 = t1.value50.facing()
    end
    if not u409 then
        local CurrentCamera = workspace.CurrentCamera

        if CurrentCamera then
            local vector3 = Vector3.new(CurrentCamera.CFrame.LookVector.X, 0, CurrentCamera.CFrame.LookVector.Z)

            if vector3.Magnitude > 0.01 then
                u409 = (vector3.Unit - Vector3.new(0, 0.35, 0)).Unit
            end
        end
    end
    if u409 then
        t1.value56.dir = u409
        t1.value56.expiry = os.clock() + 0.8
    end
    t1.value100()
    pcall(function()
        Humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
    end)
    local value10 = t1.value10
    local value9 = t1.value9
    t1.value9 = true
    local v414
    t1.value10 = math.max(t1.value10 or 10, 14)
    pcall(t1.value126)
    local v415
    local v416
    local v417
    local n6 = 18
    local HumanoidRootPartPosition = HumanoidRootPart.Position
    for v422, v423 in pairs(workspace:GetChildren()) do

        if v423.Name:find("CLIENT_BALL") and v423:IsA("Model") then
            local BasePart = v423:FindFirstChildWhichIsA("BasePart")

            if BasePart then
                local ExtendedHitbox = v423:FindFirstChild("ExtendedHitbox")
                local v426 = ExtendedHitbox or BasePart
                local Magnitude = (HumanoidRootPartPosition - v426.Position).Magnitude

                if Magnitude <= (ExtendedHitbox and 2 + ExtendedHitbox.Size.X / 2 + 6 or 12) and Magnitude < n6 then
                    n6 = Magnitude
                    v417 = BasePart
                    v416 = v423
                    v415 = v426
                    v414 = ExtendedHitbox
                end
            end
        end
    end
    if v415 then
        if not t1.value99("Spike", HumanoidRootPart, v416, v417, v414) then
            local DoMove
            pcall(function()
                DoMove = game:GetService("ReplicatedStorage").Packages._Index["sleitnick_knit@1.7.0"].knit.Services.BallService.RE.DoMove
            end)
            if DoMove and firesignal then
                pcall(function()
                    firesignal(DoMove.OnClientEvent, "Spike", false, false, u409)
                end)
            else
                local VirtualInputManager = game:GetService("VirtualInputManager")
                local CurrentCamera = workspace.CurrentCamera
                local n7 = 0
                local n8 = 0

                if CurrentCamera and v415 then
                    local v434, t11Result = CurrentCamera:WorldToScreenPoint(v415.Position)
                    if t11Result then
                        n8 = v434.X
                        n7 = v434.Y
                    end
                end

                VirtualInputManager:SendMouseButtonEvent(n8, n7, 0, true, game, 1)
                task.wait(0.012)
                VirtualInputManager:SendMouseButtonEvent(n8, n7, 0, false, game, 1)
            end
        end

        t1.value101()
    end
    task.delay(0.28, function()
        t1.value10 = value10
        t1.value9 = value9

        if value9 then
            pcall(t1.value126)
        else
            pcall(t1.value127)
        end

        if t1.value35 or t1.value32 then
            pcall(function()
                t1.value131(t1.value5.Character)
            end)
        end
    end)
end
function t1.value135()
    for _, v in pairs(t1.value52.connections) do
        local v378 = v

        pcall(function()
            v378:Disconnect()
        end)
    end

    t1.value52.connections = {}
end
t1.value136 = nil
function t1.value136(p38)
    if not p38 then
        return nil
    end

    local num = tonumber(tostring(p38.Name):match("(%d+)"))

    if num then
        return num
    end

    return tostring(p38:GetFullName())
end
function t1.value137(p39, p40, p41)
    if not t1.value51 then
        return
    end

    local v438 = t1.value136(p39)

    if v438 and t1.value52.firedFor[v438] then
        return
    end

    local timestamp = tick()

    if timestamp - t1.value52.stamp < t1.value52.gap then
        return
    end

    local Character = t1.value5.Character

    if not Character then
        return
    end

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        local State = Humanoid:GetState()

        if State == Enum.HumanoidStateType.Jumping or State == Enum.HumanoidStateType.Freefall then
            return
        end
    end

    if v438 then
        t1.value52.firedFor[v438] = true
        t1.value52.lastBallId = v438
    end

    t1.value52.stamp = timestamp
    pcall(function()
        local v780 = p41 and p41.Position or p40.Position
        local vector3 = Vector3.new(v780.X - HumanoidRootPart.Position.X, 0, v780.Z - HumanoidRootPart.Position.Z)

        if vector3.Magnitude > 0.12 then
            HumanoidRootPart.CFrame = CFrame.lookAt(HumanoidRootPart.Position, HumanoidRootPart.Position + vector3.Unit)
        end
    end)

    if not t1.value99("Set", HumanoidRootPart, p39, p40, p41) and not t1.value99("Bump", HumanoidRootPart, p39, p40, p41) and not t1.value99("Receive", HumanoidRootPart, p39, p40, p41) then
        local VirtualInputManager = game:GetService("VirtualInputManager")

        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
        task.wait(0.03)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
    end

    t1.value101()
end
t1.value138 = nil
function t1.value138()
    local t12 = {}
    local Character = t1.value5.Character

    if not Character then
        return t12
    end

    for _, descendant in pairs(Character:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(t12, descendant)
        end
    end

    return t12
end
function t1.value139()
    t1.value135()

    if not t1.value51 then
        return
    end

    local v449 = t1.value138()

    for _, child in pairs(workspace:GetChildren()) do
        local v452 = child

        if v452:IsA("Model") and v452.Name:find("CLIENT_BALL") then
            local v453 = t1.value136(v452)

            if not v453 or not t1.value52.firedFor[v453] then
                local BasePart = v452:FindFirstChildWhichIsA("BasePart")

                if BasePart then
                    local ExtendedHitbox = v452:FindFirstChild("ExtendedHitbox")
                    local v456 = ExtendedHitbox or BasePart
                    local connection = v456.Touched:Connect(function(part)
                        if not t1.value51 then
                            return
                        end

                        local Character = t1.value5.Character

                        if not Character then
                            return
                        end

                        if part and part:IsDescendantOf(Character) or Character == part.Parent then
                            t1.value137(v452, BasePart, ExtendedHitbox)
                        end
                    end)

                    table.insert(t1.value52.connections, connection)

                    for _, v in ipairs(v449) do
                        local connection2 = v.Touched:Connect(function(part)
                            if not t1.value51 then
                                return
                            end

                            if part == v456 or part and part:IsDescendantOf(v452) then
                                t1.value137(v452, BasePart, ExtendedHitbox)
                            end
                        end)

                        table.insert(t1.value52.connections, connection2)
                    end
                end
            end
        end
    end
end
function t1.value140()
    if not t1.value51 then
        return
    end

    local Character = t1.value5.Character
    local v462 = Character and Character:FindFirstChild("HumanoidRootPart")

    if not v462 then
        return
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        local State = Humanoid:GetState()

        if State == Enum.HumanoidStateType.Jumping or State == Enum.HumanoidStateType.Freefall then
            return
        end
    end

    for _, child in pairs(workspace:GetChildren()) do
        if not (child:IsA("Model") and child.Name:find("CLIENT_BALL")) then
            continue
        end

        local v467 = t1.value136(child)

        if not v467 or not t1.value52.firedFor[v467] then
            local BasePart = child:FindFirstChildWhichIsA("BasePart")

            if not BasePart then
                continue
            end

            local ExtendedHitbox = child:FindFirstChild("ExtendedHitbox")
            local v470 = ExtendedHitbox or BasePart
            local v471 = ExtendedHitbox
            local n9 = 3

            if ExtendedHitbox then
                v471 = ExtendedHitbox:IsA("BasePart")
            end

            if v471 then
                n9 = math.max(ExtendedHitbox.Size.X, ExtendedHitbox.Size.Y, ExtendedHitbox.Size.Z) * 0.5
            elseif t1.value9 and (t1.value10 and t1.value10 > 0) then
                n9 = math.max(t1.value10 * 0.5, 3)
            end

            if not ((v462.Position - v470.Position).Magnitude <= n9 + 2.2) then
                continue
            end

            t1.value137(child, BasePart, ExtendedHitbox)

            return
        end
    end
end
workspace.ChildRemoved:Connect(function(child)
    if child:IsA("Model") and child.Name:find("CLIENT_BALL") then
        local v474 = t1.value136(child)

        if v474 then
            t1.value52.firedFor[v474] = nil
        end
    end
end)
workspace.ChildAdded:Connect(function(child)
    if t1.value51 and (child:IsA("Model") and child.Name:find("CLIENT_BALL")) then
        task.defer(function()
            task.wait(0.05)
            t1.value139()
        end)
    end
end)
spawn(function()
    while true do
        if t1.value51 then
            pcall(t1.value139)
            pcall(t1.value140)
            task.wait(0.08)
        else
            t1.value135()
            task.wait(0.35)
        end
    end
end)
t1.value5.CharacterAdded:Connect(function()
    t1.value52.stamp = 0
    t1.value52.firedFor = {}
    t1.value135()

    if t1.value51 then
        task.defer(function()
            task.wait(0.6)
            t1.value139()
        end)
    end
end)
function t1.value141()
    local Map = workspace:FindFirstChild("Map")
    local v477 = Map and Map:FindFirstChild("BallCollideOnly")
    local u478 = v477 and v477:FindFirstChild("Net")

    if u478 then
        return u478
    end

    pcall(function()
        local Net = game:GetService("CollectionService"):GetTagged("Net")

        if Net and Net[1] then
            u478 = Net[1]
        end
    end)

    return u478
end
t1.value142 = nil
function t1.value142()
    if not t1.value54.enabled or t1.value54.firing then
        return
    end
    if os.clock() - t1.value54.lastFire < t1.value54.cooldown then
        return
    end
    local Character = t1.value5.Character
    local v480 = Character and Character:FindFirstChild("HumanoidRootPart")
    if not v480 then
        return
    end
    local v481 = t1.value141()
    if not v481 then
        return
    end
    local PositionZ = v481.Position.Z
    local v483 = v481.Position.Y + v481.Size.Y * 0.5
    local Team = t1.value5.Team
    local v485 = Team and Team:GetAttribute("Index")
    local v486 = if v485 ~= 1 then if v485 ~= 2 then not (PositionZ <= v480.Position.Z) and -1 or 1 else 1 else -1
    local v487 = (v480.Position.Z - PositionZ) * v486
    if v487 < 0 or v487 > t1.value54.netRange then
        return
    end
    local v488 = t1.value77()
    if not v488 then
        return
    end
    if v488.Position.Y < v483 - 3 then
        return
    end
    if math.abs(v488.Position.Z - PositionZ) > t1.value54.netRange + 6 then
        return
    end
    if math.abs(v488.Position.X - v480.Position.X) > t1.value54.lateral then
        return
    end
    local v489 = false
    local v490, v491, v492 = ipairs(t1.value2:GetPlayers())
    local g494
    local v496
    local v495
    repeat
        repeat
            local v493

            repeat
                v492, v493 = v490(v491, v492)

                if not v492 then
                    g494 = true
                end

                if g494 then
                    break
                end
            until v493 ~= t1.value5 and not Team or Team ~= v493.Team

            if g494 then
                break
            end

            v495 = v493.Character and v493.Character:FindFirstChild("HumanoidRootPart")
            v496 = v493.Character and v493.Character:FindFirstChildOfClass("Humanoid")
        until v495 and v496

        if g494 then
            break
        end

        local State = v496:GetState()
        local v498 = State == Enum.HumanoidStateType.Jumping or State == Enum.HumanoidStateType.Freefall
        local v499 = (v495.Position.Z - PositionZ) * v486

        if v498 then
            v498 = v499 < 0

            if v498 then
                v498 = -v499 <= t1.value54.netRange + 4 and ((v488.Position - v495.Position).Magnitude <= t1.value54.reach and math.abs(v495.Position.X - v480.Position.X) <= t1.value54.lateral)
            end
        end
    until v498
    if not g494 then
        v489 = true
    end
    g494 = false
    if not v489 then
        return
    end
    local move = t1.value54.move
    if move == "Auto" then
        move = not ((v488.Position.Z - PositionZ) * v486 > 0) and "Block" or "Spike"
    end
    t1.value54.firing = true
    task.spawn(function()
        if t1.value54.autoJump then
            t1.value100()

            local VirtualInputManager = game:GetService("VirtualInputManager")

            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
            task.wait(0.03)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
        end

        if t1.value54.delay > 0 then
            task.wait(t1.value54.delay)
        end

        if move == "Spike" then
            t1.value99("Spike", v480, v488.Parent, v488, nil)
        else
            local VirtualInputManager = game:GetService("VirtualInputManager")

            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
            task.wait(0.03)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
        end

        t1.value54.lastFire = os.clock()
        t1.value54.firing = false
    end)
end
spawn(function()
    while true do
        if t1.value54.enabled then
            pcall(t1.value142)
        end

        task.wait(0.05)
    end
end)
local function v20()
    local t13 = {
		"UPDATE_84",
		"SEASON_18",
		"PIRATE_SZN",
		"UPDATE_80",
		"HIDARI_FINALLY",
		"ENCHO_NERF"
	}
    pcall(function()
        local v788 = game:HttpGet("https://beebom.com/haikyuu-legends-codes/")

        if type(v788) == "string" then
            local t14 = {}

            for match in string.gmatch(v788, "[^\n]+") do
                local v791 = match

                if string.find(v791, "%(NEW%)") or string.find(v791, "NEW") then
                    local match2 = string.match(v791, "([%u%d_]+)")

                    if match2 and (#match2 >= 4 and not t14[match2]) then
                        t14[match2] = true
                        table.insert(t13, 1, match2)
                    end
                end
            end
        end
    end)
    local CodeService
    pcall(function()
        CodeService = game:GetService("ReplicatedStorage").Packages._Index["sleitnick_knit@1.7.0"].knit.Services.CodeService
    end)
    if not CodeService then
        local value6 = t1.value6
        local str = tostring("CodeService not found")

        value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 4
		})

        return
    end
    local v523 = CodeService:FindFirstChild("RF") and CodeService.RF:FindFirstChild("Redeem")
    if not v523 then
        local value6 = t1.value6
        local str = tostring("Redeem remote not found")

        value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 4
		})

        return
    end
    local n10 = 0
    for _, v in ipairs(t13) do
        local v529 = v

        if pcall(function()
            if v523:IsA("RemoteFunction") then
                v523:InvokeServer(v529)

                return
            end

            v523:FireServer(v529)
        end) then
            n10 += 1
        end

        task.wait(0.15)
    end
    local v530 = "Tried " .. n10 .. " codes"
    local value6 = t1.value6
    local str = tostring(v530)
    value6:Notify({
		Title = "◈ Veyra Hub",
		Description = str,
		Time = 5
	})
end
t1.value143 = nil
function t1.value143(p42)
    if not p42 then
        return
    end

    local Character = p42.Character

    if not Character then
        return
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        if t1.value49[p42] == nil then
            local value49 = t1.value49
            local NameDisplayDistance = Humanoid.NameDisplayDistance
            local DisplayDistanceType = Humanoid.DisplayDistanceType

            value49[p42] = {
				NameDisplayDistance = NameDisplayDistance,
				DisplayDistanceType = DisplayDistanceType
			}
        end

        pcall(function()
            Humanoid.NameDisplayDistance = 0
            Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        end)
    end

    for _, descendant in pairs(Character:GetDescendants()) do
        if descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui") then
            local v509 = (descendant.Name or ""):lower()
            local v510 = v509:find("name")

            if not v510 then
                v510 = v509:find("tag") or (v509:find("overhead") or v509:find("rank"))
            end

            if v510 then
                descendant.Enabled = false
            end
        end
    end
end
function t1.value144(p43)
    if not p43 then
        return
    end

    local v512 = t1.value49[p43]
    local Character = p43.Character

    if Character and v512 then
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")

        if Humanoid then
            pcall(function()
                Humanoid.NameDisplayDistance = v512.NameDisplayDistance or 100
                Humanoid.DisplayDistanceType = v512.DisplayDistanceType or Enum.HumanoidDisplayDistanceType.Viewer
            end)
        end

        local GetDescendants = Character.GetDescendants

        for _, v in pairs(GetDescendants(Character)) do
            if v:IsA("BillboardGui") or v:IsA("SurfaceGui") then
                local v518 = (v.Name or ""):lower()

                if v518:find("name") or (v518:find("tag") or (v518:find("overhead") or v518:find("rank"))) then
                    v.Enabled = true
                end
            end
        end
    end

    t1.value49[p43] = nil
end
function t1.value145()
    for _, player in pairs(t1.value2:GetPlayers()) do
        t1.value143(player)
    end
end
local function v21()
    for _, player in pairs(t1.value2:GetPlayers()) do
        t1.value144(player)
    end
end
t1.value2.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        if t1.value25 then
            task.defer(function()
                t1.value143(player)
            end)
        end
    end)
end)
for _, player in pairs(t1.value2:GetPlayers()) do
    local v24 = player

    v24.CharacterAdded:Connect(function()
        if t1.value25 then
            task.defer(function()
                t1.value143(v24)
            end)
        end
    end)
end
spawn(function()
    while true do
        if t1.value25 then
            pcall(t1.value145)
        end

        wait(1.5)
    end
end)
t1.value3.RenderStepped:Connect(function()
    local value9 = t1.value9

    if not value9 then
        value9 = t1.value51 or (t1.value23 or (t1.value24 or t1.value32))
    end

    if value9 then
        pcall(function()
            local value10 = t1.value10

            if not t1.value10 or t1.value10 < 4 and t1.value51 then
                t1.value10 = 10
            end

            t1.value126()
            t1.value10 = value10
        end)
    end

    if t1.value13 then
        pcall(function()
            for _, player in pairs(t1.value2:GetPlayers()) do
                local v796

                if player == t1.value5 then
                    v796 = false
                else
                    local value5 = t1.value5
                    local v798 = if not value5.Team then nil else value5.Team
                    local v799 = v18(player)

                    v796 = not (v798 and v799) or v798 ~= v799
                end

                if v796 then
                    if t1.value118(player) then
                        if not t1.value115[player] then
                            t1.value119(player)
                        else
                            t1.value115[player].FillColor = t1.value14
                            t1.value115[player].OutlineColor = t1.value14
                        end
                    else
                        t1.value120(player)
                    end
                end
            end
        end)
    end

    if t1.value15 then
        pcall(function()
            for _, player in pairs(t1.value2:GetPlayers()) do
                local v802

                if player == t1.value5 then
                    v802 = false
                else
                    local value5 = t1.value5
                    local v804 = if not value5.Team then nil else value5.Team
                    local v805 = v18(player)

                    v802 = not (v804 and v805) or v804 ~= v805
                end

                if v802 then
                    if not t1.value116[player] then
                        t1.value121(player)
                    else
                        t1.value122(player)
                    end
                end
            end
        end)
    end

    if t1.value18 then
        pcall(function()
            t1.value128()
        end)
    end
end)
t1.value2.PlayerRemoving:Connect(function(player)
    t1.value120(player)
    t1.value123(player)
end)
local v25 = t1.value6:CreateWindow({
	Title = "◈ Veyra Hub",
	Center = true,
	AutoShow = true,
	Resizable = true,
	ShowCustomCursor = false,
	UnlockMouseWhileOpen = true,
	NotifySide = "Left",
	TabPadding = 8,
	MenuFadeTime = 0.2
})
local v26 = v25:AddTab("Main", "activity")
local v27 = v25:AddTab("Boost", "zap")
local v28 = v25:AddTab("Spins", "star")
local v29 = v25:AddTab("Settings", "settings")
local t15 = {
	Main = v26,
	Boost = v27,
	Spins = v28,
	Settings = v29
}
local v31 = t15.Main:AddLeftGroupbox("Features", "box")
local v32 = t15.Main:AddRightGroupbox("Visual Features", "eye")
local v33 = t15.Boost:AddLeftGroupbox("Jump", "arrow-up")
local v34 = t15.Boost:AddRightGroupbox("Spike", "sword")
local v35 = t15.Spins:AddLeftGroupbox("Lucky Spins", "star")
local v36 = t15.Settings:AddLeftGroupbox("Information", "info")
local v37 = t15.Settings:AddRightGroupbox("UI Settings", "settings")
v33:AddToggle("JumpBoostToggle", {
	Text = "Jump Boost",
	Default = false,
	Tooltip = "Raises JumpHeight / JumpPower",
	Callback = function(p44)
    t1.value28 = p44
    if p44 then
        pcall(t1.value110)
    end
    if p44 then
        p44 = "Jump Boost ON"
    end
    local v546 = p44 or "Jump Boost OFF"
    local value6 = t1.value6
    local str = tostring(v546)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 5
		})
end
})
v33:AddSlider("JumpBoostSlider", {
	Text = "Jump Multiplier",
	Default = 1.35,
	Min = 1,
	Max = 2,
	Rounding = 2,
	Suffix = "x",
	Callback = function(p45)
    t1.value29 = p45

    if t1.value28 then
        pcall(t1.value110)
    end
end
})
v34:AddToggle("SpikeBoostToggle", {
	Text = "Spike Boost",
	Default = false,
	Tooltip = "Boost Charge only when Action is Spike",
	Callback = function(p46)
    t1.value30 = p46
    if p46 then
        p46 = "Spike Boost ON"
    end
    local v552 = p46 or "Spike Boost OFF"
    local value6 = t1.value6
    local str = tostring(v552)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 5
		})
end
})
v34:AddSlider("SpikeBoostSlider", {
	Text = "Spike Charge",
	Default = 1,
	Min = 0.5,
	Max = 1,
	Rounding = 2,
	Callback = function(p47)
    t1.value31 = p47
end
})
v35:AddDivider()
v35:AddLabel("Infinity spins will come soon")
v35:AddDivider()
v35:AddLabel("Auto Spin System")
v35:AddToggle("AutoSpinToggle", {
	Text = "Auto Spin",
	Default = false,
	Tooltip = "Auto roll Style/Ability with stop conditions",
	Callback = function(p48)
    if p48 then
        t1.value112()
    end

    local v557 = not p48 and "Auto Spin OFF" or "Auto Spin ON"
    local value6 = t1.value6
    local str = tostring(v557)

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 5
		})
end
})
v35:AddDropdown("AutoSpinTypeDrop", {
	Text = "Spin Type",
	Values = {
		"Style",
		"Ability"
	},
	Default = "Style",
	Callback = function(p49)
    t1.value59 = p49

    local v561 = "Spin Type: " .. p49
    local value6 = t1.value6
    local str = tostring(v561)

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end
})
v35:AddSlider("AutoSpinSlotSlider", {
	Text = "Slot",
	Default = 1,
	Min = 1,
	Max = 5,
	Rounding = 0,
	Callback = function(p50)
    t1.value60 = p50
end
})
v35:AddToggle("AutoSpinStopTarget", {
	Text = "Stop On Target Name",
	Default = true,
	Tooltip = "Stops when target name is detected in UI",
	Callback = function(p51)
    t1.value62 = p51
end
})
v35:AddDropdown("AutoSpinStopRarityDrop", {
	Text = "Stop On Rarity",
	Values = {
		"None",
		"Secret",
		"Godly",
		"Legendary",
		"Ultra",
		"Evo"
	},
	Default = "None",
	Callback = function(p52)
    if p52 ~= "None" then
    end
end
})
v35:AddToggle("AutoSpinLuckyToggle", {
	Text = "Use Lucky Spin",
	Default = true,
	Callback = function(p53)
    t1.value64 = p53
end
})
v35:AddSlider("AutoSpinSpeedSlider", {
	Text = "Spin Speed",
	Default = 0.35,
	Min = 0.15,
	Max = 1.5,
	Rounding = 2,
	Suffix = "s",
	Callback = function(p54)
    t1.value65 = p54
end
})
v35:AddButton({
	Text = "Set Target: Clear",
	Func = function()
    local value6 = t1.value6
    local str = tostring("Target cleared (any)")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end,
	Tooltip = "Clear target name"
})
v35:AddButton({
	Text = "Target: Hidari",
	Func = function()
    local value6 = t1.value6
    local str = tostring("Target = Hidari")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end
})
v35:AddButton({
	Text = "Target: Timeskip Hinto",
	Func = function()
    local value6 = t1.value6
    local str = tostring("Target = Timeskip Hinto")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end
})
v35:AddButton({
	Text = "Target: Shield Breaker",
	Func = function()
    local value6 = t1.value6
    local str = tostring("Target = Shield Breaker")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end
})
v35:AddButton({
	Text = "Target: Curve Spike",
	Func = function()
    local value6 = t1.value6
    local str = tostring("Target = Curve Spike")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end
})
v35:AddButton({
	Text = "Target: Lead Feet",
	Func = function()
    local value6 = t1.value6
    local str = tostring("Target = Lead Feet (Ability)")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end
})
v35:AddButton({
	Text = "Target: Magnetic Pull",
	Func = function()
    local value6 = t1.value6
    local str = tostring("Target = Magnetic Pull (Ability)")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end
})
v35:AddButton({
	Text = "Target: Shield Breaker",
	Func = function()
    local value6 = t1.value6
    local str = tostring("Target = Shield Breaker (Ability)")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end
})
local value9 = t1.value9
v31:AddToggle("HitboxToggle", {
	Text = "Enable Ball Hitbox",
	Default = value9,
	Tooltip = "Expand the ball hitbox for easier hitting",
	Callback = function(p55)
    t1.value9 = p55

    if t1.value9 then
        local value6 = t1.value6
        local str = tostring("Hitbox Enabled")

        value6:Notify({
				Title = "◈ Veyra Hub",
				Description = str,
				Time = 10
			})

        return
    end

    t1.value127()

    local value6 = t1.value6
    local str = tostring("Hitbox Disabled")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
})
v31:AddSlider("HitboxSize", {
	Text = "Hitbox Size",
	Default = 10,
	Min = 0,
	Max = 20,
	Rounding = 0,
	Suffix = " studs",
	Callback = function(p56)
    t1.value10 = p56
end
})
v31:AddLabel("Hitbox Color"):AddColorPicker("HitboxColor", {
	Default = t1.value11,
	Title = "Hitbox Color",
	Callback = function(p57)
    t1.value11 = p57
end
})
v31:AddSlider("HitboxTransparency", {
	Text = "Hitbox Transparency",
	Default = 80,
	Min = 40,
	Max = 95,
	Rounding = 0,
	Suffix = "%",
	Callback = function(p58)
    t1.value12 = p58 / 100
end
})
v31:AddDivider()
local AddToggle = v31.AddToggle
local value18 = t1.value18
AddToggle(v31, "AutoStrongServeToggle", {
	Text = "Auto Strong Serve (UI Based)",
	Default = value18,
	Tooltip = "Auto-hit the purple zone for strong serves",
	Callback = function(p59)
    t1.value18 = p59
    if p59 then
        p59 = "Auto Strong Serve Enabled"
    end
    local v595 = p59 or "Auto Strong Serve Disabled"
    local value6 = t1.value6
    local str = tostring(v595)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
})
local value19 = t1.value19
v31:AddToggle("AutoStrongServeEveryServeToggle", {
	Text = "Auto Strong Serve",
	Default = value19,
	Tooltip = "Forces max power boost on every serve",
	Callback = function(p60)
    t1.value19 = p60
    if p60 then
        p60 = "Auto Strong Serve Enabled"
    end
    local v600 = p60 or "Auto Strong Serve Disabled"
    local value6 = t1.value6
    local str = tostring(v600)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
})
local AddSlider = v31.AddSlider
local value20 = t1.value20
AddSlider(v31, "ServeBoostPower", {
	Text = "Serve Boost Power",
	Default = value20,
	Min = 0,
	Max = 1,
	Rounding = 2,
	Callback = function(p61)
    t1.value20 = p61
end
})
v31:AddToggle("SilentSpikeToggle", {
	Text = "Silent Spike (Upgraded)",
	Default = false,
	Tooltip = "Upgraded silent spike: AutoCorner aim + brief hitbox expand + DoMove fallback",
	Callback = function(p62)
    t1.value32 = p62
    if p62 then
        p62 = "Silent Spike ON — hold key near ball"
    end
    local v606 = p62 or "Silent Spike OFF"
    local value6 = t1.value6
    local str = tostring(v606)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 6
		})
end
}):AddKeyPicker("SilentSpikeKeybind", {
	Default = "F",
	Text = "Silent Spike Key",
	Mode = "Hold",
	Callback = function()
end,
	ChangedCallback = function()
end
})
v31:AddToggle("FakeSpikeToggle", {
	Text = "Fake Spike",
	Default = false,
	Tooltip = "Triggers jump/spike anim on jump without real hit",
	Callback = function(p63)
    t1.value33 = p63
    if p63 then
        p63 = "Fake Spike ON"
    end
    local v611 = p63 or "Fake Spike OFF"
    local value6 = t1.value6
    local str = tostring(v611)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 5
		})
end
})
v31:AddToggle("AnimDesyncToggle", {
	Text = "Anim Desync (No Spike/Set)",
	Default = false,
	Tooltip = "Keeps Jump anim — hides Spike / Set / Bump animations locally",
	Callback = function(p64)
    t1.value35 = p64

    if p64 then
        t1.value133()

        local value6 = t1.value6
        local str = tostring("Anim Desync ON — Jump stays, Spike/Set hidden")

        value6:Notify({
				Title = "◈ Veyra Hub",
				Description = str,
				Time = 6
			})

        return
    end

    t1.value134()

    local value6 = t1.value6
    local str = tostring("Anim Desync OFF")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 4
		})
end
})
v31:AddToggle("OfficialPathToggle", {
	Text = "Official Move Path",
	Default = true,
	Tooltip = "Uses Interact remote (DoMove-style) for Spike/Set — more natural",
	Callback = function(p65)
    t1.value37 = p65
    if p65 then
        p65 = "Official Path ON"
    end
    local v621 = p65 or "Official Path OFF (keys only)"
    local value6 = t1.value6
    local str = tostring(v621)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 5
		})
end
})
v31:AddToggle("PerfectSpikeAssistToggle", {
	Text = "Perfect Spike Assist",
	Default = true,
	Tooltip = "Samurai-style: max Charge when ball is deep in hitbox",
	Callback = function(p66)
    t1.value36 = p66
    if p66 then
        p66 = "Perfect Spike Assist ON"
    end
    local v626 = p66 or "Perfect Spike Assist OFF"
    local value6 = t1.value6
    local str = tostring(v626)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 5
		})
end
})
v31:AddToggle("AutoAbilityToggle", {
	Text = "Auto Ability / Ultimate",
	Default = false,
	Tooltip = "Fires UseAbility when spiking (if charge ready on server)",
	Callback = function(p67)
    t1.value38 = p67
    if p67 then
        p67 = "Auto Ability ON"
    end
    local v631 = p67 or "Auto Ability OFF"
    local value6 = t1.value6
    local str = tostring(v631)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 5
		})
end
})
v31:AddToggle("AutoJumpSetToggle", {
	Text = "Auto Jump Set",
	Default = false,
	Tooltip = "Jump + JumpSet (E) with hitbox reach",
	Callback = function(p68)
    t1.value24 = p68
    if p68 then
        p68 = "Auto Jump Set ON"
    end
    local v636 = p68 or "Auto Jump Set OFF"
    local value6 = t1.value6
    local str = tostring(v636)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
}):AddKeyPicker("AutoJumpSetKeybind", {
	Default = "V",
	SyncToggleState = true,
	Mode = "Toggle",
	Text = "Jump Set Key",
	Callback = function()
end,
	ChangedCallback = function()
end
})
v31:AddToggle("AutoReceiveToggle", {
	Text = "Auto Receive",
	Default = false,
	Tooltip = "When ball enters ExtendedHitbox -> Set once only (no spam)",
	Callback = function(p69)
    t1.value51 = p69

    if p69 then
        if not t1.value9 or (t1.value10 or 0) < 4 then
            if not ((t1.value10 or 0) < 6) then
            end

            pcall(t1.value126)
        end

        task.defer(t1.value139)

        local value6 = t1.value6
        local str = tostring("Auto Receive ON — one touch per ball")

        value6:Notify({
				Title = "◈ Veyra Hub",
				Description = str,
				Time = 6
			})

        return
    end

    t1.value135()
    t1.value52.firedFor = {}

    local value6 = t1.value6
    local str = tostring("Auto Receive OFF")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 4
		})
end
})
v31:AddToggle("AutoCounterToggle", {
	Text = "Auto Counter",
	Default = false,
	Tooltip = "Block/Spike when enemy jumps near net with the ball",
	Callback = function(p70)
    t1.value54.enabled = p70
    if p70 then
        p70 = "Auto Counter ON"
    end
    local v646 = p70 or "Auto Counter OFF"
    local value6 = t1.value6
    local str = tostring(v646)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 6
		})
end
}):AddKeyPicker("AutoCounterKeybind", {
	Default = "N",
	SyncToggleState = true,
	Mode = "Toggle",
	Text = "Auto Counter Key",
	Callback = function()
end,
	ChangedCallback = function()
end
})
v31:AddDropdown("AutoCounterMove", {
	Text = "Counter Move",
	Values = {
		"Auto",
		"Block",
		"Spike"
	},
	Default = "Auto",
	Callback = function(p71)
    t1.value54.move = p71
end
})
v31:AddSlider("AutoCounterNetRange", {
	Text = "Counter Net Range",
	Default = 9,
	Min = 3,
	Max = 20,
	Rounding = 1,
	Callback = function(p72)
    t1.value54.netRange = p72
end
})
v31:AddSlider("AutoCounterLateral", {
	Text = "Counter Width",
	Default = 14,
	Min = 4,
	Max = 30,
	Rounding = 1,
	Callback = function(p73)
    t1.value54.lateral = p73
end
})
v31:AddToggle("AutoCounterJump", {
	Text = "Counter Auto Jump",
	Default = true,
	Callback = function(p74)
    t1.value54.autoJump = p74
end
})
local value26 = t1.value26
v31:AddToggle("DirectionalHitToggle", {
	Text = "Directional Hit",
	Default = value26,
	Tooltip = "Redirect hits to camera direction",
	Callback = function(p75)
    t1.value26 = p75
    if p75 then
        p75 = "Directional Hit Enabled"
    end
    local v655 = p75 or "Directional Hit Disabled"
    local value6 = t1.value6
    local str = tostring(v655)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
})
v31:AddToggle("AutoCornerToggle", {
	Text = "Auto Corner",
	Default = false,
	Tooltip = "Aims spikes to enemy court corners",
	Callback = function(p76)
    t1.value50.enabled = p76
    if p76 then
        p76 = "Auto Corner ON"
    end
    local v660 = p76 or "Auto Corner OFF"
    local value6 = t1.value6
    local str = tostring(v660)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 6
		})
end
}):AddKeyPicker("AutoCornerKeybind", {
	Default = "C",
	SyncToggleState = true,
	Mode = "Toggle",
	Text = "Auto Corner Key",
	Callback = function()
end,
	ChangedCallback = function()
end
})
v31:AddDropdown("AutoCornerSide", {
	Text = "Corner Side",
	Values = {
		"Auto",
		"Left",
		"Right"
	},
	Default = "Auto",
	Callback = function(p77)
    t1.value50.side = p77
end
})
v31:AddDropdown("AutoCornerReach", {
	Text = "Corner Depth",
	Values = {
		"All",
		"Back",
		"Nearest"
	},
	Default = "All",
	Callback = function(p78)
    t1.value50.reach = p78
end
})
v31:AddToggle("MaxChargeSpecialToggle", {
	Text = "Max Charge Special",
	Default = false,
	Tooltip = "Forces Charge + SpecialCharge = 1 on every Spike",
	Callback = function(p79)
    t1.value34 = p79
    if p79 then
        p79 = "Max Charge Special ON"
    end
    local v667 = p79 or "Max Charge Special OFF"
    local value6 = t1.value6
    local str = tostring(v667)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 5
		})
end
})
v31:AddButton({
	Text = "Redeem All Codes",
	Func = function()
    v20()
end,
	Tooltip = "Redeems known + fetched codes"
})
local value27 = t1.value27
v31:AddToggle("CameraJumpToggle", {
	Text = "Camera Jump",
	Default = value27,
	Tooltip = "Rotate to camera direction when jumping",
	Callback = function(p80)
    t1.value27 = p80
    if p80 then
        p80 = "Camera Jump Enabled"
    end
    local v672 = p80 or "Camera Jump Disabled"
    local value6 = t1.value6
    local str = tostring(v672)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
})
local value23 = t1.value23
v31:AddToggle("AutoSetToggle", {
	Text = "Auto Set",
	Default = value23,
	Tooltip = "Automatically press Q to set when ball is coming towards you",
	Callback = function(p81)
    t1.value23 = p81
    if p81 then
        p81 = "Auto Set Enabled"
    end
    local v677 = p81 or "Auto Set Disabled"
    local value6 = t1.value6
    local str = tostring(v677)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
})
v31:AddDivider()
local value104 = t1.value104
v31:AddToggle("AntiModToggle", {
	Text = "Anti-Moderator Protection",
	Default = value104,
	Tooltip = "Automatically kick when moderators join the server",
	Callback = function(p82)
    t1.value104 = p82

    if t1.value104 then
        local value6 = t1.value6
        local str = tostring("Anti-Mod Enabled")

        value6:Notify({
				Title = "◈ Veyra Hub",
				Description = str,
				Time = 10
			})
        t1.value107()

        return
    end

    local value6 = t1.value6
    local str = tostring("Anti-Mod Disabled")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
})
v31:AddDivider()
local value75 = t1.value75
v31:AddToggle("SpeedToggle", {
	Text = "CFrame Speed",
	Default = value75,
	Tooltip = "Increase movement speed using CFrame manipulation",
	Callback = function(p83)
    t1.value75 = p83
    if p83 then
        p83 = "Speed Enabled"
    end
    local v687 = p83 or "Speed Disabled"
    local value6 = t1.value6
    local str = tostring(v687)
    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
})
local value74 = t1.value74
v31:AddSlider("SpeedSlider", {
	Text = "Speed Value",
	Default = value74,
	Min = 0,
	Max = 10,
	Rounding = 1,
	Suffix = " speed",
	Callback = function(p84)
    t1.value74 = p84
end
})
v32:AddToggle("StreamerModeToggle", {
	Text = "Streamer Mode",
	Default = false,
	Tooltip = "Hide usernames for recording",
	Callback = function(p85)
    t1.value25 = p85

    if p85 then
        t1.value145()

        local value6 = t1.value6
        local str = tostring("Streamer Mode ON")

        value6:Notify({
				Title = "◈ Veyra Hub",
				Description = str,
				Time = 4
			})

        return
    end

    v21()

    local value6 = t1.value6
    local str = tostring("Streamer Mode OFF")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end
})
v32:AddDivider()
local value13 = t1.value13
v32:AddToggle("JumpESPToggle", {
	Text = "Enable Jump ESP",
	Default = value13,
	Tooltip = "Highlight enemy jumps",
	Callback = function(p86)
    t1.value13 = p86

    if t1.value13 then
        local value6 = t1.value6
        local str = tostring("Jump ESP Enabled")

        value6:Notify({
				Title = "◈ Veyra Hub",
				Description = str,
				Time = 10
			})

        return
    end

    t1.value124()

    local value6 = t1.value6
    local str = tostring("Jump ESP Disabled")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
})
v32:AddLabel("Jump ESP Color"):AddColorPicker("JumpESPColor", {
	Default = t1.value14,
	Title = "Jump ESP Color",
	Callback = function(p87)
    t1.value14 = p87
end
})
v32:AddDivider()
local value15 = t1.value15
v32:AddToggle("PredictAimToggle", {
	Text = "Enable Predict Aim",
	Default = value15,
	Tooltip = "Show spike prediction lines",
	Callback = function(p88)
    t1.value15 = p88

    if t1.value15 then
        local value6 = t1.value6
        local str = tostring("Predict Aim Enabled")

        value6:Notify({
				Title = "◈ Veyra Hub",
				Description = str,
				Time = 10
			})

        return
    end

    t1.value125()

    local value6 = t1.value6
    local str = tostring("Predict Aim Disabled")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 10
		})
end
})
local value17 = t1.value17
v32:AddSlider("PredictAimLength", {
	Text = "Prediction Length",
	Default = value17,
	Min = 0,
	Max = 50,
	Rounding = 0,
	Suffix = " studs",
	Callback = function(p89)
    t1.value17 = p89
end
})
v32:AddLabel("Predict Aim Color"):AddColorPicker("PredictAimColor", {
	Default = t1.value16,
	Title = "Predict Aim Color",
	Callback = function(p90)
    t1.value16 = p90
end
})
v36:AddLabel("Veyra Hub v1.1")
v36:AddLabel("Last Updated: 29-08-2026")
v36:AddDivider()
v36:AddLabel("")
v36:AddLabel("Author: Zaki")
v36:AddLabel("Thank you for using Veyra Hub!")
v36:AddDivider()
v36:AddLabel("Credits")
v36:AddLabel("Author: Veyra")
v36:AddLabel("UI Library: Obsidian")
v36:AddLabel("More features coming soon!")
v37:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {
	Default = "RightShift",
	NoUI = true,
	Text = "Menu keybind"
})
v37:AddButton({
	Text = "Unload Script",
	Func = function()
    local value6 = t1.value6
    local str = tostring("Unloading")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
    getgenv().VeyraHubLoaded = false
end,
	Tooltip = "Unload the entire script"
})
v37:AddButton({
	Text = "Copy Discord Invite",
	Func = function()
    setclipboard("https://discord.gg/KVrZC5BAaF")

    local value6 = t1.value6
    local str = tostring("Copied")

    value6:Notify({
			Title = "◈ Veyra Hub",
			Description = str,
			Time = 3
		})
end,
	Tooltip = "Copy discord invite link"
})
t1.value6.ToggleKeybind = t1.value7.MenuKeybind
v5:SetLibrary(t1.value6)
v5:SetFolder("VeyraHub")
v5:ApplyToTab(t15.Settings)
v6:SetLibrary(t1.value6)
v6:SetFolder("VeyraHub")
v6:IgnoreThemeSettings()
v6:SetIgnoreIndexes({ "MenuKeybind" })
v6:BuildConfigSection(t15.Settings)
v6:LoadAutoloadConfig()
t1.value6:OnUnload(function()
    getgenv().VeyraHubLoaded = false
    t1.value32 = false
    pcall(t1.value135)
    t1.value50.enabled = false
    t1.value54.enabled = false
    pcall(t1.value134)
    pcall(v21)
    warn("Veyra Hub unloaded")
end)
spawn(function()
    while wait(0.12) do
        if t1.value7.AutoJumpSetKeybind and t1.value8.AutoJumpSetToggle then
            local State = t1.value7.AutoJumpSetKeybind:GetState()

            if State ~= t1.value24 then
                t1.value24 = State
                t1.value8.AutoJumpSetToggle:SetValue(State)

                if State then
                end
            end
        end

        if t1.value7.AutoCornerKeybind and t1.value8.AutoCornerToggle then
            local State = t1.value7.AutoCornerKeybind:GetState()

            if State ~= t1.value50.enabled then
                t1.value50.enabled = State
                t1.value8.AutoCornerToggle:SetValue(State)
            end
        end

        if t1.value7.AutoCounterKeybind and t1.value8.AutoCounterToggle then
            local State = t1.value7.AutoCounterKeybind:GetState()

            if State ~= t1.value54.enabled then
                t1.value54.enabled = State
                t1.value8.AutoCounterToggle:SetValue(State)
            end
        end

        if t1.value32 and t1.value7.SilentSpikeKeybind then
            pcall(function()
                if t1.value7.SilentSpikeKeybind:GetState() then
                    v19()
                end
            end)
        end
    end
end)
local value6 = t1.value6
local str = tostring("Veyra Hub v1.1 ready")
value6:Notify({
	Title = "◈ Veyra Hub",
	Description = str,
	Time = 6
})
print("[VeyraHub] v1.1 loaded")
