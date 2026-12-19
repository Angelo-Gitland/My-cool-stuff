-- Cracker tool By Lua Land V2

local ScreenGui       = Instance.new("ScreenGui")
local Frame           = Instance.new("Frame")
local FrameCorner     = Instance.new("UICorner")
local NyanImage       = Instance.new("ImageLabel")
local NyanCorner      = Instance.new("UICorner")
local TitleLabel      = Instance.new("TextLabel")

local BtnSkybox           = Instance.new("TextButton")
local BtnSkyboxCorner     = Instance.new("UICorner")
local BtnDecalSpam        = Instance.new("TextButton")
local BtnDecalSpamCorner  = Instance.new("UICorner")
local BtnRotatingSky      = Instance.new("TextButton")
local BtnRotatingSkyCorner= Instance.new("UICorner")
local BtnRainbowPad       = Instance.new("TextButton")
local BtnRainbowPadCorner = Instance.new("UICorner")
local BtnSnakeHead        = Instance.new("TextButton")
local BtnSnakeHeadCorner  = Instance.new("UICorner")
local BtnPartDisco        = Instance.new("TextButton")
local BtnPartDiscoCorner  = Instance.new("UICorner")
local BtnMessage          = Instance.new("TextButton")
local BtnMessageCorner    = Instance.new("UICorner")
local BtnHint             = Instance.new("TextButton")
local BtnHintCorner       = Instance.new("UICorner")
local BtnPad              = Instance.new("TextButton")
local BtnPadCorner        = Instance.new("UICorner")
local BtnRC7Cloud         = Instance.new("TextButton")
local BtnRC7CloudCorner   = Instance.new("UICorner")
local BtnFFGod            = Instance.new("TextButton")
local BtnFFGodCorner      = Instance.new("UICorner")
local BtnChickenArms      = Instance.new("TextButton")
local BtnChickenArmsCorner= Instance.new("UICorner")
local BtnTheme            = Instance.new("TextButton")
local BtnThemeCorner      = Instance.new("UICorner")
local BtnTheme2           = Instance.new("TextButton")
local BtnTheme2Corner     = Instance.new("UICorner")
local BtnBillboard        = Instance.new("TextButton")
local BtnBillboardCorner  = Instance.new("UICorner")
local BtnBtools           = Instance.new("TextButton")
local BtnBtoolsCorner     = Instance.new("UICorner")
local BtnRC7Edited        = Instance.new("TextButton")
local BtnRC7EditedCorner  = Instance.new("UICorner")
local BtnRedguiF3x        = Instance.new("TextButton")
local BtnRedguiF3xCorner  = Instance.new("UICorner")
local BtnToadroast        = Instance.new("TextButton")
local BtnToadroastCorner  = Instance.new("UICorner")
local BtnWalkspeed        = Instance.new("TextButton")
local BtnWalkspeedCorner  = Instance.new("UICorner")
local BtnSparklesFire     = Instance.new("TextButton")
local BtnSparklesFireCorner = Instance.new("UICorner")
local BtnFireAllButF3x    = Instance.new("TextButton")
local BtnFireAllButF3xCorner = Instance.new("UICorner")
local BtnDuckify          = Instance.new("TextButton")
local BtnDuckifyCorner    = Instance.new("UICorner")
local BtnTransparent      = Instance.new("TextButton")
local BtnTransparentCorner= Instance.new("UICorner")
local BtnKillOthers       = Instance.new("TextButton")
local BtnKillOthersCorner = Instance.new("UICorner")
local BtnLiftOff          = Instance.new("TextButton")
local BtnLiftOffCorner    = Instance.new("UICorner")
local BtnK00pGui          = Instance.new("TextButton")
local BtnK00pGuiCorner    = Instance.new("UICorner")

ScreenGui.Name = "gui"
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

Frame.Name = "base"
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
Frame.BorderSizePixel = 0
Frame.Position = UDim2.new(0.261315107, 0, 0.192259669, 0)
Frame.Size = UDim2.new(0, 558, 0, 492)

FrameCorner.CornerRadius = UDim.new(0, 9)
FrameCorner.Name = "uic"
FrameCorner.Parent = Frame

NyanImage.Name = "nyan"
NyanImage.Parent = Frame
NyanImage.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
NyanImage.BackgroundTransparency = 9
NyanImage.BorderColor3 = Color3.fromRGB(0, 0, 0)
NyanImage.BorderSizePixel = 0
NyanImage.Position = UDim2.new(0, 0, 0, 0)
NyanImage.Size = UDim2.new(0, 558, 0, 492)
NyanImage.Image = "rbxassetid://83295868236418"

NyanCorner.CornerRadius = UDim.new(0, 9)
NyanCorner.Parent = NyanImage

TitleLabel.Name = "title"
TitleLabel.Parent = Frame
TitleLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.BackgroundTransparency = 1
TitleLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
TitleLabel.BorderSizePixel = 0
TitleLabel.Size = UDim2.new(0, 558, 0, 56)
TitleLabel.Font = Enum.Font.SourceSans
TitleLabel.Text = "\tredgui nyan edition"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextScaled = true
TitleLabel.TextSize = 100
TitleLabel.TextWrapped = true

BtnSkybox.Name = "b"
BtnSkybox.Parent = Frame
BtnSkybox.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
BtnSkybox.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnSkybox.BorderSizePixel = 0
BtnSkybox.Position = UDim2.new(0.0197132621, 0, 0.123620309, 0)
BtnSkybox.Size = UDim2.new(0, 129, 0, 48)
BtnSkybox.Font = Enum.Font.SourceSans
BtnSkybox.Text = "Skybox"
BtnSkybox.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnSkybox.TextScaled = true
BtnSkybox.TextSize = 14
BtnSkybox.TextWrapped = true
BtnSkyboxCorner.Parent = BtnSkybox

BtnDecalSpam.Name = "b"
BtnDecalSpam.Parent = Frame
BtnDecalSpam.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
BtnDecalSpam.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnDecalSpam.BorderSizePixel = 0
BtnDecalSpam.Position = UDim2.new(0.261648744, 0, 0.123620309, 0)
BtnDecalSpam.Size = UDim2.new(0, 129, 0, 48)
BtnDecalSpam.Font = Enum.Font.SourceSans
BtnDecalSpam.Text = "Decalspam"
BtnDecalSpam.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnDecalSpam.TextScaled = true
BtnDecalSpam.TextSize = 14
BtnDecalSpam.TextWrapped = true
BtnDecalSpamCorner.Parent = BtnDecalSpam

BtnRotatingSky.Name = "b"
BtnRotatingSky.Parent = Frame
BtnRotatingSky.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
BtnRotatingSky.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnRotatingSky.BorderSizePixel = 0
BtnRotatingSky.Position = UDim2.new(0.503584206, 0, 0.123620309, 0)
BtnRotatingSky.Size = UDim2.new(0, 129, 0, 48)
BtnRotatingSky.Font = Enum.Font.SourceSans
BtnRotatingSky.Text = "Rotating Sky"
BtnRotatingSky.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnRotatingSky.TextScaled = true
BtnRotatingSky.TextSize = 14
BtnRotatingSky.TextWrapped = true
BtnRotatingSkyCorner.Parent = BtnRotatingSky

BtnRainbowPad.Name = "b"
BtnRainbowPad.Parent = Frame
BtnRainbowPad.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
BtnRainbowPad.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnRainbowPad.BorderSizePixel = 0
BtnRainbowPad.Position = UDim2.new(0.749103963, 0, 0.364238411, 0)
BtnRainbowPad.Size = UDim2.new(0, 129, 0, 48)
BtnRainbowPad.Font = Enum.Font.SourceSans
BtnRainbowPad.Text = "Rainbow Pad"
BtnRainbowPad.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnRainbowPad.TextScaled = true
BtnRainbowPad.TextSize = 14
BtnRainbowPad.TextWrapped = true
BtnRainbowPadCorner.Parent = BtnRainbowPad

BtnSnakeHead.Name = "b"
BtnSnakeHead.Parent = Frame
BtnSnakeHead.BackgroundColor3 = Color3.fromRGB(255, 183, 0)
BtnSnakeHead.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnSnakeHead.BorderSizePixel = 0
BtnSnakeHead.Position = UDim2.new(0.0197132621, 0, 0.242825612, 0)
BtnSnakeHead.Size = UDim2.new(0, 129, 0, 48)
BtnSnakeHead.Font = Enum.Font.SourceSans
BtnSnakeHead.Text = "Snake Head"
BtnSnakeHead.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnSnakeHead.TextScaled = true
BtnSnakeHead.TextSize = 14
BtnSnakeHead.TextWrapped = true
BtnSnakeHeadCorner.Parent = BtnSnakeHead

