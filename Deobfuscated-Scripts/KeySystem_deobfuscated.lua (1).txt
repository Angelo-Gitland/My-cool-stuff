local v11 = game:GetService("Players")
local v12 = game:GetService("HttpService")
local v13 = game:GetService("TweenService")
local v14 = v11.LocalPlayer:WaitForChild("PlayerGui")
task.spawn(function()
  local v15 = request({Method = "GET", Url = "https://key-server-production-e99d.up.railway.app/ping"})
  warn("[KS] \226\154\160 Ping got status v15.StatusCode")
end)
local v16 = game:GetService("RbxAnalyticsService")
local v17 = v16:GetClientId()
v14:FindFirstChild("KeySystemGUI")
v14.KeySystemGUI:Destroy()
local v20 = Instance.new("ScreenGui")
v20.Name = "KeySystemGUI"
v20.ResetOnSpawn = false
v20.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
v20.DisplayOrder = 999
v20.IgnoreGuiInset = true
v20.Parent = v14
local v21 = Instance.new("BlurEffect")
v21.Size = 10
local v22 = game:GetService("Lighting")
v21.Parent = v22
local v23 = Instance.new("Frame")
v23.Size = UDim2.fromScale(1, 1)
v23.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
v23.BackgroundTransparency = 1
v23.BorderSizePixel = 0
v23.ZIndex = 100
v23.Parent = v20
local v26 = Instance.new("Frame")
v26.Size = UDim2.new(0, 340, 0, 210)
v26.AnchorPoint = Vector2.new(0.5, 0.5)
v26.Position = UDim2.new(0.5, 0, 0.53, 0)
v26.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
v26.BackgroundTransparency = 1
v26.BorderSizePixel = 0
v26.ZIndex = 101
v26.Parent = v20
local v30 = Instance.new("UICorner", v26)
v30.CornerRadius = UDim.new(0, 8)
local v32 = Instance.new("UIStroke", v26)
v32.Color = Color3.fromRGB(255, 255, 255)
v32.Transparency = 0.91
v32.Thickness = 1
local v34 = Instance.new("Frame", v26)
v34.Size = UDim2.new(1, 0, 0, 28)
v34.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
v34.BorderSizePixel = 0
v34.ZIndex = 102
local v37 = Instance.new("UICorner", v34)
v37.CornerRadius = UDim.new(0, 8)
local v39 = Instance.new("Frame", v34)
v39.Size = UDim2.new(1, 0, 0.5, 0)
v39.Position = UDim2.new(0, 0, 0.5, 0)
v39.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
v39.BorderSizePixel = 0
v39.ZIndex = 102
local v43 = Instance.new("TextLabel", v34)
v43.Size = UDim2.new(1, -40, 1, 0)
v43.Position = UDim2.new(0, 12, 0, 0)
v43.BackgroundTransparency = 1
v43.Text = "Key System"
v43.TextColor3 = Color3.fromRGB(130, 130, 130)
v43.Font = Enum.Font.Gotham
v43.TextSize = 11
v43.TextXAlignment = Enum.TextXAlignment.Left
v43.ZIndex = 103
local v47 = Instance.new("TextButton", v34)
v47.Size = UDim2.new(0, 16, 0, 16)
v47.AnchorPoint = Vector2.new(1, 0.5)
v47.Position = UDim2.new(1, -8, 0.5, 0)
v47.BackgroundTransparency = 1
v47.BorderSizePixel = 0
v47.Text = "\226\156\149"
v47.TextColor3 = Color3.fromRGB(100, 100, 100)
v47.TextTransparency = 1
v47.Font = Enum.Font.GothamBold
v47.TextSize = 11
v47.ZIndex = 104
v47.MouseEnter:Connect(function()
  local v54 = v13:Create(v47, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255, 255, 255)})
  v54:Play()
end)
v47.MouseLeave:Connect(function()
  local v59 = v13:Create(v47, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(100, 100, 100)})
  v59:Play()
