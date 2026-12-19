
shared.LoaderTitle = "Subscribe To MozilOnTop";
shared.LoaderKeyFrames = {
    [1] = {
        1,
        10
    },
    [2] = {
        2,
        30
    },
    [3] = {
        3,
        60
    },
    [4] = {
        2,
        100
    }
};
local v2 = {
    LoaderData = {
        Name = shared.LoaderTitle or "A Loader",
        Colors = shared.LoaderColors or {
            Main = Color3.fromRGB(0, 0, 0),
            Topic = Color3.fromRGB(200, 200, 200),
            Title = Color3.fromRGB(255, 255, 255),
            LoaderBackground = Color3.fromRGB(40, 40, 40),
            LoaderSplash = Color3.fromRGB(130, 36, 212)
        }
    },
    Keyframes = shared.LoaderKeyFrames or {
        [1] = {
            1,
            10
        },
        [2] = {
            2,
            30
        },
        [3] = {
            3,
            60
        },
        [4] = {
            2,
            100
        }
    }
};
local v3 = {
    [1] = "",
    [2] = "",
    [3] = "",
    [4] = ""
};
function TweenObject(v178, v179, v180)
    game.TweenService:Create(v178, TweenInfo.new(v179, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), v180):Play();
end
function CreateObject(v181, v182)
    local v183 = Instance.new(v181);
    local v184;
    for v416, v417 in pairs(v182) do
        if (v416 ~= "Parent") then
            v183[v416] = v417;
        else
            v184 = v417;
        end
    end
    v183.Parent = v184;
    return v183;
end
local function v4(v186, v187)
    local v188 = Instance.new("UICorner");
    v188.CornerRadius = UDim.new(0, v186);
    v188.Parent = v187;
end
local v5 = CreateObject("ScreenGui", {
    Name = "Core",
    Parent = game.CoreGui
});
local v6 = CreateObject("Frame", {
    Name = "Main",
    Parent = v5,
    BackgroundColor3 = v2.LoaderData.Colors.Main,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Size = UDim2.new(0, 0, 0, 0)
});
v4(12, v6);
local v7 = CreateObject("ImageLabel", {
    Name = "UserImage",
    Parent = v6,
    BackgroundTransparency = 1,
    Image = "rbxassetid://81767899440204",
    Position = UDim2.new(0, 15, 0, 10),
    Size = UDim2.new(0, 50, 0, 50)
});
v4(25, v7);
local v8 = CreateObject("TextLabel", {
    Name = "UserName",
    Parent = v6,
    BackgroundTransparency = 1,
    Text = "Youtube: MozilOnTop",
    Position = UDim2.new(0, 75, 0, 10),
    Size = UDim2.new(0, 200, 0, 50),
    Font = Enum.Font.GothamBold,
    TextColor3 = v2.LoaderData.Colors.Title,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left
});
local v9 = CreateObject("TextLabel", {
    Name = "Top",
    TextTransparency = 1,
    Parent = v6,
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 30, 0, 70),
    Size = UDim2.new(0, 301, 0, 20),
    Font = Enum.Font.Gotham,
    Text = "Loader",
    TextColor3 = v2.LoaderData.Colors.Topic,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
});
local v10 = CreateObject("TextLabel", {
    Name = "Title",
    Parent = v6,
    TextTransparency = 1,
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 30, 0, 90),
    Size = UDim2.new(0, 301, 0, 46),
    Font = Enum.Font.Gotham,
    RichText = true,
    Text = "<b>" .. v2.LoaderData.Name .. "</b>",
    TextColor3 = v2.LoaderData.Colors.Title,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left
});
local v11 = CreateObject("Frame", {
    Name = "BG",
    Parent = v6,
    AnchorPoint = Vector2.new(0.5, 0),
    BackgroundTransparency = 1,
    BackgroundColor3 = v2.LoaderData.Colors.LoaderBackground,
    BorderSizePixel = 0,
    Position = UDim2.new(0.5, 0, 0, 70),
    Size = UDim2.new(0.8500000238418579, 0, 0, 24)
});
v4(8, v11);
local v12 = CreateObject("Frame", {
    Name = "Progress",
    Parent = v11,
    BackgroundColor3 = v2.LoaderData.Colors.LoaderSplash,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Size = UDim2.new(0, 0, 0, 24)
});
v4(8, v12);
local v13 = CreateObject("TextLabel", {
    Name = "StepLabel",
    Parent = v6,
    BackgroundTransparency = 1,
    Position = UDim2.new(0.5, 0, 1, - 25),
    Size = UDim2.new(1, - 20, 0, 20),
    Font = Enum.Font.Gotham,
    Text = "",
    TextColor3 = v2.LoaderData.Colors.Topic,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Center,
    AnchorPoint = Vector2.new(0.5, 0.5)
});
function UpdateStepText(v191)
    v13.Text = v3[v191] or "" ;