BtnPartDisco.Name = "b"
BtnPartDisco.Parent = Frame
BtnPartDisco.BackgroundColor3 = Color3.fromRGB(255, 183, 0)
BtnPartDisco.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnPartDisco.BorderSizePixel = 0
BtnPartDisco.Position = UDim2.new(0.261648744, 0, 0.242825612, 0)
BtnPartDisco.Size = UDim2.new(0, 129, 0, 48)
BtnPartDisco.Font = Enum.Font.SourceSans
BtnPartDisco.Text = "Part Disco"
BtnPartDisco.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnPartDisco.TextScaled = true
BtnPartDisco.TextSize = 14
BtnPartDisco.TextWrapped = true
BtnPartDiscoCorner.Parent = BtnPartDisco

BtnMessage.Name = "b"
BtnMessage.Parent = Frame
BtnMessage.BackgroundColor3 = Color3.fromRGB(255, 183, 0)
BtnMessage.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnMessage.BorderSizePixel = 0
BtnMessage.Position = UDim2.new(0.503584206, 0, 0.242825612, 0)
BtnMessage.Size = UDim2.new(0, 129, 0, 48)
BtnMessage.Font = Enum.Font.SourceSans
BtnMessage.Text = "Message"
BtnMessage.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnMessage.TextScaled = true
BtnMessage.TextSize = 14
BtnMessage.TextWrapped = true
BtnMessageCorner.Parent = BtnMessage

BtnHint.Name = "b"
BtnHint.Parent = Frame
BtnHint.BackgroundColor3 = Color3.fromRGB(255, 183, 0)
BtnHint.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnHint.BorderSizePixel = 0
BtnHint.Position = UDim2.new(0.749103963, 0, 0.242825612, 0)
BtnHint.Size = UDim2.new(0, 129, 0, 48)
BtnHint.Font = Enum.Font.SourceSans
BtnHint.Text = "Hint"
BtnHint.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnHint.TextScaled = true
BtnHint.TextSize = 14
BtnHint.TextWrapped = true
BtnHintCorner.Parent = BtnHint

BtnPad.Name = "b"
BtnPad.Parent = Frame
BtnPad.BackgroundColor3 = Color3.fromRGB(255, 238, 0)
BtnPad.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnPad.BorderSizePixel = 0
BtnPad.Position = UDim2.new(0.0197132621, 0, 0.364238411, 0)
BtnPad.Size = UDim2.new(0, 129, 0, 48)
BtnPad.Font = Enum.Font.SourceSans
BtnPad.Text = "Pad"
BtnPad.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnPad.TextScaled = true
BtnPad.TextSize = 14
BtnPad.TextWrapped = true
BtnPadCorner.Parent = BtnPad

BtnRC7Cloud.Name = "b"
BtnRC7Cloud.Parent = Frame
BtnRC7Cloud.BackgroundColor3 = Color3.fromRGB(255, 238, 0)
BtnRC7Cloud.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnRC7Cloud.BorderSizePixel = 0
BtnRC7Cloud.Position = UDim2.new(0.261648744, 0, 0.364238411, 0)
BtnRC7Cloud.Size = UDim2.new(0, 129, 0, 48)
BtnRC7Cloud.Font = Enum.Font.SourceSans
BtnRC7Cloud.Text = "RC7 cloud"
BtnRC7Cloud.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnRC7Cloud.TextScaled = true
BtnRC7Cloud.TextSize = 14
BtnRC7Cloud.TextWrapped = true
BtnRC7CloudCorner.Parent = BtnRC7Cloud

BtnFFGod.Name = "b"
BtnFFGod.Parent = Frame
BtnFFGod.BackgroundColor3 = Color3.fromRGB(255, 238, 0)
BtnFFGod.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnFFGod.BorderSizePixel = 0
BtnFFGod.Position = UDim2.new(0.503584206, 0, 0.364238411, 0)
BtnFFGod.Size = UDim2.new(0, 129, 0, 48)
BtnFFGod.Font = Enum.Font.SourceSans
BtnFFGod.Text = "FF + God"
BtnFFGod.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnFFGod.TextScaled = true
BtnFFGod.TextSize = 14
BtnFFGod.TextWrapped = true
BtnFFGodCorner.Parent = BtnFFGod

BtnChickenArms.Name = "b"
BtnChickenArms.Parent = Frame
BtnChickenArms.BackgroundColor3 = Color3.fromRGB(255, 238, 0)
BtnChickenArms.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnChickenArms.BorderSizePixel = 0
BtnChickenArms.Position = UDim2.new(0.749103963, 0, 0.364238411, 0)
BtnChickenArms.Size = UDim2.new(0, 129, 0, 48)
BtnChickenArms.Font = Enum.Font.SourceSans
BtnChickenArms.Text = "Chicken Arms"
BtnChickenArms.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnChickenArms.TextScaled = true
BtnChickenArms.TextSize = 14
BtnChickenArms.TextWrapped = true
BtnChickenArmsCorner.Parent = BtnChickenArms

BtnTheme.Name = "b"
BtnTheme.Parent = Frame
BtnTheme.BackgroundColor3 = Color3.fromRGB(218, 6, 255)
BtnTheme.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnTheme.BorderSizePixel = 0
BtnTheme.Position = UDim2.new(0.0197132621, 0, -0.000632634968, 0)
BtnTheme.Size = UDim2.new(0, 111, 0, 33)
BtnTheme.Font = Enum.Font.SourceSans
BtnTheme.Text = "Theme"
BtnTheme.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnTheme.TextScaled = true
BtnTheme.TextSize = 14
BtnTheme.TextWrapped = true
BtnThemeCorner.Parent = BtnTheme

BtnTheme2.Name = "b"
BtnTheme2.Parent = Frame
BtnTheme2.BackgroundColor3 = Color3.fromRGB(218, 6, 255)
BtnTheme2.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnTheme2.BorderSizePixel = 0
BtnTheme2.Position = UDim2.new(0.0197132621, 0, 0.0827006996, 0)
BtnTheme2.Size = UDim2.new(0, 111, 0, 33)
BtnTheme2.Font = Enum.Font.SourceSans
BtnTheme2.Text = "Theme 2"
BtnTheme2.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnTheme2.TextScaled = true
BtnTheme2.TextSize = 14
BtnTheme2.TextWrapped = true
BtnTheme2Corner.Parent = BtnTheme2

-- === BUTTON: Billboard ===
BtnBillboard.Name = "b"
BtnBillboard.Parent = Frame
BtnBillboard.BackgroundColor3 = Color3.fromRGB(40, 255, 7)
BtnBillboard.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnBillboard.BorderSizePixel = 0
BtnBillboard.Position = UDim2.new(0.0197132621, 0, 0.492273718, 0)
BtnBillboard.Size = UDim2.new(0, 129, 0, 48)
BtnBillboard.Font = Enum.Font.SourceSans
BtnBillboard.Text = "Billboard"
BtnBillboard.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnBillboard.TextScaled = true
BtnBillboard.TextSize = 14
BtnBillboard.TextWrapped = true
BtnBillboardCorner.Parent = BtnBillboard

BtnBtools.Name = "b"
BtnBtools.Parent = Frame
BtnBtools.BackgroundColor3 = Color3.fromRGB(40, 255, 7)
BtnBtools.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnBtools.BorderSizePixel = 0
BtnBtools.Position = UDim2.new(0.261648744, 0, 0.492273718, 0)
BtnBtools.Size = UDim2.new(0, 129, 0, 48)
BtnBtools.Font = Enum.Font.SourceSans
BtnBtools.Text = "Btools"
BtnBtools.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnBtools.TextScaled = true
BtnBtools.TextSize = 14
BtnBtools.TextWrapped = true
BtnBtoolsCorner.Parent = BtnBtools

BtnRC7Edited.Name = "b"
BtnRC7Edited.Parent = Frame
BtnRC7Edited.BackgroundColor3 = Color3.fromRGB(40, 255, 7)
BtnRC7Edited.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnRC7Edited.BorderSizePixel = 0
BtnRC7Edited.Position = UDim2.new(0.503584206, 0, 0.492273718, 0)
BtnRC7Edited.Size = UDim2.new(0, 129, 0, 48)
BtnRC7Edited.Font = Enum.Font.SourceSans
BtnRC7Edited.Text = "RC7 CLOUD (EDITED, CREDITS ON SCRIPT)"
BtnRC7Edited.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnRC7Edited.TextScaled = true
BtnRC7Edited.TextSize = 14
BtnRC7Edited.TextWrapped = true
BtnRC7EditedCorner.Parent = BtnRC7Edited

