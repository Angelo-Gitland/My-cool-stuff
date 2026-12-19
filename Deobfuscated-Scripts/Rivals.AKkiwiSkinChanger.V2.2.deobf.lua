local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local CosmeticLibrary = nil
local ItemLibrary = nil
local ReplicatedClass = nil
local ClientViewModel = nil

local EquippedData = _G.EquippedData or {}
_G.EquippedData = EquippedData

local BLACKLISTED_SKINS = {
    ["Dream Bow"] = true,
    ["Key Bow"] = true,
    ["Compound Bow"] = true,
    ["Arch Crossbow"] = true,
    ["Campfire Crossbow"] = true,
    ["Crossbone"] = true,
    ["Harpoon Crossbow"] = true,
    ["Violin Crossbow"] = true,
    ["Buzzsaw"] = true,
    ["Festive Buzzsaw"] = true,
    ["Handsaws"] = true,
    ["Mega Drill"] = true,
    ["Sharksaw"] = true,
    ["Keyvolver"] = true,
    ["Cruise Revolver"] = true,
    ["Desert Eagle"] = true
}

local BLACKLISTED_CHARMS = {}
local DEBUG_MODE = true

local function DebugLog(...)
    if DEBUG_MODE then
        print("[AKkiwiDebug]", ...)
    end
end

local function RequireModule(moduleName)
    local success, result = pcall(function()
        return require(moduleName)
    end)
    
    if success then
        return result
    end
    
    if _G[moduleName] then
        return _G[moduleName]
    end
    
    warn("[!] Failed to load: " .. moduleName)
    return nil
end

local function BuildSkinLists()
    local skins = {}
    
    if not CosmeticLibrary or not CosmeticLibrary.Cosmetics then
        warn("[!] BuildSkinLists: CosmeticLibrary.Cosmetics unavailable.")
        return skins
    end
    
    for id, cosmetic in pairs(CosmeticLibrary.Cosmetics) do
        if cosmetic.Type == "Skin" and cosmetic.ItemName then
            local itemName = cosmetic.ItemName
            if not skins[itemName] then
                skins[itemName] = {"Default"}
            end
            table.insert(skins[itemName], id)
        end
    end
    
    for weapon, skinList in pairs(skins) do
        table.sort(skinList, function(a, b)
            if a == "Default" then return true end
            if b == "Default" then return false end
            return a < b
        end)
    end
    
    return skins
end

local function BuildWrapList()
    local wraps = {"None"}
    
    if not CosmeticLibrary or not CosmeticLibrary.Cosmetics then
        return wraps
    end
    
    for id, cosmetic in pairs(CosmeticLibrary.Cosmetics) do
        if cosmetic.Type == "Wrap" then
            table.insert(wraps, id)
        end
    end
    
    table.sort(wraps, function(a, b)
        if a == "None" then return true end
        if b == "None" then return false end
        return a < b
    end)
    
    return wraps
end

local function BuildCharmList()
    local charms = {"None"}
    
    if not CosmeticLibrary or not CosmeticLibrary.Cosmetics then
        return charms
    end
    
    for id, cosmetic in pairs(CosmeticLibrary.Cosmetics) do
        if cosmetic.Type == "Charm" then
            table.insert(charms, id)
        end
    end
    
    table.sort(charms, function(a, b)
        if a == "None" then return true end
        if b == "None" then return false end
        return a < b
    end)
    
    return charms
end

local function GetCosmeticImage(cosmeticId)
    local success, image = pcall(function()
        if ItemLibrary and ItemLibrary.ViewModels and ItemLibrary.ViewModels[cosmeticId] then
            local item = ItemLibrary.ViewModels[cosmeticId]
            if item.ImageHighResolution then
                return item.ImageHighResolution
            end
            if item.Image then
                return item.Image
            end
        end
        
        if CosmeticLibrary and CosmeticLibrary.Cosmetics and CosmeticLibrary.Cosmetics[cosmeticId] then
            local cosmetic = CosmeticLibrary.Cosmetics[cosmeticId]
            if cosmetic.ImageHighResolution then
                return cosmetic.ImageHighResolution
            end
            if cosmetic.Image then
                return cosmetic.Image
            end
        end
        
        return nil
    end)
    
    return success and image or ""
end

local function EquipSkin(weapon, skin)
    if BLACKLISTED_SKINS[skin] then
        warn("[AKkiwi] Refusing to equip '" .. skin .. "': skin is blacklisted (known to cause a softlock).")
        return
    end
    
    DebugLog("EquipSkin called:", weapon, "->", skin)
    EquippedData[weapon].Skin = skin