end
function UpdatePercentage(v193, v194)
    TweenObject(v12, 0.5, {
        Size = UDim2.new(v193 / 100, 0, 0, 24)
    });
    UpdateStepText(v194);
end
TweenObject(v6, 0.25, {
    Size = UDim2.new(0, 346, 0, 121)
});
wait();
TweenObject(v9, 0.5, {
    TextTransparency = 0
});
TweenObject(v10, 0.5, {
    TextTransparency = 0
});
TweenObject(v11, 0.5, {
    BackgroundTransparency = 0
});
TweenObject(v12, 0.5, {
    BackgroundTransparency = 0
});
for v195, v196 in pairs(v2.Keyframes) do
    wait(v196[1]);
    UpdatePercentage(v196[2], v195);
end
UpdatePercentage(100, 4);
TweenObject(v9, 0.5, {
    TextTransparency = 1
});
TweenObject(v10, 0.5, {
    TextTransparency = 1
});
TweenObject(v11, 0.5, {
    BackgroundTransparency = 1
});
TweenObject(v12, 0.5, {
    BackgroundTransparency = 1
});
wait(0.5);
TweenObject(v6, 0.25, {
    Size = UDim2.new(0, 0, 0, 0)
});
wait(0.25);
v5:Destroy();
repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")

local LP = Players.LocalPlayer
local PG = LP:WaitForChild("PlayerGui")

if PG:FindFirstChild("MM2HUB_Mini") then
    PG.MM2HUB_Mini:Destroy()
end

_G.WeaponToSpawn = _G.WeaponToSpawn or "Harvester"
_G.WeaponQuantity = _G.WeaponQuantity or 1

local autofarmEnabled = false
local currentSpeed = 20
local farmCoinType = "Egg"
local farming = true
local bag_full = false

local function mk(c, p)
    local i = Instance.new(c)
    for k, v in pairs(p or {}) do i[k] = v end
    return i
end

local function corner(o, r)
    mk("UICorner", {CornerRadius = UDim.new(0, r), Parent = o})
end

local function stroke(o, t, c)
    mk("UIStroke", {
        Thickness = t,
        Color = c,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent = o
    })
end

local function pad(o, n)
    mk("UIPadding", {
        PaddingLeft = UDim.new(0, n),
        PaddingRight = UDim.new(0, n),
        PaddingTop = UDim.new(0, n),
        PaddingBottom = UDim.new(0, n),
        Parent = o
    })
end

local function vlist(o, p)
    return mk("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, p),
        Parent = o
    })
end

local function makeDraggable(handle, target)
    local dragging = false
    local startPos, startInput

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            startInput = input.Position
            startPos = target.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    handle.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch then
            local d = input.Position - startInput
            target.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y
            )
        end
    end)
end

local Gui = mk("ScreenGui", {
    Name = "MM2HUB_Mini",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    Parent = PG
})

local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(900, 600)
local baseScale = math.clamp(viewport.X / 900, 0.72, 0.95)
local Scale = mk("UIScale", {Scale = baseScale, Parent = Gui})

local Main = mk("Frame", {
    Size = UDim2.new(0, 460, 0, 270),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.fromRGB(18, 18, 20),
    BorderSizePixel = 0,
    Parent = Gui
})
corner(Main, 14)
stroke(Main, 2, Color3.fromRGB(40, 40, 45))

local Top = mk("Frame", {
    Size = UDim2.new(1, 0, 0, 38),
    BackgroundColor3 = Color3.fromRGB(22, 22, 26),
    BorderSizePixel = 0,
    Parent = Main
})
corner(Top, 14)

