local isOpen = false

RegisterCommand("adminmenu", function()
    TriggerServerEvent("bcgaming:checkAdmin")
end)

RegisterKeyMapping("adminmenu", "Open Admin Menu", "keyboard", "F10")

RegisterNetEvent("bcgaming:openMenu")
AddEventHandler("bcgaming:openMenu", function()
    isOpen = not isOpen
    SetNuiFocus(isOpen, isOpen)
    SendNUIMessage({
        action = "toggle",
        state = isOpen
    })
    -- Play toggle sound
    SendNUIMessage({ action = "sound", name = "NAV_UP_DOWN" })
end)

-- Revive event
RegisterNetEvent("bcgaming:revive")
AddEventHandler("bcgaming:revive", function()
    local ped = PlayerPedId()
    if IsEntityDead(ped) then
        NetworkResurrectLocalPlayer(GetPlayerPed(-1), GetEntityCoords(ped), true, true, false)
        ClearPedTasksImmediately(ped)
    end
end)

-- Teleport event
RegisterNetEvent("bcgaming:teleport")
AddEventHandler("bcgaming:teleport", function(coords)
    SetEntityCoords(PlayerPedId(), coords)
end)

-- NUI callbacks
RegisterNUICallback("close", function()
    isOpen = false
    SetNuiFocus(false, false)
end)

RegisterNUICallback("kickPlayer", function(data)
    TriggerServerEvent("bcgaming:kickPlayer", data.id)
    SendNUIMessage({ action = "sound", name = "SELECT" })
end)

RegisterNUICallback("revivePlayer", function(data)
    TriggerServerEvent("bcgaming:revivePlayer", data.id)
    SendNUIMessage({ action = "sound", name = "SELECT" })
end)

RegisterNUICallback("bringPlayer", function(data)
    TriggerServerEvent("bcgaming:bringPlayer", data.id, GetPlayerServerId(PlayerId()))
    SendNUIMessage({ action = "sound", name = "SELECT" })
end)

RegisterNUICallback("spawnVehicle", function(data)
    local model = (type(data.model) == "string") and data.model or "adder"
    local hash = GetHashKey(model)
    RequestModel(hash)
    while not HasModelLoaded(hash) do
        Wait(100)
    end
    local playerPed = PlayerPedId()
    local pos = GetEntityCoords(playerPed)
    local vehicle = CreateVehicle(hash, pos.x + 2, pos.y + 2, pos.z, GetEntityHeading(playerPed), true, false)
    SetPedIntoVehicle(playerPed, vehicle, -1)
    SetEntityAsNoLongerNeeded(vehicle)
    SendNUIMessage({ action = "sound", name = "SELECT" })
end)