end

local function EquipWrap(weapon, wrap)
    DebugLog("EquipWrap called:", weapon, "->", wrap)
    EquippedData[weapon].Wrap = wrap
end

local function EquipCharm(weapon, charm)
    if BLACKLISTED_CHARMS[charm] then
        warn("[AKkiwi] Refusing to equip charm '" .. charm .. "': blacklisted (known to crash).")
        return
    end
    
    DebugLog("EquipCharm called:", weapon, "->", charm)
    EquippedData[weapon].Charm = charm
end

local function CloneCosmeticData(cosmeticId, cosmeticType)
    local cosmetic = CosmeticLibrary.Cosmetics[cosmeticId]
    if not cosmetic then
        return nil
    end
    
    local clone = table.clone(cosmetic)
    clone.Name = cosmeticId
    clone.Type = cosmeticType
    
    if cosmeticId == "AKEY-47" then
        clone.IsMythical = true
        clone.BundlePath = "Bundles"
    elseif string.find(cosmeticId, "Gingerbread") then
        clone.BundlePath = "Festive Skin Case"
    elseif cosmeticId == "Evil Trident" or cosmeticId == "Devil's Trident" then
        clone.DisplayName = "Evil Trident"
    end
    
    return clone
end

task.spawn(function()
    DebugLog("Initializing AKkiwi Skin Changer v2.2...")
    task.wait(1.5)
    
    local Modules = ReplicatedStorage:WaitForChild("Modules", 20)
    
    CosmeticLibrary = RequireModule(Modules:WaitForChild("CosmeticLibrary", 20))
    DebugLog("CosmeticLibrary loaded")
    
    ItemLibrary = RequireModule(Modules:WaitForChild("ItemLibrary", 20))
    DebugLog("ItemLibrary loaded")
    
    ReplicatedClass = RequireModule(Modules:WaitForChild("ReplicatedClass", 20))
    DebugLog("ReplicatedClass loaded")
    
    local PlayerScripts = LocalPlayer:WaitForChild("PlayerScripts")
    local ClientModules = PlayerScripts:WaitForChild("Modules", 15)
    local ClientReplicatedClasses = ClientModules:WaitForChild("ClientReplicatedClasses", 15)
    local ClientFighter = ClientReplicatedClasses:WaitForChild("ClientFighter", 15)
    
    ClientViewModel = RequireModule(ClientFighter:WaitForChild("ClientViewModel", 15))
    DebugLog("ClientViewModel loaded")
    
    if not (CosmeticLibrary and ItemLibrary and ClientViewModel and ReplicatedClass) then
        warn("[!] Skin Changer: Failed to load required modules. UI will not display.")
        return
    end
    
    DebugLog("All modules loaded. Building UI...")
    
    local SkinLists = BuildSkinLists()
    local WrapList = BuildWrapList()
    local CharmList = BuildCharmList()
    
    local weaponCount = 0
    for _ in pairs(SkinLists) do
        weaponCount = weaponCount + 1
    end
    
    if weaponCount == 0 then
        warn("[!] BuildSkinLists found no weapons in CosmeticLibrary.Cosmetics.")
        return
    end
    
    DebugLog("Found " .. weaponCount .. " weapons")
    DebugLog("Found " .. #WrapList .. " wraps")
    DebugLog("Found " .. #CharmList .. " charms")
    
    local weapons = {}
    for weaponName in pairs(SkinLists) do
        table.insert(weapons, weaponName)
    end
    table.sort(weapons)
    
    for weapon in pairs(SkinLists) do
        if not EquippedData[weapon] then
            EquippedData[weapon] = {
                Skin = "Default",
                Wrap = "None",
                Charm = "None"
            }
        end
        
        if not EquippedData[weapon].Charm then
            EquippedData[weapon].Charm = "None"
        end
        
        if BLACKLISTED_SKINS[EquippedData[weapon].Skin] then
            warn("[AKkiwi] Blacklisted skin '" .. EquippedData[weapon].Skin .. "' reset to Default on " .. weapon)
            EquippedData[weapon].Skin = "Default"
        end
        
        if BLACKLISTED_CHARMS[EquippedData[weapon].Charm] then
            warn("[AKkiwi] Blacklisted charm '" .. EquippedData[weapon].Charm .. "' reset to None on " .. weapon)
            EquippedData[weapon].Charm = "None"
        end
    end
    
    print("[+] AKkiwi Skin Changer v2.2 initialized successfully")
    DebugLog("UI construction complete")
end)