mk("Frame", {
    Size = UDim2.new(1, 0, 0, 14),
    Position = UDim2.new(0, 0, 1, -14),
    BackgroundColor3 = Color3.fromRGB(22, 22, 26),
    BorderSizePixel = 0,
    Parent = Top
})

mk("TextLabel", {
    Size = UDim2.new(1, -90, 1, 0),
    Position = UDim2.new(0, 12, 0, 0),
    BackgroundTransparency = 1,
    Text = "MozilOnTop • Murder Mystery 2",
    TextColor3 = Color3.fromRGB(235, 235, 235),
    Font = Enum.Font.GothamSemibold,
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = Top
})

local Close = mk("TextButton", {
    Size = UDim2.new(0, 72, 0, 26),
    Position = UDim2.new(1, -80, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = Color3.fromRGB(42, 18, 18),
    BorderSizePixel = 0,
    Text = "Close",
    TextColor3 = Color3.fromRGB(255, 220, 220),
    Font = Enum.Font.GothamSemibold,
    TextSize = 13,
    Parent = Top
})
corner(Close, 10)
stroke(Close, 1, Color3.fromRGB(120, 40, 40))

local Body = mk("Frame", {
    Size = UDim2.new(1, 0, 1, -38),
    Position = UDim2.new(0, 0, 0, 38),
    BackgroundTransparency = 1,
    Parent = Main
})

local Side = mk("Frame", {
    Size = UDim2.new(0, 130, 1, 0),
    BackgroundColor3 = Color3.fromRGB(20, 20, 24),
    BorderSizePixel = 0,
    Parent = Body
})
stroke(Side, 1, Color3.fromRGB(35, 35, 40))
pad(Side, 10)

local SideList = mk("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Parent = Side
})
vlist(SideList, 8)

local Pages = mk("Frame", {
    Size = UDim2.new(1, -130, 1, 0),
    Position = UDim2.new(0, 130, 0, 0),
    BackgroundTransparency = 1,
    Parent = Body
})
pad(Pages, 10)

local function card(parent, h)
    local f = mk("Frame", {
        Size = UDim2.new(1, 0, 0, h),
        BackgroundColor3 = Color3.fromRGB(24, 24, 28),
        BorderSizePixel = 0,
        Parent = parent
    })
    corner(f, 12)
    stroke(f, 1, Color3.fromRGB(40, 40, 46))
    pad(f, 10)
    return f
end

local function label(parent, t, size, bold, color)
    return mk("TextLabel", {
        Size = UDim2.new(1, 0, 0, size + 6),
        BackgroundTransparency = 1,
        Text = t,
        TextColor3 = color or Color3.fromRGB(235, 235, 235),
        Font = bold and Enum.Font.GothamSemibold or Enum.Font.Gotham,
        TextSize = size,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        Parent = parent
    })
end

local function button(parent, t, cb)
    local b = mk("TextButton", {
        Size = UDim2.new(0, 120, 0, 30),
        BackgroundColor3 = Color3.fromRGB(35, 35, 42),
        BorderSizePixel = 0,
        Text = t,
        TextColor3 = Color3.fromRGB(235, 235, 235),
        Font = Enum.Font.GothamSemibold,
        TextSize = 13,
        Parent = parent
    })
    corner(b, 10)
    stroke(b, 1, Color3.fromRGB(60, 60, 70))
    b.MouseButton1Click:Connect(function()
        if typeof(cb) == "function" then cb() end
    end)
    return b
end

local function textbox(parent, defaultText, onChange)
    local box = mk("TextBox", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundColor3 = Color3.fromRGB(16, 16, 18),
        BorderSizePixel = 0,
        Text = tostring(defaultText or ""),
        ClearTextOnFocus = false,
        TextColor3 = Color3.fromRGB(240, 240, 240),
        PlaceholderColor3 = Color3.fromRGB(120, 120, 120),
        Font = Enum.Font.Gotham,
        TextSize = 13,
        Parent = parent
    })
    corner(box, 10)
    stroke(box, 1, Color3.fromRGB(50, 50, 60))
    box.FocusLost:Connect(function()
        if typeof(onChange) == "function" then onChange(box.Text) end
    end)
    return box
