--// SCERPER HUB ENGINE (PREMIUM CONFIGURATION V6.4)
--// Independent Dual Position Matrix + Event Destruction Isolation Layer

--------------------------------------------------
-- SMART GAME DETECTION (KICK SYSTEM)
--------------------------------------------------
local TargetPlaceId = 4010883325
local Players = game:GetService("Players")
local Player = Players.LocalPlayer

if game.PlaceId ~= TargetPlaceId then
	Player:Kick("Wrong game Detected! \n—Scerper Hub")
	return -- Stop execution immediately
end

--------------------------------------------------
-- SERVICES & CONSTANTS
--------------------------------------------------
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Stats = game:GetService("Stats")

local PlayerGui = Player:WaitForChild("PlayerGui")

--------------------------------------------------
-- INTERCEPT RE-EXECUTION (RELOAD NOTIFICATION SYSTEM)
--------------------------------------------------
local ExistingGUI = PlayerGui:FindFirstChild("ScerperGUI") or PlayerGui:FindFirstChild("AyuwokiGUI")

if ExistingGUI then
	local OldPrompt = PlayerGui:FindFirstChild("ScerperReloadPrompt")
	if OldPrompt then OldPrompt:Destroy() end

	local PromptGui = Instance.new("ScreenGui")
	PromptGui.Name = "ScerperReloadPrompt"
	PromptGui.ResetOnSpawn = false
	PromptGui.Parent = PlayerGui

	local Card = Instance.new("Frame")
	Card.Size = UDim2.new(0, 260, 0, 100)
	Card.Position = UDim2.new(0.5, -130, 0.4, -50)
	Card.BackgroundColor3 = Color3.fromRGB(25, 25, 28)
	Card.BorderSizePixel = 0
	Card.Parent = PromptGui
	Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)
	local CardStroke = Instance.new("UIStroke", Card)
	CardStroke.Color = Color3.fromRGB(55, 55, 65)
	CardStroke.Thickness = 1.2

	local Label = Instance.new("TextLabel")
	Label.Size = UDim2.new(1, -20, 0, 40)
	Label.Position = UDim2.new(0, 10, 0, 10)
	Label.BackgroundTransparency = 1
	Label.Text = "Are you sure you want to reload the GUI?"
	Label.Font = Enum.Font.GothamBold
	Label.TextSize = 11
	Label.TextColor3 = Color3.fromRGB(240, 240, 245)
	Label.TextWrapped = true
	Label.Parent = Card

	local Yep = Instance.new("TextButton")
	Yep.Size = UDim2.new(0, 105, 0, 30)
	Yep.Position = UDim2.new(0, 15, 1, -42)
	Yep.BackgroundColor3 = Color3.fromRGB(45, 110, 65)
	Yep.Text = "Yep"
	Yep.Font = Enum.Font.GothamBold
	Yep.TextSize = 11
	Yep.TextColor3 = Color3.new(1, 1, 1)
	Yep.Parent = Card
	Instance.new("UICorner", Yep).CornerRadius = UDim.new(0, 5)

	local Nop = Instance.new("TextButton")
	Nop.Size = UDim2.new(0, 105, 0, 30)
	Nop.Position = UDim2.new(1, -120, 1, -42)
	Nop.BackgroundColor3 = Color3.fromRGB(120, 40, 40)
	Nop.Text = "Nop"
	Nop.Font = Enum.Font.GothamBold
	Nop.TextSize = 11
	Nop.TextColor3 = Color3.new(1, 1, 1)
	Nop.Parent = Card
	Instance.new("UICorner", Nop).CornerRadius = UDim.new(0, 5)

	local answered = false

	Yep.MouseButton1Click:Connect(function()
		answered = true
		PromptGui:Destroy()
		if ExistingGUI then ExistingGUI:Destroy() task.wait(0.1) end
	end)

	local function cancelPrompt()
		answered = true
		PromptGui:Destroy()
	end

	Nop.MouseButton1Click:Connect(cancelPrompt)
	
	task.delay(8, function()
		if not answered then cancelPrompt() end
	end)

	repeat task.wait() until answered == true
	if PlayerGui:FindFirstChild("ScerperGUI") then return end
end

--------------------------------------------------
-- MAIN ENGINE SETUP
--------------------------------------------------
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ScerperGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 390, 0, 260)
Main.Position = UDim2.new(0.5, -195, 0.5, -130)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 23)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner", Main)
MainCorner.CornerRadius = UDim.new(0, 9)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(35, 35, 40)
MainStroke.Thickness = 1.2

local LastMainPosition = Main.Position
local LastCirclePosition = UDim2.new(0.5, -25, 0.5, -25) 
local CircleHasBeenMoved = false

--------------------------------------------------
-- MINIMIZE CIRCLE SYSTEM
--------------------------------------------------
local MinCircle = Instance.new("TextButton")
MinCircle.Size = UDim2.new(0, 50, 0, 50)
MinCircle.Position = LastCirclePosition
MinCircle.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MinCircle.Text = "SH"
MinCircle.Font = Enum.Font.GothamBold
MinCircle.TextColor3 = Color3.fromRGB(255, 255, 255)
MinCircle.TextSize = 14
MinCircle.Visible = false
MinCircle.Parent = ScreenGui

local MinCircleCorner = Instance.new("UICorner", MinCircle)
MinCircleCorner.CornerRadius = UDim.new(1, 0)

local MinCircleStroke = Instance.new("UIStroke", MinCircle)
MinCircleStroke.Color = Color3.fromRGB(50, 50, 60)
MinCircleStroke.Thickness = 1.5

