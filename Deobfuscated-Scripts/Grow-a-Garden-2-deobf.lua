-- This file was formatted and cleaned using SigmaBot gg/Zame2JAGDr | Stylua

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local Camera = Workspace.CurrentCamera

local Config = {
    Theme = "Black",
    Blur = true,
    BlurSize = 12,
    DeviceType = "PC",
    PlotTeleportEnabled = false,
    PlotTeleportTPBack = false,
    SpeedBoostEnabled = false,
    SpeedMultiplier = 2,
    JumpBoostEnabled = false,
    JumpPower = 100
}

local Themes = {
    Black = {
        Background = Color3.fromRGB(8, 9, 13),
        Panel = Color3.fromRGB(17, 19, 26),
        Panel2 = Color3.fromRGB(24, 27, 36),
        Panel3 = Color3.fromRGB(34, 38, 50),
        Text = Color3.fromRGB(244, 246, 250),
        Muted = Color3.fromRGB(145, 153, 166),
        Accent = Color3.fromRGB(145, 160, 255),
        Accent2 = Color3.fromRGB(95, 105, 255),
        Danger = Color3.fromRGB(255, 75, 95),
        Stroke = Color3.fromRGB(58, 64, 80),
        DarkText = Color3.fromRGB(5, 7, 10),
        Shadow = Color3.fromRGB(0, 0, 0)
    }
}

local function CreateTween(obj, props, duration)
    TweenService:Create(obj, TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props):Play()
end

local function GetDevice()
    if UserInputService.TouchEnabled then
        if UserInputService.KeyboardEnabled then
            return "Tablet"
        end
        return "Mobile"
    end
    return "PC"
end

local Library = {}
Library.__index = Library

function Library.new(options)
    local self = setmetatable({}, Library)
    self.Name = options.Name or "WalkyHub"
    self.Theme = Themes[options.Theme] or Themes.Black
    self.Visible = true
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = self.Name
    ScreenGui.Parent = PlayerGui
    ScreenGui.ResetOnSpawn = false
    ScreenGui.DisplayOrder = 999
    self.Gui = ScreenGui

    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.fromOffset(690, 450)
    MainFrame.Position = UDim2.fromScale(0.5, 0.5)
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.BackgroundColor3 = self.Theme.Background
    MainFrame.BorderSizePixel = 0
    MainFrame.Parent = ScreenGui
    self.MainFrame = MainFrame

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 12)
    Corner.Parent = MainFrame

    local Topbar = Instance.new("Frame")
    Topbar.Size = UDim2.new(1, 0, 0, 54)
    Topbar.BackgroundColor3 = self.Theme.Panel
    Topbar.BorderSizePixel = 0
    Topbar.Parent = MainFrame

    local Title = Instance.new("TextLabel")
    Title.Text = self.Name
    Title.TextColor3 = self.Theme.Text
    Title.TextSize = 17
    Title.Font = Enum.Font.GothamBold
    Title.BackgroundTransparency = 1
    Title.Position = UDim2.fromOffset(18, 7)
    Title.Parent = Topbar

    self.TabHolder = Instance.new("Frame")
    self.TabHolder.Name = "TabHolder"
    self.TabHolder.Position = UDim2.fromOffset(0, 57)
    self.TabHolder.Size = UDim2.new(0, 166, 1, -57)
    self.TabHolder.BackgroundColor3 = self.Theme.Panel
    self.TabHolder.Parent = MainFrame

    self.PageHolder = Instance.new("Frame")
    self.PageHolder.Position = UDim2.fromOffset(166, 57)
    self.PageHolder.Size = UDim2.new(1, -166, 1, -57)
    self.PageHolder.BackgroundTransparency = 1
    self.PageHolder.Parent = MainFrame

    return self
end

