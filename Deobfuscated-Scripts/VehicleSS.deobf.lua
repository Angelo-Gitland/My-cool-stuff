-- This file was generated with Lua Land Hub bot | https://discord.gg/dfZDFdwDN
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local CONFIG = {
    IDLE_RPM = 900,
    MAX_RPM = 8500,
    REDLINE_RPM = 8200,
    GEAR_RATIOS = {3.85, 2.2, 1.55, 1.2, 0.95, 0.8, 0.65},
    SPEED_THRESHOLDS = {25, 50, 75, 100, 125, 150, 175},
    RPM_RISE_RATES = {0.15, 0.12, 0.09, 0.06, 0.04, 0.025, 0.015},
    RPM_FALL_RATE = 0.08,
    UPSHIFT_RPM_DROP = 0.25,
    DOWNSHIFT_SLIP = 0.08,
    SHIFT_COOLDOWN = 0.3,
    LOW_RPM_DOWNSHIFT = 2800,
    STALL_THRESHOLD = 1050,
    OVER_REV_BUFFER = 400,
    SPEED_MODES = {
        NORMAL = 100,
        SPEEDY = 130,
        ULTRA = 200,
        SUPERIOR = 340
    },
    GRIP_MODES = {
        NORMAL = 1,
        SPEEDY = 1.2,
        ULTRA = 1.5,
        SUPERIOR = 2
    },
    ENGINE_SOUND_ID = "128279981806309",
    SHIFT_UP_SOUND_ID = "18148207645",
    SHIFT_DOWN_SOUND_ID = "139782180614936",
    TURBO_SPOOL_ID = "89818258229795",
    TURBO_FLUTTER_ID = "18609462234",
    TURBO_BLOWOFF_ID = "75197887670820",
    SOUND_ROLLOFF = Enum.RollOffMode.Linear,
    ENGINE_MAX_DISTANCE = 10000,
    ENGINE_MIN_DISTANCE = 0,
    ENGINE_VOLUME = 1,
    SHIFT_VOLUME = 1,
    GHOST = {
        CLEANUP_INTERVAL = 2,
        LADDER_PATH = "Workspace",
        LADDER_PATTERN = "Ladder",
        PROTECT_LOCAL_PLAYER = true
    },
    TURBO = {
        ENABLED = true,
        SPOOL_RATE = 1.2,
        SPOOL_DOWN_RATE = 0.4,
        MAX_BOOST = 1.5,
        EFFICIENCY_RPM = 3500,
        GEAR_FLUTTER_MAX = 4,
        GEAR_BLOWOFF_MIN = 5,
        SPOOL_BASE_VOL = 0.15,
        SPOOL_MAX_VOL = 0.55,
        FLUTTER_COOLDOWN = 0.4,
        BLOWOFF_COOLDOWN = 0.85,
        THROTTLE_LIFT_THRESHOLD = 0.2
    },
    LAUNCH_CONTROL = {
        ENABLED = true,
        RPM_TARGET = 5000,
        BOOST_TARGET = 1.2,
        RPM_BUILD_RATE = 0.3,
        BOOST_BUILD_RATE = 0.5,
        TORQUE_MULTIPLIER = 2,
        LAUNCH_JOLT_MAGNITUDE = 0.12,
        LAUNCH_JOLT_DURATION = 0.2,
        LAUNCH_JOLT_DECAY = 3,
        MAX_LAUNCH_TIME = 3,
        MIN_SPEED_FOR_LAUNCH = 5
    },
    CAMERA_FX = {
        ENABLED = true,
        FOV_IDLE = 70,
        FOV_MAX = 95,
        FOV_SPEED_THRESHOLD = 150,
        FOV_SMOOTHNESS = 8,
        VIB_ENABLED = true,
        VIB_RPM_MIN = 1000,
        VIB_RPM_MAX = 8500,
        VIB_INTENSITY = 0.06,
        SHIFT_ENABLED = true
    }
}

local MODES = {"NORMAL", "SPEEDY", "ULTRA", "SUPERIOR"}
local MODE_COLORS = {
    {t = Color3.fromRGB(100, 255, 100), s = Color3.fromRGB(100, 255, 100), b = Color3.fromRGB(0, 50, 0)},
    {t = Color3.fromRGB(255, 200, 50), s = Color3.fromRGB(255, 200, 50), b = Color3.fromRGB(50, 40, 0)},
    {t = Color3.fromRGB(255, 50, 50), s = Color3.fromRGB(255, 50, 50), b = Color3.fromRGB(50, 0, 0)},
    {t = Color3.fromRGB(200, 50, 255), s = Color3.fromRGB(200, 50, 255), b = Color3.fromRGB(50, 0, 50)}
}