--------------------------------------------------
-- TOP BAR (HEADER)
--------------------------------------------------
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BackgroundTransparency = 1
TopBar.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Scerper hub — The Ayuwoki Field"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 14, 0, 14)
Close.Position = UDim2.new(1, -22, 0, 10)
Close.BackgroundColor3 = Color3.fromRGB(250, 85, 85)
Close.Text = ""
Close.Parent = TopBar
Instance.new("UICorner", Close).CornerRadius = UDim.new(1, 0)

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 14, 0, 14)
Minimize.Position = UDim2.new(1, -42, 0, 10)
Minimize.BackgroundColor3 = Color3.fromRGB(250, 180, 50)
Minimize.Text = ""
Minimize.Parent = TopBar
Instance.new("UICorner", Minimize).CornerRadius = UDim.new(1, 0)

--------------------------------------------------
-- TAB NAVIGATION BAR (LEFT SIDEBAR)
--------------------------------------------------
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 110, 1, -45)
Sidebar.Position = UDim2.new(0, 10, 0, 35)
Sidebar.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 6)

local SidebarLayout = Instance.new("UIListLayout", Sidebar)
SidebarLayout.Padding = UDim.new(0, 4)
SidebarLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local SidebarPadding = Instance.new("UIPadding", Sidebar)
SidebarPadding.PaddingTop = UDim.new(0, 6)

--------------------------------------------------
-- MAIN PAGE DISPLAY AREA
--------------------------------------------------
local Container = Instance.new("Frame")
Container.Size = UDim2.new(1, -135, 1, -45)
Container.Position = UDim2.new(0, 125, 0, 35)
Container.BackgroundTransparency = 1
Container.Parent = Main

local tabs = {}
local pages = {}

local function createTab(name, isDefault)
	local TabBtn = Instance.new("TextButton")
	TabBtn.Size = UDim2.new(0.9, 0, 0, 26)
	TabBtn.BackgroundColor3 = isDefault and Color3.fromRGB(30, 30, 35) or Color3.fromRGB(20, 20, 23)
	TabBtn.Text = name
	TabBtn.Font = Enum.Font.GothamBold
	TabBtn.TextSize = 10
	TabBtn.TextColor3 = isDefault and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(150, 150, 160)
	TabBtn.Parent = Sidebar
	Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 5)

	local Page = Instance.new("ScrollingFrame")
	Page.Size = UDim2.new(1, 0, 1, 0)
	Page.BackgroundTransparency = 1
	Page.BorderSizePixel = 0
	Page.Visible = isDefault
	Page.CanvasSize = UDim2.new(0, 0, 0, 300) 
	Page.ScrollBarThickness = 2
	Page.ScrollBarImageColor3 = Color3.fromRGB(50, 50, 60)
	Page.Parent = Container

	local PageLayout = Instance.new("UIListLayout", Page)
	PageLayout.Padding = UDim.new(0, 5)

	TabBtn.MouseButton1Click:Connect(function()
		for _, p in pairs(pages) do p.Visible = false end
		for t, active in pairs(tabs) do
			t.BackgroundColor3 = Color3.fromRGB(20, 20, 23)
			t.TextColor3 = Color3.fromRGB(150, 150, 160)
		end
		Page.Visible = true
		TabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
		TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	end)

	tabs[TabBtn] = isDefault
	pages[name] = Page
	return Page
end

local PageInfo        = createTab("Info", true)
local PageMainVisuals = createTab("Main stuff", false)
local PageStamina     = createTab("Stamina Stuff", false)
local PageESP         = createTab("ESP stuff", false)
local PageMisc        = createTab("Misc", false)
local PageCredits     = createTab("Credits", false)

--------------------------------------------------
-- INFO TAB DESIGN PRESETS (WITH LIVE RIGHT STATS)
--------------------------------------------------
local ProfileContainer = Instance.new("Frame")
ProfileContainer.Size = UDim2.new(1, 0, 0, 54)
ProfileContainer.BackgroundTransparency = 1
ProfileContainer.BorderSizePixel = 0
ProfileContainer.Parent = PageInfo

local ProfileImage = Instance.new("ImageLabel")
ProfileImage.Size = UDim2.new(0, 50, 0, 50)
ProfileImage.Position = UDim2.new(0, 18, 0, 2) 
ProfileImage.BackgroundColor3 = Color3.fromRGB(28, 28, 33)
ProfileImage.BorderSizePixel = 0
ProfileImage.Image = "rbxthumb://type=AvatarHeadShot&id=" .. Player.UserId .. "&w=150&h=150"
ProfileImage.ClipsDescendants = false
ProfileImage.Parent = ProfileContainer

local MainProfileCorner = Instance.new("UICorner", ProfileImage)
MainProfileCorner.CornerRadius = UDim.new(1, 0)

local ImgStroke = Instance.new("UIStroke", ProfileImage)
ImgStroke.Color = Color3.fromRGB(50, 110, 250)
ImgStroke.Thickness = 1.5

-- Container to lock Dynamic Monitor Panels to the Right Side
local RightStatsPanel = Instance.new("Frame")
RightStatsPanel.Size = UDim2.new(0, 95, 0, 50)
RightStatsPanel.Position = UDim2.new(1, -105, 0, 2)
RightStatsPanel.BackgroundTransparency = 1
RightStatsPanel.Parent = ProfileContainer

local FPSLabel = Instance.new("TextLabel")
FPSLabel.Size = UDim2.new(1, 0, 0, 20)
FPSLabel.Position = UDim2.new(0, 0, 0, 2)
FPSLabel.BackgroundTransparency = 1
FPSLabel.Text = "FPS: --"
FPSLabel.Font = Enum.Font.GothamBold
FPSLabel.TextSize = 11
FPSLabel.TextColor3 = Color3.fromRGB(50, 220, 110)
FPSLabel.TextXAlignment = Enum.TextXAlignment.Right
FPSLabel.Parent = RightStatsPanel

