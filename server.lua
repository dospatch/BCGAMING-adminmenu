local function isAdmin(src)
    local identifiers = GetPlayerIdentifiers(src)
    for _, id in pairs(identifiers) do
        for _, admin in pairs(Config.Admins) do
            if id == admin then
                return true
            end
        end
    end
    return false
end

-- Open menu event
RegisterServerEvent("bcgaming:checkAdmin")
AddEventHandler("bcgaming:checkAdmin", function()
    local src = source
    if isAdmin(src) then
        TriggerClientEvent("bcgaming:openMenu", src)
    else
        print("Unauthorized access attempt: "..src)
    end
end)

-- Kick player
RegisterServerEvent("bcgaming:kickPlayer")
AddEventHandler("bcgaming:kickPlayer", function(id)
    DropPlayer(id, "Kicked by BCGAMING Admin")
end)

-- Revive player
RegisterServerEvent("bcgaming:revivePlayer")
AddEventHandler("bcgaming:revivePlayer", function(id)
    TriggerClientEvent("bcgaming:revive", id)
end)

-- Bring / Goto
RegisterServerEvent("bcgaming:bringPlayer")
AddEventHandler("bcgaming:bringPlayer", function(targetId, sourceId)
    local ped = GetPlayerPed(targetId)
    local coords = GetEntityCoords(GetPlayerPed(sourceId))
    TriggerClientEvent("bcgaming:teleport", targetId, coords)
end)