local vehicleState = {
    currentRPM = CONFIG.IDLE_RPM,
    currentGear = 1,
    throttle = 0,
    brake = 0,
    steer = 0,
    lastShiftTime = 0,
    inRevLimiter = false,
    stutterTick = 0,
    smoothedThrottle = 0,
    smoothedBrake = 0,
    smoothedSteer = 0,
    launch = {
        isActive = false,
        startTime = 0,
        launchJoltActive = false,
        launchJoltMagnitude = 0,
        launchJoltElapsed = 0,
        launchBoost = 0
    },
    turbo = {
        boostPressure = 0,
        turboRPM = 0,
        targetBoost = 0,
        wasThrottleHigh = false,
        throttleLiftTime = 0,
        lastFlutterTime = 0,
        lastBlowOffTime = 0,
        boostAtLift = 0
    }
}

local cameraState = {
    currentFOV = CONFIG.CAMERA_FX.FOV_IDLE,
    targetFOV = CONFIG.CAMERA_FX.FOV_IDLE,
    vibrateTime = 0,
    shiftShock = {
        active = false,
        magnitude = 0,
        initialMagnitude = 0,
        direction = Vector3.new(),
        rotation = Vector3.new(),
        decay = 0,
        duration = 0,
        elapsed = 0,
        isEmergency = false
    },
    previousGear = 1
}

local engineSound = nil
local turboSound = nil
local activeVehicle = nil
local vehicleSeat = nil
local isActive = false
local currentMode = 1
local gripMultiplier = 1
local cleanupActive = false

local function createSound(soundId, looped, volume)
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://" .. soundId
    sound.Looped = looped or false
    sound.Volume = volume or 1
    sound.RollOffMode = CONFIG.SOUND_ROLLOFF
    sound.RollOffMaxDistance = CONFIG.ENGINE_MAX_DISTANCE
    sound.RollOffMinDistance = CONFIG.ENGINE_MIN_DISTANCE
    return sound
end

local function playSound(sound)
    if sound then
        sound:Play()
    end
end

local function stopSound(sound)
    if sound then
        sound:Stop()
        sound:Destroy()
    end
end

local function playOneShot(soundId, volume, parent)
    local sound = createSound(soundId, false, volume or 1)
    sound.Parent = parent or workspace
    sound:Play()
    game:GetService("Debris"):AddItem(sound, sound.TimeLength or 2)
    return sound
end

local function initEngineSound(vehicle)
    if engineSound then
        stopSound(engineSound)
        engineSound = nil
    end
    if not vehicle then return end
    engineSound = createSound(CONFIG.ENGINE_SOUND_ID, true, CONFIG.ENGINE_VOLUME)
    engineSound.Name = "EngineLoop"
    engineSound.Parent = vehicle
    playSound(engineSound)
end

local function initTurboSound(vehicle)
    if turboSound then
        stopSound(turboSound)
        turboSound = nil
    end
    if not vehicle then return end
    turboSound = createSound(CONFIG.TURBO_SPOOL_ID, true, 0)
    turboSound.Name = "TurboSpool"
    turboSound.PlaybackSpeed = 0.5
    turboSound.Parent = vehicle
    playSound(turboSound)
end

local function playFlutter(vehicle, volume)
    if not vehicle then return end
    local time = tick()
    if time - vehicleState.turbo.lastFlutterTime < CONFIG.TURBO.FLUTTER_COOLDOWN then return end
    vehicleState.turbo.lastFlutterTime = time
    local sound = createSound(CONFIG.TURBO_FLUTTER_ID, false, math.clamp(volume or 0.5, 0, 1))
    sound.Name = "TurboFlutter"
    sound.PlaybackSpeed = 0.9 + math.random() * 0.2
    sound.Parent = vehicle
    sound:Play()
    game:GetService("Debris"):AddItem(sound, 1.5)
end