local PingLabel = Instance.new("TextLabel")
PingLabel.Size = UDim2.new(1, 0, 0, 20)
PingLabel.Position = UDim2.new(0, 0, 0, 22)
PingLabel.BackgroundTransparency = 1
PingLabel.Text = "Ping: -- ms"
PingLabel.Font = Enum.Font.GothamBold
PingLabel.TextSize = 11
PingLabel.TextColor3 = Color3.fromRGB(100, 180, 255)
PingLabel.TextXAlignment = Enum.TextXAlignment.Right
PingLabel.Parent = RightStatsPanel

local function createProfileLabel(text, parent)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -18, 0, 16)
	lbl.Position = UDim2.new(0, 18, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 11
	lbl.TextColor3 = Color3.fromRGB(225, 225, 230)
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = parent
	return lbl
end

local UserLabel = createProfileLabel("Username: " .. Player.Name, PageInfo)
local ExecLabel = createProfileLabel("Executor: " .. (identifyexecutor or function() return "Internal Linker" end)(), PageInfo)
local TimeLabel = createProfileLabel("Time: Checking system...", PageInfo)

local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(0.85, 0, 0, 1)
Divider.Position = UDim2.new(0, 18, 0, 0)
Divider.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
Divider.BorderSizePixel = 0
Divider.Parent = PageInfo

local GreetingLabel = Instance.new("TextLabel")
GreetingLabel.Size = UDim2.new(1, -18, 0, 20)
GreetingLabel.Position = UDim2.new(0, 18, 0, 0)
GreetingLabel.BackgroundTransparency = 1
GreetingLabel.Text = "Synchronizing Clock..."
GreetingLabel.Font = Enum.Font.GothamBold
GreetingLabel.TextSize = 11
GreetingLabel.TextColor3 = Color3.fromRGB(110, 160, 255)
GreetingLabel.TextXAlignment = Enum.TextXAlignment.Left
GreetingLabel.Parent = PageInfo

local ThanksLabel = Instance.new("TextLabel")
ThanksLabel.Size = UDim2.new(1, -18, 0, 14)
ThanksLabel.Position = UDim2.new(0, 18, 0, 0)
ThanksLabel.BackgroundTransparency = 1
ThanksLabel.Text = "Thanks for using Scerper Hub!"
ThanksLabel.Font = Enum.Font.GothamMedium
ThanksLabel.TextSize = 11
ThanksLabel.TextColor3 = Color3.fromRGB(140, 140, 145)
ThanksLabel.TextXAlignment = Enum.TextXAlignment.Left
ThanksLabel.Parent = PageInfo

-- Runtime Clock updates and Right hand Ping/FPS checking loops
local lastFpsUpdate = os.clock()
local frameCount = 0

task.spawn(function()
	while task.wait(0.5) do
		local date = os.date("*t")
		TimeLabel.Text = string.format("Time: %02d:%02d:%02d", date.hour, date.min, date.sec)
		
		local textGreeting = "Good evening"
		if date.hour >= 5 and date.hour < 12 then
			textGreeting = "Good morning"
		elseif date.hour >= 12 and date.hour < 18 then
			textGreeting = "Good afternoon"
		end
		GreetingLabel.Text = textGreeting .. ", " .. Player.Name .. "."
		
		-- Ping Tracker Execution
		local pingValue = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() or 0)
		PingLabel.Text = "Ping: " .. pingValue .. " ms"
	end
end)

RunService.RenderStepped:Connect(function()
	frameCount = frameCount + 1
	local now = os.clock()
	if now - lastFpsUpdate >= 1 then
		local fpsValue = math.floor(frameCount / (now - lastFpsUpdate))
		FPSLabel.Text = "FPS: " .. fpsValue
		frameCount = 0
		lastFpsUpdate = now
	end
end)

--------------------------------------------------
-- CREDITS TAB CONTENT
--------------------------------------------------
local CreatorHeader = Instance.new("TextLabel")
CreatorHeader.Size = UDim2.new(1, -18, 0, 22)
CreatorHeader.Position = UDim2.new(0, 18, 0, 0)
CreatorHeader.BackgroundTransparency = 1
CreatorHeader.Text = "Main Creator:"
CreatorHeader.Font = Enum.Font.GothamBold
CreatorHeader.TextSize = 12
CreatorHeader.TextColor3 = Color3.fromRGB(255, 255, 255)
CreatorHeader.TextXAlignment = Enum.TextXAlignment.Left
CreatorHeader.Parent = PageCredits

local CreatorName = Instance.new("TextLabel")
CreatorName.Size = UDim2.new(1, -18, 0, 18)
CreatorName.Position = UDim2.new(0, 18, 0, 22)
CreatorName.BackgroundTransparency = 1
CreatorName.Text = "• Junglescripts"
CreatorName.Font = Enum.Font.GothamBold
CreatorName.TextSize = 12
CreatorName.TextColor3 = Color3.fromRGB(100, 180, 255)
CreatorName.TextXAlignment = Enum.TextXAlignment.Left
CreatorName.Parent = PageCredits