BtnRedguiF3x.Name = "b"
BtnRedguiF3x.Parent = Frame
BtnRedguiF3x.BackgroundColor3 = Color3.fromRGB(40, 255, 7)
BtnRedguiF3x.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnRedguiF3x.BorderSizePixel = 0
BtnRedguiF3x.Position = UDim2.new(0.749103963, 0, 0.492273718, 0)
BtnRedguiF3x.Size = UDim2.new(0, 129, 0, 48)
BtnRedguiF3x.Font = Enum.Font.SourceSans
BtnRedguiF3x.Text = "Redgui f3x"
BtnRedguiF3x.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnRedguiF3x.TextScaled = true
BtnRedguiF3x.TextSize = 14
BtnRedguiF3x.TextWrapped = true
BtnRedguiF3xCorner.Parent = BtnRedguiF3x

BtnToadroast.Name = "b"
BtnToadroast.Parent = Frame
BtnToadroast.BackgroundColor3 = Color3.fromRGB(0, 13, 255)
BtnToadroast.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnToadroast.BorderSizePixel = 0
BtnToadroast.Position = UDim2.new(0.0197132621, 0, 0.626420081, 0)
BtnToadroast.Size = UDim2.new(0, 129, 0, 48)
BtnToadroast.Font = Enum.Font.SourceSans
BtnToadroast.Text = "Toadroast"
BtnToadroast.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnToadroast.TextScaled = true
BtnToadroast.TextSize = 14
BtnToadroast.TextWrapped = true
BtnToadroastCorner.Parent = BtnToadroast

BtnWalkspeed.Name = "b"
BtnWalkspeed.Parent = Frame
BtnWalkspeed.BackgroundColor3 = Color3.fromRGB(0, 6, 255)
BtnWalkspeed.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnWalkspeed.BorderSizePixel = 0
BtnWalkspeed.Position = UDim2.new(0.261648744, 0, 0.624387562, 0)
BtnWalkspeed.Size = UDim2.new(0, 129, 0, 48)
BtnWalkspeed.Font = Enum.Font.SourceSans
BtnWalkspeed.Text = "Walkspeed 200"
BtnWalkspeed.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnWalkspeed.TextScaled = true
BtnWalkspeed.TextSize = 14
BtnWalkspeed.TextWrapped = true
BtnWalkspeedCorner.Parent = BtnWalkspeed

BtnSparklesFire.Name = "b"
BtnSparklesFire.Parent = Frame
BtnSparklesFire.BackgroundColor3 = Color3.fromRGB(0, 13, 255)
BtnSparklesFire.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnSparklesFire.BorderSizePixel = 0
BtnSparklesFire.Position = UDim2.new(0.503584206, 0, 0.626420081, 0)
BtnSparklesFire.Size = UDim2.new(0, 129, 0, 48)
BtnSparklesFire.Font = Enum.Font.SourceSans
BtnSparklesFire.Text = "Sparkles And Fire (everyone)"
BtnSparklesFire.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnSparklesFire.TextScaled = true
BtnSparklesFire.TextSize = 14
BtnSparklesFire.TextWrapped = true
BtnSparklesFireCorner.Parent = BtnSparklesFire

BtnFireAllButF3x.Name = "b"
BtnFireAllButF3x.Parent = Frame
BtnFireAllButF3x.BackgroundColor3 = Color3.fromRGB(0, 13, 255)
BtnFireAllButF3x.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnFireAllButF3x.BorderSizePixel = 0
BtnFireAllButF3x.Position = UDim2.new(0.749103963, 0, 0.624387562, 0)
BtnFireAllButF3x.Size = UDim2.new(0, 129, 0, 48)
BtnFireAllButF3x.Font = Enum.Font.SourceSans
BtnFireAllButF3x.Text = "fire all but f3x"
BtnFireAllButF3x.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnFireAllButF3x.TextScaled = true
BtnFireAllButF3x.TextSize = 14
BtnFireAllButF3x.TextWrapped = true
BtnFireAllButF3xCorner.Parent = BtnFireAllButF3x

BtnDuckify.Name = "b"
BtnDuckify.Parent = Frame
BtnDuckify.BackgroundColor3 = Color3.fromRGB(218, 13, 255)
BtnDuckify.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnDuckify.BorderSizePixel = 0
BtnDuckify.Position = UDim2.new(0.0197132621, 0, 0.768696487, 0)
BtnDuckify.Size = UDim2.new(0, 129, 0, 48)
BtnDuckify.Font = Enum.Font.SourceSans
BtnDuckify.Text = "Duckify"
BtnDuckify.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnDuckify.TextScaled = true
BtnDuckify.TextSize = 14
BtnDuckify.TextWrapped = true
BtnDuckifyCorner.Parent = BtnDuckify

BtnTransparent.Name = "b"
BtnTransparent.Parent = Frame
BtnTransparent.BackgroundColor3 = Color3.fromRGB(218, 6, 255)
BtnTransparent.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnTransparent.BorderSizePixel = 0
BtnTransparent.Position = UDim2.new(0.261648744, 0, 0.770729005, 0)
BtnTransparent.Size = UDim2.new(0, 129, 0, 48)
BtnTransparent.Font = Enum.Font.SourceSans
BtnTransparent.Text = "Transparent"
BtnTransparent.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnTransparent.TextScaled = true
BtnTransparent.TextSize = 14
BtnTransparent.TextWrapped = true
BtnTransparentCorner.Parent = BtnTransparent

BtnKillOthers.Name = "b"
BtnKillOthers.Parent = Frame
BtnKillOthers.BackgroundColor3 = Color3.fromRGB(218, 6, 255)
BtnKillOthers.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnKillOthers.BorderSizePixel = 0
BtnKillOthers.Position = UDim2.new(0.503584206, 0, 0.768696487, 0)
BtnKillOthers.Size = UDim2.new(0, 129, 0, 48)
BtnKillOthers.Font = Enum.Font.SourceSans
BtnKillOthers.Text = "Kill Others"
BtnKillOthers.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnKillOthers.TextScaled = true
BtnKillOthers.TextSize = 14
BtnKillOthers.TextWrapped = true
BtnKillOthersCorner.Parent = BtnKillOthers

BtnLiftOff.Name = "b"
BtnLiftOff.Parent = Frame
BtnLiftOff.BackgroundColor3 = Color3.fromRGB(218, 6, 255)
BtnLiftOff.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnLiftOff.BorderSizePixel = 0
BtnLiftOff.Position = UDim2.new(0.749103963, 0, 0.768696487, 0)
BtnLiftOff.Size = UDim2.new(0, 129, 0, 48)
BtnLiftOff.Font = Enum.Font.SourceSans
BtnLiftOff.Text = "Lift Off"
BtnLiftOff.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnLiftOff.TextScaled = true
BtnLiftOff.TextSize = 14
BtnLiftOff.TextWrapped = true
BtnLiftOffCorner.Parent = BtnLiftOff

BtnK00pGui.Name = "b"
BtnK00pGui.Parent = Frame
BtnK00pGui.BackgroundColor3 = Color3.fromRGB(218, 6, 255)
BtnK00pGui.BorderColor3 = Color3.fromRGB(0, 0, 0)
BtnK00pGui.BorderSizePixel = 0
BtnK00pGui.Position = UDim2.new(0.0197132621, 0, 0.896745265, 0)
BtnK00pGui.Size = UDim2.new(0, 536, 0, 35)
BtnK00pGui.Font = Enum.Font.SourceSans
BtnK00pGui.Text = "K00PGUI F3X (password is k00pguif3x)"
BtnK00pGui.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnK00pGui.TextScaled = true
BtnK00pGui.TextSize = 14
BtnK00pGui.TextWrapped = true
BtnK00pGuiCorner.Parent = BtnK00pGui

local function findSyncEndpoint(player)
    local module
    for _, v in player:GetDescendants() do
        if v.Name == "SyncAPI" then module = v.Parent; break end
    end
    if not module then
        for _, v in game.ReplicatedStorage:GetDescendants() do
            if v.Name == "SyncAPI" then module = v.Parent; break end
        end
    end
    return module
end

local function invoke(endpoint, tbl)
    endpoint:InvokeServer(unpack(tbl))
end