local function playBlowOff(vehicle, volume)
    if not vehicle then return end
    local time = tick()
    if time - vehicleState.turbo.lastBlowOffTime < CONFIG.TURBO.BLOWOFF_COOLDOWN then return end
    vehicleState.turbo.lastBlowOffTime = time
    local sound = createSound(CONFIG.TURBO_BLOWOFF_ID, false, math.clamp(volume or 0.7, 0, 1))
    sound.Name = "TurboBlowOff"
    sound.PlaybackSpeed = 1.1 - math.random() * 0.2 + math.random() * 0.1
    sound.Parent = vehicle
    sound:Play()
    game:GetService("Debris"):AddItem(sound, 1)
end

local function playShiftSound(vehicle, isUpShift)
    if not vehicle then return end
    local soundId = isUpShift and CONFIG.SHIFT_UP_SOUND_ID or CONFIG.SHIFT_DOWN_SOUND_ID
    local sound = createSound(soundId, false, CONFIG.SHIFT_VOLUME)
    sound.Name = "Shift"
    sound.Parent = vehicle
    sound:Play()
    game:GetService("Debris"):AddItem(sound, 2)
end

local function isPlayerInVehicle(vehicle)
    if not vehicle or not vehicle:IsA("Model") then return false end
    for _, part in pairs(vehicle:GetDescendants()) do
        if part:IsA("VehicleSeat") or part:IsA("Seat") then
            if part.Occupant then
                local character = part.Occupant.Parent
                if character and Players:GetPlayerFromCharacter(character) == LocalPlayer then
                    return true
                end
            end
        end
    end
    return false
end

local function findVehicleSeat(vehicle)
    if not vehicle then return nil end
    for _, part in pairs(vehicle:GetDescendants()) do
        if part:IsA("VehicleSeat") then
            return part
        end
    end
    return nil
end

local function cleanupGhostVehicles()
    if not cleanupActive then return end
    for _, obj in pairs(workspace:GetChildren()) do
        if obj:IsA("Model") then
            local shouldRemove = false
            if obj.Name:find(CONFIG.GHOST.LADDER_PATTERN) then
                shouldRemove = true
            elseif obj ~= activeVehicle and not isPlayerInVehicle(obj) then
                local vehicleName = obj.Name:lower()
                if vehicleName:find("vehicle") or vehicleName:find("car") or vehicleName:find("truck") then
                    shouldRemove = true
                end
            end
            if shouldRemove then
                pcall(function() obj:Destroy() end)
            end
        end
    end
end

local function toggleGhostMode(on)
    cleanupActive = on
    if on then
        cleanupGhostVehicles()
    end
end

local function updateEngineSound()
    if not engineSound then return end
    if vehicleState.launch.isActive then
        engineSound.PlaybackSpeed = 0.8 + vehicleState.currentRPM / CONFIG.MAX_RPM * 1.5
        engineSound.Volume = CONFIG.ENGINE_VOLUME * 1.2
        return
    end
    engineSound.PlaybackSpeed = 0.7 + vehicleState.currentRPM / CONFIG.MAX_RPM * 1.8
    if vehicleState.inRevLimiter then
        engineSound.Volume = 0.7 + math.sin(tick() * 60) * 0.3
    else
        engineSound.Volume = CONFIG.ENGINE_VOLUME
    end
end

local function updateTurboSound()
    if not turboSound or vehicleState.launch.isActive then return end
    local turboRPM = vehicleState.turbo.turboRPM
    local baseVol = CONFIG.TURBO.SPOOL_BASE_VOL
    local maxVol = CONFIG.TURBO.SPOOL_MAX_VOL
    turboSound.Volume = math.clamp(baseVol + turboRPM * (maxVol - baseVol), 0, 1)
    turboSound.PlaybackSpeed = math.clamp(0.5 + turboRPM * 1.5, 0.3, 3)
end