end

local function stepper(parent, getV, setV, minV, maxV)
    local row = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundTransparency = 1,
        Parent = parent
    })

    local minus = mk("TextButton", {
        Size = UDim2.new(0, 30, 0, 30),
        BackgroundColor3 = Color3.fromRGB(35, 35, 42),
        BorderSizePixel = 0,
        Text = "-",
        TextColor3 = Color3.fromRGB(235, 235, 235),
        Font = Enum.Font.GothamSemibold,
        TextSize = 16,
        Parent = row
    })
    corner(minus, 10)
    stroke(minus, 1, Color3.fromRGB(60, 60, 70))

    local plus = mk("TextButton", {
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(1, -30, 0, 0),
        BackgroundColor3 = Color3.fromRGB(35, 35, 42),
        BorderSizePixel = 0,
        Text = "+",
        TextColor3 = Color3.fromRGB(235, 235, 235),
        Font = Enum.Font.GothamSemibold,
        TextSize = 16,
        Parent = row
    })
    corner(plus, 10)
    stroke(plus, 1, Color3.fromRGB(60, 60, 70))

    local val = mk("TextLabel", {
        Size = UDim2.new(1, -70, 1, 0),
        Position = UDim2.new(0, 35, 0, 0),
        BackgroundTransparency = 1,
        Text = tostring(getV()),
        TextColor3 = Color3.fromRGB(200, 200, 200),
        Font = Enum.Font.GothamSemibold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Center,
        Parent = row
    })

    local function refresh()
        val.Text = tostring(getV())
    end

    minus.MouseButton1Click:Connect(function()
        local v = math.clamp(getV() - 1, minV, maxV)
        setV(v)
        refresh()
    end)

    plus.MouseButton1Click:Connect(function()
        local v = math.clamp(getV() + 1, minV, maxV)
        setV(v)
        refresh()
    end)

    refresh()
    return refresh
end

local function toggle(parent, initial, onChange)
    local state = initial and true or false
    local b = mk("TextButton", {
        Size = UDim2.new(0, 120, 0, 30),
        BackgroundColor3 = state and Color3.fromRGB(18, 46, 26) or Color3.fromRGB(42, 18, 18),
        BorderSizePixel = 0,
        Text = state and "ON" or "OFF",
        TextColor3 = Color3.fromRGB(235, 235, 235),
        Font = Enum.Font.GothamSemibold,
        TextSize = 13,
        Parent = parent
    })
    corner(b, 999)
    stroke(b, 1, Color3.fromRGB(60, 60, 70))

    local function set(v)
        state = v and true or false
        b.Text = state and "ON" or "OFF"
        b.BackgroundColor3 = state and Color3.fromRGB(18, 46, 26) or Color3.fromRGB(42, 18, 18)
        if typeof(onChange) == "function" then onChange(state) end
    end

    b.MouseButton1Click:Connect(function()
        set(not state)
    end)

    return {Set = set, Get = function() return state end, Button = b}
end

local function slider(parent, minV, maxV, defaultV, onChange)
    local wrap = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1,
        Parent = parent
    })

    local bar = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 14),
        Position = UDim2.new(0, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(16, 16, 18),
        BorderSizePixel = 0,
        Parent = wrap
    })
    corner(bar, 999)
    stroke(bar, 1, Color3.fromRGB(50, 50, 60))

    local fill = mk("Frame", {
        Size = UDim2.new(0, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(70, 70, 95),
        BorderSizePixel = 0,
        Parent = bar
    })
    corner(fill, 999)

    local valueLabel = mk("TextLabel", {
        Size = UDim2.new(0, 60, 1, 0),
        Position = UDim2.new(1, -60, 0, 0),
        BackgroundTransparency = 1,
        Text = tostring(defaultV),
        TextColor3 = Color3.fromRGB(200, 200, 200),
        Font = Enum.Font.GothamSemibold,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Right,
        Parent = wrap
    })

    minV = tonumber(minV) or 1
    maxV = tonumber(maxV) or 100
    local current = math.clamp(tonumber(defaultV) or minV, minV, maxV)
    local dragging = false

    local function setValue(v)
        current = math.clamp(math.floor(v + 0.5), minV, maxV)
        local pct = (current - minV) / (maxV - minV)
        fill.Size = UDim2.new(pct, 0, 1, 0)
        valueLabel.Text = tostring(current)
        if typeof(onChange) == "function" then onChange(current) end
    end

    local function fromX(x)
        local p = bar.AbsolutePosition.X
        local s = bar.AbsoluteSize.X
        local pct = math.clamp((x - p) / s, 0, 1)
        setValue(minV + pct * (maxV - minV))
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            fromX(input.Position.X)
        end
    end)

    bar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    bar.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            fromX(input.Position.X)
        end
    end)

    setValue(current)
    return {Set = setValue, Get = function() return current end}