local CreditDesc = Instance.new("TextLabel")
CreditDesc.Size = UDim2.new(1, -30, 0, 40)
CreditDesc.Position = UDim2.new(0, 18, 0, 40)
CreditDesc.BackgroundTransparency = 1
CreditDesc.Text = "Main creator of the user interface architecture and compilation."
CreditDesc.Font = Enum.Font.GothamMedium
CreditDesc.TextSize = 10
CreditDesc.TextColor3 = Color3.fromRGB(150, 150, 155)
CreditDesc.TextXAlignment = Enum.TextXAlignment.Left
CreditDesc.TextWrapped = true
CreditDesc.Parent = PageCredits

--------------------------------------------------
-- BUTTON CREATOR UTILITY
--------------------------------------------------
local function createButton(text, parent)
	local Btn = Instance.new("TextButton")
	Btn.Size = UDim2.new(1, -6, 0, 34)
	Btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
	Btn.TextColor3 = Color3.fromRGB(200, 200, 210)
	Btn.Font = Enum.Font.GothamBold
	Btn.TextSize = 11
	Btn.Text = text .. " : OFF"
	Btn.Parent = parent

	local BtnCorner = Instance.new("UICorner", Btn)
	BtnCorner.CornerRadius = UDim.new(0, 5)

	local BtnStroke = Instance.new("UIStroke", Btn)
	BtnStroke.Color = Color3.fromRGB(38, 38, 45)
	BtnStroke.Thickness = 1

	return Btn, BtnStroke
end

local FullBrightBtn, FBtnStroke = createButton("Visual Full Bright", PageMainVisuals)
local EmoteBtn, EmBtnStroke      = createButton("Trigger Emote Button", PageMainVisuals)

local StamV1Btn, S1Stroke        = createButton("Infinite Stamina V1", PageStamina)
local StamV2Btn, S2Stroke        = createButton("Infinite Stamina V2", PageStamina)
local SprintBoostBtn, SBStroke   = createButton("Force Sprint Boost", PageStamina)

local ESPBtn, EBtnStroke         = createButton("Render Monitor ESP", PageESP)
local DistanceBtn, DBtnStroke    = createButton("Dynamic Danger Dot", PageESP)
local DistMeterBtn, DMStroke     = createButton("Show Distance Meter", PageESP)
local PlayerESPBtn, PEStroke     = createButton("Toggle Player ESP", PageESP)
local ItemsESPBtn, ItemsStroke   = createButton("Items ESP", PageESP)

-- MISC TAB INTERFACE ELEMENTS
local BlurBtn, BlurStroke        = createButton("Remove map blur", PageMisc)

local MiscWarningText = Instance.new("TextLabel")
MiscWarningText.Size = UDim2.new(1, -12, 0, 36)
MiscWarningText.BackgroundTransparency = 1
MiscWarningText.Text = "NOTE: remove fall damage may break Use at your own Risk!"
MiscWarningText.Font = Enum.Font.GothamBold
MiscWarningText.TextSize = 10
MiscWarningText.TextColor3 = Color3.fromRGB(255, 75, 75)
MiscWarningText.TextXAlignment = Enum.TextXAlignment.Left
MiscWarningText.TextWrapped = true
MiscWarningText.Parent = PageMisc

local DamageBtn, DamageStroke    = createButton("Remove fall damage", PageMisc)

--------------------------------------------------
-- TOGGLE SYSTEM ANIMATIONS
--------------------------------------------------
local function animateToggle(btn, stroke, state, textPrefix, activeColor, activeStroke)
	if state then
		btn.Text = textPrefix .. " : ON"
		TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = activeColor, TextColor3 = Color3.new(1, 1, 1)}):Play()
		TweenService:Create(stroke, TweenInfo.new(0.2), {Color = activeStroke}):Play()
	else
		btn.Text = textPrefix .. " : OFF"
		TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(25, 25, 30), TextColor3 = Color3.fromRGB(200, 200, 210)}):Play()
		TweenService:Create(stroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(38, 38, 45)}):Play()
	end
end

--------------------------------------------------
-- INDEPENDENT POSITION DRAGGING HANDLER
--------------------------------------------------
local function makeDraggable(frame, identityKey)
	local dragging, dragInput, dragStart, startPos
	
	frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
			input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
		end
	end)

	frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
	end)

	UIS.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			local targetPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
			frame.Position = targetPos
			
			if identityKey == "MAIN" then
				LastMainPosition = targetPos
			elseif identityKey == "CIRCLE" then
				LastCirclePosition = targetPos
				CircleHasBeenMoved = true
			end
		end
	end)
end

makeDraggable(Main, "MAIN")
makeDraggable(MinCircle, "CIRCLE")

--------------------------------------------------
-- ENVIRONMENTAL MODIFICATIONS
--------------------------------------------------
local FullBrightEnabled = false
local FullBrightConnections = {}

local function applyFullBright()
	if not FullBrightEnabled then return end
	Lighting.Ambient, Lighting.OutdoorAmbient = Color3.new(1, 1, 1), Color3.new(1, 1, 1)
	Lighting.Brightness, Lighting.FogEnd = 3, 100000
	Lighting.GlobalShadows, Lighting.ClockTime = false, 14
end

local function setupFullBrightProtection()
	for _, conn in pairs(FullBrightConnections) do conn:Disconnect() end
	table.clear(FullBrightConnections)
	local properties = {"Ambient", "OutdoorAmbient", "Brightness", "FogEnd", "GlobalShadows", "ClockTime"}
	for _, prop in ipairs(properties) do
		table.insert(FullBrightConnections, Lighting:GetPropertyChangedSignal(prop):Connect(function()
			if FullBrightEnabled then task.defer(applyFullBright) end
		end))
	end
end

