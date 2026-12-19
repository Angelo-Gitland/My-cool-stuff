-- This file was formatted and cleaned using SigmaBot gg/Zame2JAGDr | Stylua

local library = loadstring(game:HttpGet("https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew", true))()
local window = library:CreateWindow("Hack A Business")

local myPlot
for _, plot in pairs(workspace.Plots:GetChildren()) do
    local profileImage = plot:FindFirstChild("ProfileImage", true)
    if profileImage and profileImage.Image == "rbxthumb://type=AvatarHeadShot&id=" .. game.Players.LocalPlayer.UserId .. "&w=420&h=420" then
        myPlot = plot
        break
    end
end

local collectCooldown = 1
_G.Collect = false
_G.Steal = false

local function Collect()
    task.spawn(function()
        while _G.Collect do
            pcall(function()
                if myPlot then
                    for _, d in pairs(myPlot:GetDescendants()) do
                        if d:IsA("TouchTransmitter") then
                            firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, d.Parent, 0)
                            task.wait()
                            firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, d.Parent, 1)
                        end
                    end
                end
            end)
            task.wait(collectCooldown)
        end
    end)
end

local function Steal()
    task.spawn(function()
        while _G.Steal do
            pcall(function()
                for _, plot in pairs(workspace.Plots:GetChildren()) do
                    for _, d in pairs(plot:GetDescendants()) do
                        if d.Name == "RobPrompt" and d.Enabled == true then
                            local promptParent = d.Parent.Parent
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = promptParent:GetPivot()
                            task.wait(0.2)
                            fireproximityprompt(d)
                            task.wait(0.2)
                            if myPlot and myPlot:FindFirstChild("PlayerSpawn") then
                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = myPlot.PlayerSpawn.CFrame
                            end
                            break
                        end
                    end
                end
            end)
            task.wait(0.5)
        end
    end)
end

window:AddSlider({
    ["text"] = "Collect Cooldown",
    ["flag"] = "slider1",
    ["value"] = 1,
    ["min"] = 1,
    ["max"] = 10,
    ["callback"] = function(val)
        collectCooldown = val
    end
})

window:AddToggle({
    ["text"] = "Auto Collect",
    ["flag"] = "toggle",
    ["state"] = false,
    ["callback"] = function(val)
        _G.Collect = val
        if val then
            Collect()
        end
    end
})

window:AddToggle({
    ["text"] = "Auto Steal",
    ["flag"] = "toggle",
    ["state"] = false,
    ["callback"] = function(val)
        _G.Steal = val
        if val then
            Steal()
        end
    end
})

window:AddButton({
    ["text"] = "Sell Best Zone",
    ["flag"] = "button",
    ["callback"] = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.SellRoad.Buyers.Amazing.Part.CFrame
    end
})

window:AddLabel({
    ["text"] = "YouTube: Tora IsMe"
})

window:Init()
