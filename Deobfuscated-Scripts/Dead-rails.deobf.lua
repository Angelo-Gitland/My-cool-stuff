-- This file was deobfuscated and cleaned using SigmaBot | .gg/Zame2JAGDr
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer
local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DeadRailsTPGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 200, 0, 330)
MainFrame.Position = UDim2.new(0.5, -100, 0.5, -130)
MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleBar

local TitleText = Instance.new("TextLabel")
TitleText.Name = "TitleText"
TitleText.Size = UDim2.new(1, -60, 1, 0)
TitleText.Position = UDim2.new(0, 10, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "Dead Rails TP"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.TextSize = 16
TitleText.Font = Enum.Font.SourceSansBold
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Size = UDim2.new(0, 30, 0, 30)
MinimizeButton.Position = UDim2.new(1, -60, 0, 0)
MinimizeButton.BackgroundTransparency = 1
MinimizeButton.Text = "_"
MinimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeButton.TextSize = 16
MinimizeButton.Font = Enum.Font.SourceSansBold
MinimizeButton.Parent = TitleBar

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -30, 0, 0)
CloseButton.BackgroundTransparency = 1
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 16
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.Parent = TitleBar

local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, 0, 1, -30)
ContentFrame.Position = UDim2.new(0, 0, 0, 30)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Visible = true
ContentFrame.Parent = MainFrame

local function CreateButton(parent, position, buttonText, callback)
	local Button = Instance.new("TextButton")
	Button.Name = buttonText .. "Button"
	Button.Size = UDim2.new(1, -20, 0, 30)
	Button.Position = position
	Button.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
	Button.BorderSizePixel = 0
	Button.Text = buttonText
	Button.TextColor3 = Color3.fromRGB(255, 255, 255)
	Button.TextSize = 14
	Button.Font = Enum.Font.SourceSansBold
	Button.Parent = parent

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0, 6)
	Corner.Parent = Button

	Button.MouseButton1Click:Connect(callback)
	Button.MouseEnter:Connect(function()
		Button.BackgroundColor3 = Color3.fromRGB(0, 100, 180)
	end)
	Button.MouseLeave:Connect(function()
		Button.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
	end)

	return Button
end