coroutine.wrap(function()
    BtnSkybox.MouseButton1Click:Connect(function()
        local RS = game:GetService("ReplicatedStorage")
        local Players = game:GetService("Players")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";unfog")
        cmd:InvokeServer(";fogcolor black")
        cmd:InvokeServer(";time 0")
        wait(0.3)

        local localPlayer = Players.LocalPlayer
        local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
        local syncModule = findSyncEndpoint(localPlayer)
        if not syncModule then warn("No se encontró SyncAPI"); return end

        local endpoint = syncModule.SyncAPI.ServerEndpoint
        local function call(t) endpoint:InvokeServer(unpack(t)) end

        local function CreatePart(cf, parent)   call({"CreatePart", "Normal", cf, parent}) end
        local function AddMesh(part)            call({"CreateMeshes", {{Part=part}}}) end
        local function SetMesh(part, id)        call({"SyncMesh", {{Part=part, MeshId="rbxassetid://"..id}}}) end
        local function SetTexture(part, id)     call({"SyncMesh", {{Part=part, TextureId="rbxassetid://"..id}}}) end
        local function MeshResize(part, scale)  call({"SyncMesh", {{Part=part, Scale=scale}}}) end
        local function SetCollision(part, val)  call({"SyncCollision", {{Part=part, CanCollide=val}}}) end
        local function SetLocked(part, val)     call({"SetLocked", {part}, val}) end
        local function SetName(part, name)      call({"SetName", {part}, name}) end
        local function SetVertexColor(part, vc) call({"SyncMesh", {{Part=part, VertexColor=vc}}}) end
        local function CreateSpotlight(part)    call({"CreateLights", {{Part=part, LightType="SpotLight"}}}) end
        local function SyncLighting(part, br)   call({"SyncLighting", {{Part=part, LightType="SpotLight", Brightness=br}}}) end

        local function Sky(textureId)
            local hrp = character:WaitForChild("HumanoidRootPart")
            local px = math.floor(hrp.Position.X)
            local py = math.floor(hrp.Position.Y)
            local pz = math.floor(hrp.Position.Z)
            CreatePart(CFrame.new(px, py, pz) + Vector3.new(0, -10, 0), workspace)
            for _, v in workspace:GetDescendants() do
                if v:IsA("BasePart") and math.floor(v.Position.X) == px and math.floor(v.Position.Z) == pz then
                    SetName(v, "sky")
                    AddMesh(v)
                    SetMesh(v, "111891702759441")
                    SetTexture(v, textureId)
                    MeshResize(v, Vector3.new(99999, 99999, 99999))
                    SetCollision(v, false)
                    SetLocked(v, true)
                    SetVertexColor(v, Vector3.new(5, 5, 5))
                    CreateSpotlight(v)
                    SyncLighting(v, 12)
                end
            end
        end

        Sky("81264884886362")
    end)
end)()


coroutine.wrap(function()
    BtnDecalSpam.MouseButton1Click:Connect(function()
        local localPlayer = game.Players.LocalPlayer
        local syncModule = findSyncEndpoint(localPlayer)
        local endpoint = syncModule.SyncAPI.ServerEndpoint
        local function call(t) endpoint:InvokeServer(unpack(t)) end

        local function SetLocked(part, val)         call({"SetLocked", {part}, val}) end
        local function SpawnDecal(part, face)        call({"CreateTextures", {{Part=part, Face=face, TextureType="Decal"}}}) end
        local function AddDecal(part, id, face)      call({"SyncTexture", {{Part=part, Face=face, TextureType="Decal", Texture="rbxassetid://"..id}}}) end

        local function spam(textureId)
            for _, v in game.workspace:GetDescendants() do
                if v:IsA("BasePart") then
                    spawn(function()
                        SetLocked(v, false)
                        SpawnDecal(v, Enum.NormalId.Front);   AddDecal(v, textureId, Enum.NormalId.Front)
                        SpawnDecal(v, Enum.NormalId.Back);    AddDecal(v, textureId, Enum.NormalId.Back)
                        SpawnDecal(v, Enum.NormalId.Right);   AddDecal(v, textureId, Enum.NormalId.Right)
                        SpawnDecal(v, Enum.NormalId.Left);    AddDecal(v, textureId, Enum.NormalId.Left)
                        SpawnDecal(v, Enum.NormalId.Bottom);  AddDecal(v, textureId, Enum.NormalId.Bottom)
                        SpawnDecal(v, Enum.NormalId.Top);     AddDecal(v, textureId, Enum.NormalId.Top)
                    end)
                end
            end
        end

        spam("82069439184901")
    end)
end)()


coroutine.wrap(function()
    local Players    = game:GetService("Players")
    local RS         = game:GetService("ReplicatedStorage")
    local RunService = game:GetService("RunService")
    local localPlayer = Players.LocalPlayer
    local btn = BtnRotatingSky

    local syncModule, endpoint
    local hrp
    local skyPart

    local function findModule()
        syncModule = findSyncEndpoint(localPlayer)
        endpoint = syncModule.SyncAPI.ServerEndpoint
    end

    localPlayer.CharacterAdded:Connect(function(char)
        hrp = char:WaitForChild("HumanoidRootPart")
        task.wait(0.5)
        findModule()
    end)

    if localPlayer.Character then
        hrp = localPlayer.Character:WaitForChild("HumanoidRootPart")
        findModule()
    end

    local function call(t) if not endpoint then return end pcall(function() endpoint:InvokeServer(unpack(t)) end) end
    local function CreatePart(cf)       call({"CreatePart", "Normal", cf, workspace}) end
    local function SetAnchor(part)      call({"SyncAnchor", {{Part=part, Anchored=true}}}) end
    local function AddMesh(part)        call({"CreateMeshes", {{Part=part}}}) end
    local function SetMesh(part, id)    call({"SyncMesh", {{Part=part, MeshId="rbxassetid://"..id}}}) end
    local function SetTexture(part, id) call({"SyncMesh", {{Part=part, TextureId="rbxassetid://"..id}}}) end
    local function SetScale(part, sc)   call({"SyncMesh", {{Part=part, Scale=sc}}}) end
    local function SyncMove(part, cf)   call({"SyncMove", {{Part=part, CFrame=cf}}}) end

    btn.MouseButton1Click:Connect(function()
        if not hrp then return end
        local spawnCF = CFrame.new(hrp.Position + Vector3.new(0, 6, 0))
        CreatePart(spawnCF)

        task.wait(0.4)
        skyPart = nil
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and (v.Position - spawnCF.Position).Magnitude < 0.2 then
                skyPart = v; break
            end
        end
        if not skyPart then return end

        SetAnchor(skyPart)
        AddMesh(skyPart)
        SetMesh(skyPart, "111891702759441")
        SetTexture(skyPart, "104015451097966")
        SetScale(skyPart, Vector3.new(5000, 5000, 5000))

        local rotation = Vector3.new(0, 0, 0)
        local rotSpeed = Vector3.new(50, 50, 50)
        local baseCF   = spawnCF

        RunService.Heartbeat:Connect(function(dt)
            if not skyPart then return end
            rotation = Vector3.new(
                (rotation.X + rotSpeed.X * dt) % 360,
                (rotation.Y + rotSpeed.Y * dt) % 360,
                (rotation.Z + rotSpeed.Z * dt) % 360
            )
            local newCF = baseCF * CFrame.Angles(math.rad(rotation.X), math.rad(rotation.Y), math.rad(rotation.Z))
            SyncMove(skyPart, newCF)
        end)
    end)
end)()


