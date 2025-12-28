ModName, ModVersion = "AutoSave", "1.0.1s"

local MAX_AUTOSAVES = 3
local autoSaveSlots = {}

local function GetTimestamp()
    return os.date("%Y%m%d_%H%M%S")
end

local function GenerateSaveSlotName()
    return string.format("AS_%s", GetTimestamp())
end

local function ManageAutoSaves(saveSystem, newSlotName)
    -- Add new save to the list
    table.insert(autoSaveSlots, newSlotName)
    
    -- If we have more than MAX_AUTOSAVES, delete the oldest
    if #autoSaveSlots > MAX_AUTOSAVES then
        local oldestSlot = table.remove(autoSaveSlots, 1)
        print(string.format("[AutoSave] Deleting old save: %s", oldestSlot))
        saveSystem:DeleteMetaData(oldestSlot)
    end
end

local saveSystemInitialized = false

LoopAsync(2000, function()
    if saveSystemInitialized then return true end
    
    local saveSystem = FindFirstOf("BP_SaveSystem_C")
    if not saveSystem or not saveSystem:IsValid() then 
        print("[AutoSave] Waiting for save system...")
        return false 
    end
    
    print("[AutoSave] Save system found! Starting auto-save timer...")
    saveSystemInitialized = true
    
    -- Auto-save every 60 seconds
    LoopAsync(60000, function()
        local currentSaveSystem = FindFirstOf("BP_SaveSystem_C")
        if not currentSaveSystem or not currentSaveSystem:IsValid() then
            print("[AutoSave] Save system lost, stopping auto-save")
            return true
        end
        
        local saveSlotName = GenerateSaveSlotName()
        print(string.format("[AutoSave] Saving game to slot: %s", saveSlotName))
        
        currentSaveSystem:SaveGame(saveSlotName)
        ManageAutoSaves(currentSaveSystem, saveSlotName)
        
        return false
    end)
    
    return true
end)
