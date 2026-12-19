-- This file was formatted and cleaned using SigmaBot gg/Zame2JAGDr | Stylua

local Tab = {}
local Remote = game:GetService("ReplicatedStorage").RemoteEvents.GiveItem

local function GetItem(name, item)
    Tab:Button(name, function()
        Remote:FireServer(true, item)
    end)
end

GetItem("Get Chips", "Chips")
GetItem("Get Cola", "BloxyCola")
GetItem("Get Apple", "Apple")
GetItem("Get Pizza", "Pizza3")
GetItem("Get Cookie", "Cookie")
GetItem("Get Medkit", "MedKit")
GetItem("Get Cure", "Cure")
GetItem("Get Bat (Weapon)", "Bat")
GetItem("Get Teddy", "TeddyBloxpin")
GetItem("Get Sword", "LinkedSword")
GetItem("Get Lollipop", "Lollipop")
GetItem("Get Key", "Key")
GetItem("Get Planks", "Plank")

Tab:Line()
Tab:Button("Get Hammer", function()
    Remote:FireServer(true, "Hammer")
end)

Tab:Line()
Tab:Button("Police", function()
    Remote:FireServer("Gun", true)
end)

Tab:Line()
Tab:Button("Swat", function()
    Remote:FireServer("SwatGun", true)
end)

local function Teleport(name, destination)
    Tab:Line()
    Tab:Button(name, function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = destination
    end)
end

Teleport("Basement", CFrame.new(71, -15, -163))
Teleport("House", CFrame.new(-36, 3, -200))
Teleport("Hiding Spot", CFrame.new(-42.87, 6.43, -222.01))
Teleport("Attic", CFrame.new(-16, 35, -220))
Teleport("Store", CFrame.new(-422, 3, -121))
Teleport("Sewer", CFrame.new(129, 3, -125))
Teleport("Boss Room", CFrame.new(-39, -287, -1480))

Tab:Line()
Tab:Button("Kill Enemies", function()
    for _, enemy in pairs(game.Workspace.BadGuys:GetChildren()) do
        for i = 1, 50 do
            Remote:FireServer(enemy, 10)
            Remote:FireServer(enemy, 996)
            Remote:FireServer(enemy, 9)
            Remote:FireServer(enemy, 8)
        end
    end
end)

Tab:Line()
Tab:Button("Open Safe", function()
    Remote:FireServer(game.Workspace.CodeNote.SurfaceGui.TextLabel.Text)
end)

Tab:Line()
Tab:Button("Heal Instantly", function()
    for i = 1, 200 do
        task.wait(0.005)
        Remote:FireServer("Cat")
    end
end)

Tab:Line()
Tab:Button("Be Friends with Cat", function()
    Remote:FireServer()
end)

Tab:Line()
Tab:Button("Drop Tool", function()
    loadstring(game:HttpGet("https://pastebin.com/raw/ZYXmS4Sb"))()
end)

Tab:Line()
Tab:Button("Fly GUI", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Pro69Yes/sussy-Script/main/SecuredFlyGuiv3.lua"))()
end)