local function toggleFullBright()
	FullBrightEnabled = not FullBrightEnabled
	animateToggle(FullBrightBtn, FBtnStroke, FullBrightEnabled, "Visual Full Bright", Color3.fromRGB(45, 105, 65), Color3.fromRGB(65, 180, 100))
	if FullBrightEnabled then applyFullBright() setupFullBrightProtection() else Lighting.GlobalShadows = true end
end

--------------------------------------------------
-- MISC: MAP BLUR REMOVAL SYSTEM ENGINE
--------------------------------------------------
local RemoveBlurEnabled = false

RunService.Heartbeat:Connect(function()
	if RemoveBlurEnabled then
		local Camera = Workspace.CurrentCamera or Workspace:FindFirstChild("Camera")
		if Camera then
			local TargetBlur = Camera:FindFirstChild("MapBlur")
			if TargetBlur and TargetBlur:IsA("BlurEffect") then
				TargetBlur.Enabled = false
			end
		end
	end
end)

local function toggleMapBlur()
	RemoveBlurEnabled = not RemoveBlurEnabled
	animateToggle(BlurBtn, BlurStroke, RemoveBlurEnabled, "Remove map blur", Color3.fromRGB(115, 55, 35), Color3.fromRGB(185, 85, 50))
	
	local Camera = Workspace.CurrentCamera or Workspace:FindFirstChild("Camera")
	if Camera then
		local TargetBlur = Camera:FindFirstChild("MapBlur")
		if TargetBlur and TargetBlur:IsA("BlurEffect") then
			TargetBlur.Enabled = not RemoveBlurEnabled
		end
	end
end

--------------------------------------------------
-- MISC: REMOVE FALL DAMAGE
--------------------------------------------------
local RemoveFallDamageEnabled = false
local StoredTakeDamageEvent = nil

RunService.Heartbeat:Connect(function()
	if RemoveFallDamageEnabled then
		local EventsFolder = ReplicatedStorage:FindFirstChild("Events")
		if EventsFolder then
			local Remote = EventsFolder:FindFirstChild("TakeDamage")
			if Remote and Remote:IsA("RemoteEvent") then
				StoredTakeDamageEvent = Remote:Clone()
				Remote:Destroy()
			end
		end
	end
end)

local function toggleFallDamage()
	RemoveFallDamageEnabled = not RemoveFallDamageEnabled
	animateToggle(DamageBtn, DamageStroke, RemoveFallDamageEnabled, "Remove fall damage", Color3.fromRGB(35, 75, 115), Color3.fromRGB(50, 120, 185))
	
	local EventsFolder = ReplicatedStorage:FindFirstChild("Events")
	if EventsFolder then
		if RemoveFallDamageEnabled then
			local Remote = EventsFolder:FindFirstChild("TakeDamage")
			if Remote and Remote:IsA("RemoteEvent") then
				StoredTakeDamageEvent = Remote:Clone()
				Remote:Destroy()
			end
		else
			if StoredTakeDamageEvent and not EventsFolder:FindFirstChild("TakeDamage") then
				local RestoredRemote = StoredTakeDamageEvent:Clone()
				RestoredRemote.Name = "TakeDamage"
				RestoredRemote.Parent = EventsFolder
			end
		end
	end
end

--------------------------------------------------
-- MONSTER ESP SECTORS
--------------------------------------------------
local TARGET_NAME = "Ayuwoki"
local ESP_TAG = "_ayuwoki_esp"
local ESPEnabled = false
local DistanceEnabled = false
local ShowDistanceMeter = false

local function createESP(model)
	if model:FindFirstChild(ESP_TAG) then return end
	if not model:FindFirstChild("KillerHumanoid") then return end
	
	local root = model:FindFirstChild("HumanoidRootPart")

	local h = Instance.new("Highlight")
	h.Name = ESP_TAG
	h.Adornee = model
	h.FillColor = Color3.fromRGB(240, 50, 50)
	h.OutlineColor = Color3.fromRGB(240, 50, 50)
	h.FillTransparency = 0.4
	h.OutlineTransparency = 0
	h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	h.Parent = model

	if root and model.Name == TARGET_NAME and model.Parent == Workspace then
		local billboard = Instance.new("BillboardGui")
		billboard.Name = "_ayuwoki_distance"
		billboard.Adornee = root
		billboard.Size = UDim2.new(0, 70, 0, 70)
		billboard.StudsOffset = Vector3.new(0, 4.5, 0)
		billboard.AlwaysOnTop = true
		billboard.MaxDistance = math.huge
		billboard.Enabled = DistanceEnabled
		billboard.Parent = model

		local Dot = Instance.new("Frame")
		Dot.Size = UDim2.new(0, 10, 0, 10)
		Dot.Position = UDim2.new(0.5, -5, 0.5, -5)
		Dot.BackgroundColor3 = Color3.fromRGB(50, 220, 110)
		Dot.BorderSizePixel = 0
		Dot.Parent = billboard
		Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)

		local LiveDistanceLabel = Instance.new("TextLabel")
		LiveDistanceLabel.Size = UDim2.new(1, 40, 0, 15)
		LiveDistanceLabel.Position = UDim2.new(0.5, -55, 0.5, -22)
		LiveDistanceLabel.BackgroundTransparency = 1
		LiveDistanceLabel.Text = ""
		LiveDistanceLabel.Font = Enum.Font.GothamBold
		LiveDistanceLabel.TextSize = 11
		LiveDistanceLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		LiveDistanceLabel.Visible = ShowDistanceMeter
		LiveDistanceLabel.Parent = billboard

		local Warning = Instance.new("TextLabel")
		Warning.Size = UDim2.new(0, 20, 0, 20)
		Warning.Position = UDim2.new(0.5, -10, 0.5, -42)
		Warning.BackgroundTransparency = 1
		Warning.Text = "!"
		Warning.Font = Enum.Font.GothamBlack
		Warning.TextSize = 20
		Warning.TextColor3 = Color3.fromRGB(255, 40, 40)
		Warning.Visible = false
		Warning.Parent = billboard

		local flash = false
		task.spawn(function()
			while billboard.Parent do
				if Warning.Visible then
					flash = not flash
					Warning.TextTransparency = flash and 0 or 1
				else
					Warning.TextTransparency = 0
				end
				task.wait(0.3)
			end
		end)

		RunService.RenderStepped:Connect(function()
			if not billboard.Parent or not root.Parent then return end
			local Character = Player.Character
			if not Character or not Character:FindFirstChild("HumanoidRootPart") then return end
			
			billboard.Enabled = DistanceEnabled
			LiveDistanceLabel.Visible = ShowDistanceMeter
			
			local playerRoot = Character.HumanoidRootPart
			local distanceToPlayer = (playerRoot.Position - root.Position).Magnitude
			local meters = math.floor(distanceToPlayer * 0.28)
			
			LiveDistanceLabel.Text = tostring(meters) .. "m"

			if meters <= 15 then
				Dot.BackgroundColor3 = Color3.fromRGB(255, 40, 40)
				LiveDistanceLabel.TextColor3 = Color3.fromRGB(255, 40, 40)
				Warning.Visible = true
			elseif meters <= 40 then
				Dot.BackgroundColor3 = Color3.fromRGB(240, 140, 20)
				LiveDistanceLabel.TextColor3 = Color3.fromRGB(240, 140, 20)
				Warning.Visible = false
			else
				Dot.BackgroundColor3 = Color3.fromRGB(50, 220, 110)
				LiveDistanceLabel.TextColor3 = Color3.fromRGB(50, 220, 110)
				Warning.Visible = false
			end
		end)
	end