end)
local v61 = Instance.new("Frame", v26)
v61.Size = UDim2.new(1, -32, 1, -44)
v61.Position = UDim2.new(0, 16, 0, 36)
v61.BackgroundTransparency = 1
v61.BorderSizePixel = 0
v61.ZIndex = 101
local v64 = Instance.new("TextLabel", v61)
v64.Size = UDim2.new(1, 0, 0, 26)
v64.Position = UDim2.new(0, 0, 0, 0)
v64.BackgroundTransparency = 1
v64.Text = "Synth Hub"
v64.TextColor3 = Color3.fromRGB(230, 230, 230)
v64.Font = Enum.Font.GothamBold
v64.TextSize = 20
v64.TextXAlignment = Enum.TextXAlignment.Center
v64.ZIndex = 102
local v68 = Instance.new("Frame", v61)
v68.Size = UDim2.new(1, 0, 0, 1)
v68.Position = UDim2.new(0, 0, 0, 34)
v68.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
v68.BackgroundTransparency = 0.92
v68.BorderSizePixel = 0
v68.ZIndex = 102
local v72 = Instance.new("Frame", v61)
v72.Size = UDim2.new(1, 0, 0, 30)
v72.Position = UDim2.new(0, 0, 0, 46)
v72.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
v72.BackgroundTransparency = 0
v72.BorderSizePixel = 0
v72.ZIndex = 102
local v76 = Instance.new("UICorner", v72)
v76.CornerRadius = UDim.new(0, 5)
local v78 = Instance.new("UIStroke", v72)
v78.Color = Color3.fromRGB(255, 255, 255)
v78.Transparency = 0.91
v78.Thickness = 1
local v80 = Instance.new("TextBox", v72)
v80.Size = UDim2.new(1, -16, 1, 0)
v80.Position = UDim2.new(0, 10, 0, 0)
v80.BackgroundTransparency = 1
v80.PlaceholderText = "Enter key..."
v80.PlaceholderColor3 = Color3.fromRGB(80, 80, 80)
v80.Text = ""
v80.TextColor3 = Color3.fromRGB(210, 210, 210)
v80.Font = Enum.Font.Code
v80.TextSize = 11
v80.TextXAlignment = Enum.TextXAlignment.Left
v80.ClearTextOnFocus = false
v80.ZIndex = 103
local v85 = Instance.new("TextButton", v61)
v85.Size = UDim2.new(0, 100, 0, 28)
v85.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
v85.BackgroundTransparency = 0
v85.BorderSizePixel = 0
v85.Text = "Get Key"
v85.TextColor3 = Color3.fromRGB(190, 190, 190)
v85.Font = Enum.Font.Gotham
v85.TextSize = 11
v85.ZIndex = 102
v85.AutoButtonColor = false
local v89 = Instance.new("UICorner", v85)
v89.CornerRadius = UDim.new(0, 5)
local v91 = Instance.new("UIStroke", v85)
v91.Color = Color3.fromRGB(255, 255, 255)
v91.Transparency = 0.91
v91.Thickness = 1
v85.MouseEnter:Connect(function()
  local v97 = v13:Create(v85, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255, 255, 255), BackgroundColor3 = Color3.fromRGB(42, 42, 42)})
  v97:Play()
end)
v85.MouseLeave:Connect(function()
  local v103 = v13:Create(v85, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(190, 190, 190), BackgroundColor3 = Color3.fromRGB(30, 30, 30)})
  v103:Play()
end)
v85.Position = UDim2.new(0, 0, 0, 88)
local v106 = Instance.new("TextButton", v61)
v106.Size = UDim2.new(0, 100, 0, 28)
v106.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
v106.BackgroundTransparency = 0
v106.BorderSizePixel = 0
v106.Text = "Submit"
v106.TextColor3 = Color3.fromRGB(190, 190, 190)
v106.Font = Enum.Font.Gotham
v106.TextSize = 11
v106.ZIndex = 102
v106.AutoButtonColor = false
local v110 = Instance.new("UICorner", v106)
v110.CornerRadius = UDim.new(0, 5)
local v112 = Instance.new("UIStroke", v106)
v112.Color = Color3.fromRGB(255, 255, 255)
v112.Transparency = 0.91
v112.Thickness = 1
v106.MouseEnter:Connect(function()
  local v118 = v13:Create(v106, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255, 255, 255), BackgroundColor3 = Color3.fromRGB(42, 42, 42)})
  v118:Play()
end)
v106.MouseLeave:Connect(function()
  local v124 = v13:Create(v106, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(190, 190, 190), BackgroundColor3 = Color3.fromRGB(30, 30, 30)})
  v124:Play()
end)
v106.Position = UDim2.new(0, 104, 0, 88)
local v127 = Instance.new("TextButton", v61)
v127.Size = UDim2.new(0, 100, 0, 28)
v127.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
v127.BackgroundTransparency = 0
v127.BorderSizePixel = 0
v127.Text = "Discord"
v127.TextColor3 = Color3.fromRGB(190, 190, 190)
v127.Font = Enum.Font.Gotham
v127.TextSize = 11
v127.ZIndex = 102
v127.AutoButtonColor = false
local v131 = Instance.new("UICorner", v127)
v131.CornerRadius = UDim.new(0, 5)
local v133 = Instance.new("UIStroke", v127)
v133.Color = Color3.fromRGB(255, 255, 255)
v133.Transparency = 0.91
v133.Thickness = 1
v127.MouseEnter:Connect(function()
  local v139 = v13:Create(v127, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(255, 255, 255), BackgroundColor3 = Color3.fromRGB(42, 42, 42)})
  v139:Play()