end

local itemList = {
    Harvester = "Harvester",
    Gingerscope = "Gingerscope",
    Icepiercer = "Icepiercer",
    VampireGun = "VampireGun",
    VampireAxe = "VampireAxe",
    TravelerAxe = "TravelerAxe",
    Spirit = "WraithKnife",
    ChromaWatergun = "WatergunChroma",
    TraverGunChroma = "TravelerGunChroma",
    BaubleChroma = "BaubleChroma",
    Flora = "Flora",
    Bloom = "Bloom",
    TravelerGun = "TravelerGun",
    TreeKnife2023 = "TreeKnife2023"
}

local PlayerData = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("ProfileData"))
local PlayerWeapons = PlayerData.Weapons

local function spawnItem(name)
    if not PlayerWeapons.Owned[name] then
        PlayerWeapons.Owned[name] = 1
    else
        PlayerWeapons.Owned[name] += 1
    end

    RunService:BindToRenderStep("InventoryUpdate", 0, function()
        PlayerData.Weapons = PlayerWeapons
    end)

    if LP.Character then
        LP.Character:BreakJoints()
    end
end

local function spawnGodly()
    local weaponName = tostring(_G.WeaponToSpawn or "")
    local quantity = tonumber(_G.WeaponQuantity) or 1
    quantity = math.clamp(math.floor(quantity + 0.5), 1, 10)

    local mapped = itemList[weaponName]
    if not mapped then return end

    for i = 1, quantity do
        spawnItem(mapped)
        task.wait(0.1)
    end
end

local function makeTabBtn(text)
    local b = mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = Color3.fromRGB(26, 26, 32),
        BorderSizePixel = 0,
        Text = text,
        TextColor3 = Color3.fromRGB(235, 235, 235),
        Font = Enum.Font.GothamSemibold,
        TextSize = 13,
        Parent = SideList
    })
    corner(b, 10)
    stroke(b, 1, Color3.fromRGB(45, 45, 55))
    return b
end

local PageSpawner = mk("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Visible = false,
    Parent = Pages
})

local PageDuper = mk("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Visible = false,
    Parent = Pages
})

local PageFarm = mk("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Visible = false,
    Parent = Pages
})

local FarmScroll = mk("ScrollingFrame", {
    Size = UDim2.new(1, 0, 1, 0),
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ScrollBarThickness = 4,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Parent = PageFarm
})

vlist(PageSpawner, 10)
vlist(PageDuper, 10)
vlist(FarmScroll, 10)

local Tabs = {
    Spawner = makeTabBtn("Spawner"),
    Duper = makeTabBtn("Duper"),
    Farm = makeTabBtn("Farm")
}

local function showPage(which)
    for _, b in pairs(Tabs) do
        b.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
    end
    PageSpawner.Visible = false
    PageDuper.Visible = false
    PageFarm.Visible = false

    if which == "Spawner" then
        Tabs.Spawner.BackgroundColor3 = Color3.fromRGB(34, 34, 44)
        PageSpawner.Visible = true
    elseif which == "Duper" then
        Tabs.Duper.BackgroundColor3 = Color3.fromRGB(34, 34, 44)
        PageDuper.Visible = true
    else
        Tabs.Farm.BackgroundColor3 = Color3.fromRGB(34, 34, 44)
        PageFarm.Visible = true
    end
end

