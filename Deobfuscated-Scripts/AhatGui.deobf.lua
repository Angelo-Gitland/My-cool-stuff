game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "NOTICE";
Text = "Script Currently Offline :(";
Icon = "rbxassetid://1764960410";
Duration = 5;
})


--[[
local folderName = "ExecutorChecker"
local fileName = "ExecutorChecker/check.txt"
local content = "just checking"

if not isfolder(folderName) then
makefolder(folderName)
end
writefile(fileName, content)

task.wait(0.5)

if isfile(fileName) then

game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "Oh, Hello!";
Text = "Thanks for using this script, have fun!!!! :D";
Icon = "rbxassetid://113019544161180";
Duration = 5;
})
wait(0.5)
game:GetService("StarterGui"):SetCore("SendNotification", {
Title = "WARNING";
Text = "The script is slightly unstable, but still works.";
Icon = "rbxassetid://1764960410";
Duration = 5;
})

delfile(fileName)
if isfolder(folderName) then
delfolder(folderName)
end
else

while true do
task.wait()
end
end

local Player = game.Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local GuiA = Instance.new("ScreenGui")
GuiA.Name = "AhatGui"
GuiA.ResetOnSpawn = false
GuiA.Parent = PlayerGui
local Templates = {}
local MultiTemplates = {}
local function CreateGui(props)
if props.CloneMulti then
local multiTemplate = MultiTemplates[props.CloneMulti]
if not multiTemplate then
warn("Multi-template '" .. props.CloneMulti .. "' does not exist!")
return nil
end
local clonedGuis = {}
local clonedParentMap = {}
for i, templateData in ipairs(multiTemplate) do
local clonedGui = templateData.gui:Clone()
if props.Parent then
if i == 1 then
clonedGui.Parent = props.Parent
else
local originalParent = templateData.parent
local foundParent = false
for j = 1, i - 1 do
if multiTemplate[j].gui == originalParent then
clonedGui.Parent = clonedGuis[j]
foundParent = true
break
end
end
if not foundParent then
clonedGui.Parent = props.Parent
end
end
else
local originalParent = templateData.parent
local foundParent = false
for j = 1, i - 1 do
if multiTemplate[j].gui == originalParent then
clonedGui.Parent = clonedGuis[j]
foundParent = true
break
end
end
if not foundParent then
clonedGui.Parent = originalParent
end
end
if props.PosOffset and i == 1 then
clonedGui.Position = clonedGui.Position + UDim2.new(0, props.PosOffset[1], 0, props.PosOffset[2])
end
if props.Overrides and props.Overrides[i] then
local override = props.Overrides[i]
if override.Name then clonedGui.Name = override.Name end
if override.Pos then clonedGui.Position = UDim2.new(0, override.Pos[1], 0, override.Pos[2]) end
if override.Size then clonedGui.Size = UDim2.new(0, override.Size[1], 0, override.Size[2]) end
if override.BackgroundColor then clonedGui.BackgroundColor3 = Color3.fromRGB(unpack(override.BackgroundColor)) end
if override.BackgroundTransparency ~= nil then clonedGui.BackgroundTransparency = override.BackgroundTransparency end
if override.ZIndex then clonedGui.ZIndex = override.ZIndex end
if override.Text ~= nil then
if clonedGui:IsA("TextBox") or clonedGui:IsA("TextButton") or clonedGui:IsA("TextLabel") then
clonedGui.Text = override.Text
else
local textLabel = clonedGui:FindFirstChildWhichIsA("TextLabel", true)
if textLabel then textLabel.Text = override.Text end
end
end
if override.TextSize then
if clonedGui:IsA("TextBox") or clonedGui:IsA("TextButton") or clonedGui:IsA("TextLabel") then
clonedGui.TextSize = override.TextSize
else
local textLabel = clonedGui:FindFirstChildWhichIsA("TextLabel", true)
if textLabel then textLabel.TextSize = override.TextSize end
end
end
if override.TextColor then
if clonedGui:IsA("TextBox") or clonedGui:IsA("TextButton") or clonedGui:IsA("TextLabel") then
clonedGui.TextColor3 = Color3.fromRGB(unpack(override.TextColor))
else
local textLabel = clonedGui:FindFirstChildWhichIsA("TextLabel", true)
if textLabel then textLabel.TextColor3 = Color3.fromRGB(unpack(override.TextColor)) end
end
end
end
table.insert(clonedGuis, clonedGui)
end
return clonedGuis
end
if props.Clone then
local template = Templates[props.Clone]
if not template then
warn("Template '" .. props.Clone .. "' does not exist!")
return nil
end
local clonedGui = template:Clone()
if not props.Parent then
clonedGui.Parent = Templates[props.Clone .. "_Parent"]
else
clonedGui.Parent = props.Parent
end
if props.Name then clonedGui.Name = props.Name end
if props.Pos then clonedGui.Position = UDim2.new(0, props.Pos[1], 0, props.Pos[2]) end
if props.Size then clonedGui.Size = UDim2.new(0, props.Size[1], 0, props.Size[2]) end
if props.BackgroundColor then clonedGui.BackgroundColor3 = Color3.fromRGB(unpack(props.BackgroundColor)) end
if props.BackgroundTransparency ~= nil then clonedGui.BackgroundTransparency = props.BackgroundTransparency end
if props.ZIndex then clonedGui.ZIndex = props.ZIndex end
if props.Text ~= nil then
if clonedGui:IsA("TextBox") or clonedGui:IsA("TextButton") or clonedGui:IsA("TextLabel") then
clonedGui.Text = props.Text
else
local textLabel = clonedGui:FindFirstChildWhichIsA("TextLabel", true)
if textLabel then textLabel.Text = props.Text end
end
end
if props.TextSize then
if clonedGui:IsA("TextBox") or clonedGui:IsA("TextButton") or clonedGui:IsA("TextLabel") then
clonedGui.TextSize = props.TextSize
else
local textLabel = clonedGui:FindFirstChildWhichIsA("TextLabel", true)
if textLabel then textLabel.TextSize = props.TextSize end
end
end
if props.TextColor then
if clonedGui:IsA("TextBox") or clonedGui:IsA("TextButton") or clonedGui:IsA("TextLabel") then
clonedGui.TextColor3 = Color3.fromRGB(unpack(props.TextColor))
else
local textLabel = clonedGui:FindFirstChildWhichIsA("TextLabel", true)
if textLabel then textLabel.TextColor3 = Color3.fromRGB(unpack(props.TextColor)) end
end
end
if props.Font then
if clonedGui:IsA("TextBox") or clonedGui:IsA("TextButton") or clonedGui:IsA("TextLabel") then
clonedGui.Font = props.Font
else
local textLabel = clonedGui:FindFirstChildWhichIsA("TextLabel", true)
if textLabel then textLabel.Font = props.Font end
end
end
return clonedGui
end
local player = game.Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
local rootGui
if props.ScreenGui then
rootGui = props.ScreenGui
else
rootGui = Instance.new("ScreenGui")
rootGui.Name = props.ScreenGuiName or "CustomGui"
rootGui.ResetOnSpawn = false
rootGui.Parent = PlayerGui
end
local guiType = props.Type or "Frame"
local gui = Instance.new(guiType)
gui.Name = props.Name or guiType
gui.Size = UDim2.new(0, props.Size[1], 0, props.Size[2])
gui.Position = UDim2.new(0, props.Pos and props.Pos[1] or 0, 0, props.Pos and props.Pos[2] or 0)
gui.BackgroundColor3 = Color3.fromRGB(unpack(props.BackgroundColor or {255, 255, 255}))
gui.BackgroundTransparency = props.BackgroundTransparency or 0
gui.BorderSizePixel = 0
gui.ZIndex = props.ZIndex or 1
if not props.Template and not props.MultiTemplate then
gui.Parent = props.Parent or rootGui
end
if props.UICorner then
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, props.CircularCorners or 25)
corner.Parent = gui
end
if props.Outline then
local stroke = Instance.new("UIStroke")
stroke.Thickness = props.OutlineSize or 2
stroke.Color = Color3.fromRGB(unpack(props.OutlineColor or {255, 255, 255}))
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
stroke.Parent = gui
stroke.ZIndex = gui.ZIndex
end
if props.Gradient and props.GradientColors then
local grad = Instance.new("UIGradient")
local colors = {}
local n = #props.GradientColors
for i, col in ipairs(props.GradientColors) do
local pos = (i - 1) / math.max(n - 1, 1)
table.insert(colors, ColorSequenceKeypoint.new(pos, Color3.fromRGB(unpack(col))))
end
grad.Color = ColorSequence.new(colors)
grad.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(1, props.GradientIntensity or 0)
})
local rotations = {up = 270, down = 90, left = 180, right = 0}
grad.Rotation = rotations[(props.GradientSide and string.lower(props.GradientSide)) or "down"] or 90
grad.Parent = gui
end
if props.Texture then
local tex = Instance.new("ImageLabel")
tex.BackgroundTransparency = 1
tex.Size = UDim2.new(1, 0, 1, 0)
tex.Position = UDim2.new(0, 0, 0, 0)
tex.Image = "rbxassetid://" .. props.Texture
tex.ScaleType = Enum.ScaleType.Tile
tex.TileSize = UDim2.new(0, props.TextureSize and props.TextureSize[1] or 100, 0, props.TextureSize and props.TextureSize[2] or 100)
tex.ImageTransparency = props.TextureTransparency or 0
tex.ImageColor3 = props.TextureColor and Color3.fromRGB(unpack(props.TextureColor)) or Color3.new(1, 1, 1)
if props.UICorner then
local texCorner = Instance.new("UICorner")
texCorner.CornerRadius = UDim.new(0, props.CircularCorners or 25)
texCorner.Parent = tex
end
tex.Parent = gui
tex.ZIndex = gui.ZIndex + 1
gui:GetPropertyChangedSignal("ZIndex"):Connect(function()
tex.ZIndex = gui.ZIndex + 1
end)
end
if props.Image and props.ImageId then
gui.ClipsDescendants = false
local img = Instance.new("ImageLabel")
img.Name = "ImageObject"
img.BackgroundTransparency = 1
img.Visible = true
img.Size = UDim2.new(0, (props.ImageSize and props.ImageSize[1]) or 50, 0, (props.ImageSize and props.ImageSize[2]) or 50)
img.Position = UDim2.new(0, (props.ImageOffset and props.ImageOffset[1]) or 0, 0, (props.ImageOffset and props.ImageOffset[2]) or 0)
img.Image = "rbxassetid://" .. tostring(props.ImageId)
img.ImageTransparency = props.ImageTransparency or 0
img.ImageColor3 = Color3.new(1, 1, 1)
img.AnchorPoint = Vector2.new(0.5, 0.5)
img.Position = img.Position + UDim2.fromOffset(img.Size.X.Offset / 2, img.Size.Y.Offset / 2)
img.Rotation = props.ImageRotation or 0
img.ScaleType = Enum.ScaleType.Stretch
if props.UICorner then
local imgCorner = Instance.new("UICorner")
imgCorner.CornerRadius = UDim.new(0, props.CircularCorners or 25)
imgCorner.Parent = img
end
img.ZIndex = gui.ZIndex + 5
img.Parent = gui
gui:GetPropertyChangedSignal("ZIndex"):Connect(function()
img.ZIndex = gui.ZIndex + 5
end)
end
if props.Text or (gui:IsA("TextButton") or gui:IsA("TextBox") or gui:IsA("TextLabel")) then
if gui:IsA("TextButton") or gui:IsA("TextBox") or gui:IsA("TextLabel") then
if props.Text then
gui.Text = props.Text
else
gui.Text = ""
end
if gui:IsA("TextBox") then
gui.ClearTextOnFocus = false
if props.CTOF ~= nil then
gui.ClearTextOnFocus = props.CTOF
elseif props.TextBoxStay ~= nil then
gui.ClearTextOnFocus = not props.TextBoxStay
end
end
if props.TextWrapped ~= nil then
gui.TextWrapped = props.TextWrapped
end
gui.Font = props.Font or Enum.Font.Arcade
gui.TextSize = props.TextSize or 15
gui.TextColor3 = Color3.fromRGB(unpack(props.TextColor or {255, 255, 255}))
gui.TextTransparency = props.TextTransparency or 0
local horiz = props.TextSideHoriz and string.lower(props.TextSideHoriz) or "center"
local vert = props.TextSideVert and string.lower(props.TextSideVert) or "center"
gui.TextXAlignment = (horiz == "left" and Enum.TextXAlignment.Left) or (horiz == "right" and Enum.TextXAlignment.Right) or Enum.TextXAlignment.Center
gui.TextYAlignment = (vert == "top" and Enum.TextYAlignment.Top) or (vert == "bottom" and Enum.TextYAlignment.Bottom) or Enum.TextYAlignment.Center
if props.TextOutlineThickness and props.TextOutlineThickness > 0 then
local stroke = Instance.new("UIStroke")
stroke.Thickness = props.TextOutlineThickness
stroke.Color = Color3.fromRGB(unpack(props.TextOutlineColor or {0, 0, 0}))
stroke.Transparency = props.TextOutlineTransparency or 0
stroke.Parent = gui
end
if props.TextGradient and props.TextGradientColors then
local grad = Instance.new("UIGradient")
local colors = {}
local n = #props.TextGradientColors
for i, col in ipairs(props.TextGradientColors) do
local pos = (i - 1) / math.max(n - 1, 1)
table.insert(colors, ColorSequenceKeypoint.new(pos, Color3.fromRGB(unpack(col))))
end
grad.Color = ColorSequence.new(colors)
grad.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, props.TextGradientIntensity or 0)})
local rotations = {up = 270, down = 90, left = 180, right = 0}
grad.Rotation = rotations[(props.TextGradientSize and string.lower(props.TextGradientSize)) or "down"] or 90
grad.Parent = gui
end
elseif props.Text then
local textObject = Instance.new("TextLabel")
textObject.Size = UDim2.new(1, 0, 1, 0)
textObject.Position = UDim2.new(0, 0, 0, 0)
textObject.BackgroundTransparency = 1
textObject.Text = props.Text
textObject.Font = props.Font or Enum.Font.Arcade
textObject.TextSize = props.TextSize or 15
textObject.TextColor3 = Color3.fromRGB(unpack(props.TextColor or {255, 255, 255}))
textObject.TextTransparency = props.TextTransparency or 0
textObject.ZIndex = props.TextZIndex or gui.ZIndex
local horiz = props.TextSideHoriz and string.lower(props.TextSideHoriz) or "center"
local vert = props.TextSideVert and string.lower(props.TextSideVert) or "center"
textObject.TextXAlignment = (horiz == "left" and Enum.TextXAlignment.Left) or (horiz == "right" and Enum.TextXAlignment.Right) or Enum.TextXAlignment.Center
textObject.TextYAlignment = (vert == "top" and Enum.TextYAlignment.Top) or (vert == "bottom" and Enum.TextYAlignment.Bottom) or Enum.TextYAlignment.Center
textObject.Parent = gui
if props.TextOffset then
textObject.Position = UDim2.new(0, props.TextOffset[1], 0, props.TextOffset[2])
end
if props.TextOutlineThickness and props.TextOutlineThickness > 0 then
local stroke = Instance.new("UIStroke")
stroke.Thickness = props.TextOutlineThickness
stroke.Color = Color3.fromRGB(unpack(props.TextOutlineColor or {0, 0, 0}))
stroke.Transparency = props.TextOutlineTransparency or 0
stroke.Parent = textObject
end
if props.TextGradient and props.TextGradientColors then
local grad = Instance.new("UIGradient")
local colors = {}
local n = #props.TextGradientColors
for i, col in ipairs(props.TextGradientColors) do
local pos = (i - 1) / math.max(n - 1, 1)
table.insert(colors, ColorSequenceKeypoint.new(pos, Color3.fromRGB(unpack(col))))
end
grad.Color = ColorSequence.new(colors)
grad.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, props.TextGradientIntensity or 0)})
local rotations = {up = 270, down = 90, left = 180, right = 0}
grad.Rotation = rotations[(props.TextGradientSize and string.lower(props.TextGradientSize)) or "down"] or 90
grad.Parent = textObject
end
end
end
if props.Draggable then
gui.Active = true
gui.Draggable = true
end
if props.GuiScreenPlacement then
local x, y = props.GuiScreenPlacement[1], props.GuiScreenPlacement[2]
gui.AnchorPoint = Vector2.new(0.5, 0.5)
gui.Position = UDim2.new(x, 0, y, 0)
end
if props.ListLayout then
local listLayout = Instance.new("UIListLayout")
local mode = props.ListLayoutMode and string.lower(props.ListLayoutMode) or "top"
if mode == "left" or mode == "right" then
listLayout.FillDirection = Enum.FillDirection.Horizontal
else
listLayout.FillDirection = Enum.FillDirection.Vertical
end
local lining = props.ListLayoutLining and string.lower(props.ListLayoutLining) or "left"
if listLayout.FillDirection == Enum.FillDirection.Vertical then
if lining == "left" then
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
elseif lining == "center" then
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
elseif lining == "right" then
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
end
listLayout.VerticalAlignment = (mode == "top") and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom
else
if lining == "top" then
listLayout.VerticalAlignment = Enum.VerticalAlignment.Top
elseif lining == "center" then
listLayout.VerticalAlignment = Enum.VerticalAlignment.Center
elseif lining == "bottom" then
listLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
end
listLayout.HorizontalAlignment = (mode == "left") and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right
end
local padding = props.ListLayoutPadding and props.ListLayoutPadding[1] or 0
listLayout.Padding = UDim.new(0, padding)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = gui
if props.ListLayoutEdgePadding then
local edgePadding = Instance.new("UIPadding")
if listLayout.FillDirection == Enum.FillDirection.Vertical then
edgePadding.PaddingTop = UDim.new(0, props.ListLayoutEdgePadding[1] or 5)
edgePadding.PaddingBottom = UDim.new(0, props.ListLayoutEdgePadding[2] or props.ListLayoutEdgePadding[1] or 5)
edgePadding.PaddingLeft = UDim.new(0, 0)
edgePadding.PaddingRight = UDim.new(0, 0)
else
edgePadding.PaddingLeft = UDim.new(0, props.ListLayoutEdgePadding[1] or 5)
edgePadding.PaddingRight = UDim.new(0, props.ListLayoutEdgePadding[2] or props.ListLayoutEdgePadding[1] or 5)
edgePadding.PaddingTop = UDim.new(0, 0)
edgePadding.PaddingBottom = UDim.new(0, 0)
end
edgePadding.Parent = gui
end
if gui:IsA("ScrollingFrame") then
listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
if listLayout.FillDirection == Enum.FillDirection.Vertical then
gui.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y)
else
gui.CanvasSize = UDim2.new(0, listLayout.AbsoluteContentSize.X, 0, 0)
end
end)
end
end
if gui:IsA("ScrollingFrame") then
if props.ScrollingBarThickness then gui.ScrollBarThickness = props.ScrollingBarThickness end
if props.ScrollingBarColor then gui.ScrollBarImageColor3 = Color3.fromRGB(unpack(props.ScrollingBarColor)) end
if props.ScrollingBarTransparency ~= nil then gui.ScrollBarImageTransparency = props.ScrollingBarTransparency end
end
if props.GridLayout then
local gridLayout = Instance.new("UIGridLayout")
local cellX = props.GridCellSize and props.GridCellSize[1] or 50
local cellY = props.GridCellSize and props.GridCellSize[2] or 50
gridLayout.CellSize = UDim2.new(0, cellX, 0, cellY)
local padX = props.GridCellPadding and props.GridCellPadding[1] or 0
local padY = props.GridCellPadding and props.GridCellPadding[2] or padX
gridLayout.CellPadding = UDim2.new(0, padX, 0, padY)
local mode = props.GridLayoutMode and string.lower(props.GridLayoutMode) or "left"
if mode == "left" then
gridLayout.FillDirection = Enum.FillDirection.Horizontal
gridLayout.StartCorner = Enum.StartCorner.TopLeft
elseif mode == "right" then
gridLayout.FillDirection = Enum.FillDirection.Horizontal
gridLayout.StartCorner = Enum.StartCorner.TopRight
elseif mode == "top" then
gridLayout.FillDirection = Enum.FillDirection.Vertical
gridLayout.StartCorner = Enum.StartCorner.TopLeft
elseif mode == "bottom" then
gridLayout.FillDirection = Enum.FillDirection.Vertical
gridLayout.StartCorner = Enum.StartCorner.BottomLeft
end
local lining = props.GridLayoutLining and string.lower(props.GridLayoutLining) or "left"
if lining == "left" then
gridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
gridLayout.VerticalAlignment = Enum.VerticalAlignment.Top
elseif lining == "center" then
gridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
gridLayout.VerticalAlignment = Enum.VerticalAlignment.Center
elseif lining == "right" then
gridLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
gridLayout.VerticalAlignment = Enum.VerticalAlignment.Top
end
gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
gridLayout.Parent = gui
if gui:IsA("ScrollingFrame") then
gridLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
gui.CanvasSize = UDim2.new(0, gridLayout.AbsoluteContentSize.X, 0, gridLayout.AbsoluteContentSize.Y)
end)
end
end
if props.Template then
if props.Name then
Templates[props.Name] = gui
Templates[props.Name .. "_Parent"] = props.Parent
else
warn("Template must have a Name property to be stored!")
end
end
if props.MultiTemplate then
if not MultiTemplates[props.MultiTemplate] then
MultiTemplates[props.MultiTemplate] = {}
end
table.insert(MultiTemplates[props.MultiTemplate], {gui = gui, parent = props.Parent})
end
return gui
end
local TweenService = game:GetService("TweenService") local lastPositions = {} local lastRotations = {} local activeTweens = {} local activeSequences = {} local debounces = {} local function stopActiveTweens(gui) if activeSequences[gui] then task.cancel(activeSequences[gui]) activeSequences[gui] = nil end if activeTweens[gui] then for _, tween in ipairs(activeTweens[gui]) do tween:Cancel() end activeTweens[gui] = {} end end local function applyCentering(gui) if gui:GetAttribute("PopCentered") then return end local currentPos, size = gui.Position, gui.Size local newX = currentPos.X.Offset + (size.X.Offset * (0.5 - gui.AnchorPoint.X)) local newY = currentPos.Y.Offset + (size.Y.Offset * (0.5 - gui.AnchorPoint.Y)) gui.AnchorPoint = Vector2.new(0.5, 0.5) gui.Position = UDim2.new(currentPos.X.Scale, newX, currentPos.Y.Scale, newY) gui:SetAttribute("PopCentered", true) end local function getScale(gui) local scale = gui:FindFirstChild("AnimScale") or Instance.new("UIScale") scale.Name = "AnimScale" scale.Parent = gui return scale end function GuiAnimation(props) local gui = props.Gui if not gui then return end if props.HorizDirection == "Both" and props.VertDirection == "Both" then applyCentering(gui) end if not props.InSequence then lastPositions[gui] = gui.Position lastRotations[gui] = gui.Rotation end if props.Type == "Sequence" and props.Animations then stopActiveTweens(gui) local sequenceThread = task.spawn(function() gui:SetAttribute("AnimatingSequence", true) for _, anim in ipairs(props.Animations) do anim.Gui = gui anim.InSequence = true local res = GuiAnimation(anim) if res and typeof(res) == "Instance" and res:IsA("Tween") then res.Completed:Wait() else task.wait(anim.Duration == "Instant" and 0.02 or (anim.Duration or 0.1)) end end gui:SetAttribute("AnimatingSequence", false) activeSequences[gui] = nil end) activeSequences[gui] = sequenceThread return sequenceThread end if not props.InSequence then stopActiveTweens(gui) end local duration = (props.Duration == "Instant" or props.Duration == 0) and 0.01 or (props.Duration or 0.15) local info = TweenInfo.new(duration, props.Motion or Enum.EasingStyle.Quad, props.EasingDir or Enum.EasingDirection.Out) if props.Type == "Resize" then local scaleObj = getScale(gui) local t = TweenService:Create(scaleObj, info, {Scale = 1 + (props.Amount / 100)}) t:Play() activeTweens[gui] = {t} return t elseif props.Type == "Tween" then local basePos = gui.Position local newPos = basePos if props.Direction then local dist = props.Amount or 100 local moveMap = {Up=UDim2.fromOffset(0,-dist),Down=UDim2.fromOffset(0,dist),Left=UDim2.fromOffset(-dist,0),Right=UDim2.fromOffset(dist,0)} newPos = basePos + (moveMap[props.Direction] or UDim2.new()) end if duration <= 0.01 then gui.Position = newPos return nil else local t = TweenService:Create(gui, info, {Position = newPos}) t:Play() activeTweens[gui] = {t} return t end elseif props.Type == "Rotate" then if duration <= 0.01 then gui.Rotation = props.Amount or 0 else local t = TweenService:Create(gui, info, {Rotation = props.Amount or 0}) t:Play() activeTweens[gui] = {t} return t end elseif props.Type == "Reset" then local scaleObj = getScale(gui) local targetRot = props.Origin or lastRotations[gui] or 0 local tScale = TweenService:Create(scaleObj, info, {Scale = 1}) local tPos = TweenService:Create(gui, info, {Position = lastPositions[gui] or gui.Position}) local tRot = TweenService:Create(gui, info, {Rotation = targetRot}) tScale:Play() tPos:Play() tRot:Play() activeTweens[gui] = {tScale, tPos, tRot} return tScale end end
local SoundService = game:GetService("SoundService")
function PlayS(id, volume, timePos)
local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://" .. tostring(id)
sound.Volume = volume or 1
sound.TimePosition = timePos or 0
sound.Parent = SoundService
sound:Play()
sound.Ended:Connect(function() sound:Destroy() end)
end
local A = CreateGui({Type="TextButton",Name="MyGui",Parent=GuiA,Size={40,240},Pos={50,50},Draggable=true,BackgroundColor={255,255,255},BackgroundTransparency=0,ZIndex=10,UICorner=true,CircularCorners=6,Outline=true,OutlineSize=2,OutlineColor={0,0,0}})
local AA = CreateGui({Type="Frame",Name="MyGui",Parent=A,Size={340,240},Pos={-350,0},BackgroundColor={255,255,255},BackgroundTransparency=0,ZIndex=1,UICorner=true,CircularCorners=6,Outline=true,OutlineSize=2,OutlineColor={0,0,0},Text="Plate Telekinesis Gui",TextSize=20,TextOffset={-50,-100},TextOutline=true,TextOutlineThickness=1,Font=Enum.Font.Code})
local AAA = CreateGui({Type="Frame",Name="MyGui",Parent=AA,Size={10,10},Pos={0,0},BackgroundTransparency=1,ZIndex=1,Text="By Crossattic :D",TextSize=16,TextOffset={85,30},TextOutline=true,TextOutlineThickness=1,Font=Enum.Font.Code})
local AAAA = CreateGui({Type="Frame",Name="MyGui",Parent=AA,Size={50,220},Pos={280,10},BackgroundColor={255,255,255},BackgroundTransparency=0,ZIndex=1,UICorner=true,CircularCorners=6,Outline=true,OutlineSize=2,OutlineColor={0,0,0}})
local AAAAA = CreateGui({Type="ScrollingFrame",Parent=AAAA,Size={50,220},Pos={0,0},BackgroundColor={255,255,255},BackgroundTransparency=1,ZIndex=5,UICorner=true,ListLayout=true,ListLayoutMode="top",ListLayoutLining="Center",ListLayoutPadding={10},ListLayoutEdgePadding={10,30},ScrollingBarThickness=3,ScrollingBarColor={0,0,0},ScrollingBarTransparency=0,CircularCorners=6})
local AAAAAA = CreateGui({Type="ScrollingFrame",Parent=AA,Size={255,180},Pos={10,50},BackgroundColor={0,0,0},BackgroundTransparency=0.75,ZIndex=5,UICorner=true,ScrollingBarThickness=3,ScrollingBarColor={0,0,0},ScrollingBarTransparency=0,CircularCorners=6})
CreateGui({Type="TextButton",Name="SideButton",Size={40,40},Pos={0,0},BackgroundColor={255,255,255},BackgroundTransparency=0,ZIndex=10,UICorner=true,CircularCorners=6,Template=true,Outline=true,OutlineSize=2,OutlineColor={0,0,0},Text="Button",TextSize=10,TextColor={0,0,0},Font=Enum.Font.Code})
CreateGui({Type="TextButton",Name="Button1",Size={60,40},Pos={0,0},BackgroundColor={255,255,255},BackgroundTransparency=0,ZIndex=6,UICorner=true,CircularCorners=6,Template=true,Outline=true,OutlineSize=2,OutlineColor={0,0,0},Text="Button",TextSize=10,TextColor={0,0,0},Font=Enum.Font.Code})
CreateGui({Type="TextBox",Name="Button2",Size={80,40},Pos={0,0},BackgroundColor={255,255,255},BackgroundTransparency=0,ZIndex=6,UICorner=true,CircularCorners=6,Template=true,Outline=true,OutlineSize=2,OutlineColor={0,0,0},Text="Button",TextSize=12,TextColor={0,0,0},Font=Enum.Font.Code})