end

local function removeESP()
	for _, v in pairs(Workspace:GetDescendants()) do
		if (v:IsA("Highlight") and v.Name == ESP_TAG) or (v:IsA("BillboardGui") and v.Name == "_ayuwoki_distance") then v:Destroy() end
	end
end

local function applyESP()
	for _, obj in pairs(Workspace:GetDescendants()) do
		if obj:IsA("Model") and obj.Name == TARGET_NAME then createESP(obj) end
	end
end

Workspace.DescendantAdded:Connect(function(obj)
	if ESPEnabled and obj:IsA("Model") and obj.Name == TARGET_NAME then 
		task.wait(0.1) 
		createESP(obj) 
	end
end)

local function toggleESP()
	ESPEnabled = not ESPEnabled
	animateToggle(ESPBtn, EBtnStroke, ESPEnabled, "Render Monitor ESP", Color3.fromRGB(110, 35, 35), Color3.fromRGB(180, 50, 50))
	if ESPEnabled then applyESP() else removeESP() end
end

local function toggleDistance()
	DistanceEnabled = not DistanceEnabled
	animateToggle(DistanceBtn, DBtnStroke, DistanceEnabled, "Dynamic Danger Dot", Color3.fromRGB(120, 70, 15), Color3.fromRGB(190, 110, 30))
end

local function toggleDistanceMeter()
	ShowDistanceMeter = not ShowDistanceMeter
	animateToggle(DistMeterBtn, DMStroke, ShowDistanceMeter, "Show Distance Meter", Color3.fromRGB(120, 45, 120), Color3.fromRGB(185, 65, 185))
end

--------------------------------------------------
-- GREEN PLAYER ESP ENGINE
--------------------------------------------------
local PlayerESPEnabled = false
local PLAYER_TAG = "_player_esp_tag"

local function cleanPlayerESP()
	for _, p in ipairs(Players:GetPlayers()) do
		if p.Character then
			local existing = p.Character:FindFirstChild(PLAYER_TAG)
			if existing then existing:Destroy() end
		end
	end
end

local function applyPlayerESP()
	if not PlayerESPEnabled then return end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= Player and p.Character and not p.Character:FindFirstChild(PLAYER_TAG) then
			local h = Instance.new("Highlight")
			h.Name = PLAYER_TAG
			h.Adornee = p.Character
			h.FillColor = Color3.fromRGB(50, 220, 110)
			h.OutlineColor = Color3.fromRGB(50, 220, 110)
			h.FillTransparency = 0.4
			h.OutlineTransparency = 0
			h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			h.Parent = p.Character
		end
	end
end

RunService.Heartbeat:Connect(function()
	if PlayerESPEnabled then applyPlayerESP() end
end)

local function togglePlayerESP()
	PlayerESPEnabled = not PlayerESPEnabled
	animateToggle(PlayerESPBtn, PEStroke, PlayerESPEnabled, "Toggle Player ESP", Color3.fromRGB(30, 110, 80), Color3.fromRGB(45, 175, 120))
	if not PlayerESPEnabled then cleanPlayerESP() end
end

--------------------------------------------------
-- UNIQUE MULTI-COLOR ITEMS ESP
--------------------------------------------------
local ItemsESPEnabled = false
local ITEM_ESP_TAG = "_item_premium_esp"

local ItemConfig = {
	["Camara"]          = {English = "Camera",     Color = Color3.fromRGB(0, 200, 255)},
	["Mapa"]            = {English = "Map",        Color = Color3.fromRGB(255, 200, 0)},
	["Rastreador"]      = {English = "Tracker",    Color = Color3.fromRGB(255, 50, 50)},
	["Soda"]            = {English = "Soda",       Color = Color3.fromRGB(250, 100, 250)},
	["BarraEnergetica"] = {English = "Energy Bar", Color = Color3.fromRGB(50, 255, 100)},
	["Vendas"]          = {English = "Bandages",   Color = Color3.fromRGB(230, 230, 240)},
	["Escoba"]          = {English = "Broom",      Color = Color3.fromRGB(200, 120, 50)}
}