coroutine.wrap(function()
    BtnRainbowPad.MouseButton1Click:Connect(function()
        local Players    = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local localPlayer = Players.LocalPlayer
        local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
        local syncModule = findSyncEndpoint(localPlayer)
        if not syncModule then warn("bro what"); return end

        local api = syncModule.SyncAPI
        local padPart
        local offsetY   = -4.5
        local currentY  = offsetY
        local ySpeed    = -0.8
        local riseTimer = 0
        local riseLimit = 1.0
        local velLimit  = 2
        local timeAccum = 0
        local hue       = 0
        local value     = 0.6
        local valueDir  = -1

        local function call(t) api:Invoke(unpack(t)) end
        local function CreatePart(cf, parent)   call({"CreatePart", "Normal", cf, parent}) end
        local function SetAnchor(part, anch)    call({"SyncAnchor", {{Part=part, Anchored=anch}}}) end
        local function AddMesh(part)            call({"CreateMeshes", {{Part=part}}}) end
        local function SetMesh(part, id)        call({"SyncMesh", {{Part=part, MeshId="rbxassetid://"..id}}}) end
        local function SetScale(part, sc)       call({"SyncMesh", {{Part=part, Scale=sc}}}) end
        local function SetColor(part, col)      call({"SyncColor", {{Part=part, Color=col}}}) end
        local function SetTrans(part, tr)       call({"SyncTransparency", {{Part=part, Transparency=tr}}}) end
        local function SyncRotate(part, cf)
            if not padPart or not padPart.Parent then return end
            call({"SyncRotate", {{Part=part, CFrame=cf}}})
        end

        local function spawnPad()
            local hrp = character:WaitForChild("HumanoidRootPart")
            local hum = character:WaitForChild("Humanoid")
            local spawnCF = hrp.CFrame + Vector3.new(0, offsetY, 0)
            CreatePart(spawnCF, workspace)
            for _, v in ipairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") and (v.Position - spawnCF.Position).Magnitude < 0.1 then
                    padPart = v
                    padPart.Name = "Floating"
                    SetAnchor(padPart, true)
                    AddMesh(padPart)
                    SetMesh(padPart, "9095618661")
                    SetScale(padPart, Vector3.new(5, 0.5, 5))
                    SetTrans(padPart, 0.1)

                    RunService.Heartbeat:Connect(function(dt)
                        if not padPart or not padPart.Parent or not hrp or not hum then return end
                        local inAir  = hum.FloorMaterial == Enum.Material.Air
                        local slow   = hrp.Velocity.Magnitude < velLimit
                        if inAir and slow then
                            riseTimer = riseTimer + dt
                            if riseTimer >= riseLimit then
                                riseTimer = 0
                                currentY  = currentY + ySpeed
                            end
                        else
                            riseTimer = 0
                            currentY  = offsetY
                        end

                        -- rainbow color cycling
                        timeAccum = timeAccum + dt
                        hue = hue + 0.6 * dt
                        if hue > 1 then hue = hue - 1 end
                        value = value + valueDir * dt
                        if value <= 0.4 then value = 0.4; valueDir = 1
                        elseif value >= 1 then value = 1.0; valueDir = -1
                        end
                        SetColor(padPart, Color3.fromHSV(hue, 1, value))

                        local targetCF = hrp.CFrame * CFrame.new(0, currentY, 0)
                        SyncRotate(padPart, targetCF)
                        padPart.CFrame = targetCF
                    end)
                    break
                end
            end
        end

        spawnPad()

        local Players2    = game:GetService("Players")
        local RunService2 = game:GetService("RunService")
        local localPlayer2 = Players2.LocalPlayer
        local character2 = localPlayer2.Character or localPlayer2.CharacterAdded:Wait()
        local syncModule2 = findSyncEndpoint(localPlayer2)
        local endpoint2 = syncModule2.SyncAPI.ServerEndpoint
        local function call2(t) endpoint2:InvokeServer(unpack(t)) end
        local function CreatePart2(cf, parent)  call2({"CreatePart","Normal",cf,parent}) end
        local function SetAnchor2(anch, part)   call2({"SyncAnchor",{{Part=part,Anchored=anch}}}) end
        local function SetCollision2(part, val) call2({"SyncCollision",{{Part=part,CanCollide=val}}}) end
        local function Resize2(part, sz, cf)    call2({"SyncResize",{{Part=part,Size=sz,CFrame=cf}}}) end
        local function MovePart2(part, cf)      call2({"SyncMove",{{Part=part,CFrame=cf}}}) end
        local function SetTrans2(part, tr)      call2({"SyncMaterial",{{Part=part,Transparency=tr}}}) end
        local function DestroyPart2(part)       call2({"Remove",{part}}) end

        local collPad
        local cOffsetY   = -4.5
        local cCurrentY  = cOffsetY
        local cYSpeed    = -0.8
        local cRiseTimer = 0
        local cRiseLimit = 1
        local cVelLimit  = 2

        local function spawnCollPad()
            local hrp2 = character2:WaitForChild("HumanoidRootPart")
            local hum2 = character2:WaitForChild("Humanoid")
            local spawnCF2 = hrp2.CFrame * CFrame.new(0, cOffsetY, 0)
            CreatePart2(spawnCF2, workspace)
            task.wait(0.5)
            for _, v in workspace:GetChildren() do
                if v:IsA("BasePart") and (v.Position - spawnCF2.Position).Magnitude < 5 then
                    collPad = v
                    SetAnchor2(true, collPad)
                    SetCollision2(collPad, true)
                    Resize2(collPad, Vector3.new(16, 1, 16), collPad.CFrame)
                    SetTrans2(collPad, 1)
                    break
                end
            end
        end

        RunService2.Heartbeat:Connect(function(dt2)
            if not collPad or not collPad.Parent then return end
            local hrp2 = character2:FindFirstChild("HumanoidRootPart")
            local hum2 = character2:FindFirstChild("Humanoid")
            if not hrp2 or not hum2 then return end
            local inAir2 = hum2.FloorMaterial == Enum.Material.Air
            local slow2  = hrp2.Velocity.Magnitude < cVelLimit
            if inAir2 and slow2 then
                cRiseTimer = cRiseTimer + dt2
                if cRiseTimer >= cRiseLimit then
                    cRiseTimer = 0
                    cCurrentY = cCurrentY + cYSpeed
                end
            else
                cRiseTimer = 0
                cCurrentY  = cOffsetY
            end
            local targetCF2 = hrp2.CFrame * CFrame.new(0, cCurrentY, 0)
            MovePart2(collPad, targetCF2)
        end)

        spawnCollPad()

        localPlayer2.CharacterAdded:Connect(function(newChar)
            character2 = newChar
            if collPad then DestroyPart2(collPad) end
            cRiseTimer = 0
            cCurrentY  = cOffsetY
            task.wait(3)
            spawnCollPad()
        end)
    end)
end)()


coroutine.wrap(function()
    BtnSnakeHead.MouseButton1Click:Connect(function()
        local localPlayer = game.Players.LocalPlayer
        local character   = localPlayer.Character or localPlayer.CharacterAdded:Wait()
        local syncModule  = findSyncEndpoint(localPlayer)
        if not syncModule then warn("You Have No Btools Idiot"); return end

        local endpoint = syncModule.SyncAPI.ServerEndpoint
        local headPart = character:FindFirstChild("Head")
        if not headPart then warn(""); return end
        local headMesh = headPart:FindFirstChildWhichIsA("SpecialMesh")
        if not headMesh then warn(""); return end

        local accessories = {}
        for _, child in pairs(character:GetChildren()) do
            if child:IsA("Accessory") and child:FindFirstChild("Handle") then
                local mesh = child.Handle:FindFirstChildWhichIsA("SpecialMesh")
                if mesh then
                    table.insert(accessories, {Part=child.Handle, MeshId=mesh.MeshId})
                end
            end
        end

        local RunService = game:GetService("RunService")
        local timeAcc = 0

        RunService.RenderStepped:Connect(function(dt)
            timeAcc = timeAcc + dt * 7
            local offset = math.sin(timeAcc) * 0.7

            local meshData = {{Part=headPart, MeshId=headMesh.MeshId, Offset=Vector3.new(offset, 0, 0)}}
            for _, acc in pairs(accessories) do
                table.insert(meshData, {Part=acc.Part, MeshId=acc.MeshId, Offset=Vector3.new(offset, 0, 0)})
            end
            endpoint:InvokeServer("SyncMesh", meshData)
        end)
    end)
end)()


coroutine.wrap(function()
    BtnPartDisco.MouseButton1Click:Connect(function()
        local localPlayer = game.Players.LocalPlayer
        local character   = localPlayer.Character
        if not character then return end

        local syncModule = findSyncEndpoint(localPlayer)
        if not syncModule then return end

        local endpoint = syncModule.SyncAPI.ServerEndpoint
        local RunService = game:GetService("RunService")

        local function randomColor()
            return Color3.new(math.random(), math.random(), math.random())
        end

        local parts = {}
        for _, v in ipairs(character:GetChildren()) do
            if v:IsA("BasePart") then table.insert(parts, v) end
        end

        RunService.Heartbeat:Connect(function()
            local colorData = {}
            for _, part in ipairs(parts) do
                table.insert(colorData, {Part=part, Color=randomColor(), UnionColoring=false})
            end
            endpoint:InvokeServer("SyncColor", colorData)
            task.wait(1)
        end)
    end)
end)()


coroutine.wrap(function()
    BtnMessage.MouseButton1Click:Connect(function()
        local RS  = game:GetService("ReplicatedStorage")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";servermessage xd")
    end)
end)()


coroutine.wrap(function()
    BtnHint.MouseButton1Click:Connect(function()
        local RS  = game:GetService("ReplicatedStorage")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";sh team redkidd join today!")
    end)
end)()


