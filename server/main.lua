local QBCore = exports['qb-core']:GetCoreObject()

local function calculateToxicity(mixStrengthMultiplier, volume, drugToxicity, drugMixStrength, drugVolume, additiveToxicity, additiveMixStrength, additiveVolume, fillerToxicity, fillerMixStrength, fillerVolume)
    return mixStrengthMultiplier/volume 
    * ((drugToxicity/drugMixStrength) * drugVolume 
    + (additiveToxicity/additiveMixStrength) * additiveVolume 
    + (fillerToxicity/fillerMixStrength) * fillerVolume)
end

local function calculateStrength(mixStrengthMultiplier, volume, drugStrength, drugMixStrength, drugVolume, additiveStrength, additiveMixStrength, additiveVolume, fillerStrength, fillerMixStrength, fillerVolume)
    return mixStrengthMultiplier/volume 
    * ((drugStrength/drugMixStrength) * drugVolume 
    + (additiveStrength/additiveMixStrength) * additiveVolume 
    + (fillerStrength/fillerMixStrength) * fillerVolume)
end

local function calculateAddictiveness(mixStrengthMultiplier, volume, drugAddictiveness, drugMixStrength, drugVolume, additiveAddictiveness, additiveMixStrength, additiveVolume, fillerAddictiveness, fillerMixStrength, fillerVolume)
    return mixStrengthMultiplier/volume 
    * ((drugAddictiveness/drugMixStrength) * drugVolume 
    + (additiveAddictiveness/additiveMixStrength) * additiveVolume 
    + (fillerAddictiveness/fillerMixStrength) * fillerVolume)
end

local function calculateMixStrengthMultiplier(drugMixStrength, drugVolume, additiveMixStrength, additiveVolume, fillerMixStrength, fillerVolume)
    return ((drugMixStrength * drugVolume)
    + (additiveMixStrength * additiveVolume) 
    + (fillerMixStrength * fillerVolume))/(drugVolume+additiveVolume + fillerVolume)
end

local testDrugInfo = {
    Toxicity = 5.0,
    Strength = 4.0,
    Addictiveness = 3.0,
    MixStrengthening = 2.0,
    Composition = {
        ['cocaine'] = 90.0,
        ["salt"] = 5.0,
        ["fentanyl"] = 5.0
    }
}

local function calculateComposition(oldComp, drugBase, drugVolume, additiveName, additiveVolume, fillerName, fillerVolume)
    local newVolumes = {}
    local totalVolume = drugVolume + additiveVolume + fillerVolume
    for k,v in pairs(oldComp) do
        newVolumes[k] = v*drugVolume/100
    end
    if additiveName ~= nil then
        if newVolumes[additiveName] ~= nil then
            newVolumes[additiveName] += additiveVolume
        else
            newVolumes[additiveName] = additiveVolume
        end
    end
    if fillerName ~= nil then
        if newVolumes[fillerName] ~= nil then
            newVolumes[fillerName] += fillerVolume
        else
            newVolumes[fillerName] = fillerVolume
        end
    end
    local newComp = {}
    for k,v in pairs(newVolumes) do
        newComp[k] = v/totalVolume*100
    end
    return newComp
end

local function mixDrugs(newName, drugInfo, drugBase, drugVolume, additiveName, additiveVolume, fillerName, fillerVolume)
    local totalVolume = drugVolume 
    if additiveVolume then
        totalVolume += additiveVolume
    end
    if fillerVolume then
        totalVolume += fillerVolume
    end
    local additiveInfo = Config.Additives[additiveName]
    local fillerInfo = Config.Fillers[fillerName]
    if additiveInfo == nil then
        additiveInfo = {
            Toxicity = 0.0,
            MixStrengthening = 1.0,
            Addictiveness = 0.0,
            Strength = 0.0,
        }
    end
    if fillerInfo == nil then
        fillerInfo = {
            Toxicity = 0.0,
            Addictiveness = 0.0,
            Strength = 0.0,
            MixStrengthening = 1.0,
        }
    end
    if drugInfo == nil then
        drugInfo = Config.Drugs[drugBase]
        drugInfo.Composition = {
            [drugBase] =  100,
        }
    end
    if drugInfo.Composition == nil then
        drugInfo.Composition = {
            [drugBase] =  100,
        } 
    end
    local newSM = calculateMixStrengthMultiplier(drugInfo.MixStrengthening, drugVolume, additiveInfo.MixStrengthening, additiveVolume, fillerInfo.MixStrengthening, fillerVolume)
    local newTox = calculateToxicity(newSM, totalVolume, drugInfo.Toxicity, drugInfo.MixStrengthening, drugVolume, additiveInfo.Toxicity, additiveInfo.MixStrengthening, additiveVolume, fillerInfo.Toxicity, fillerInfo.MixStrengthening, fillerVolume)
    local newStr = calculateStrength(newSM, totalVolume, drugInfo.Strength, drugInfo.MixStrengthening, drugVolume, additiveInfo.Strength, additiveInfo.MixStrengthening, additiveVolume, fillerInfo.Strength, fillerInfo.MixStrengthening, fillerVolume)
    local newAdd = calculateAddictiveness(newSM, totalVolume, drugInfo.Addictiveness, drugInfo.MixStrengthening, drugVolume, additiveInfo.Addictiveness, additiveInfo.MixStrengthening, additiveVolume, fillerInfo.Addictiveness, fillerInfo.MixStrengthening, fillerVolume)
    local newComp = calculateComposition(drugInfo.Composition, drugBase, drugVolume, additiveName, additiveVolume, fillerName, fillerVolume)
    local info = {
        DrugName = newName,
        Strength = newStr,
        MixStrengthening = newSM,
        Toxicity = newTox,
        Addictiveness = newAdd,
        Composition = newComp
    }
    print("Name: "..info.DrugName)
    print("Strength: "..info.Strength)
    print("Mix Strength: "..info.MixStrengthening)
    print("Toxicity: "..info.Toxicity)
    print("Addictiveness: "..info.Addictiveness)
    for k,v in pairs(info.Composition) do
        print(k)
        print(v)
    end
    return info
end


RegisterNetEvent("cain-drugcutting:server:cutDrugs", function(newName, drugInfo, drugBase, drugVolume, additiveName, additiveVolume, fillerName, fillerVolume)
    local src = source
    local newInfo = mixDrugs(newName, drugInfo, drugBase, drugVolume, additiveName, additiveVolume, fillerName, fillerVolume)
    --RemoveOldDrug
    --RemoveAdditive
    --RemoveFiller
    --Add drug with new name and info 
    local Player = QBCore.Functions.GetPlayer(src)
    local totalVolume = drugVolume+additiveVolume+fillerVolume
    Player.Functions.RemoveItem(drugBase, drugVolume)
    Player.Functions.AddItem(drugBase, totalVolume, nil, newInfo)
    --Give notification
end)

QBCore.Functions.CreateUseableItem('drugcuttingtable', function(source)
    TriggerClientEvent("cain-drugcutting:client:useCuttingTable", source)
end)

RegisterNetEvent('cain-drugcutting:server:AddItem', function(item, amount)
    local Player = QBCore.Functions.GetPlayer(source)
    Player.Functions.AddItem(item, amount)
end)

RegisterNetEvent('cain-drugcutting:server:RemoveItem', function(item, amount)
    local Player = QBCore.Functions.GetPlayer(source)
    Player.Functions.RemoveItem(item, amount)
end)