local PreC  = CreateGui({Clone="SideButton",Parent=AAAAA,Text="Extra"})
local C     = CreateGui({Clone="SideButton",Parent=AAAAA,Text="C-Moon"})
local C2    = CreateGui({Clone="SideButton",Parent=AAAAA,Text="Magnet"})
local C3    = CreateGui({Clone="SideButton",Parent=AAAAA,Text="Anti\nVoid"})
local C4    = CreateGui({Clone="SideButton",Parent=AAAAA,Text="Player\nRepellent",TextSize=8})
local C5    = CreateGui({Clone="SideButton",Parent=AAAAA,Text="Telek",TextSize=8})
local C6    = CreateGui({Clone="SideButton",Parent=AAAAA,Text="Edgelord",TextSize=8})

local PreD  = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Become\nInvisible",Pos={5,5}})
local PreD2 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="View\nArena",Pos={5,55}})
local PreD3 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Tp to\nArena",Pos={5,105}})
local PreD4 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Tp to\nSafe Spot",Pos={5,155}})
local PreD5 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Enable\nGlove\nSafe\n(DO NOT USE)",Pos={5,205}})
local PreD6 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="spin\n(DO NOT USE)",Pos={170,205}})

local D  = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Enable\nGravity\nAlternator",Pos={5,5}})
local D2 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Power: 100",Pos={170,5}})
local D3 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Rate: 0.5",Pos={170,55}})
local D4 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Direction:\nUp",Pos={5,55}})
local D5 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Select\nTo\nExclude",Pos={5,105}})
local D6 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Clear\nExclusion",Pos={5,155}})
local D7 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Exclude\nAll",Pos={5,205}})