coroutine.wrap(function()
    BtnPad.MouseButton1Click:Connect(function()
        local Players    = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local localPlayer = Players.LocalPlayer
        local character  = localPlayer.Character or localPlayer.CharacterAdded:Wait()
        local syncModule = findSyncEndpoint(localPlayer)
        local api = syncModule.SyncAPI

        local padPart
        local offsetY   = -4.5
        local currentY  = offsetY
        local ySpeed    = -0.8
        local riseTimer = 0
        local riseLimit = 1.0
        local velLimit  = 2

        local function call(t) api:Invoke(unpack(t)) end
        local function CreatePart(cf, parent)   call({"CreatePart","Normal",cf,parent}) end
        local function SetAnchor(part, anch)    call({"SyncAnchor",{{Part=part,Anchored=anch}}}) end
        local function AddMesh(part)            call({"CreateMeshes",{{Part=part}}}) end
        local function SetMesh(part, id)        call({"SyncMesh",{{Part=part,MeshId="rbxassetid://"..id}}}) end
        local function SetScale(part, sc)       call({"SyncMesh",{{Part=part,Scale=sc}}}) end
        local function SetColor(part, col)      call({"SyncColor",{{Part=part,Color=col}}}) end
        local function SetTrans(part, tr)       call({"SyncTransparency",{{Part=part,Transparency=tr}}}) end
        local function SyncRotate(part, cf)
            if not padPart or not padPart.Parent then return end
            call({"SyncRotate",{{Part=part,CFrame=cf}}})
        end

        local function spawnPad()
            local hrp = character:WaitForChild("HumanoidRootPart")
            local hum = character:WaitForChild("Humanoid")
            local spawnCF = hrp.CFrame + Vector3.new(0, offsetY, 0)
            CreatePart(spawnCF, workspace)
            for _, v in ipairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") and (v.Position - spawnCF.Position).Magnitude < 0.1 then
                    padPart = v
                    padPart.Name = "Floating"
                    SetAnchor(padPart, true)
                    AddMesh(padPart)
                    SetMesh(padPart, "9095618661")
                    SetScale(padPart, Vector3.new(5, 0.5, 5))
                    SetColor(padPart, Color3.fromRGB(128, 0, 128))
                    SetTrans(padPart, 0.1)

                    RunService.Heartbeat:Connect(function(dt)
                        if not padPart or not padPart.Parent or not hrp or not hum then return end
                        local inAir = hum.FloorMaterial == Enum.Material.Air
                        local slow  = hrp.Velocity.Magnitude < velLimit
                        if inAir and slow then
                            riseTimer = riseTimer + dt
                            if riseTimer >= riseLimit then
                                riseTimer = 0
                                currentY  = currentY + ySpeed
                            end
                        else
                            riseTimer = 0
                            currentY  = offsetY
                        end
                        local targetCF = hrp.CFrame * CFrame.new(0, currentY, 0)
                        SyncRotate(padPart, targetCF)
                        padPart.CFrame = targetCF
                    end)
                    break
                end
            end
        end

        spawnPad()
    end)
end)()


coroutine.wrap(function()
    BtnRC7Cloud.MouseButton1Click:Connect(function()
        local Players    = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local localPlayer = Players.LocalPlayer
        local character  = localPlayer.Character or localPlayer.CharacterAdded:Wait()
        local syncModule = findSyncEndpoint(localPlayer)
        local endpoint   = syncModule.SyncAPI.ServerEndpoint

        local function call(t) endpoint:InvokeServer(unpack(t)) end
        local function CreatePart(cf, parent)   call({"CreatePart","Normal",cf,parent}) end
        local function SetAnchor(anch, part)    call({"SyncAnchor",{{Part=part,Anchored=anch}}}) end
        local function SetCollision(part, val)  call({"SyncCollision",{{Part=part,CanCollide=val}}}) end
        local function Resize(part, sz, cf)     call({"SyncResize",{{Part=part,Size=sz,CFrame=cf}}}) end
        local function MovePart(part, cf)       call({"SyncMove",{{Part=part,CFrame=cf}}}) end
        local function AddMesh(part)            call({"CreateMeshes",{{Part=part}}}) end
        local function SetMesh(part, id)        call({"SyncMesh",{{Part=part,MeshId="rbxassetid://"..id}}}) end
        local function MeshResize(part, sc)     call({"SyncMesh",{{Part=part,Scale=sc}}}) end
        local function SetColor(part, col)      call({"SyncColor",{{Part=part,Color=col,UnionColoring=false}}}) end
        local function SpawnDecal(part, face)   call({"CreateTextures",{{Part=part,Face=face,TextureType="Decal"}}}) end
        local function AddDecal(part, id, face) call({"SyncTexture",{{Part=part,Face=face,TextureType="Decal",Texture="rbxassetid://"..id}}}) end
        local function DestroyPart(part)        call({"Remove",{part}}) end

        local cloudPart
        local function spawnCloud()
            local head = character:WaitForChild("Head")
            local spawnCF = head.CFrame + Vector3.new(0, 6, 0)
            CreatePart(spawnCF, workspace)
            task.wait(0.15)
            for _, v in workspace:GetChildren() do
                if v:IsA("BasePart") and (v.Position - spawnCF.Position).Magnitude < 1 then
                    cloudPart = v
                    SetAnchor(true, v)
                    SetCollision(v, false)
                    SetColor(v, BrickColor.new(255).Color)
                    AddMesh(v)
                    SetMesh(v, "111820358")
                    MeshResize(v, Vector3.new(8, 8, 8))
                    break
                end
            end
        end

        spawnCloud()

        RunService.RenderStepped:Connect(function()
            if cloudPart and character:FindFirstChild("Head") then
                MovePart(cloudPart, character.Head.CFrame + Vector3.new(0, 6, 0))
            end
        end)

        local raining = {}
        task.spawn(function()
            while task.wait(0.05) do
                if not cloudPart then continue end
                for i = 1, 2 do
                    local offset = Vector3.new(math.random(-1, 1), -1, math.random(-1, 1))
                    local spawnPos = cloudPart.CFrame + offset
                    CreatePart(spawnPos, workspace)
                    task.wait(0.01)
                    for _, v in workspace:GetChildren() do
                        if v:IsA("BasePart") and (v.Position - spawnPos.Position).Magnitude < 0.5 then
                            SetAnchor(true, v)
                            SetCollision(v, false)
                            Resize(v, Vector3.new(1.2, 1.2, 0.2), v.CFrame)
                            SpawnDecal(v, Enum.NormalId.Front);  AddDecal(v, "331959655", Enum.NormalId.Front)
                            SpawnDecal(v, Enum.NormalId.Back);   AddDecal(v, "331959655", Enum.NormalId.Back)
                            local relOffset = v.Position - cloudPart.Position
                            raining[v] = {lastPos=v.Position, timer=0}
                            task.spawn(function()
                                for step = 1, 25 do
                                    if cloudPart then
                                        MovePart(v, (cloudPart.CFrame + relOffset) - Vector3.new(0, 0.6 * step, 0))
                                    end
                                    task.wait(0.03)
                                end
                                DestroyPart(v)
                                raining[v] = nil
                            end)
                            break
                        end
                    end
                end
            end
        end)

        RunService.RenderStepped:Connect(function(dt)
            for part, data in pairs(raining) do
                if part and part.Parent then
                    if (part.Position - data.lastPos).Magnitude < 0.01 then
                        data.timer = data.timer + dt
                        if data.timer >= 0.9 then
                            DestroyPart(part)
                            raining[part] = nil
                        end
                    else
                        data.timer = 0
                        data.lastPos = part.Position
                    end
                else
                    raining[part] = nil
                end
            end
        end)
    end)
end)()


coroutine.wrap(function()
    BtnFFGod.MouseButton1Click:Connect(function()
        local RS  = game:GetService("ReplicatedStorage")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";ff ;god")
    end)
end)()