function Library:Tab(name)
    local Tab = {}
    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.fromScale(1, 1)
    Page.BackgroundTransparency = 1
    Page.Visible = false
    Page.Parent = self.PageHolder
    Tab.Page = Page

    local List = Instance.new("UIListLayout")
    List.Padding = UDim.new(0, 12)
    List.Parent = Page

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -20, 0, 40)
    Button.Text = name
    Button.BackgroundColor3 = self.Theme.Panel2
    Button.TextColor3 = self.Theme.Muted
    Button.Parent = self.TabHolder

    Button.MouseButton1Click:Connect(function()
        for _, p in pairs(self.PageHolder:GetChildren()) do p.Visible = false end
        Page.Visible = true
    end)

    function Tab:Section(title)
        local Section = {}
        local SectionFrame = Instance.new("Frame")
        SectionFrame.AutomaticSize = Enum.AutomaticSize.Y
        SectionFrame.Size = UDim2.new(1, -20, 0, 0)
        SectionFrame.BackgroundColor3 = Themes.Black.Panel
        SectionFrame.Parent = Page

        local SecTitle = Instance.new("TextLabel")
        SecTitle.Text = title
        SecTitle.Size = UDim2.new(1, 0, 0, 24)
        SecTitle.TextColor3 = Themes.Black.Text
        SecTitle.BackgroundTransparency = 1
        SecTitle.Parent = SectionFrame

        local Container = Instance.new("Frame")
        Container.AutomaticSize = Enum.AutomaticSize.Y
        Container.Size = UDim2.new(1, 0, 0, 0)
        Container.BackgroundTransparency = 1
        Container.Parent = SectionFrame
        Instance.new("UIListLayout").Parent = Container

        function Section:Toggle(text, default, callback)
            local State = default
            local ToggleBtn = Instance.new("TextButton")
            ToggleBtn.Size = UDim2.new(1, 0, 0, 40)
            ToggleBtn.Text = text .. ": " .. tostring(State)
            ToggleBtn.Parent = Container
            ToggleBtn.MouseButton1Click:Connect(function()
                State = not State
                ToggleBtn.Text = text .. ": " .. tostring(State)
                callback(State)
            end)
        end

        function Section:Slider(text, min, max, default, callback)
            local SliderFrame = Instance.new("Frame")
            SliderFrame.Size = UDim2.new(1, 0, 0, 50)
            SliderFrame.Parent = Container
            local Label = Instance.new("TextLabel")
            Label.Text = text .. ": " .. default
            Label.Size = UDim2.new(1, 0, 0, 20)
            Label.Parent = SliderFrame
            callback(default)
        end

        function Section:Button(text, callback)
            local Btn = Instance.new("TextButton")
            Btn.Size = UDim2.new(1, 0, 0, 40)
            Btn.Text = text
            Btn.Parent = Container
            Btn.MouseButton1Click:Connect(callback)
        end

        function Section:Label(text)
            local Lbl = Instance.new("TextLabel")
            Lbl.Size = UDim2.new(1, 0, 0, 30)
            Lbl.Text = text
            Lbl.Parent = Container
        end

        return Section
    end
    return Tab
end

local CurrentPlot = nil
local function FindPlot()
    local Plots = Workspace:FindFirstChild("Plots")
    if Plots then
        for _, plot in pairs(Plots:GetChildren()) do
            local owner = plot:GetAttribute("Owner")
            if owner == LocalPlayer.Name or owner == LocalPlayer.UserId then
                CurrentPlot = plot
                break
            end
        end
    end
end

local function TeleportToPlot()
    FindPlot()
    if CurrentPlot and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local OldCF = LocalPlayer.Character.HumanoidRootPart.CFrame
        LocalPlayer.Character.HumanoidRootPart.CFrame = CurrentPlot:GetPivot() + Vector3.new(0, 5, 0)
        if Config.PlotTeleportTPBack then
            task.delay(2, function()
                LocalPlayer.Character.HumanoidRootPart.CFrame = OldCF
            end)
        end
    end
end

UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and Config.PlotTeleportEnabled and input.KeyCode == Enum.KeyCode.Q then
        TeleportToPlot()
    end
end)

RunService.Heartbeat:Connect(function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        if Config.SpeedBoostEnabled then
            LocalPlayer.Character.Humanoid.WalkSpeed = 16 * Config.SpeedMultiplier
        end
        if Config.JumpBoostEnabled then
            LocalPlayer.Character.Humanoid.JumpPower = Config.JumpPower
        end
    end
end)

local Window = Library.new({Name = "WalkyHub", Theme = "Black"})
local MainTab = Window:Tab("Main")
local InfoSec = MainTab:Section("Information")
InfoSec:Label("WalkyHub Loaded")
InfoSec:Label("Device: " .. GetDevice())

local MiscTab = Window:Tab("Misc")
local StealSec = MiscTab:Section("Instant Steal")
StealSec:Toggle("Plot Teleport (Q)", Config.PlotTeleportEnabled, function(v) Config.PlotTeleportEnabled = v end)
StealSec:Toggle("TP Back", Config.PlotTeleportTPBack, function(v) Config.PlotTeleportTPBack = v end)

local MovementSec = MiscTab:Section("Movement")
MovementSec:Toggle("Speed Boost", Config.SpeedBoostEnabled, function(v) Config.SpeedBoostEnabled = v end)
MovementSec:Slider("Speed Multiplier", 1, 10, Config.SpeedMultiplier, function(v) Config.SpeedMultiplier = v end)
MovementSec:Toggle("Jump Boost", Config.JumpBoostEnabled, function(v) Config.JumpBoostEnabled = v end)
MovementSec:Slider("Jump Power", 50, 200, Config.JumpPower, function(v) Config.JumpPower = v end)

local ConfigTab = Window:Tab("Config")
local SettingsSec = ConfigTab:Section("Settings")
SettingsSec:Button("Save Config", function() print("Config Saved") end)
SettingsSec:Button("Reset Config", function() print("Config Reset") end)