local function updateTurbo(dt)
    if not CONFIG.TURBO.ENABLED then return end
    local turbo = vehicleState.turbo
    local target = turbo.targetBoost
    local current = turbo.boostPressure
    local rate = target > current and 1 / CONFIG.TURBO.SPOOL_RATE or 1 / CONFIG.TURBO.SPOOL_DOWN_RATE
    turbo.boostPressure = current + (target - current) * rate * dt
    turbo.turboRPM = turbo.turboRPM + ((turbo.boostPressure / CONFIG.TURBO.MAX_BOOST) - turbo.turboRPM) * 2 * dt
    
    if turbo.wasThrottleHigh and vehicleState.smoothedThrottle < CONFIG.TURBO.THROTTLE_LIFT_THRESHOLD then
        if vehicleState.currentGear <= CONFIG.TURBO.GEAR_FLUTTER_MAX then
            playFlutter(activeVehicle, turbo.boostPressure)
        elseif vehicleState.currentGear >= CONFIG.TURBO.GEAR_BLOWOFF_MIN then
            playBlowOff(activeVehicle, turbo.boostPressure)
        end
        turbo.boostAtLift = turbo.boostPressure
        turbo.throttleLiftTime = tick()
    end
    turbo.wasThrottleHigh = vehicleState.smoothedThrottle > 0.6
    updateTurboSound()
end

local function updateLaunchControl(dt)
    if not CONFIG.LAUNCH_CONTROL.ENABLED then return end
    local launch = vehicleState.launch
    if not launch.isActive then
        if vehicleState.throttle > 0.3 and vehicleState.brake > 0.3 then
            launch.isActive = true
            launch.startTime = tick()
            launch.launchBoost = 0
            launch.launchJoltActive = false
            if turboSound then
                turboSound.Volume = CONFIG.TURBO.SPOOL_MAX_VOL
                turboSound.PlaybackSpeed = 1
            end
        end
        return
    end
    
    local elapsed = tick() - launch.startTime
    if elapsed > CONFIG.LAUNCH_CONTROL.MAX_LAUNCH_TIME or 
       vehicleState.throttle < 0.3 or 
       vehicleState.brake < 0.3 then
        launch.isActive = false
        launch.launchJoltActive = true
        launch.launchJoltMagnitude = CONFIG.LAUNCH_CONTROL.LAUNCH_JOLT_MAGNITUDE
        launch.launchJoltElapsed = 0
        playBlowOff(activeVehicle, 1)
        return
    end
    
    local lc = CONFIG.LAUNCH_CONTROL
    vehicleState.currentRPM = vehicleState.currentRPM + (lc.RPM_TARGET - vehicleState.currentRPM) * lc.RPM_BUILD_RATE * dt
    launch.launchBoost = launch.launchBoost + (lc.BOOST_TARGET - launch.launchBoost) * lc.BOOST_BUILD_RATE * dt
    
    if turboSound then
        local boostRatio = launch.launchBoost / lc.BOOST_TARGET
        turboSound.Volume = math.clamp(CONFIG.TURBO.SPOOL_BASE_VOL + boostRatio * (CONFIG.TURBO.SPOOL_MAX_VOL - CONFIG.TURBO.SPOOL_BASE_VOL), 0, 1)
        turboSound.PlaybackSpeed = math.clamp(0.5 + boostRatio * 1.5, 0.3, 3)
    end
    updateEngineSound()
    
    if launch.launchJoltActive then
        launch.launchJoltElapsed = launch.launchJoltElapsed + dt
        if launch.launchJoltElapsed < lc.LAUNCH_JOLT_DURATION then
            launch.launchJoltMagnitude = launch.launchJoltMagnitude * math.exp(-lc.LAUNCH_JOLT_DECAY * dt)
        else
            launch.launchJoltActive = false
            launch.launchJoltMagnitude = 0
        end
    end
end

local function getLaunchJolt()
    local launch = vehicleState.launch
    if not launch.launchJoltActive or launch.launchJoltMagnitude < 0.001 then
        return Vector3.new()
    end
    local t = tick()
    return Vector3.new(
        math.sin(t * 40) * launch.launchJoltMagnitude * 0.3,
        math.cos(t * 35) * launch.launchJoltMagnitude,
        math.sin(t * 45) * launch.launchJoltMagnitude * 0.2
    )
end

local function smoothstep(t)
    return t * t * (3 - 2 * t)
end