local function verifyValidItem(obj)
	if not obj or not obj:IsDescendantOf(Workspace) then return false end

	for _, p in ipairs(Players:GetPlayers()) do
		if p.Character and obj:IsDescendantOf(p.Character) then return false end
		local bp = p:FindFirstChild("Backpack")
		if bp and obj:IsDescendantOf(bp) then return false end
	end

	if obj:IsA("BasePart") and obj.Transparency >= 0.95 then
		return false
	elseif obj:IsA("Model") then
		local representative = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
		if representative and representative.Transparency >= 0.95 then return false end
	end

	return true
end

local function attachItemESP(obj)
	if not obj:IsA("BasePart") and not obj:IsA("Model") then return end
	if obj:FindFirstChild(ITEM_ESP_TAG) then return end
	
	local itemData = ItemConfig[obj.Name]
	if not itemData then return end
	if not verifyValidItem(obj) then return end

	local customColor = itemData.Color
	local engName = itemData.English

	local h = Instance.new("Highlight")
	h.Name = ITEM_ESP_TAG
	h.Adornee = obj
	h.FillColor = customColor
	h.OutlineColor = customColor
	h.FillTransparency = 0.4
	h.OutlineTransparency = 0
	h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	h.Parent = obj

	local billboard = Instance.new("BillboardGui")
	billboard.Name = ITEM_ESP_TAG .. "_text"
	billboard.Size = UDim2.new(0, 150, 0, 30)
	billboard.AlwaysOnTop = true
	billboard.MaxDistance = math.huge
	billboard.StudsOffset = Vector3.new(0, 1.5, 0)
	billboard.Parent = obj

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = engName .. " [Checking...]"
	label.Font = Enum.Font.GothamBold
	label.TextColor3 = customColor
	label.TextSize = 10
	label.TextStrokeTransparency = 0.4
	label.TextStrokeColor3 = Color3.new(0, 0, 0)
	label.Parent = billboard

	if obj:IsA("BasePart") then
		billboard.Adornee = obj
	else
		billboard.Adornee = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart") or obj
	end

	task.spawn(function()
		while billboard.Parent and ItemsESPEnabled do
			if not verifyValidItem(obj) then
				h:Destroy()
				billboard:Destroy()
				break
			end
			
			local myChar = Player.Character
			if myChar and myChar:FindFirstChild("HumanoidRootPart") and billboard.Adornee then
				local targetPos = billboard.Adornee:IsA("BasePart") and billboard.Adornee.Position or billboard.Adornee:GetPivot().Position
				if targetPos then
					local dist = (myChar.HumanoidRootPart.Position - targetPos).Magnitude
					local meters = math.floor(dist * 0.28)
					label.Text = string.format("%s [%dm]", engName, meters)
				end
			end
			task.wait(0.2)
		end
	end)
end

local function cleanItemsESP()
	for _, v in ipairs(Workspace:GetDescendants()) do
		if v.Name == ITEM_ESP_TAG or v.Name == ITEM_ESP_TAG .. "_text" then
			v:Destroy()
		end
	end
end

local function scanAndApplyItemsESP()
	if not ItemsESPEnabled then return end
	for _, v in ipairs(Workspace:GetDescendants()) do
		if ItemConfig[v.Name] then
			attachItemESP(v)
		end
	end
end

Workspace.DescendantAdded:Connect(function(v)
	if not ItemsESPEnabled then return end
	
	if ItemConfig[v.Name] then
		task.wait(0.1)
		attachItemESP(v)
	else
		local nameConnection
		nameConnection = v:GetPropertyChangedSignal("Name"):Connect(function()
			if not ItemsESPEnabled or not v.Parent then
				nameConnection:Disconnect()
				return
			end
			if ItemConfig[v.Name] then
				nameConnection:Disconnect()
				task.wait(0.1)
				attachItemESP(v)
			end
		end)
		task.delay(5, function() if nameConnection then nameConnection:Disconnect() end end)
	end
end)

task.spawn(function()
	while true do
		task.wait(3.5)
		if ItemsESPEnabled then
			scanAndApplyItemsESP()
		end
	end
end)

local function toggleItemsESP()
	ItemsESPEnabled = not ItemsESPEnabled
	animateToggle(ItemsESPBtn, ItemsStroke, ItemsESPEnabled, "Items ESP", Color3.fromRGB(90, 35, 130), Color3.fromRGB(160, 60, 230))
	if ItemsESPEnabled then
		scanAndApplyItemsESP()
	else
		cleanItemsESP()
	end
end

--------------------------------------------------
-- EMOTE INTERACTION MODULE
--------------------------------------------------
local EmoteCircle = Instance.new("TextButton")
EmoteCircle.Size = UDim2.new(0, 46, 0, 46)
EmoteCircle.Position = UDim2.new(0.85, 0, 0.75, 0)
EmoteCircle.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
EmoteCircle.Text = "Emote"
EmoteCircle.TextColor3 = Color3.new(1, 1, 1)
EmoteCircle.Font = Enum.Font.GothamBold
EmoteCircle.TextSize = 10
EmoteCircle.Visible = false
EmoteCircle.Parent = ScreenGui
Instance.new("UICorner", EmoteCircle).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", EmoteCircle).Color = Color3.new(1, 1, 1)

makeDraggable(EmoteCircle, "EMOTE")