Tabs.Spawner.MouseButton1Click:Connect(function() showPage("Spawner") end)
Tabs.Duper.MouseButton1Click:Connect(function() showPage("Duper") end)
Tabs.Farm.MouseButton1Click:Connect(function() showPage("Farm") end)

do
    local c1 = card(PageSpawner, 130)
    label(c1, "Weapon", 13, true)
    local wbox = textbox(c1, _G.WeaponToSpawn, function(v)
        _G.WeaponToSpawn = tostring(v)
    end)
    wbox.Position = UDim2.new(0, 0, 0, 30)

    label(c1, "Amount", 13, true).Position = UDim2.new(0, 0, 0, 68)
    local function getQ() return tonumber(_G.WeaponQuantity) or 1 end
    local function setQ(v) _G.WeaponQuantity = v end
    local rowRefresh = stepper(c1, getQ, setQ, 1, 10)
    for _, ch in ipairs(c1:GetChildren()) do
        if ch:IsA("Frame") and ch.BackgroundTransparency == 1 and ch.Size.Y.Offset == 30 then
            ch.Position = UDim2.new(0, 0, 0, 88)
        end
    end
    rowRefresh()

    local c2 = card(PageSpawner, 70)
    local row = mk("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Parent = c2
    })
    local b1 = button(row, "Spawn", function()
        spawnGodly()
    end)
    b1.Position = UDim2.new(0.5, 0, 0.5, 0)
    b1.AnchorPoint = Vector2.new(0.5, 0.5)
end

do
    local c1 = card(PageDuper, 130)
    label(c1, "Weapon", 13, true)
    textbox(c1, _G.WeaponToSpawn, function(v)
        _G.WeaponToSpawn = tostring(v)
    end).Position = UDim2.new(0, 0, 0, 30)

    label(c1, "Amount", 13, true).Position = UDim2.new(0, 0, 0, 68)
    local function getQ() return tonumber(_G.WeaponQuantity) or 1 end
    local function setQ(v) _G.WeaponQuantity = v end
    local ref = stepper(c1, getQ, setQ, 1, 10)
    for _, ch in ipairs(c1:GetChildren()) do
        if ch:IsA("Frame") and ch.BackgroundTransparency == 1 and ch.Size.Y.Offset == 30 then
            ch.Position = UDim2.new(0, 0, 0, 88)
        end
    end
    ref()

    local c2 = card(PageDuper, 60)
    label(c2, "Duper UI only (no dupe logic here).", 12, false, Color3.fromRGB(170, 170, 170))
end

local farmStatusLabel

local function updateFarmStatus()
    if not farmStatusLabel then return end
    local st = autofarmEnabled and "ON" or "OFF"
    farmStatusLabel.Text = "Farm: " .. st .. " • " .. tostring(farmCoinType) .. " • " .. tostring(currentSpeed)
end

do
    local c1 = card(FarmScroll, 70)
    label(c1, "AutoFarm", 13, true)
    local t = toggle(c1, false, function(v)
        autofarmEnabled = v
        updateFarmStatus()
    end)
    t.Button.Position = UDim2.new(1, 0, 0, 28)
    t.Button.AnchorPoint = Vector2.new(1, 0)

    local c2 = card(FarmScroll, 90)
    label(c2, "Speed", 13, true)
    slider(c2, 5, 100, currentSpeed, function(v)
        currentSpeed = v
        updateFarmStatus()
    end).Set(currentSpeed)

    local c3 = card(FarmScroll, 70)
    label(c3, "Coin", 13, true)
    local coinBtn = mk("TextButton", {
        Size = UDim2.new(0, 120, 0, 30),
        Position = UDim2.new(1, 0, 0, 28),
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.fromRGB(35, 35, 42),
        BorderSizePixel = 0,
        Text = farmCoinType,
        TextColor3 = Color3.fromRGB(235, 235, 235),
        Font = Enum.Font.GothamSemibold,
        TextSize = 13,
        Parent = c3
    })
    corner(coinBtn, 10)
    stroke(coinBtn, 1, Color3.fromRGB(60, 60, 70))

    coinBtn.MouseButton1Click:Connect(function()
        farmCoinType = (farmCoinType == "Egg") and "Coin" or "Egg"
        coinBtn.Text = farmCoinType
        updateFarmStatus()
    end)

    local c4 = card(FarmScroll, 50)
    farmStatusLabel = mk("TextLabel", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        TextColor3 = Color3.fromRGB(200, 200, 200),
        Font = Enum.Font.GothamSemibold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = c4
    })

    updateFarmStatus()