local function updateCameraFX(speed, dt, isUpShift)
    if not CONFIG.CAMERA_FX.ENABLED then return end
    local camera = workspace.CurrentCamera
    if not camera then return end
    local cfx = CONFIG.CAMERA_FX
    cameraState.targetFOV = cfx.FOV_IDLE + smoothstep(math.clamp(speed / cfx.FOV_SPEED_THRESHOLD, 0, 1)) * (cfx.FOV_MAX - cfx.FOV_IDLE)
    cameraState.currentFOV = cameraState.currentFOV + (cameraState.targetFOV - cameraState.currentFOV) * math.min(dt * cfx.FOV_SMOOTHNESS, 1)
    camera.FieldOfView = cameraState.currentFOV
    
    if cfx.VIB_ENABLED and vehicleState.currentRPM > cfx.VIB_RPM_MIN then
        cameraState.vibrateTime = cameraState.vibrateTime + dt
        local intensity = math.clamp((vehicleState.currentRPM - cfx.VIB_RPM_MIN) / (cfx.VIB_RPM_MAX - cfx.VIB_RPM_MIN), 0, 1) * cfx.VIB_INTENSITY
        local vib = Vector3.new(
            math.sin(cameraState.vibrateTime * 60) * intensity * 0.3,
            math.cos(cameraState.vibrateTime * 66) * intensity,
            math.sin(cameraState.vibrateTime * 42) * intensity * 0.1
        )
        camera.CFrame = camera.CFrame + vib
    end
    cameraState.previousGear = vehicleState.currentGear
end

local function triggerShiftShock(isUpShift, magnitude)
    if not CONFIG.CAMERA_FX.SHIFT_ENABLED then return end
    local shock = cameraState.shiftShock
    shock.active = true
    shock.initialMagnitude = magnitude or 0.05
    shock.magnitude = shock.initialMagnitude
    shock.decay = 4
    shock.duration = 0.15
    shock.elapsed = 0
    shock.direction = Vector3.new(0, isUpShift and -0.02 or 0.02, 0)
    shock.rotation = Vector3.new(isUpShift and -0.02 or 0.02, 0, 0)
end

local function getShiftShock()
    local shock = cameraState.shiftShock
    if not shock.active then return Vector3.new(), Vector3.new() end
    local dt = 1/60
    shock.elapsed = shock.elapsed + dt
    shock.magnitude = shock.magnitude * math.exp(-shock.decay * dt)
    if shock.magnitude < 0.001 or shock.elapsed >= shock.duration then
        shock.active = false
        shock.magnitude = 0
        return Vector3.new(), Vector3.new()
    end
    return shock.direction * shock.magnitude, shock.rotation * shock.magnitude * 0.5
end

local function resetCameraFX()
    cameraState.currentFOV = CONFIG.CAMERA_FX.FOV_IDLE
    cameraState.targetFOV = CONFIG.CAMERA_FX.FOV_IDLE
    local camera = workspace.CurrentCamera
    if camera then
        camera.FieldOfView = CONFIG.CAMERA_FX.FOV_IDLE
    end
    cameraState.shiftShock.active = false
    cameraState.shiftShock.magnitude = 0
    vehicleState.launch.launchJoltActive = false
    vehicleState.launch.launchJoltMagnitude = 0
end

local function getVehicleSpeed()
    if not activeVehicle then return 0 end
    local rootPart = activeVehicle:FindFirstChild("Mass") or activeVehicle:FindFirstChild("PrimaryPart")
    if rootPart and rootPart:IsA("BasePart") then
        return rootPart.Velocity.Magnitude * 2.23694
    end
    return 0
end

local function updateRPM(dt)
    if vehicleState.launch.isActive then return end
    local speed = getVehicleSpeed()
    if speed < 5 then
        if vehicleState.smoothedThrottle > 0 then
            vehicleState.currentRPM = vehicleState.currentRPM + (CONFIG.IDLE_RPM + vehicleState.smoothedThrottle * 2000 - vehicleState.currentRPM) * 0.1
        else
            vehicleState.currentRPM = vehicleState.currentRPM + (CONFIG.IDLE_RPM - vehicleState.currentRPM) * CONFIG.RPM_FALL_RATE
        end
        return
    end
end