local EmoteEnabled = false
local function toggleEmote()
	EmoteEnabled = not EmoteEnabled
	animateToggle(EmoteBtn, EmBtnStroke, EmoteEnabled, "Trigger Emote Button", Color3.fromRGB(50, 50, 100), Color3.fromRGB(85, 85, 160))
	EmoteCircle.Visible = EmoteEnabled
end

EmoteCircle.MouseButton1Click:Connect(function()
	VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.X, false, game)
	task.wait(0.02)
	VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.X, false, game)
end)

--------------------------------------------------
-- REMOTES STAMINA INTERACTION SYSTEM
--------------------------------------------------
local StamV1Enabled, StamV2Enabled, SprintBoostEnabled = false, false, false
local AddStaminaEvent = ReplicatedStorage:WaitForChild("Events"):WaitForChild("AddStamina")
local SpeedBoostEvent = ReplicatedStorage:WaitForChild("Events"):WaitForChild("SpeedBoost")

RunService.Heartbeat:Connect(function()
	if StamV1Enabled then task.defer(firesignal, AddStaminaEvent.OnClientEvent, nil, 3) end
	if StamV2Enabled then task.defer(firesignal, AddStaminaEvent.OnClientEvent, 40) end
	if SprintBoostEnabled then task.defer(firesignal, SpeedBoostEvent.OnClientEvent, 6, 8) end
end)

local function toggleStamV1() StamV1Enabled = not StamV1Enabled animateToggle(StamV1Btn, S1Stroke, StamV1Enabled, "Infinite Stamina V1", Color3.fromRGB(70, 35, 105), Color3.fromRGB(120, 60, 180)) end
local function toggleStamV2() StamV2Enabled = not StamV2Enabled animateToggle(StamV2Btn, S2Stroke, StamV2Enabled, "Infinite Stamina V2", Color3.fromRGB(90, 25, 90), Color3.fromRGB(155, 45, 155)) end
local function toggleSprintBoost() SprintBoostEnabled = not SprintBoostEnabled animateToggle(SprintBoostBtn, SBStroke, SprintBoostEnabled, "Force Sprint Boost", Color3.fromRGB(105, 70, 0), Color3.fromRGB(175, 120, 10)) end

--------------------------------------------------
-- ACTION SIGNAL INTERACTION COUPLINGS
--------------------------------------------------
FullBrightBtn.MouseButton1Click:Connect(toggleFullBright)
ESPBtn.MouseButton1Click:Connect(toggleESP)
EmoteBtn.MouseButton1Click:Connect(toggleEmote)
DistanceBtn.MouseButton1Click:Connect(toggleDistance)
DistMeterBtn.MouseButton1Click:Connect(toggleDistanceMeter)
StamV1Btn.MouseButton1Click:Connect(toggleStamV1)
StamV2Btn.MouseButton1Click:Connect(toggleStamV2)
SprintBoostBtn.MouseButton1Click:Connect(toggleSprintBoost)
PlayerESPBtn.MouseButton1Click:Connect(togglePlayerESP)
ItemsESPBtn.MouseButton1Click:Connect(toggleItemsESP)
BlurBtn.MouseButton1Click:Connect(toggleMapBlur)
DamageBtn.MouseButton1Click:Connect(toggleFallDamage)

--------------------------------------------------
-- INDEPENDENT POSITION MEMORY TRANSITION SYSTEM
--------------------------------------------------
local function minimizeGUI()
	if not CircleHasBeenMoved then
		LastCirclePosition = UDim2.new(0, Main.AbsolutePosition.X + (Main.AbsoluteSize.X / 2) - 25, 0, Main.AbsolutePosition.Y + (Main.AbsoluteSize.Y / 2) - 25)
	end
	
	MinCircle.Position = LastCirclePosition
	Main.Visible = false
	MinCircle.Visible = true
	MinCircle.Size = UDim2.new(0, 10, 0, 10)
	TweenService:Create(MinCircle, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 50, 0, 50)}):Play()
end

local function maximizeGUI()
	Main.Position = LastMainPosition
	MinCircle.Visible = false
	Main.Visible = true
	Main.Size = UDim2.new(0, 40, 0, 30)
	TweenService:Create(Main, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0, 390, 0, 260)}):Play()
end

Minimize.MouseButton1Click:Connect(minimizeGUI)
MinCircle.MouseButton1Click:Connect(maximizeGUI)

Close.MouseButton1Click:Connect(function()
	Title.Text = "Disconnecting..."
	Container.Visible, Sidebar.Visible, EmoteCircle.Visible, MinCircle.Visible = false, false, false, false
	
	-- Restore default configurations upon removal
	local Camera = Workspace.CurrentCamera or Workspace:FindFirstChild("Camera")
	if Camera then
		local TargetBlur = Camera:FindFirstChild("MapBlur")
		if TargetBlur and TargetBlur:IsA("BlurEffect") then TargetBlur.Enabled = true end
	end
	
	-- Cleanup/Restore the TakeDamage event if it was left destroyed
	local EventsFolder = ReplicatedStorage:FindFirstChild("Events")
	if EventsFolder and StoredTakeDamageEvent and not EventsFolder:FindFirstChild("TakeDamage") then
		local RestoredRemote = StoredTakeDamageEvent:Clone()
		RestoredRemote.Name = "TakeDamage"
		RestoredRemote.Parent = EventsFolder
	end

	cleanPlayerESP() removeESP() cleanItemsESP()
	TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Size = UDim2.new(0, 390, 0, 35)}):Play()
	task.wait(0.3) ScreenGui:Destroy()
end)

print("[System] Scerper Hub Matrix V6.4 initialized successfully.")