local E  = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Enable\nMagnetizer",Pos={5,5}})
local E2 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Rate: 0.1",Pos={170,5}})
local E3 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Range: 50",Pos={170,55}})
local E4 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Select to\nMagnetize",Pos={5,55}})
local E5 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Select\nTo\nExclude",Pos={5,105}})
local E6 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Clear\nExclusion",Pos={5,155}})
local E7 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Exclude\nAll",Pos={5,205}})

local F  = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Enable\nAnti\nVoid",Pos={5,5}})
local F2 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Select\nTo\nExclude",Pos={5,55}})
local F3 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Clear\nExclusion",Pos={5,105}})
local F4 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Exclude\nAll",Pos={5,155}})

local G  = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Enable\nPlayer\nRepellent",Pos={5,5}})
local G2 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Rate: 0.5",Pos={170,5}})
local G3 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Range: 100",Pos={170,55}})
local G4 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Power: 10",Pos={170,105}})
local G5 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Select To\nAdd\nRepellent",Pos={5,55}})
local G6 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Select To\nExclude",Pos={5,105}})
local G7 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Clear\nExclusion",Pos={5,155}})
local G8 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Exclude\nAll",Pos={5,205}})

local H  = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Enable\nTelekinesis",Pos={5,5}})
local H2 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Rate: 0.1",Pos={170,5}})
local H3 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Range: 50",Pos={170,55}})
local H4 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Forth: 15",Pos={170,105}})
local H5 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Select To\nAdd Telek",Pos={5,55}})
local H6 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Select To\nExclude",Pos={5,105}})
local H7 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Clear\nExclusion",Pos={5,155}})
local H8 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Exclude\nAll",Pos={5,205}})
local H9 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Enable\nControlled\nTelekinesis",Pos={5,255}})