local function handleShifts(dt)
    if vehicleState.launch.isActive then return end
    local time = tick()
    if time - vehicleState.lastShiftTime < CONFIG.SHIFT_COOLDOWN then return end
    local speed = getVehicleSpeed()
    if speed < 5 then
        if vehicleState.currentGear > 1 then
            vehicleState.currentGear = 1
            vehicleState.lastShiftTime = time
            vehicleState.currentRPM = CONFIG.IDLE_RPM
        end
        return
    end
    
    local maxGear = #CONFIG.GEAR_RATIOS
    if vehicleState.currentRPM >= CONFIG.REDLINE_RPM and vehicleState.currentGear < maxGear then
        local nextGear = vehicleState.currentGear + 1
        vehicleState.currentRPM = vehicleState.currentRPM * CONFIG.GEAR_RATIOS[vehicleState.currentGear] / CONFIG.GEAR_RATIOS[nextGear] * (1 - CONFIG.UPSHIFT_RPM_DROP)
        vehicleState.currentGear = nextGear
        vehicleState.lastShiftTime = time
        playShiftSound(activeVehicle, true)
        if vehicleState.turbo.boostPressure > 0.5 then
            if vehicleState.currentGear <= CONFIG.TURBO.GEAR_FLUTTER_MAX then
                playFlutter(activeVehicle, 0.8)
            elseif vehicleState.currentGear + 1 >= CONFIG.TURBO.GEAR_BLOWOFF_MIN then
                playBlowOff(activeVehicle, 0.9)
            end
        end
        triggerShiftShock(true, 0.05)
        return
    end
    
    if vehicleState.currentGear > 1 and vehicleState.currentRPM < CONFIG.LOW_RPM_DOWNSHIFT then
        local prevGear = vehicleState.currentGear - 1
        local newRPM = vehicleState.currentRPM * CONFIG.GEAR_RATIOS[vehicleState.currentGear] / CONFIG.GEAR_RATIOS[prevGear]
        if newRPM < CONFIG.MAX_RPM - CONFIG.OVER_REV_BUFFER then
            vehicleState.currentRPM = newRPM * (1 - CONFIG.DOWNSHIFT_SLIP)
            vehicleState.currentGear = prevGear
            vehicleState.lastShiftTime = time
            playShiftSound(activeVehicle, false)
            triggerShiftShock(false, 0.04)
        end
    end
end

local function applyVehicleControls()
    if not vehicleSeat then return end
    if vehicleState.launch.isActive then return end
    vehicleSeat.Throttle = math.clamp((vehicleState.throttle - vehicleState.brake) * 1, -1, 1)
    vehicleSeat.Steer = math.clamp(vehicleState.steer, -1, 1)
end

local function findActiveVehicle()
    for _, vehicle in pairs(workspace:GetChildren()) do
        if vehicle:IsA("Model") and isPlayerInVehicle(vehicle) then
            return vehicle
        end
    end
    return nil
end

local function onVehicleEnter(vehicle)
    if activeVehicle == vehicle then return end
    activeVehicle = vehicle
    vehicleSeat = findVehicleSeat(vehicle)
    if not vehicleSeat then return end
    isActive = true
    
    vehicleState.currentRPM = CONFIG.IDLE_RPM
    vehicleState.currentGear = 1
    vehicleState.lastShiftTime = 0
    vehicleState.throttle = 0
    vehicleState.brake = 0
    vehicleState.steer = 0
    vehicleState.turbo.boostPressure = 0
    vehicleState.turbo.turboRPM = 0
    vehicleState.launch.isActive = false
    vehicleState.launch.launchJoltActive = false
    
    initEngineSound(vehicle)
    initTurboSound(vehicle)
    
    if cleanupActive then
        cleanupGhostVehicles()
    end
end

local function onVehicleExit()
    isActive = false
    vehicleState.throttle = 0
    vehicleState.brake = 0
    stopSound(engineSound)
    engineSound = nil
    stopSound(turboSound)
    turboSound = nil
    resetCameraFX()
    activeVehicle = nil
    vehicleSeat = nil
end

local function updateVehicleState(dt)
    if not isActive or not activeVehicle then
        if isActive then
            onVehicleExit()
        end
        return
    end
    
    local currentVehicle = findActiveVehicle()
    if currentVehicle ~= activeVehicle then
        if currentVehicle then
            onVehicleEnter(currentVehicle)
        else
            onVehicleExit()
        end
        return
    end
    
    vehicleState.smoothedThrottle = vehicleState.smoothedThrottle + (vehicleState.throttle - vehicleState.smoothedThrottle) * 0.1
    vehicleState.smoothedBrake = vehicleState.smoothedBrake + (vehicleState.brake - vehicleState.smoothedBrake) * 0.1
    vehicleState.smoothedSteer = vehicleState.smoothedSteer + (vehicleState.steer - vehicleState.smoothedSteer) * 0.1
    
    updateLaunchControl(dt)
    updateRPM(dt)
    handleShifts(dt)
    updateTurbo(dt)
    updateEngineSound()
    applyVehicleControls()
    
    local speed = getVehicleSpeed()
    if speed > 5 then
        local gearRatio = CONFIG.GEAR_RATIOS[vehicleState.currentGear] or 1
        local targetRPM = CONFIG.IDLE_RPM + (speed / CONFIG.SPEED_MODES[MODES[currentMode]] * CONFIG.MAX_RPM * gearRatio)
        if vehicleState.smoothedThrottle > 0 then
            local rate = CONFIG.RPM_RISE_RATES[vehicleState.currentGear] or 0.15
            vehicleState.currentRPM = vehicleState.currentRPM + (targetRPM - vehicleState.currentRPM) * rate * dt
        end
    end
    
    updateCameraFX(speed, dt, false)
    
    if cleanupActive then
        cleanupGhostVehicles()
    end