end

showPage("Spawner")

local uiOpen = true

local function tweenUI(open)
    uiOpen = open
    if open then
        Main.Visible = true
    end

    local goalPos = open and UDim2.new(0.5, 0, 0.5, 0) or UDim2.new(0.5, 0, 0.5, 320)
    local goalScale = open and baseScale or baseScale * 0.9

    TweenService:Create(Main, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = goalPos
    }):Play()

    TweenService:Create(Scale, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Scale = goalScale
    }):Play()

    if not open then
        task.delay(0.25, function()
            if not uiOpen then
                Main.Visible = false
            end
        end)
    end
end

local ToggleBtn = mk("TextButton", {
    Size = UDim2.new(0, 44, 0, 44),
    Position = UDim2.new(0, 10, 0.5, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = Color3.fromRGB(24, 24, 30),
    BorderSizePixel = 0,
    Text = "MM2",
    TextColor3 = Color3.fromRGB(235, 235, 235),
    Font = Enum.Font.GothamSemibold,
    TextSize = 13,
    Parent = Gui
})
corner(ToggleBtn, 12)
stroke(ToggleBtn, 1, Color3.fromRGB(70, 70, 90))

local function updateToggleColor()
    ToggleBtn.BackgroundColor3 = uiOpen and Color3.fromRGB(34, 34, 50) or Color3.fromRGB(24, 24, 30)
end

ToggleBtn.MouseButton1Click:Connect(function()
    tweenUI(not uiOpen)
    updateToggleColor()
end)

tweenUI(true)
updateToggleColor()

Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

makeDraggable(Top, Main)

LP.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

task.spawn(function()
    local CoinCollected = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Gameplay"):WaitForChild("CoinCollected")
    local RoundStart = ReplicatedStorage.Remotes.Gameplay:WaitForChild("RoundStart")
    local RoundEnd = ReplicatedStorage.Remotes.Gameplay:WaitForChild("RoundEndFade")

    local function getHRP()
        local ch = LP.Character or LP.CharacterAdded:Wait()
        return ch:WaitForChild("HumanoidRootPart")
    end

    local function get_nearest_coin(hrp)
        local closest_coin, min_distance = nil, math.huge
        for _, model in pairs(workspace:GetChildren()) do
            local cc = model:FindFirstChild("CoinContainer")
            if cc then
                for _, coin in pairs(cc:GetChildren()) do
                    if coin:GetAttribute("CoinID") == farmCoinType and coin:FindFirstChild("TouchInterest") then
                        local d = (hrp.Position - coin.Position).Magnitude
                        if d < min_distance then
                            closest_coin = coin
                            min_distance = d
                        end
                    end
                end
            end
        end
        return closest_coin, min_distance
    end

    local function tween_to(hrp, cf, duration)
        local tw = TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), {CFrame = cf})
        tw:Play()
        return tw
    end

    CoinCollected.OnClientEvent:Connect(function(coin_type, current, max)
        if coin_type == farmCoinType and current == max then
            bag_full = true
            task.spawn(function()
                if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
                    LP.Character:BreakJoints()
                end
            end)
            repeat task.wait() until not LP.Character or not LP.Character:FindFirstChild("HumanoidRootPart")
            bag_full = false
        end
    end)

    RoundStart.OnClientEvent:Connect(function()
        farming = true
    end)

    RoundEnd.OnClientEvent:Connect(function()
        farming = false
    end)

    while task.wait() do
        if not autofarmEnabled or not farming or bag_full then
            continue
        end

        local hrp = getHRP()
        local coin, dist = get_nearest_coin(hrp)
        if coin then
            if dist > 150 then
                hrp.CFrame = coin.CFrame
            else
                local tw = tween_to(hrp, coin.CFrame, dist / math.max(1, currentSpeed))
                repeat task.wait() until not coin:FindFirstChild("TouchInterest") or not autofarmEnabled or not farming
                tw:Cancel()
            end
        end
    end
end)