local I  = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Enable\nEdgelord\nTelekinesis",Pos={5,5}})
local I2 = CreateGui({Clone="Button2",Parent=AAAAAA,Text="Power: 10",Pos={170,5}})
local I3 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Enable\nEdgelord\nAnims",Pos={5,55}})
local I4 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Enable\nEdgelord\nMusic",Pos={5,105}})
local I5 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Select To\nExclude",Pos={5,155}})
local I6 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Clear\nExclusion",Pos={5,205}})
local I7 = CreateGui({Clone="Button1",Parent=AAAAAA,Text="Exclude\nAll",Pos={5,255}})

local tabMap = {
{btn=PreC, items={PreD,PreD2,PreD3,PreD4,PreD5,PreD6}},
{btn=C,    items={D,D2,D3,D4,D5,D6,D7}},
{btn=C2,   items={E,E2,E3,E4,E5,E6,E7}},
{btn=C3,   items={F,F2,F3,F4}},
{btn=C4,   items={G,G2,G3,G4,G5,G6,G7,G8}},
{btn=C5,   items={H,H2,H3,H4,H5,H6,H7,H8,H9}},
{btn=C6,   items={I,I2,I3,I4,I5,I6,I7}}
}

local COL_ACTIVE = Color3.fromRGB(200,200,200)
local COL_INACTIVE = Color3.fromRGB(255,255,255)
local function SwitchTab(activeIndex)
for i,tab in ipairs(tabMap) do
local isActive = (i==activeIndex)
tab.btn.BackgroundColor3 = isActive and COL_ACTIVE or COL_INACTIVE
for _,item in ipairs(tab.items) do item.Visible = isActive end
end
end
A.MouseButton1Click:Connect(function() PlayS(91519110988665,1,0) AA.Visible = not AA.Visible end)
PreC.MouseButton1Click:Connect(function() PlayS(91519110988665,1,0) SwitchTab(1) end)
C.MouseButton1Click:Connect(function()   PlayS(91519110988665,1,0) SwitchTab(2) end)
C2.MouseButton1Click:Connect(function()  PlayS(91519110988665,1,0) SwitchTab(3) end)
C3.MouseButton1Click:Connect(function()  PlayS(91519110988665,1,0) SwitchTab(4) end)
C4.MouseButton1Click:Connect(function()  PlayS(91519110988665,1,0) SwitchTab(5) end)
C5.MouseButton1Click:Connect(function()  PlayS(91519110988665,1,0) SwitchTab(6) end)
C6.MouseButton1Click:Connect(function()  PlayS(91519110988665,1,0) SwitchTab(7) end)
SwitchTab(1)
local function PressFx(UI) if PlayS then PlayS(91519110988665, 1, 0) end local originalColor = UI.BackgroundColor3 UI.BackgroundColor3 = Color3.fromRGB(0, 0, 0) task.wait(0.03) UI.BackgroundColor3 = Color3.fromRGB(255, 255, 255) task.delay(0.03, function() UI.BackgroundColor3 = originalColor end) end
local function Toggle(args)
local button = args[1]
local activeText = args[2]
local originalColor = args[3]
local actFunction = args[4]
if button:GetAttribute("Active") == nil then
button:SetAttribute("Active", false)
button:SetAttribute("OriginalText", button.Text)
button:SetAttribute("OriginalTextColor", button.TextColor3)
end
local isActive = not button:GetAttribute("Active")
button:SetAttribute("Active", isActive)
if isActive then
button.Text = activeText
button.BackgroundColor3 = Color3.fromRGB(0,255,0)
PlayS(91519110988665,1,0)
else
button.Text = button:GetAttribute("OriginalText")
button.BackgroundColor3 = Color3.fromRGB(255,255,255)
PlayS(91519110988665,1,0)
end
if actFunction then
actFunction(isActive)
end
return isActive
end
local GravityActive = false
local CurrentPower = 10
local CurrentRate = 0.5
local DirectionMode = 1
local Directions = {"Up", "Down", "North", "East", "South", "West"}
local GloveSafeEnabled = false
local SelectedGlove = "spin"
local MagnetActive = false
local MagnetRate = 0.1
local MagnetRange = 50
local MagnetSphere = nil
local MagnetTarget = game.Players.LocalPlayer
local MagnetTargetMode = false
local MagnetHighlightName = "MagnetHighlight"
PreD6.FocusLost:Connect(function()
SelectedGlove = PreD6.Text
PressFx(PreD6)
end)
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ExclusionActive = false
local SelectedExclusions = {}
local highlightColor = Color3.fromRGB(0, 255, 0)
local function UpdateHighlight(character, isSelected)
local existing = character:FindFirstChild("ExclusionHighlight")
if isSelected then
if not existing then
local hl = Instance.new("Highlight")
hl.Name = "ExclusionHighlight"
hl.FillColor = highlightColor
hl.FillTransparency = 0.5
hl.OutlineTransparency = 1
hl.Parent = character
end
else
if existing then existing:Destroy() end
end
end
local function MonitorPlayer(plr)
plr.CharacterAdded:Connect(function(char)
char:WaitForChild("HumanoidRootPart")
if SelectedExclusions[plr.Name] then
UpdateHighlight(char, true)
end
end)
end
for _, p in pairs(Players:GetPlayers()) do MonitorPlayer(p) end
Players.PlayerAdded:Connect(MonitorPlayer)
local function GetNearestPlayerToMouse()
local mousePos = UserInputService:GetMouseLocation()
local camera = workspace.CurrentCamera
local closestPlayer = nil
local shortestDistance = math.huge
for _, player in ipairs(Players:GetPlayers()) do
if player ~= Players.LocalPlayer and player.Character then
local root = player.Character:FindFirstChild("HumanoidRootPart")
if root then
local screenPos, onScreen = camera:WorldToViewportPoint(root.Position)
if onScreen then
local distance = (Vector2.new(mousePos.X, mousePos.Y) - Vector2.new(screenPos.X, screenPos.Y)).Magnitude
if distance < shortestDistance then
shortestDistance = distance
closestPlayer = player
end
end
end
end
end
return closestPlayer
end
local function SelectExclusion(status)
ExclusionActive = status
end
UserInputService.InputBegan:Connect(function(input, processed)
if processed then return end
if ExclusionActive and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
local targetPlayer = GetNearestPlayerToMouse()
if targetPlayer then
if SelectedExclusions[targetPlayer.Name] then
SelectedExclusions[targetPlayer.Name] = nil
if targetPlayer.Character then UpdateHighlight(targetPlayer.Character, false) end
print("Exclusion Removed: " .. targetPlayer.Name)
else
SelectedExclusions[targetPlayer.Name] = true
if targetPlayer.Character then UpdateHighlight(targetPlayer.Character, true) end
print("Exclusion Added: " .. targetPlayer.Name)
end
end
end
end)
local prefixes = {"pre","post","alt","sub","core","meta","proto","ultra","hyper"}
local bases = {
"punch","kick","dash","strike","crush","slam","blast","slice",
"minos","order","judgement","aegis","vortex","nova","titan",
"fist","core","zone","phase","mark","pulse","drive",
"impact","force","chain","burst","shift","guard","flow","sync"
}
local suffixes = {"","_x","_v2","_alt","_mode","_state","_data"}
local function pick(t) return t[math.random(1, #t)] end
local function buildKey()
local usePrefix = math.random() > 0.6
local useSuffix = math.random() > 0.6
local key = ""
if usePrefix then key ..= pick(prefixes) end
key ..= pick(bases)
if useSuffix then key ..= pick(suffixes) end
return key
end
local function randomCFrame()
return CFrame.new(math.random(-15,15), math.random(-8,8), math.random(-15,15))
* CFrame.Angles(math.random(), math.random(), math.random())
end
local function randomValueForKey(key)
if key:find("dash") or key:find("phase") or key:find("mode") then
return math.random() > 0.5
elseif key:find("punch") or key:find("kick") or key:find("slam") or key:find("strike") then
return randomCFrame()
elseif key:find("crush") or key:find("force") or key:find("impact") then
return math.random(10,150)
elseif key:find("order") or key:find("judgement") then
return ({"prepare","execute","begin","none"})[math.random(1,4)]
elseif key:find("minos") or key:find("titan") then
return ({"idle","active","disabled"})[math.random(1,3)]
elseif key:find("zone") or key:find("mark") then
return randomCFrame()
else
local types = {
function() return true end,
function() return false end,
function() return math.random(1,100) end,
function() return randomCFrame() end,
function() return "none" end,
}
return types[math.random(1,#types)]()
end
end
local function createLegitArgs(realArgs, amount)
local result = {}
for k,v in pairs(realArgs or {}) do result[k] = v end
for i = 1, amount do
local key
repeat key = buildKey() until not result[key]
result[key] = randomValueForKey(key)
end
return {result}
end
local active = true
local folderCount = 50
local minNoiseInterval, maxNoiseInterval = 0.01, 0.05
local chaosInterval = 1/20
local fakeArgAmount = 8
local players = game:GetService("Players")
local rs = game:GetService("ReplicatedStorage")
local debris = game:GetService("Debris")
local lighting = game:GetService("Lighting")
local soundService = game:GetService("SoundService")
local teams = game:GetService("Teams")
local coreGui = game:GetService("CoreGui")
local player = players.LocalPlayer
local generalAbilityRemote = rs:WaitForChild("GeneralAbility")
local plateEventsRemote = rs:WaitForChild("Events"):WaitForChild("Plate")
local generalAbilityOriginalName = generalAbilityRemote.Name
local plateEventsOriginalName = plateEventsRemote.Name
local generalAbilityOriginalParent = generalAbilityRemote.Parent
local plateEventsOriginalParent = plateEventsRemote.Parent
local serviceTargets = {rs, rs, rs, lighting, soundService, teams}
local function randomService() return serviceTargets[math.random(1, #serviceTargets)] end
local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
local function randomString(len)
local s = ""
for i=1,len do local r = math.random(1,#chars) s ..= chars:sub(r,r) end
return s
end
local detectedRemotes = {}
local allGeneratedRemoteNames = {}
local spyDetected = false
local lastSpyCheck = 0
local spyCheckThrottle = 1
local function stripHtmlTags(text) return text:gsub("<[^>]+>", "") end
local function checkTextForRemotePath(text)
local cleanText = stripHtmlTags(text)
local patterns = {
"game%:GetService%(\"([^\"]+)\"%)[%.:]([%w_]+)%:FireServer",
"game%.([%w_]+)%.([%w_]+)%:FireServer",
"game%:GetService%(\"([^\"]+)\"%)[%.:]([%w_]+)",
"game%.([%w_]+)%.([%w_]+)",
}
for _, pattern in ipairs(patterns) do
local service, remoteName = cleanText:match(pattern)
if service and remoteName then return service, remoteName end
end
return nil, nil
end
local function isOurRemote(remoteName)
if allGeneratedRemoteNames[remoteName] then return true end
if remoteName == generalAbilityRemote.Name or remoteName == plateEventsRemote.Name then return true end
return false
end
local function triggerSpyDetection()
if spyDetected then return end
spyDetected = true
while true do end
end
local function checkAllGuiText(guiObj)
local function searchGui(obj, depth)
if depth > 10 then return end
if obj:IsA("TextLabel") or obj:IsA("TextBox") or obj:IsA("TextButton") then
local text = obj.Text
if text and #text > 0 and #text < 100 then
local cleanText = stripHtmlTags(text)
if isOurRemote(cleanText) then
if not detectedRemotes[cleanText] then
detectedRemotes[cleanText] = true
triggerSpyDetection()
return true
end
end
local service, remoteName = checkTextForRemotePath(text)
if service and remoteName then
if isOurRemote(remoteName) then
local detectionKey = service .. "." .. remoteName
if not detectedRemotes[detectionKey] then
detectedRemotes[detectionKey] = true
triggerSpyDetection()
return true
end
end
end
end
end
for _, child in ipairs(obj:GetChildren()) do
if searchGui(child, depth + 1) then return true end
end
return false
end
return searchGui(guiObj, 0)
end
local function checkGuisForSpy()
local playerGui = player:FindFirstChild("PlayerGui")
if playerGui then return checkAllGuiText(playerGui) end
return false
end
local function checkCoreGui() return checkAllGuiText(coreGui) end
local function checkInstanceHierarchy()
local function scanInstance(obj, depth)
if depth > 5 then return false end
if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
if isOurRemote(obj.Name) then
if not detectedRemotes[obj.Name] then
detectedRemotes[obj.Name] = true
triggerSpyDetection()
return true
end
end
end
for _, child in ipairs(obj:GetChildren()) do
if scanInstance(child, depth + 1) then return true end
end
return false
end
if scanInstance(coreGui, 0) then return true end
if scanInstance(game:GetService("StarterGui"), 0) then return true end
return false
end
local folders = {}
local function createFolder()
local f = Instance.new("Folder")
f.Name = randomString(15)
f.Parent = randomService()
for i=1,math.random(2,5) do Instance.new("RemoteEvent", f).Name = randomString(10) end
return f
end
for i=1,folderCount do folders[i] = createFolder() end
task.spawn(function()
while true do
for i=1,folderCount do
if not folders[i] or not folders[i].Parent then folders[i] = createFolder() end
end
for i=1,folderCount do
local f = folders[i]
if f and f.Parent then
if math.random() < 0.15 then
f:Destroy()
folders[i] = nil
else
f.Name = randomString(15)
f.Parent = randomService()
for _,obj in ipairs(f:GetChildren()) do
if math.random() < 0.5 then obj.Parent = randomService() end
end
if math.random() < 0.4 then
local extra = Instance.new("RemoteEvent")
extra.Name = randomString(10)
extra.Parent = f
debris:AddItem(extra, math.random(1,3))
end
end
end
end
if active then
generalAbilityRemote.Name = randomString(15)
allGeneratedRemoteNames[generalAbilityRemote.Name] = true
plateEventsRemote.Name = randomString(15)
allGeneratedRemoteNames[plateEventsRemote.Name] = true
else
generalAbilityRemote.Parent = generalAbilityOriginalParent
generalAbilityRemote.Name = generalAbilityOriginalName
plateEventsRemote.Parent = plateEventsOriginalParent
plateEventsRemote.Name = plateEventsOriginalName
end
task.wait(chaosInterval)
end
end)
task.spawn(function()
while true do
local fake = Instance.new("RemoteEvent")
fake.Name = randomString(15)
fake.Parent = randomService()
allGeneratedRemoteNames[fake.Name] = true
local args = createLegitArgs({}, fakeArgAmount)
fake:FireServer(unpack(args))
debris:AddItem(fake, 0.2)
task.wait(math.random(minNoiseInterval*100, maxNoiseInterval*100)/100)
end
end)
task.spawn(function()
while true do
if not spyDetected and tick() - lastSpyCheck > spyCheckThrottle then
lastSpyCheck = tick()
if checkGuisForSpy() then task.wait(0.5) continue end
if checkCoreGui() then task.wait(0.5) continue end
if checkInstanceHierarchy() then task.wait(0.5) continue end
end
task.wait(0.1)
end
end)
local function ExecuteAdvancedSequence(targetTorso, powerVec, GloveSafeEnabled, SelectedGlove)
if GloveSafeEnabled then
local plateCD = workspace.Lobby:FindFirstChild("Plate") and workspace.Lobby.Plate:FindFirstChild("ClickDetector")
if plateCD then fireclickdetector(plateCD) end
end
generalAbilityRemote:FireServer({
dir = Vector3.new(0,0,0), goal = CFrame.new(), length = 0, origin = CFrame.new(), sender = player, state = ""
})
plateEventsRemote:FireServer(targetTorso, powerVec)
generalAbilityRemote:FireServer({sender = player, state = "flip"}, "flip")
if GloveSafeEnabled then
local targetGlove = workspace.Lobby:FindFirstChild(SelectedGlove)
if targetGlove and targetGlove:FindFirstChild("ClickDetector") then
fireclickdetector(targetGlove.ClickDetector)
end
end
end
local function GetDirectionVector()
local p = CurrentPower / 10
if DirectionMode == 1 then return Vector3.new(0, p, 0)
elseif DirectionMode == 2 then return Vector3.new(0, -p, 0)
elseif DirectionMode == 3 then return Vector3.new(0, 0, -p)
elseif DirectionMode == 4 then return Vector3.new(p, 0, 0)
elseif DirectionMode == 5 then return Vector3.new(0, 0, p)
elseif DirectionMode == 6 then return Vector3.new(-p, 0, 0)
end
return Vector3.new(0, -0.5, 0)
end
local function StartGravityAlternator(state)
GravityActive = state
while GravityActive do
local powerVec = GetDirectionVector()
for _, p in pairs(game.Players:GetPlayers()) do
if not GravityActive then break end
if p ~= player and not SelectedExclusions[p.Name] then
local character = p.Character
local torso = character and (character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso"))
if torso then ExecuteAdvancedSequence(torso, powerVec) end
end
end
task.wait(CurrentRate)
end
end
local function ExcludeAll(status)
for _, p in pairs(Players:GetPlayers()) do
if p ~= Players.LocalPlayer then
SelectedExclusions[p.Name] = status or nil
if p.Character then UpdateHighlight(p.Character, status) end
end
end
end
D.MouseButton1Click:Connect(function()
TD = Toggle({D, "Disable\nGravity\nAlternator", {0,0,0}, StartGravityAlternator})
end)
D2.FocusLost:Connect(function()
local val = tonumber(D2.Text:match("%d+%.?%d*"))
if val then CurrentPower = val else CurrentPower = 10 end
D2.Text = "Power: " .. CurrentPower
PressFx(D2)
end)
D3.FocusLost:Connect(function()
local val = tonumber(D3.Text:match("%d+%.?%d*"))
if val then CurrentRate = math.max(val, 0.01) else CurrentRate = 0.5 end
D3.Text = "Rate: " .. CurrentRate
PressFx(D3)
end)
D4.MouseButton1Click:Connect(function()
DirectionMode = DirectionMode + 1
if DirectionMode > #Directions then DirectionMode = 1 end
D4.Text = "Direction:\n" .. Directions[DirectionMode]
PressFx(D4)
end)
D5.MouseButton1Click:Connect(function()
TD5 = Toggle({D5, "Disable\nSelection", {0,0,0}, SelectExclusion})
end)
D6.MouseButton1Click:Connect(function() PressFx(D6) ExcludeAll(false) end)
D7.MouseButton1Click:Connect(function() PressFx(D7) ExcludeAll(true) end)
local ArenaPart = nil
PreD.MouseButton1Click:Connect(function()
PressFx(PreD)
local char = player.Character
local isInArena = char and char:FindFirstChild("IsInArena")
if isInArena and isInArena.Value == true then
if notify then notify("System", "This cannot be used while in the Arena!") end
return
end
local lobby = workspace:FindFirstChild("Lobby")
local ghostGlove = lobby and lobby:FindFirstChild("Ghost")
local ghostCD = ghostGlove and ghostGlove:FindFirstChild("ClickDetector")
if ghostCD then
fireclickdetector(ghostCD)
task.wait(0.2)
if player.leaderstats.Glove.Value == "Ghost" then
game.ReplicatedStorage.Ghostinvisibilityactivated:FireServer(true)
task.wait(0.1)
local plate = lobby:FindFirstChild("Plate")
local plateCD = plate and plate:FindFirstChild("ClickDetector")
if plateCD then fireclickdetector(plateCD) end
else
if notify then notify("System", "You Do Not Have Enough Slaps") else print("You Do Not Have Enough Slaps") end
end
end
end)
PreD2.MouseButton1Click:Connect(function()
T_View = Toggle({PreD2, "Stop Viewing", {0,0,0}, function(state)
local cam = workspace.CurrentCamera
if state then
if not ArenaPart then
ArenaPart = Instance.new("Part")
ArenaPart.Name = "ArenaViewer"
ArenaPart.Size = Vector3.new(1,1,1)
ArenaPart.Transparency = 1
ArenaPart.Anchored = true
ArenaPart.CanCollide = false
ArenaPart.Position = Vector3.new(0,0,0)
ArenaPart.Parent = workspace
end
cam.CameraType = Enum.CameraType.Custom
cam.CameraSubject = ArenaPart
else
local char = player.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum then cam.CameraSubject = hum end
if ArenaPart then ArenaPart:Destroy() ArenaPart = nil end
end
end})
end)
PreD3.MouseButton1Click:Connect(function()
PressFx(PreD3)
local char = player.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if hrp then hrp.CFrame = CFrame.new(0, 0, 0) + Vector3.new(0, 3, 0) end
end)
PreD4.MouseButton1Click:Connect(function()
PressFx(PreD4)
local safe = workspace:FindFirstChild("SafePart")
if not safe then
safe = Instance.new("Part")
safe.Name = "SafePart"
safe.Size = Vector3.new(50, 5, 50)
safe.Transparency = 0.75
safe.Color = Color3.fromRGB(0, 255, 255)
safe.Anchored = true
safe.Position = Vector3.new(0, 50, 0)
safe.Parent = workspace
end
local char = player.Character
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if hrp then hrp.CFrame = CFrame.new(0, 55, 0) end
end)
PreD5.MouseButton1Click:Connect(function()
T_Safe = Toggle({PreD5, "Disable\nGlove\nSafe", {0,0,0}, function(state)
GloveSafeEnabled = state
end})
end)
local RunService = game:GetService("RunService")
local MagnetVisualConnection = nil
local function UpdateMagnetVisuals(centerPart)
if not MagnetSphere then
MagnetSphere = Instance.new("Part")
MagnetSphere.Name = "MagnetVisual"
MagnetSphere.Material = Enum.Material.ForceField
MagnetSphere.Shape = Enum.PartType.Ball
MagnetSphere.Color = Color3.fromRGB(255, 255, 0)
MagnetSphere.Transparency = 0.8
MagnetSphere.CanCollide = false
MagnetSphere.Anchored = true
MagnetSphere.Parent = workspace
end
if centerPart then
local visualSize = MagnetRange * 2
MagnetSphere.Size = Vector3.new(visualSize, visualSize, visualSize)
MagnetSphere.CFrame = centerPart.CFrame
MagnetSphere.Transparency = 0.8
else
MagnetSphere.Transparency = 1
end
end
local function StartMagnetVisualLoop()
if MagnetVisualConnection then MagnetVisualConnection:Disconnect() MagnetVisualConnection = nil end
MagnetVisualConnection = RunService.Heartbeat:Connect(function()
if not MagnetActive then return end
local centerChar = MagnetTarget and MagnetTarget.Character
local centerRoot = centerChar and centerChar:FindFirstChild("HumanoidRootPart")
UpdateMagnetVisuals(centerRoot)
end)
end
local function StopMagnetVisualLoop()
if MagnetVisualConnection then MagnetVisualConnection:Disconnect() MagnetVisualConnection = nil end
if MagnetSphere then MagnetSphere:Destroy() MagnetSphere = nil end
end
local function StartMagnetizer(state)
MagnetActive = state
while MagnetActive do
local centerChar = MagnetTarget and MagnetTarget.Character
local centerRoot = centerChar and centerChar:FindFirstChild("HumanoidRootPart")
if centerRoot then
UpdateMagnetVisuals(centerRoot)
local centerPos = centerRoot.Position
for _, p in pairs(game.Players:GetPlayers()) do
if not MagnetActive then break end
if p == MagnetTarget or SelectedExclusions[p.Name] then continue end
local char = p.Character
local torso = char and (char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if hrp and torso then
local targetPos = hrp.Position
local offset = centerPos - targetPos
local distance = offset.Magnitude
if distance <= MagnetRange then
local direction = offset.Unit
local yForce = -0.5
if targetPos.Y > (centerPos.Y + 1) then yForce = -1.5 end
local xzPower = (distance < 8 and 0.15) or (distance < 25 and 0.8) or 2.5
local finalVec = Vector3.new(direction.X * xzPower, yForce, direction.Z * xzPower)
ExecuteAdvancedSequence(torso, finalVec)
end
end
end
else
if MagnetSphere then MagnetSphere.Transparency = 1 end
end
task.wait(MagnetRate or 0.1)
end
if MagnetSphere then MagnetSphere:Destroy() MagnetSphere = nil end
end
RunService.RenderStepped:Connect(function()
if MagnetActive and MagnetTarget then
local centerChar = MagnetTarget.Character
local centerRoot = centerChar and centerChar:FindFirstChild("HumanoidRootPart")
if centerRoot and MagnetSphere then MagnetSphere.CFrame = centerRoot.CFrame end
end
end)
UserInputService.InputBegan:Connect(function(input, processed)
if processed or not (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then return end
if MagnetTargetMode then
local clickedPlayer = GetNearestPlayerToMouse()
local function clearMagnetHighlight(plr)
if plr and plr.Character then
local hl = plr.Character:FindFirstChild(MagnetHighlightName)
if hl then hl:Destroy() end
end
end
if clickedPlayer then
if MagnetTarget == clickedPlayer then
clearMagnetHighlight(MagnetTarget)
MagnetTarget = player
print("Magnet reset to: You")
else
clearMagnetHighlight(MagnetTarget)
MagnetTarget = clickedPlayer
local hl = Instance.new("Highlight")
hl.Name = MagnetHighlightName
hl.FillColor = Color3.fromRGB(255, 255, 0)
hl.OutlineColor = Color3.fromRGB(255, 255, 255)
hl.FillTransparency = 0.5
hl.OutlineTransparency = 0
hl.Parent = clickedPlayer.Character
print("Magnet Center set to: " .. clickedPlayer.Name)
end
end
end
end)
E.MouseButton1Click:Connect(function()
TE = Toggle({E, "Disable\nMagnetizer", {0,0,0}, StartMagnetizer})
end)
E2.FocusLost:Connect(function()
local val = tonumber((E2.Text or ""):match("%d+%.?%d*"))
if val then MagnetRate = math.max(val, 0.01) end
E2.Text = "Rate: " .. tostring(MagnetRate or 0.1)
PressFx(E2)
end)
E3.FocusLost:Connect(function()
local val = tonumber((E3.Text or ""):match("%d+%.?%d*"))
if val then MagnetRange = val end
E3.Text = "Range: " .. tostring(MagnetRange or 50)
PressFx(E3)
end)
E4.MouseButton1Click:Connect(function()
Toggle({E4, "Disable\nTargeting", {0, 0, 0}, function(state) MagnetTargetMode = state end})
end)
E5.MouseButton1Click:Connect(function()
TE5 = Toggle({E5, "Disable\nSelection", {0,0,0}, SelectExclusion})
end)
E6.MouseButton1Click:Connect(function() PressFx(E6) ExcludeAll(false) end)
E7.MouseButton1Click:Connect(function() PressFx(E7) ExcludeAll(true) end)
local avRunning = false
local avStates = {}
local function checkGroundAt(position, ignoreChar)
local rp = RaycastParams.new()
rp.FilterDescendantsInstances = {ignoreChar, workspace:FindFirstChild("SafePart")}
rp.FilterType = Enum.RaycastFilterType.Exclude
local result = workspace:Raycast(position + Vector3.new(0, 2, 0), Vector3.new(0, -5005, 0), rp)
return result ~= nil
end
local function StartAntiVoid(state)
avRunning = state
if not state then avStates = {} return end
while avRunning do
for _, p in ipairs(game.Players:GetPlayers()) do
if not avRunning then break end
if p == player or SelectedExclusions[p.Name] then continue end
local char = p.Character
local torso = char and (char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if hrp and torso then
local name = p.Name
local pos = hrp.Position
local hasGround = checkGroundAt(pos, char)
local flatPos = Vector2.new(pos.X, pos.Z)
local horizontalDistance = (flatPos - Vector2.new(0, 0)).Magnitude
if not hasGround and pos.Y < 25 then
avStates[name] = "Ascending"
ExecuteAdvancedSequence(torso, Vector3.new(0, 1, 0))
elseif not hasGround and pos.Y >= 25 then
if horizontalDistance > 40 then
avStates[name] = "Pulling"
local targetPos = Vector3.new(0, pos.Y, 0)
local direction = (targetPos - pos).Unit
local pullVec = Vector3.new(direction.X * 2, 0.1, direction.Z * 2)
ExecuteAdvancedSequence(torso, pullVec)
else
avStates[name] = nil
end
elseif hasGround then
avStates[name] = nil
end
end
end
task.wait(0.15)
end
end
F.MouseButton1Click:Connect(function()
Toggle({F, "Disable\nAnti Void", {0, 0, 0}, StartAntiVoid})
end)
F2.MouseButton1Click:Connect(function() Toggle({F2, "Disable\nSelection", {0,0,0}, SelectExclusion}) end)
F3.MouseButton1Click:Connect(function() PressFx(F3) ExcludeAll(false) end)
F4.MouseButton1Click:Connect(function() PressFx(F4) ExcludeAll(true) end)
local RepellentActive = false
local RepellentRate = 0.5
local RepellentRange = 100
local RepellentPower = 10
local RepellentTarget = player
local RepellentTargetMode = false
local RepellentSphere = nil
local COLOR_REP = Color3.fromRGB(255, 50, 50)
local function ApplyRepellentHighlight(targetChar)
if not targetChar then return end
local hl = targetChar:FindFirstChild("ModeHighlight") or Instance.new("Highlight")
hl.Name = "ModeHighlight"
hl.Parent = targetChar
hl.FillColor = Color3.fromRGB(255, 0, 0)
hl.OutlineColor = Color3.fromRGB(255, 255, 255)
hl.FillTransparency = 0.5
hl.OutlineTransparency = 0
end
local function UpdateRepellentVisuals(centerPart)
if not RepellentActive or not centerPart then
if RepellentSphere then RepellentSphere.Transparency = 1 end
return
end
if not RepellentSphere then
RepellentSphere = Instance.new("Part")
RepellentSphere.Name = "RepellentVisual"
RepellentSphere.Shape = Enum.PartType.Ball
RepellentSphere.CanCollide = false
RepellentSphere.Anchored = true
RepellentSphere.Parent = workspace
end
RepellentSphere.Material = Enum.Material.ForceField
RepellentSphere.Color = COLOR_REP
RepellentSphere.Transparency = 0
RepellentSphere.Size = Vector3.new(RepellentRange, RepellentRange, RepellentRange)
RepellentSphere.CFrame = centerPart.CFrame
end
RunService.RenderStepped:Connect(function()
if RepellentActive and RepellentTarget and RepellentTarget.Character then
local hrp = RepellentTarget.Character:FindFirstChild("HumanoidRootPart")
if hrp then UpdateRepellentVisuals(hrp) end
else
if RepellentSphere then RepellentSphere.Transparency = 1 end
end
end)
UserInputService.InputBegan:Connect(function(input, processed)
if processed or not RepellentTargetMode then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
local clickedPlayer = GetNearestPlayerToMouse()
local function clearHighlight(plr)
if plr and plr.Character then
local hl = plr.Character:FindFirstChild("ModeHighlight")
if hl then hl:Destroy() end
end
end
if clickedPlayer then
if RepellentTarget == clickedPlayer then
clearHighlight(RepellentTarget)
RepellentTarget = player
else
clearHighlight(RepellentTarget)
RepellentTarget = clickedPlayer
ApplyRepellentHighlight(clickedPlayer.Character)
end
end
end
end)
local function StartRepellent(state)
    RepellentActive = state
    if not state then
        for _, p in pairs(game.Players:GetPlayers()) do
            if p.Character and p.Character:FindFirstChild("ModeHighlight") then
                p.Character.ModeHighlight:Destroy()
            end
        end
        if RepellentSphere then RepellentSphere.Transparency = 1 end
        return
    end
    while RepellentActive do
        local centerChar = RepellentTarget.Character
        local centerRoot = centerChar and centerChar:FindFirstChild("HumanoidRootPart")
        if centerRoot then
            local centerPos = centerRoot.Position
            for _, p in pairs(game.Players:GetPlayers()) do
                if not RepellentActive then break end
                if p == RepellentTarget or SelectedExclusions[p.Name] then continue end
                local targetChar = p.Character
                local targetRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
                local targetTorso = targetChar and (targetChar:FindFirstChild("UpperTorso") or targetChar:FindFirstChild("Torso"))
                if targetRoot and targetTorso then
                    local targetPos = targetRoot.Position
                    local offset = targetPos - centerPos
                    local distance = offset.Magnitude
                    if distance <= (RepellentRange / 2) then
                        local direction = offset.Unit
                        local pwr = RepellentPower / 10
                        local yDiff = targetPos.Y - centerPos.Y
                        local yForce = -0.6
                        if math.abs(yDiff) <= 12 then yForce = -0.55
                        elseif yDiff > 8 then yForce = -2.0
                        elseif yDiff < -12 then yForce = 1.2
                        end
                        ExecuteAdvancedSequence(targetTorso, Vector3.new(direction.X * pwr, yForce, direction.Z * pwr))
                    end
                end
            end
        end
        task.wait(RepellentRate)
    end
end
G.MouseButton1Click:Connect(function()
TG = Toggle({G, "Disable\nRepellent", {0,0,0}, StartRepellent})
end)
G2.FocusLost:Connect(function()
local val = tonumber(G2.Text:match("%d+%.?%d*"))
if val then RepellentRate = math.clamp(val, 0.01, 5) end
G2.Text = "Rate: " .. RepellentRate
PressFx(G2)
end)
G3.FocusLost:Connect(function()
local val = tonumber(G3.Text:match("%d+%.?%d*"))
if val then RepellentRange = math.clamp(val, 5, 1000) end
G3.Text = "Range: " .. RepellentRange
PressFx(G3)
end)
G4.FocusLost:Connect(function()
local val = tonumber(G4.Text:match("%d+%.?%d*"))
if val then RepellentPower = val end
G4.Text = "Power: " .. RepellentPower
PressFx(G4)
end)
G5.MouseButton1Click:Connect(function()
Toggle({G5, "Disable\nTargeting", {0, 0, 0}, function(state) RepellentTargetMode = state end})
end)
G6.MouseButton1Click:Connect(function() PressFx(G6) ExcludeAll(false) end)
G7.MouseButton1Click:Connect(function() PressFx(G7) ExcludeAll(true) end)
G8.MouseButton1Click:Connect(function()
TG8 = Toggle({G8, "Disable\nSelection", {0,0,0}, SelectExclusion})
end)

local TeleActive = false
local TeleRate = 0.1
local TeleRange = 50
local TeleForth = 15
local ControlledTele = false
local TeleVisualConnection = nil
local TeleSphere = nil
local TELE_BLUE = Color3.fromRGB(0, 175, 255)
local TELE_WHITE = Color3.fromRGB(255, 255, 255)
local TeleTarget = player
local TeleTargetMode = false
local TELE_HIGHLIGHT = "TeleHighlight"
local function ApplyTelekinesisHighlight(targetChar)
if not targetChar then return end
local hl = targetChar:FindFirstChild(TELE_HIGHLIGHT) or Instance.new("Highlight")
hl.Name = TELE_HIGHLIGHT
hl.Parent = targetChar
hl.FillColor = TELE_BLUE
hl.OutlineColor = TELE_WHITE
hl.FillTransparency = 0.5
hl.OutlineTransparency = 0
end
UserInputService.InputBegan:Connect(function(input, processed)
if processed or not TeleTargetMode then return end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
local clickedPlayer = GetNearestPlayerToMouse()
local function clearHighlight(plr)
if plr and plr.Character then
local hl = plr.Character:FindFirstChild(TELE_HIGHLIGHT)
if hl then hl:Destroy() end
end
end
if clickedPlayer then
if TeleTarget == clickedPlayer then
clearHighlight(TeleTarget)
TeleTarget = player
else
clearHighlight(TeleTarget)
TeleTarget = clickedPlayer
ApplyTelekinesisHighlight(clickedPlayer.Character)
end
end
end
end)
local function UpdateTeleVisuals()
if not TeleActive then return end
local centerChar = TeleTarget and TeleTarget.Character
local centerRoot = centerChar and centerChar:FindFirstChild("HumanoidRootPart")
if centerRoot then
local forwardPosition = centerRoot.Position + (centerRoot.CFrame.LookVector * TeleForth)
if not TeleSphere then
TeleSphere = Instance.new("Part")
TeleSphere.Name = "TeleVisual"
TeleSphere.Shape = Enum.PartType.Ball
TeleSphere.CanCollide = false
TeleSphere.Anchored = true
TeleSphere.Parent = workspace
end
local visualSize = TeleRange * 2
TeleSphere.Size = Vector3.new(visualSize, visualSize, visualSize)
TeleSphere.CFrame = CFrame.new(forwardPosition)
TeleSphere.Material = Enum.Material.ForceField
TeleSphere.Color = TELE_BLUE
TeleSphere.Transparency = 0
elseif TeleSphere then
TeleSphere.Transparency = 1
end
end
local function StartTelekinesis(state)
TeleActive = state
if TeleActive then
TeleVisualConnection = RunService.Heartbeat:Connect(UpdateTeleVisuals)
else
if TeleVisualConnection then TeleVisualConnection:Disconnect() TeleVisualConnection = nil end
if TeleSphere then TeleSphere.Transparency = 1 end
for _, p in pairs(game.Players:GetPlayers()) do
local char = p.Character
if char and char:FindFirstChild(TELE_HIGHLIGHT) then
char:FindFirstChild(TELE_HIGHLIGHT):Destroy()
end
end
return
end
while TeleActive do
local centerChar = TeleTarget and TeleTarget.Character
local centerRoot = centerChar and centerChar:FindFirstChild("HumanoidRootPart")
local isHoldingTool = centerChar and centerChar:FindFirstChildOfClass("Tool")
local skipPhysics = ControlledTele and not isHoldingTool
if centerRoot and not skipPhysics then
local forwardPosition = centerRoot.Position + (centerRoot.CFrame.LookVector * TeleForth)
for _, p in pairs(game.Players:GetPlayers()) do
if not TeleActive then break end
if p == TeleTarget or SelectedExclusions[p.Name] then continue end
local char = p.Character
local torso = char and (char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso"))
local hrp = char and char:FindFirstChild("HumanoidRootPart")
if hrp and torso then
local targetPos = hrp.Position
local offset = forwardPosition - targetPos
local distance = offset.Magnitude
if distance <= TeleRange then
local direction = offset.Unit
local xzPower = (distance <= 20) and 0.75 or 1.5
if distance < 1.2 then xzPower = 0 end
local yDiff = targetPos.Y - forwardPosition.Y
local yForce = -0.6
if math.abs(yDiff) <= 12 then yForce = -0.55
elseif yDiff > 8 then yForce = -2.0
elseif yDiff < -12 then yForce = 1.2
end
ExecuteAdvancedSequence(torso, Vector3.new(direction.X * xzPower, yForce, direction.Z * xzPower))
end
end
end
else
if TeleSphere and skipPhysics then TeleSphere.Transparency = 0.95 end
end
task.wait(TeleRate or 0.03)
end
end
H.MouseButton1Click:Connect(function()
TH = Toggle({H, "Disable\nTelekinesis", {0,0,0}, StartTelekinesis})
end)
H2.FocusLost:Connect(function()
local val = tonumber(H2.Text:match("%d+%.?%d*"))
if val then TeleRate = math.max(val, 0.01) end
H2.Text = "Rate: " .. (TeleRate or 0.1)
PressFx(H2)
end)
H3.FocusLost:Connect(function()
local val = tonumber(H3.Text:match("%d+%.?%d*"))
if val then TeleRange = val end
H3.Text = "Range: " .. (TeleRange or 50)
PressFx(H3)
end)
H4.FocusLost:Connect(function()
local val = tonumber(H4.Text:match("%d+%.?%d*"))
if val then TeleForth = val end
H4.Text = "Forth: " .. (TeleForth or 15)
PressFx(H4)
end)
H5.MouseButton1Click:Connect(function()
Toggle({H5, "Disable\nTargeting", {0, 0, 0}, function(state) TeleTargetMode = state end})
end)
H6.MouseButton1Click:Connect(function()
Toggle({H6, "Disable\nSelection", {0,0,0}, SelectExclusion})
end)
H7.MouseButton1Click:Connect(function() PressFx(H7) ExcludeAll(false) end)
H8.MouseButton1Click:Connect(function() PressFx(H8) ExcludeAll(true) end)
H9.MouseButton1Click:Connect(function()
Toggle({H9, "Disable\nControlled\nTelekinesis", {0,0,0}, function(state) ControlledTele = state end})
end)

local EdgelordTeleActive = false
local EdgelordPower = 10
local EdgelordGui = nil
local EdgelordHitbox = nil
local EdgelordHitboxConn = nil
local function DestroyEdgelordGui()
if EdgelordGui then EdgelordGui:Destroy() EdgelordGui = nil end
end
local function DestroyEdgelordHitbox()
if EdgelordHitboxConn then EdgelordHitboxConn:Disconnect() EdgelordHitboxConn = nil end
if EdgelordHitbox then EdgelordHitbox:Destroy() EdgelordHitbox = nil end
end
local function CreateEdgelordGui()
DestroyEdgelordGui()
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "EdgelordGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui
local btn = CreateGui({
ScreenGui = screenGui,
Type = "ImageButton",
Name = "EdgelordButton",
Size = {100, 100},
Pos = {0, 0},
BackgroundTransparency = 1,
ZIndex = 100,
UICorner = true,
CircularCorners = 50,
GuiScreenPlacement = {0.5, 0.5},
Image = true,
ImageId = 9577479491,
ImageSize = {100, 100},
ImageOffset = {0, 0},
ImageTransparency = 0.25,
})
local dragging = false
local dragStart = nil
local startPos = nil
local dragConn = nil
btn.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = false
dragStart = Vector2.new(input.Position.X, input.Position.Y)
startPos = btn.Position
if dragConn then dragConn:Disconnect() dragConn = nil end
dragConn = input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.Change then
local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStart
if delta.Magnitude > 6 then
dragging = true
btn.Position = UDim2.new(
startPos.X.Scale, startPos.X.Offset + delta.X,
startPos.Y.Scale, startPos.Y.Offset + delta.Y
)
end
elseif input.UserInputState == Enum.UserInputState.End then
dragging = false
if dragConn then dragConn:Disconnect() dragConn = nil end
end
end)
end
end)
btn.MouseButton1Click:Connect(function()
if dragging then return end
local imgObj = btn:FindFirstChild("ImageObject")
if imgObj then
imgObj.ImageTransparency = 0
task.delay(0.1, function()
if imgObj and imgObj.Parent then
imgObj.ImageTransparency = 0.25
end
end)
end
PlayS(858508159, 1, 0)
local myChar = player.Character
local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
local hum = myChar and myChar:FindFirstChildOfClass("Humanoid")
if not myHRP or not hum then return end
local anim = Instance.new("Animation")
anim.AnimationId = "rbxassetid://16102717448"
local track = hum:LoadAnimation(anim)
track:Play()
DestroyEdgelordHitbox()
local hb = Instance.new("Part")
hb.Name = "EdgelordHitbox"
hb.Size = Vector3.new(40, 20, 60)
hb.CanCollide = false
hb.CanTouch = false
hb.CanQuery = false
hb.Massless = true
hb.Anchored = false
hb.Transparency = 0.5
hb.Color = Color3.fromRGB(255, 50, 50)
hb.Material = Enum.Material.ForceField
hb.CastShadow = false
hb.CFrame = myHRP.CFrame * CFrame.new(0, 0, -22.5)
hb.Parent = workspace
EdgelordHitbox = hb
local weld = Instance.new("WeldConstraint")
weld.Part0 = myHRP
weld.Part1 = hb
weld.Parent = hb
local pwr = EdgelordPower / 10
local overlapParams = OverlapParams.new()
overlapParams.FilterDescendantsInstances = {myChar}
overlapParams.FilterType = Enum.RaycastFilterType.Exclude
local parts = workspace:GetPartBoundsInBox(myHRP.CFrame * CFrame.new(0, 0, -22.5), Vector3.new(40, 20, 60), overlapParams)
local hit = {}
for _, part in ipairs(parts) do
local char = part:FindFirstAncestorOfClass("Model")
local p = char and game.Players:GetPlayerFromCharacter(char)
if p and p ~= player and not hit[p] and not SelectedExclusions[p.Name] then
hit[p] = true
local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
if torso then
local forward = myHRP.CFrame.LookVector
ExecuteAdvancedSequence(torso, Vector3.new(forward.X * pwr, 0.3, forward.Z * pwr))
end
end
end
local capturedHb = hb
task.delay(0.8, function()
if capturedHb and capturedHb.Parent then capturedHb:Destroy() end
if EdgelordHitbox == capturedHb then EdgelordHitbox = nil end
end)
end)
EdgelordGui = screenGui
end
local function StartEdgelordTele(state)
EdgelordTeleActive = state
if state then
CreateEdgelordGui()
else
DestroyEdgelordGui()
DestroyEdgelordHitbox()
end
end
I.MouseButton1Click:Connect(function()
Toggle({I, "Disable\nEdgelord", {0,0,0}, StartEdgelordTele})
end)
I2.FocusLost:Connect(function()
local val = tonumber(I2.Text:match("%d+%.?%d*"))
if val then EdgelordPower = val end
I2.Text = "Power: " .. EdgelordPower
PressFx(I2)
end)
local animsEnabled = false
local originalAnims = {}
local function EdgelordAnims(status)
animsEnabled = status
local char = player.Character
local animateScript = char and char:FindFirstChild("Animate")
local humanoid = char and char:FindFirstChildOfClass("Humanoid")
if not animateScript or not humanoid then return end
animateScript.Disabled = true
for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do track:Stop(0) end
if animsEnabled then
if not originalAnims.idle1 then
originalAnims.idle1 = animateScript.idle.Animation1.AnimationId
originalAnims.idle2 = animateScript.idle.Animation2.AnimationId
originalAnims.walk = animateScript.walk.WalkAnim.AnimationId
end
animateScript.idle.Animation1.AnimationId = "rbxassetid://16163355836"
animateScript.idle.Animation2.AnimationId = "rbxassetid://16163355836"
animateScript.walk.WalkAnim.AnimationId = "rbxassetid://16163350920"
else
if originalAnims.idle1 then
animateScript.idle.Animation1.AnimationId = originalAnims.idle1
animateScript.idle.Animation2.AnimationId = originalAnims.idle2
animateScript.walk.WalkAnim.AnimationId = originalAnims.walk
end
end
task.wait(0.1)
animateScript.Disabled = false
for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do track:Stop(0) end
end
I3.MouseButton1Click:Connect(function()
Toggle({I3, "Disable\nEdgelord\nAnims", {0,0,0}, EdgelordAnims})
end)
local MagnetAudio = nil
local function ToggleMagnetAudio(state)
local char = player.Character
local root = char and char:FindFirstChild("HumanoidRootPart")
if not root then return end
if not MagnetAudio or MagnetAudio.Parent ~= root then
MagnetAudio = Instance.new("Sound")
MagnetAudio.Name = "MagnetForceAudio"
MagnetAudio.SoundId = "rbxassetid://9133844756"
MagnetAudio.Volume = 0.5
MagnetAudio.Looped = true
MagnetAudio.Parent = root
end
if state then
if not MagnetAudio.IsPlaying then MagnetAudio:Play() end
else
if MagnetAudio then MagnetAudio:Stop() end
end
end
I4.MouseButton1Click:Connect(function()
Toggle({I4, "Disable\nEdgelord\nMusic", Color3.fromRGB(255, 255, 255), ToggleMagnetAudio})
PressFx(I4)
end)
I5.MouseButton1Click:Connect(function()
TI5 = Toggle({I5, "Disable\nSelection", {0,0,0}, SelectExclusion})
end)
I6.MouseButton1Click:Connect(function() PressFx(I6) ExcludeAll(false) end)
I7.MouseButton1Click:Connect(function() PressFx(I7) ExcludeAll(true) end)
]]