end

local function createButton(parent, text, position, color)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.15, 0, 0.25, 0)
    button.Position = position
    button.Text = text
    button.TextColor3 = color or Color3.new(1, 1, 1)
    button.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    button.BackgroundTransparency = 0.3
    button.TextScaled = true
    button.Font = Enum.Font.GothamBold
    button.AutoButtonColor = false
    button.ZIndex = 2
    button.Parent = parent
    
    local padding = Instance.new("UIPadding")
    padding.PaddingLeft = UDim.new(0, 12)
    padding.PaddingRight = UDim.new(0, 12)
    padding.Parent = button
    
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Color3.new(1, 1, 1)
    stroke.Thickness = 2
    stroke.Transparency = 0.3
    stroke.Parent = button
    
    return button
end

local function createGUI()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "DeepSec90"
    screenGui.ResetOnSpawn = false
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui.Parent = PlayerGui
    
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(1, 0, 0.22, 0)
    mainFrame.Position = UDim2.new(0, 0, 1, 0)
    mainFrame.BackgroundTransparency = 1
    mainFrame.Parent = screenGui
    
    local modeBtn = createButton(mainFrame, "NORMAL", UDim2.new(0.05, 0, 0, 0), Color3.fromRGB(100, 255, 100))
    local speedDisplay = createButton(mainFrame, "SPEED: 0\nRPM: 900", UDim2.new(0.21, 0, 0, 0), Color3.fromRGB(60, 160, 255))
    speedDisplay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    speedDisplay.BackgroundTransparency = 0.5
    
    local boostDisplay = createButton(mainFrame, "BOOST: 0.0", UDim2.new(0.37, 0, 0, 0), Color3.fromRGB(100, 200, 255))
    boostDisplay.BackgroundColor3 = Color3.fromRGB(0, 0, 50)
    boostDisplay.BackgroundTransparency = 0.5
    
    local gearDisplay = createButton(mainFrame, "GEAR: 1", UDim2.new(0.5, 0, 0, 0), Color3.fromRGB(50, 150, 255))
    gearDisplay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    gearDisplay.BackgroundTransparency = 0.5
    
    local ghostDisplay = createButton(mainFrame, "GHOST: OFF", UDim2.new(0.63, 0, 0, 0), Color3.fromRGB(200, 100, 255))
    ghostDisplay.BackgroundColor3 = Color3.fromRGB(50, 0, 50)
    ghostDisplay.BackgroundTransparency = 0.5
    
    local btnSize = 0.16
    local btnGap = 0.6
    local startX = (1 - (btnSize * 5 + btnGap * 4)) / 2
    
    local controls = {}
    local controlNames = {"W", "S", "A", "D"}
    local controlTexts = {"THROTTLE", "BRAKE", "LEFT", "RIGHT"}
    local controlPositions = {
        UDim2.new(startX, 0, 0.55, 0),
        UDim2.new(startX + btnSize + btnGap, 0, 0.55, 0),
        UDim2.new(startX + (btnSize + btnGap) * 2, 0, 0.55, 0),
        UDim2.new(startX + (btnSize + btnGap) * 3, 0, 0.55, 0)
    }
    
    for i = 1, 4 do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(btnSize, 0, 0.35, 0)
        btn.Position = controlPositions[i]
        btn.Text = controlTexts[i]
        btn.TextColor3 = Color3.new(1, 1, 1)
        btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        btn.BackgroundTransparency = 0.5
        btn.TextScaled = true
        btn.Font = Enum.Font.GothamBold
        btn.ZIndex = 2
        btn.Parent = mainFrame
        controls[controlNames[i]] = btn
    end
    
    local function updateMode()
        currentMode = currentMode % 4 + 1
        gripMultiplier = CONFIG.GRIP_MODES[MODES[currentMode]]
        local color = MODE_COLORS[currentMode]
        modeBtn.Text = MODES[currentMode]
        modeBtn.TextColor3 = color.t
        modeBtn.UIStroke.Color = color.t
        
        if MODES[currentMode] == "SUPERIOR" then
            ghostDisplay.Text = "GHOST: ON"
            ghostDisplay.TextColor3 = Color3.fromRGB(255, 100, 255)
            ghostDisplay.BackgroundColor3 = Color3.fromRGB(50, 0, 50)
            toggleGhostMode(true)
        else
            ghostDisplay.Text = "GHOST: OFF"
            ghostDisplay.TextColor3 = Color3.fromRGB(200, 100, 255)
            ghostDisplay.BackgroundColor3 = Color3.fromRGB(50, 0, 50)
            toggleGhostMode(false)
        end
    end
    
    modeBtn.MouseButton1Down:Connect(updateMode)
    
    local function setupControl(btn, stateKey, isPositive)
        btn.MouseButton1Down:Connect(function()
            vehicleState[stateKey] = isPositive and 1 or 0
            if stateKey == "throttle" then
                vehicleState.smoothedThrottle = vehicleState.throttle
            elseif stateKey == "brake" then
                vehicleState.smoothedBrake = vehicleState.brake
            elseif stateKey == "steer" then
                vehicleState.smoothedSteer = vehicleState.steer * gripMultiplier
            end
        end)
        btn.MouseButton1Up:Connect(function()
            vehicleState[stateKey] = 0
            if stateKey == "throttle" then
                vehicleState.smoothedThrottle = 0
            elseif stateKey == "brake" then
                vehicleState.smoothedBrake = 0
            elseif stateKey == "steer" then
                vehicleState.smoothedSteer = 0
            end
        end)
    end
    
    setupControl(controls["W"], "throttle", true)
    setupControl(controls["S"], "brake", true)
    setupControl(controls["A"], "steer", false)
    setupControl(controls["D"], "steer", true)
    
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        local key = input.KeyCode
        if key == Enum.KeyCode.M then
            updateMode()
        elseif key == Enum.KeyCode.W then
            vehicleState.throttle = 1
            vehicleState.smoothedThrottle = 1
        elseif key == Enum.KeyCode.S then
            vehicleState.brake = 1
            vehicleState.smoothedBrake = 1
        elseif key == Enum.KeyCode.A then
            vehicleState.steer = -1
            vehicleState.smoothedSteer = -gripMultiplier
        elseif key == Enum.KeyCode.D then
            vehicleState.steer = 1
            vehicleState.smoothedSteer = gripMultiplier
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        local key = input.KeyCode
        if key == Enum.KeyCode.W then
            vehicleState.throttle = 0
            vehicleState.smoothedThrottle = 0
        elseif key == Enum.KeyCode.S then
            vehicleState.brake = 0
            vehicleState.smoothedBrake = 0
        elseif key == Enum.KeyCode.A then
            vehicleState.steer = 0
            vehicleState.smoothedSteer = 0
        elseif key == Enum.KeyCode.D then
            vehicleState.steer = 0
            vehicleState.smoothedSteer = 0
        end
    end)
    
    local function updateDisplay()
        local speed = getVehicleSpeed()
        speedDisplay.Text = string.format("SPEED: %.0f\nRPM: %.0f", speed, vehicleState.currentRPM)
        boostDisplay.Text = string.format("BOOST: %.1f", vehicleState.turbo.boostPressure)
        gearDisplay.Text = string.format("GEAR: %d", vehicleState.currentGear)
    end
    
    return {
        ScreenGui = screenGui,
        MainFrame = mainFrame,
        UpdateDisplay = updateDisplay,
        ModeBtn = modeBtn
    }
end

local function main()
    local gui = createGUI()
    
    local connection
    connection = RunService.Heartbeat:Connect(function(dt)
        updateVehicleState(dt)
        gui.UpdateDisplay()
    end)
    
    while true do
        task.wait(0.1)
        if not isActive then
            local vehicle = findActiveVehicle()
            if vehicle then
                onVehicleEnter(vehicle)
            end
        end
    end
end

task.spawn(main)