end)
v127.MouseLeave:Connect(function()
  local v145 = v13:Create(v127, TweenInfo.new(0.12), {TextColor3 = Color3.fromRGB(190, 190, 190), BackgroundColor3 = Color3.fromRGB(30, 30, 30)})
  v145:Play()
end)
v127.Position = UDim2.new(0, 208, 0, 88)
local v148 = Instance.new("TextLabel", v61)
v148.Size = UDim2.new(1, 0, 0, 13)
v148.Position = UDim2.new(0, 0, 1, -13)
v148.BackgroundTransparency = 1
v148.Text = ""
v148.TextColor3 = Color3.fromRGB(160, 160, 160)
v148.TextTransparency = 0.1
v148.Font = Enum.Font.Gotham
v148.TextSize = 10
v148.TextXAlignment = Enum.TextXAlignment.Center
v148.ZIndex = 102
v23.BackgroundTransparency = 1
v26.BackgroundTransparency = 1
v47.TextTransparency = 1
v85.BackgroundTransparency = 1
v85.TextTransparency = 1
v106.BackgroundTransparency = 1
v106.TextTransparency = 1
v127.BackgroundTransparency = 1
v127.TextTransparency = 1
local v153 = v13:Create(v23, TweenInfo.new(0.4, Enum.EasingStyle.Linear), {BackgroundTransparency = 0.55})
v153:Play()
local v157 = v13:Create(v26, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0, Position = UDim2.fromScale(0.5, 0.5)})
v157:Play()
task.delay(0.28, function()
  local v159 = TweenInfo.new(0.22, Enum.EasingStyle.Linear)
  local v160 = v13:Create(v47, v159, {TextTransparency = 0})
  v160:Play()
  local v162 = v13:Create(v85, v159, {BackgroundTransparency = 0, TextTransparency = 0})
  v162:Play()
  local v164 = v13:Create(v106, v159, {BackgroundTransparency = 0, TextTransparency = 0})
  v164:Play()
  local v166 = v13:Create(v127, v159, {BackgroundTransparency = 0, TextTransparency = 0})
  v166:Play()
end)
v47.MouseButton1Click:Connect(function()
  local v169 = TweenInfo.new(0.28, Enum.EasingStyle.Linear)
  local v170 = v13:Create(v23, v169, {BackgroundTransparency = 1})
  v170:Play()
  local v172 = v13:Create(v26, v169, {BackgroundTransparency = 1})
  v172:Play()
  local v174 = v13:Create(v47, v169, {TextTransparency = 1})
  v174:Play()
  local v176 = v13:Create(v85, v169, {BackgroundTransparency = 1, TextTransparency = 1})
  v176:Play()
  local v178 = v13:Create(v106, v169, {BackgroundTransparency = 1, TextTransparency = 1})
  v178:Play()
  local v180 = v13:Create(v127, v169, {BackgroundTransparency = 1, TextTransparency = 1})
  v180:Play()
  task.delay(0.32, function()
    v20:Destroy()
    v21:Destroy()
  end)
end)
v85.MouseButton1Click:Connect(function()
  setclipboard("https://work.ink/2nZg/checkpoint-one")
  v148.Text = "Copied to clipboard!"
  v148.TextColor3 = Color3.fromRGB(120, 210, 120)
  v148.TextTransparency = 0.05
  task.delay(2, function()
    v148.Text = ""
  end)
end)
v127.MouseButton1Click:Connect(function()
  setclipboard("https://discord.gg/UXgGqZ7w3v")
  v148.Text = "Copied to clipboard!"
  v148.TextColor3 = Color3.fromRGB(114, 137, 218)
  v148.TextTransparency = 0.05
  task.delay(2, function()
    v148.Text = ""
  end)
  task.spawn(function()
    local v188 = v12:GenerateGUID(false)
    local v189 = v12:JSONEncode({cmd = "INVITE_BROWSER", nonce = v188, args = {code = "UXgGqZ7w3v"}})
    request({Body = v189, Url = "http://127.0.0.1:6463/rpc?v=1", Method = "POST", Headers = {Origin = "https://discord.com", ["Content-Type"] = "application/json"}})
  end)
  task.spawn(function()
    local v191 = v12:GenerateGUID(false)
    local v192 = v12:JSONEncode({cmd = "INVITE_BROWSER", nonce = v191, args = {code = "UXgGqZ7w3v"}})
    request({Body = v192, Url = "http://127.0.0.1:6464/rpc?v=1", Method = "POST", Headers = {Origin = "https://discord.com", ["Content-Type"] = "application/json"}})
  end)
  task.spawn(function()
    local v194 = v12:GenerateGUID(false)
    local v195 = v12:JSONEncode({cmd = "INVITE_BROWSER", nonce = v194, args = {code = "UXgGqZ7w3v"}})
    request({Body = v195, Url = "http://127.0.0.1:6465/rpc?v=1", Method = "POST", Headers = {Origin = "https://discord.com", ["Content-Type"] = "application/json"}})
  end)
  task.spawn(function()
    local v197 = v12:GenerateGUID(false)
    local v198 = v12:JSONEncode({cmd = "INVITE_BROWSER", nonce = v197, args = {code = "UXgGqZ7w3v"}})
    request({Body = v198, Url = "http://127.0.0.1:6466/rpc?v=1", Method = "POST", Headers = {Origin = "https://discord.com", ["Content-Type"] = "application/json"}})
  end)
  task.spawn(function()
    local v200 = v12:GenerateGUID(false)
    local v201 = v12:JSONEncode({cmd = "INVITE_BROWSER", nonce = v200, args = {code = "UXgGqZ7w3v"}})
    request({Body = v201, Url = "http://127.0.0.1:6467/rpc?v=1", Method = "POST", Headers = {Origin = "https://discord.com", ["Content-Type"] = "application/json"}})
  end)
  task.spawn(function()
    local v203 = v12:GenerateGUID(false)
    local v204 = v12:JSONEncode({cmd = "INVITE_BROWSER", nonce = v203, args = {code = "UXgGqZ7w3v"}})
    request({Body = v204, Url = "http://127.0.0.1:6468/rpc?v=1", Method = "POST", Headers = {Origin = "https://discord.com", ["Content-Type"] = "application/json"}})
  end)
  task.spawn(function()
    local v206 = v12:GenerateGUID(false)
    local v207 = v12:JSONEncode({cmd = "INVITE_BROWSER", nonce = v206, args = {code = "UXgGqZ7w3v"}})
    request({Body = v207, Url = "http://127.0.0.1:6469/rpc?v=1", Method = "POST", Headers = {Origin = "https://discord.com", ["Content-Type"] = "application/json"}})
  end)
  task.spawn(function()
    local v209 = v12:GenerateGUID(false)
    local v210 = v12:JSONEncode({cmd = "INVITE_BROWSER", nonce = v209, args = {code = "UXgGqZ7w3v"}})
    request({Body = v210, Url = "http://127.0.0.1:6470/rpc?v=1", Method = "POST", Headers = {Origin = "https://discord.com", ["Content-Type"] = "application/json"}})
  end)
  task.spawn(function()
    local v212 = v12:GenerateGUID(false)
    local v213 = v12:JSONEncode({cmd = "INVITE_BROWSER", nonce = v212, args = {code = "UXgGqZ7w3v"}})
    request({Body = v213, Url = "http://127.0.0.1:6471/rpc?v=1", Method = "POST", Headers = {Origin = "https://discord.com", ["Content-Type"] = "application/json"}})
  end)
  task.spawn(function()
    local v215 = v12:GenerateGUID(false)
    local v216 = v12:JSONEncode({cmd = "INVITE_BROWSER", nonce = v215, args = {code = "UXgGqZ7w3v"}})
    request({Body = v216, Url = "http://127.0.0.1:6472/rpc?v=1", Method = "POST", Headers = {Origin = "https://discord.com", ["Content-Type"] = "application/json"}})
  end)
end)
local v218 = readfile("ks_key.txt")
v218:match("%S")
local v220 = v218:match("^%s*(.-)%s*$")
v80.Text = v220
v148.Text = "Saved key loaded \226\128\148 press Submit"
v148.TextColor3 = Color3.fromRGB(140, 140, 140)
v148.TextTransparency = 0.05
v106.MouseButton1Click:Connect(function()
  local v223 = v220:match("^%s*(.-)%s*$")
  v106.Text = "..."
  v148.Text = "Checking..."
  v148.TextColor3 = Color3.fromRGB(140, 140, 140)
  v148.TextTransparency = 0.05
  task.spawn(function()
    local v225 = v12:JSONEncode({key = v223, hwid = "v17"})
    local v226 = request({Body = v225, Url = "https://key-server-production-e99d.up.railway.app/validate", Method = "POST", Headers = {["Content-Type"] = "application/json"}})
    warn("[KS] Status=v226.StatusCode Body=v226.Body")
    v148.Text = "Network error"
    v148.TextColor3 = Color3.fromRGB(255, 120, 80)
    v148.TextTransparency = 0.05
    v106.Text = "Submit"
  end)
end)
v80.FocusLost:Connect(function()
end)