coroutine.wrap(function()
    BtnChickenArms.MouseButton1Click:Connect(function()
        local RunService  = game:GetService("RunService")
        local Players     = game:GetService("Players")
        local localPlayer = Players.LocalPlayer
        local character   = localPlayer.Character or localPlayer.CharacterAdded:Wait()
        local hum         = character:WaitForChild("Humanoid")
        local torso       = character:WaitForChild("Torso")

        local tool = character:FindFirstChildOfClass("Tool")
        if not tool then
            for _, v in localPlayer.Backpack:GetChildren() do
                if v:IsA("Tool") then tool = v; break end
            end
        end
        if tool then
            hum:EquipTool(tool)
            task.delay(0.01, function() hum:UnequipTools() end)
        end

        local toolEndpoint = tool and tool:FindFirstChild("SyncAPI") and tool.SyncAPI:FindFirstChild("ServerEndpoint")
        local leftArm  = character:WaitForChild("Left Arm")
        local rightArm = character:WaitForChild("Right Arm")

        local restAngle = Vector3.new(0, 0, math.rad(-90))
        local walkAngle = Vector3.new(0, 0, math.rad(30))
        local speed     = 25
        local leftCF, rightCF = leftArm.CFrame, rightArm.CFrame

        RunService.RenderStepped:Connect(function(dt)
            if not leftArm or not rightArm then return end
            local t = tick()
            local sx = math.sin(t * speed) * walkAngle.X
            local sy = math.sin(t * speed * 0.8) * walkAngle.Y
            local sz = math.sin(t * speed * 0.6) * walkAngle.Z

            if hum.MoveDirection.Magnitude == 0 then
                leftCF  = torso.CFrame * CFrame.new(-1.5, 0.5, 0) * CFrame.Angles(restAngle.X, restAngle.Y, restAngle.Z)
                rightCF = torso.CFrame * CFrame.new(1.9, 0.5, 0)  * CFrame.Angles(-restAngle.X, -restAngle.Y, -restAngle.Z)
            else
                leftCF  = torso.CFrame * CFrame.new(-1.9, 0.5, 0) * CFrame.Angles(sx, sy, restAngle.Z + sz)
                rightCF = torso.CFrame * CFrame.new(1.9, 0.5, 0)  * CFrame.Angles(-sx, -sy, -restAngle.Z - sz)
            end
            leftArm.CFrame  = leftCF
            rightArm.CFrame = rightCF
        end)

        if toolEndpoint then
            spawn(function()
                while true do
                    if leftArm and rightArm then
                        toolEndpoint:InvokeServer("SyncMove", {{Part=leftArm,  CFrame=leftArm.CFrame}})
                        toolEndpoint:InvokeServer("SyncMove", {{Part=rightArm, CFrame=rightArm.CFrame}})
                    end
                    task.wait()
                end
            end)
        end
    end)
end)()


-- ===================== THEME BUTTON (music) =====================
coroutine.wrap(function()
    BtnTheme.MouseButton1Click:Connect(function()
        local RS  = game:GetService("ReplicatedStorage")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";music 133370559242975 ;volume 10 ;pitch 0.11")
    end)
end)()


coroutine.wrap(function()
    BtnTheme2.MouseButton1Click:Connect(function()
        local RS  = game:GetService("ReplicatedStorage")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";music 129264134829339 ;volume 10 ;pitch 0.14")
    end)
end)()


coroutine.wrap(function()
    BtnBillboard.MouseButton1Click:Connect(function()
        local RS  = game:GetService("ReplicatedStorage")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";titler me REDKIDD95")
    end)
end)()


coroutine.wrap(function()
    BtnBtools.MouseButton1Click:Connect(function()
        local RS  = game:GetService("ReplicatedStorage")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";btools")
    end)
end)()


coroutine.wrap(function()
    BtnRC7Edited.MouseButton1Click:Connect(function()
        local Players    = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local localPlayer = Players.LocalPlayer
        local character  = localPlayer.Character or localPlayer.CharacterAdded:Wait()
        local syncModule = findSyncEndpoint(localPlayer)
        local endpoint   = syncModule.SyncAPI.ServerEndpoint

        local function call(t) endpoint:InvokeServer(unpack(t)) end
        local function CreatePart(cf, parent)   call({"CreatePart","Normal",cf,parent}) end
        local function SetAnchor(anch, part)    call({"SyncAnchor",{{Part=part,Anchored=anch}}}) end
        local function SetCollision(part, val)  call({"SyncCollision",{{Part=part,CanCollide=val}}}) end
        local function Resize(part, sz, cf)     call({"SyncResize",{{Part=part,Size=sz,CFrame=cf}}}) end
        local function MovePart(part, cf)       call({"SyncMove",{{Part=part,CFrame=cf}}}) end
        local function AddMesh(part)            call({"CreateMeshes",{{Part=part}}}) end
        local function SetMesh(part, id)        call({"SyncMesh",{{Part=part,MeshId="rbxassetid://"..id}}}) end
        local function MeshResize(part, sc)     call({"SyncMesh",{{Part=part,Scale=sc}}}) end
        local function SetColor(part, col)      call({"SyncColor",{{Part=part,Color=col,UnionColoring=false}}}) end
        local function SpawnDecal(part, face)   call({"CreateTextures",{{Part=part,Face=face,TextureType="Decal"}}}) end
        local function AddDecal(part, id, face) call({"SyncTexture",{{Part=part,Face=face,TextureType="Decal",Texture="rbxassetid://"..id}}}) end
        local function DestroyPart(part)        call({"Remove",{part}}) end

        local cloudPart
        local function spawnCloud()
            local head    = character:WaitForChild("Head")
            local spawnCF = head.CFrame + Vector3.new(0, 6, 0)
            CreatePart(spawnCF, workspace)
            task.wait(0.15)
            for _, v in workspace:GetChildren() do
                if v:IsA("BasePart") and (v.Position - spawnCF.Position).Magnitude < 1 then
                    cloudPart = v
                    SetAnchor(true, v)
                    SetCollision(v, false)
                    SetColor(v, BrickColor.new(255).Color)
                    AddMesh(v)
                    SetMesh(v, "111820358")
                    MeshResize(v, Vector3.new(8, 8, 8))
                    break
                end
            end
        end

        spawnCloud()

        RunService.RenderStepped:Connect(function()
            if cloudPart and character:FindFirstChild("Head") then
                MovePart(cloudPart, character.Head.CFrame + Vector3.new(0, 6, 0))
            end
        end)

        local raining = {}
        task.spawn(function()
            while task.wait(0.05) do
                if not cloudPart then continue end
                for i = 1, 2 do
                    local offset   = Vector3.new(math.random(-1, 1), -1, math.random(-1, 1))
                    local spawnPos = cloudPart.CFrame + offset
                    CreatePart(spawnPos, workspace)
                    task.wait(0.01)
                    for _, v in workspace:GetChildren() do
                        if v:IsA("BasePart") and (v.Position - spawnPos.Position).Magnitude < 0.5 then
                            SetAnchor(true, v)
                            SetCollision(v, false)
                            Resize(v, Vector3.new(1.2, 1.2, 0.2), v.CFrame)
                            SpawnDecal(v, Enum.NormalId.Front); AddDecal(v, "82069439184901", Enum.NormalId.Front)
                            SpawnDecal(v, Enum.NormalId.Back);  AddDecal(v, "82069439184901", Enum.NormalId.Back)
                            local relOffset = v.Position - cloudPart.Position
                            raining[v] = {lastPos=v.Position, timer=0}
                            task.spawn(function()
                                for step = 1, 25 do
                                    if cloudPart then
                                        MovePart(v, (cloudPart.CFrame + relOffset) - Vector3.new(0, 0.6 * step, 0))
                                    end
                                    task.wait(0.03)
                                end
                                DestroyPart(v)
                                raining[v] = nil
                            end)
                            break
                        end
                    end
                end
            end
        end)

        RunService.RenderStepped:Connect(function(dt)
            for part, data in pairs(raining) do
                if part and part.Parent then
                    if (part.Position - data.lastPos).Magnitude < 0.01 then
                        data.timer = data.timer + dt
                        if data.timer >= 0.9 then DestroyPart(part); raining[part] = nil end
                    else
                        data.timer = 0; data.lastPos = part.Position
                    end
                else
                    raining[part] = nil
                end
            end
        end)
    end)
end)()


coroutine.wrap(function()
    -- Loads external script from pastebin
    BtnRedguiF3x.MouseButton1Click:Connect(function()
        loadstring(game:HttpGet("https://pastebin.com/raw/SFTcZ7Nu"))()
    end)
end)()


