local QBCore = exports['qb-core']:GetCoreObject()

RegisterNetEvent("cain-drugcutting:client:useCuttingTable", function()
    

    local hasDrug = false
    for i,v in ipairs(Config.WhitelistedDrugItems) do
        
        if QBCore.Functions.HasItem(v) then
            hasDrug = true
            break
        end
    end
    if hasDrug ~= true then
        --Give Error for not having anything to cut
        QBCore.Functions.Notify("You don't have the proper drugs to cut")
        return
    end
    --Open QBMenu or Input? with dynamic table

    --Drug Options
    local drugOptions = {}
    if QBCore.Functions.HasItem("coke_gram") then
        table.insert(drugOptions, {value =  QBCore.Shared.Items["coke_gram"].name, text =  QBCore.Shared.Items["coke_gram"].label})
    end

    --Additive Options
    local additive = 0
    local additiveOptions = {}
    if QBCore.Functions.HasItem("acetone") then
        table.insert(additiveOptions, {value =  QBCore.Shared.Items["acetone"].name, text =  QBCore.Shared.Items["acetone"].label.."\n"})
        additive += 1 
    end
    if QBCore.Functions.HasItem("additive_powdered_ibuprofen") then
        table.insert(additiveOptions, {value =  QBCore.Shared.Items["additive_powdered_ibuprofen"].name, text =  QBCore.Shared.Items["additive_powdered_ibuprofen"].label})
        additive += 1 
    end
    if QBCore.Functions.HasItem("additive_powdered_paracetamol") then
        table.insert(additiveOptions, {value =  QBCore.Shared.Items["additive_powdered_paracetamol"].name, text =  QBCore.Shared.Items["additive_powdered_paracetamol"].label})
        additive += 1 
    end
    if QBCore.Functions.HasItem("additive_powdered_oxycodone") then
        table.insert(additiveOptions, {value =  QBCore.Shared.Items["additive_powdered_oxycodone"].name, text =  QBCore.Shared.Items["additive_powdered_oxycodone"].label})
        additive += 1 
    end
    if QBCore.Functions.HasItem("additive_powdered_viagra") then
        table.insert(additiveOptions, {value =  QBCore.Shared.Items["additive_powdered_viagra"].name, text =  QBCore.Shared.Items["additive_powdered_viagra"].label})
        additive += 1 
    end
    if QBCore.Functions.HasItem("fentanyl") then
        table.insert(additiveOptions, {value =  QBCore.Shared.Items["fentanyl"].name, text =  QBCore.Shared.Items["fentanyl"].label})
        additive += 1 
    end

    --Filler Options
    local fillerOptions = {}
    local filler = 0
    if QBCore.Functions.HasItem("salt") then
        table.insert(fillerOptions, {value =  QBCore.Shared.Items["salt"].name, text =  QBCore.Shared.Items["salt"].label})
        filler += 1 
    end
    if QBCore.Functions.HasItem("baking_soda") then
        table.insert(fillerOptions, {value =  QBCore.Shared.Items["baking_soda"].name, text =  QBCore.Shared.Items["baking_soda"].label})
        filler += 1
    end
    if QBCore.Functions.HasItem("powdered_sugar") then
        table.insert(fillerOptions, {value =  QBCore.Shared.Items["powdered_sugar"].name, text =  QBCore.Shared.Items["powdered_sugar"].label})
        filler += 1
    end
    if QBCore.Functions.HasItem("washing_powder") then
        table.insert(fillerOptions, {value =  QBCore.Shared.Items["washing_powder"].name, text =  QBCore.Shared.Items["washing_powder"].label})
        filler += 1
    end

    local dialog
    if filler == 0 and additive == 0 then
        QBCore.Functions.Notify("You need to have at least SOMETHING to cut your drugs with.")
        return 
    elseif filler == 0 then
        dialog = exports['qb-input']:ShowInput({
            header = "Drug Cutting Table",
            submitText = "Cut Drugs",
            inputs = {
                {
                    text = "Drug Base", -- text you want to be displayed as a input header
                    name = "drugItem", -- name of the input should be unique otherwise it might override
                    type = "select", -- type of the input - Select is useful for 3+ amount of "or" options e.g; someselect = none OR other OR other2 OR other3...etc
                    options = drugOptions
                    -- default = 'other3', -- Default select option, must match a value from above, this is optional
                },
                {
                    text = "Drug Amount", -- text you want to be displayed as a place holder
                    name = "drugAmount", -- name of the input should be unique otherwise it might override
                    type = "number", -- type of the input
                    isRequired = true, -- Optional [accepted values: true | false] but will submit the form if no value is inputted
                    -- default = "CID-1234", -- Default text option, this is optional
                },
                {
                    text = "Additive", -- text you want to be displayed as a input header
                    name = "additiveItem", -- name of the input should be unique otherwise it might override
                    type = "select", -- type of the input - Select is useful for 3+ amount of "or" options e.g; someselect = none OR other OR other2 OR other3...etc
                    options = additiveOptions
                },
                {
                    text = "Additive Amount", -- text you want to be displayed as a place holder
                    name = "additiveAmount", -- name of the input should be unique otherwise it might override
                    type = "number", -- type of the input
                    isRequired = true, 
                },
            }
        })
    elseif additive == 0 then
        dialog = exports['qb-input']:ShowInput({
            header = "Drug Cutting Table",
            submitText = "Cut Drugs",
            inputs = {
                {
                    text = "Drug Base", -- text you want to be displayed as a input header
                    name = "drugItem", -- name of the input should be unique otherwise it might override
                    type = "select", -- type of the input - Select is useful for 3+ amount of "or" options e.g; someselect = none OR other OR other2 OR other3...etc
                    options = drugOptions
                    -- default = 'other3', -- Default select option, must match a value from above, this is optional
                },
                {
                    text = "Drug Amount", -- text you want to be displayed as a place holder
                    name = "drugAmount", -- name of the input should be unique otherwise it might override
                    type = "number", -- type of the input
                    isRequired = true, -- Optional [accepted values: true | false] but will submit the form if no value is inputted
                    -- default = "CID-1234", -- Default text option, this is optional
                },
                {
                    text = "Filler", -- text you want to be displayed as a input header
                    name = "fillerItem", -- name of the input should be unique otherwise it might override
                    type = "select", -- type of the input - Select is useful for 3+ amount of "or" options e.g; someselect = none OR other OR other2 OR other3...etc
                    options = fillerOptions
                },
                {
                    text = "Filler Amount", -- text you want to be displayed as a place holder
                    name = "fillerAmount", -- name of the input should be unique otherwise it might override
                    type = "number", -- type of the input
                    isRequired = true, 
                },
            }
        })
    else 
        dialog = exports['qb-input']:ShowInput({
            header = "Drug Cutting Table",
            submitText = "Cut Drugs",
            inputs = {
                {
                    text = "Drug Base", -- text you want to be displayed as a input header
                    name = "drugItem", -- name of the input should be unique otherwise it might override
                    type = "select", -- type of the input - Select is useful for 3+ amount of "or" options e.g; someselect = none OR other OR other2 OR other3...etc
                    options = drugOptions
                    -- default = 'other3', -- Default select option, must match a value from above, this is optional
                },
                {
                    text = "Drug Amount", -- text you want to be displayed as a place holder
                    name = "drugAmount", -- name of the input should be unique otherwise it might override
                    type = "number", -- type of the input
                    isRequired = true, -- Optional [accepted values: true | false] but will submit the form if no value is inputted
                    -- default = "CID-1234", -- Default text option, this is optional
                },
                {
                    text = "Additive", -- text you want to be displayed as a input header
                    name = "additiveItem", -- name of the input should be unique otherwise it might override
                    type = "select", -- type of the input - Select is useful for 3+ amount of "or" options e.g; someselect = none OR other OR other2 OR other3...etc
                    options = additiveOptions
                },
                {
                    text = "Additive Amount", -- text you want to be displayed as a place holder
                    name = "additiveAmount", -- name of the input should be unique otherwise it might override
                    type = "number", -- type of the input
                    isRequired = true, 
                },
                {
                    text = "Filler", -- text you want to be displayed as a input header
                    name = "fillerItem", -- name of the input should be unique otherwise it might override
                    type = "select", -- type of the input - Select is useful for 3+ amount of "or" options e.g; someselect = none OR other OR other2 OR other3...etc
                    options = fillerOptions
                },
                {
                    text = "Filler Amount", -- text you want to be displayed as a place holder
                    name = "fillerAmount", -- name of the input should be unique otherwise it might override
                    type = "number", -- type of the input
                    isRequired = true, 
                },
            }
        })
    end

    --do stuff with dialog
    if tonumber(dialog.drugAmount) == 0 then
        --throw drugAmount Error
        QBCore.Functions.Notify("Drug amount needs to be greater than 0.")
        return
    end
    if (dialog.fillerAmount == nil or tonumber(dialog.fillerAmount) == 0) and (dialog.additiveAmount == nil or tonumber(dialog.additiveAmount) == 0) then
        --Throw no filler error
        QBCore.Functions.Notify("You need to have at least SOMETHING to cut your drugs with.")
        return
    end


    local drugVolume
    --Get amount of drug
    if QBCore.Functions.HasItem(dialog.drugItem, tonumber(dialog.drugAmount)) then
        drugVolume = tonumber(dialog.drugAmount)
    else
        QBCore.Functions.Notify("You do not have this amount of "..QBCore.Shared.Items[dialog.drugItem].label)
        return
    end


    --Get amount of additive
    local additiveVolume
    local additiveName

    if dialog.additiveItem ~= nil then
        if QBCore.Functions.HasItem(dialog.additiveItem, tonumber(dialog.additiveAmount)) then
            additiveName = dialog.additiveItem
            additiveVolume = tonumber(dialog.additiveAmount)
        else
            --Throw error
            QBCore.Functions.Notify("Not enough additive to cut with.")
            return
        end
    else
        additiveName = nil
        additiveVolume = 0
    end

    
    --Get amount of filler
    local fillerVolume
    local fillerName

    if dialog.fillerItem ~= nil then
        if QBCore.Functions.HasItem(dialog.fillerItem, tonumber(dialog.fillerAmount)) then
            fillerName = dialog.fillerItem
            fillerVolume = tonumber(dialog.fillerAmount)
        else
            --Throw error
            QBCore.Functions.Notify("Not enough filler to cut with.")
            return
        end
    else
        fillerName = nil
        fillerVolume = 0
    end


    --Name drug
    local drugNaming = exports['qb-input']:ShowInput({
        header = "Name Drug Mixture",
        submitText = "Submit",
        inputs = {
            {
                text = "Drug Mixture Name", -- text you want to be displayed as a place holder
                name = "drugName", -- name of the input should be unique otherwise it might override
                type = "text", -- type of the input
                isRequired = true, -- Optional [accepted values: true | false] but will submit the form if no value is inputted
            }
        }
    })
    if drugNaming == nil or drugNaming.drugName == nil then
        QBCore.Functions.Notify("Invalid name.")
        return
    end

    local testDrugInfo = {
        Toxicity = 5.0,
        Strength = 4.0,
        Addictiveness = 3.0,
        MixStrengthening = 2.0,
        Composition = {
            ['cocaine'] = 100.0,
            --["salt"] = 5.0,
            --["fentanyl"] = 5.0
        }
    }

    --GetDrugInfo from slot
    local drugInfo = {

    }


    --Send to server
    TriggerServerEvent("cain-drugcutting:server:cutDrugs", drugNaming.drugName, testDrugInfo, dialog.drugItem, drugVolume, additiveName, additiveVolume, fillerName, fillerVolume)
end)

/*
RegisterCommand("cutDrugs", function()
    TriggerEvent("cain-drugcutting:client:useCuttingTable")
end)
*/