local function MakeNoclip()
	RunService.Stepped:Connect(function()
		for _, part in pairs(Character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end)
end

local function TPToEnd()
	HumanoidRootPart.CFrame = CFrame.new(57, 3, 30000)
	MakeNoclip()
end

local function TPToFort()
	HumanoidRootPart.CFrame = CFrame.new(57, 3, -9000)
	for i = 1, 10 do
		HumanoidRootPart.CFrame = CFrame.new(57, 3, -9000)
		task.wait(0.1)
	end
	MakeNoclip()
end

local function TPToCastle()
	HumanoidRootPart.CFrame = CFrame.new(57, 3, -9000)
	for i = 1, 10 do
		HumanoidRootPart.CFrame = CFrame.new(57, 3, -9000)
		task.wait(0.1)
	end

	MakeNoclip()

	local VampireCastle = workspace:FindFirstChild("VampireCastle")
	if VampireCastle and VampireCastle.PrimaryPart then
		print("VampireCastle found at Z:", VampireCastle.PrimaryPart.Position.Z)

		local closestGun = nil
		local closestDistance = math.huge

		for _, item in pairs(workspace.RuntimeItems:GetDescendants()) do
			if item:IsA("Model") and item.Name == "MaximGun" and item.PrimaryPart then
				local distance = (item.PrimaryPart.Position - VampireCastle.PrimaryPart.Position).Magnitude
				if distance <= 500 and distance < closestDistance then
					closestGun = item
					closestDistance = distance
				end
			end
		end

		if closestGun then
			local seat = closestGun:FindFirstChild("VehicleSeat")
			if seat then
				HumanoidRootPart.CFrame = seat.CFrame
				seat:Sit(Humanoid)
				print("Seated on MaximGun near VampireCastle")
				return
			end
		end

		local closestChair = nil
		closestDistance = math.huge
		for _, item in pairs(workspace.RuntimeItems:GetDescendants()) do
			if item:IsA("Model") and item.Name == "Chair" and item.PrimaryPart then
				if -9500 <= item.PrimaryPart.Position.Z and item.PrimaryPart.Position.Z <= -9000 then
					local distance = (item.PrimaryPart.Position - VampireCastle.PrimaryPart.Position).Magnitude
					if distance < closestDistance then
						closestChair = item
						closestDistance = distance
					end
				end
			end
		end

		if closestChair then
			HumanoidRootPart.CFrame = closestChair.PrimaryPart.CFrame
			closestChair.PrimaryPart:Sit(Humanoid)
			print("Seated on Chair at Z:", closestChair.PrimaryPart.Position.Z)
			return
		end
	end

	warn("VampireCastle not found or no seating available")
end

local function TPToTesla()
	MakeNoclip()

	local TeslaLab = workspace:FindFirstChild("TeslaLab")
	if TeslaLab and TeslaLab.PrimaryPart then
		print("TeslaLab found at:", TeslaLab.PrimaryPart.Position)

		for i = 1, 10 do
			HumanoidRootPart.CFrame = CFrame.new(TeslaLab.PrimaryPart.Position)
			task.wait(0.1)
		end

		local closestChair = nil
		local closestDistance = 400

		for _, item in pairs(workspace.RuntimeItems:GetDescendants()) do
			if item:IsA("Model") and item.Name == "Chair" and item.PrimaryPart then
				local distance = (TeslaLab.PrimaryPart.Position - item.PrimaryPart.Position).Magnitude
				if distance <= 400 and distance < closestDistance then
					closestChair = item
					closestDistance = distance
				end
			end
		end

		if closestChair and closestChair.PrimaryPart then
			HumanoidRootPart.CFrame = closestChair.PrimaryPart.CFrame
			closestChair.PrimaryPart:Sit(Humanoid)
			print("Seated on Chair near TeslaLab")
			return
		end
	end

	warn("TeslaLab not found or no Chair within range")
end

local function TPToSterling()
	spawn(function()
		while true do
			StarterGui:SetCore("SendNotification", {
				Title = "RINGTA MADE THIS!",
				Text = "discord.gg/ringta",
				Icon = "rbxassetid://99581962287910",
				Duration = 5,
			})
			task.wait(20)
		end
	end)

	local Sterling = workspace:FindFirstChild("Sterling")
	if Sterling and Sterling.PrimaryPart then
		print("Sterling found at:", Sterling.PrimaryPart.Position)

		for i = 1, 10 do
			HumanoidRootPart.CFrame = CFrame.new(Sterling.PrimaryPart.Position)
			task.wait(0.1)
		end

		local closestChair = nil
		local closestDistance = math.huge

		for _, item in pairs(workspace.RuntimeItems:GetDescendants()) do
			if item:IsA("Model") and item.Name == "Chair" and item.PrimaryPart then
				local distance = (HumanoidRootPart.Position - item.PrimaryPart.Position).Magnitude
				if distance < closestDistance then
					closestChair = item
					closestDistance = distance
				end
			end
		end

		if closestChair and closestChair.PrimaryPart then
			HumanoidRootPart.CFrame = closestChair.PrimaryPart.CFrame
			closestChair.PrimaryPart:Sit(Humanoid)
			print("Seated on Chair near Sterling")
			return
		end
	end

	warn("Sterling not found or no Chair nearby")
end

local function TPToTrain()
	local Train = workspace:FindFirstChild("Train")
	if not Train then
		warn("Train not found")
		return
	end

	local TrainControls = Train:FindFirstChild("TrainControls")
	if not TrainControls then
		warn("TrainControls not found")
		return
	end

	local ConductorSeat = TrainControls:FindFirstChild("ConductorSeat")
	if not ConductorSeat then
		warn("ConductorSeat not found")
		return
	end

	local VehicleSeat = ConductorSeat:FindFirstChild("VehicleSeat")
	if VehicleSeat then
		HumanoidRootPart.CFrame = VehicleSeat.CFrame
		VehicleSeat:Sit(Humanoid)
		print("Seated on Train VehicleSeat")
	else
		warn("VehicleSeat not found on ConductorSeat")
	end
end

local function TPToTown()
	MakeNoclip()

	local townTemplates = {"LargeTownTemplate", "MediumTownTemplate", "SmallTownTemplate"}
	local closestBank = nil
	local closestDistance = math.huge

	for _, templateName in pairs(townTemplates) do
		local townTemplate = workspace.Towns:FindFirstChild(templateName)
		if townTemplate then
			local Buildings = townTemplate:FindFirstChild("Buildings")
			if Buildings then
				local Bank = Buildings:FindFirstChild("Bank")
				if Bank and Bank.PrimaryPart then
					local distance = (HumanoidRootPart.Position - Bank.PrimaryPart.Position).Magnitude
					if distance < closestDistance then
						closestBank = Bank
						closestDistance = distance
					end
				end
			end
		end
	end

	if closestBank and closestBank.PrimaryPart then
		local closestChair = nil
		local chairDistance = math.huge

		for _, item in pairs(workspace.RuntimeItems:GetDescendants()) do
			if item:IsA("Model") and item.Name == "Chair" and item.PrimaryPart then
				local distance = (closestBank.PrimaryPart.Position - item.PrimaryPart.Position).Magnitude
				if distance < chairDistance then
					closestChair = item
					chairDistance = distance
				end
			end
		end

		if closestChair and closestChair.PrimaryPart then
			HumanoidRootPart.CFrame = closestChair.PrimaryPart.CFrame
			closestChair.PrimaryPart:Sit(Humanoid)
			print("Teleported to and seated on the closest Chair")
			return
		end
	end

	warn("No suitable Bank or Chair found")
end

CreateButton(ContentFrame, UDim2.new(0, 10, 0, 10), "TP to End", TPToEnd)
CreateButton(ContentFrame, UDim2.new(0, 10, 0, 50), "TP to Fort", TPToFort)
CreateButton(ContentFrame, UDim2.new(0, 10, 0, 90), "TP to Castle", TPToCastle)
CreateButton(ContentFrame, UDim2.new(0, 10, 0, 130), "TP to Tesla", TPToTesla)
CreateButton(ContentFrame, UDim2.new(0, 10, 0, 170), "TP to Train", TPToTrain)
CreateButton(ContentFrame, UDim2.new(0, 10, 0, 210), "TP to Sterling", TPToSterling)
CreateButton(ContentFrame, UDim2.new(0, 10, 0, 250), "TP to Town", TPToTown)

local isMinimized = false
MinimizeButton.MouseButton1Click:Connect(function()
	isMinimized = not isMinimized
	if isMinimized then
		ContentFrame.Visible = false
		MinimizeButton.Text = "+"
		MainFrame.Size = UDim2.new(0, 200, 0, 30)
	else
		ContentFrame.Visible = true
		MinimizeButton.Text = "_"
		MainFrame.Size = UDim2.new(0, 200, 0, 330)
	end
end)

CloseButton.MouseButton1Click:Connect(function()
	ScreenGui:Destroy()
end)

local dragging = false
local dragStart = nil
local frameStart = nil

TitleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		frameStart = MainFrame.Position
	end
end)

TitleBar.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		MainFrame.Position = frameStart + UDim2.new(0, delta.X, 0, delta.Y)
	end
end)