coroutine.wrap(function()
    BtnToadroast.MouseButton1Click:Connect(function()
        local localPlayer = game.Players.LocalPlayer
        local character   = localPlayer.Character or localPlayer.CharacterAdded:Wait()
        local syncModule  = findSyncEndpoint(localPlayer)
        local endpoint    = syncModule.SyncAPI.ServerEndpoint

        local function call(t) endpoint:InvokeServer(unpack(t)) end
        local function CreatePart(cf, parent)     call({"CreatePart","Normal",cf,parent}) end
        local function AddMesh(part)              call({"CreateMeshes",{{Part=part}}}) end
        local function SetMesh(part, id)          call({"SyncMesh",{{Part=part,MeshId="rbxassetid://"..id}}}) end
        local function SetTexture(part, id)       call({"SyncMesh",{{Part=part,TextureId="rbxassetid://"..id}}}) end
        local function SetScale(part, sc)         call({"SyncMesh",{{Part=part,Scale=sc}}}) end
        local function SetAnchor(anch, part)      call({"SyncAnchor",{{Part=part,Anchored=anch}}}) end
        local function SetCollision(part, val)    call({"SyncCollision",{{Part=part,CanCollide=val}}}) end
        local function SetName(part, name)        call({"SetName",{part},name}) end
        local function SetLocked(part, val)       call({"SetLocked",{part},val}) end

        coroutine.wrap(function()
            while true do
                task.wait(0.3)
                if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid")
                    and localPlayer.Character.Humanoid.Health > 0 then
                    local hrpCF = localPlayer.Character.HumanoidRootPart.CFrame
                    local bx, bz = hrpCF.X, hrpCF.Z
                    local rx = math.random(-600, 600) + bx
                    local rz = math.random(-600, 600) + bz
                    local ry = hrpCF.Y + math.random(2000, 2048)
                    spawn(function()
                        CreatePart(CFrame.new(math.floor(rx), ry, math.floor(rz)), workspace)
                        for _, v in workspace:GetDescendants() do
                            if v:IsA("BasePart") and v.Position.X == math.floor(rx) and v.Position.Z == math.floor(rz) then
                                SetName(v, "GET TOADROASTED YOU IDIOT HAHAHAHA")
                                v.Orientation = Vector3.new(math.random(0, 360), math.random(0, 360), math.random(0, 360))
                                SetAnchor(false, v)
                                AddMesh(v)
                                SetMesh(v, "1009824073")
                                SetTexture(v, "1009824086")
                                SetScale(v, Vector3.new(5, 5, 5))
                                SetCollision(v, false)
                            end
                        end
                    end)
                else
                    task.wait(1)
                end
            end
        end)()

        local hrp2 = character:WaitForChild("HumanoidRootPart")
        local spawnCF = CFrame.new(hrp2.Position + Vector3.new(0, 10, 0))
        CreatePart(spawnCF, workspace)
        for _, v in workspace:GetDescendants() do
            if v:IsA("BasePart") and math.floor(v.Position.Y) == math.floor(hrp2.Position.Y + 10) then
                SetName(v, "SkyboxToadRoast")
                SetAnchor(true, v)
                AddMesh(v)
                SetMesh(v, "111891702759441")
                SetTexture(v, "201208408")
                SetScale(v, Vector3.new(8000, 8000, 8000))
            end
        end
    end)
end)()


coroutine.wrap(function()
    BtnWalkspeed.MouseButton1Click:Connect(function()
        local RS  = game:GetService("ReplicatedStorage")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";speed me 200")
    end)
end)()


coroutine.wrap(function()
    local RS  = game:GetService("ReplicatedStorage")
    local hd  = RS:WaitForChild("HDAdminHDClient")
    local cmd = hd:WaitForChild("Signals"):WaitForChild("RequestCommandSilent")

    BtnSparklesFire.MouseButton1Click:Connect(function()
        cmd:InvokeServer(";sparkles all ;fire all")
    end)
end)()


coroutine.wrap(function()
    BtnFireAllButF3x.MouseButton1Click:Connect(function()
        local localPlayer = game.Players.LocalPlayer
        local character   = localPlayer.Character
        local syncModule  = findSyncEndpoint(localPlayer)
        if not syncModule then return end

        local endpoint = syncModule.SyncAPI.ServerEndpoint
        local function call(t) endpoint:InvokeServer(unpack(t)) end
        local function SetLocked(part, val)  call({"SetLocked",{part},val}) end
        local function AddFire(part)         call({"CreateDecorations",{{Part=part,DecorationType="Fire"}}}) end

        for _, v in game.Workspace:GetDescendants() do
            spawn(function()
                SetLocked(v, false)
                AddFire(v)
            end)
        end
    end)
end)()


coroutine.wrap(function()
    BtnDuckify.MouseButton1Click:Connect(function()
        local localPlayer = game.Players.LocalPlayer
        local syncModule  = findSyncEndpoint(localPlayer)
        local endpoint    = syncModule.SyncAPI.ServerEndpoint

        local function call(t) endpoint:InvokeServer(unpack(t)) end
        local function SetCollision(part, val)  call({"SyncCollision",{{Part=part,CanCollide=val}}}) end
        local function SetAnchor(anch, part)    call({"SyncAnchor",{{Part=part,Anchored=anch}}}) end
        local function CreatePart(cf, parent)   call({"CreatePart","Normal",cf,parent}) end
        local function SetName(part, name)      call({"SetName",{part},name}) end
        local function SetLocked(part, val)     call({"SetLocked",{part},val}) end
        local function SetTrans(part, tr)       call({"SyncMaterial",{{Part=part,Transparency=tr}}}) end
        local function AddMesh(part)            call({"CreateMeshes",{{Part=part}}}) end
        local function Weld(a, b, parent)       call({"CreateWelds",{a,b},parent}) end
        local function MeshResize(part, sc)     call({"SyncMesh",{{Part=part,Scale=sc}}}) end
        local function SetMesh(part, id)        call({"SyncMesh",{{Part=part,MeshId="rbxassetid://"..id}}}) end
        local function SetTexture(part, id)     call({"SyncMesh",{{Part=part,TextureId="rbxassetid://"..id}}}) end

        local function Duckify(player)
            for _, v in player.Character:GetDescendants() do
                if v:IsA("BasePart") then
                    pcall(function()
                        SetLocked(v, false)
                        SetTrans(v, 1)
                    end)
                end
            end
            local char = player.Character
            spawn(function()
                SetAnchor(true, char.HumanoidRootPart)
                CreatePart(char.HumanoidRootPart.CFrame, char)
                SetCollision(char.Part, false)
                SetName(char.Part, "Duck")
            end)
            repeat wait() until char:FindFirstChild("Duck")
            spawn(function()
                SetLocked(char.Duck, false)
                SetLocked(char.HumanoidRootPart, false)
                Weld(char.Duck, char.HumanoidRootPart, char.Duck)
                SetAnchor(false, char.Duck)
            end)
            repeat wait() until char.Duck:FindFirstChild("Mesh")
            MeshResize(char.Duck, Vector3.new(8, 8, 8))
            SetMesh(char.Duck, "10749878672")
            SetTexture(char.Duck, "10749878886")
            SetAnchor(false, char.HumanoidRootPart)
        end

        for _, player in game.Players:GetPlayers() do
            Duckify(player)
        end
    end)
end)()


coroutine.wrap(function()
    local RS  = game:GetService("ReplicatedStorage")
    local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent

    BtnTransparent.MouseButton1Click:Connect(function()
        cmd:InvokeServer(";Transparency")
    end)
end)()


coroutine.wrap(function()
    BtnKillOthers.MouseButton1Click:Connect(function()
        local RS  = game:GetService("ReplicatedStorage")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";kill others")
    end)
end)()


coroutine.wrap(function()
    BtnLiftOff.MouseButton1Click:Connect(function()
        local RS  = game:GetService("ReplicatedStorage")
        local cmd = RS:WaitForChild("HDAdminHDClient").Signals.RequestCommandSilent
        cmd:InvokeServer(";music 94284750410104 ;pitch 0.245 ;volume 1000")
    end)
end)()


coroutine.wrap(function()
    BtnK00pGui.MouseButton1Click:Connect(function()
        -- password is k00pguif3x
        loadstring(game:HttpGet("https://pastebin.com/raw/jQn63DvF"))()
    end)
end)()


coroutine.wrap(function()
    local UserInputService = game:GetService("UserInputService")
    local RunService       = game:GetService("RunService")

    local dragging      = false
    local mouseStartPos
    local frameStartPos
    local targetPos
    local smoothFactor  = 8

    local function Lerp(a, b, t) return a + (b - a) * t end

    local function Update(dt)
        if not frameStartPos then return end
        if not dragging and targetPos then
            Frame.Position = UDim2.new(
                frameStartPos.X.Scale,
                Lerp(Frame.Position.X.Offset, targetPos.X.Offset, dt * smoothFactor),
                frameStartPos.Y.Scale,
                Lerp(Frame.Position.Y.Offset, targetPos.Y.Offset, dt * smoothFactor)
            )
            return
        end
        local delta = mouseStartPos - UserInputService:GetMouseLocation()
        local newX = frameStartPos.X.Offset - delta.X
        local newY = frameStartPos.Y.Offset - delta.Y
        targetPos = UDim2.new(frameStartPos.X.Scale, newX, frameStartPos.Y.Scale, newY)
        Frame.Position = UDim2.new(
            frameStartPos.X.Scale,
            Lerp(Frame.Position.X.Offset, newX, dt * smoothFactor),
            frameStartPos.Y.Scale,
            Lerp(Frame.Position.Y.Offset, newY, dt * smoothFactor)
        )
    end

    Frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or
           input.UserInputType == Enum.UserInputType.Touch then
            dragging      = true
            frameStartPos = Frame.Position
            mouseStartPos = UserInputService:GetMouseLocation()
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    RunService.Heartbeat:Connect(Update)
end)()
