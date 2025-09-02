RegisterNetEvent('interaction:client:MenuJefe')
AddEventHandler('interaction:client:MenuJefe', function(data,job)
    local empleadosMenus = {}
    local rangos = {}
    for c,v in pairs(data) do
        if not rangos[v.trabajo] then
            rangos[v.trabajo] = {}
        end
        rangos[v.trabajo][#rangos[v.trabajo]+1] = {
            texto = v.nombre,
            menu = {
                {
                    texto = "Awansuj o 1 stopień",
                    ctype = "sevent",
                    cname = "interaction:server:Setjob",
                    args = {v.citizenid,v.job,v.rank + 1}
                },
                {
                    texto = "Zdegraduj o 1 stopień",
                    ctype = "sevent",
                    cname = "interaction:server:Setjob",
                    args = {v.citizenid,v.job,v.rank - 1}
                },
                {
                    texto = "Zwolnij",
                    ctype = "sevent",
                    cname = "interaction:server:Setjob",
                    args = {v.citizenid,"unemployed",1}
                },
            }
        }
    end
    for c,v in pairs(rangos) do
        empleadosMenus[#empleadosMenus+1] = {
            texto = c,
            menu = v
        }
    end
    local datos = {
        {
            texto = "Zarządzanie stopniami",
            menu = empleadosMenus,
        },
        {
            texto = "Zatrudnij pracownika",
            ctype = "cevent",
            cname = "interaction:client:Contratar",
            args = {job}
        },
    }

    OpenMenu(GetEntityCoords(PlayerPedId()) + vector3(0,0,0.5),datos)
end)

RegisterNetEvent('interaction:client:Contratar')
AddEventHandler('interaction:client:Contratar',function(job)
	Kernel.Functions.Notify("Wprowadź id gracza")
	DisplayOnscreenKeyboard(1, "", "", "", "", "", "", 20)
	while UpdateOnscreenKeyboard() ~= 1 and UpdateOnscreenKeyboard() ~= 2 do
		Citizen.Wait(7)
	end
    local id = tonumber(GetOnscreenKeyboardResult())
    if id and tonumber(id) > 0 then
        Kernel.Functions.Notify("Ustaw rangę, którą chcesz przypisać")
        DisplayOnscreenKeyboard(1, "", "", "", "", "", "", 20)
        while UpdateOnscreenKeyboard() ~= 1 and UpdateOnscreenKeyboard() ~= 2 do
            Citizen.Wait(7)
        end
        local rank = tonumber(GetOnscreenKeyboardResult())
        if rank and tonumber(rank) > 0 then
            TriggerServerEvent('interaction:server:Setjob',false,job,rank,id)
        else
            Kernel.Functions.Notify("Należy wprowadzić numer", "error")
        end
    else
        Kernel.Functions.Notify("Należy wprowadzić numer", "error")
    end
end)


RegisterNetEvent('interaction:client:openClosest')
AddEventHandler('interaction:client:openClosest', function(ply)
    local ped = GetPlayerPed(ply)
    if ped and ped ~= 0 then
        Wait(300)
        Int.ClickInteraction(GetEntityCoords(ped),1,ped);
    end
end)

-- RegisterNetEvent('interaction:client:openDoor')
-- AddEventHandler('interaction:client:openDoor', function(veh,door)
--     local ped = GetPlayerPed(-1)
--     local closestVehicle = veh
--     if closestVehicle ~= GetVehiclePedIsIn(ped) then
--         local plate = GetVehicleNumberPlateText(closestVehicle)
--         if GetVehicleDoorAngleRatio(closestVehicle, door) > 0.0 then
--             if not IsVehicleSeatFree(closestVehicle, -1) then
--                 TriggerServerEvent('interaction:server:Door', false, plate, door)
--             else
--                 SetVehicleDoorShut(closestVehicle, door, false)
--             end
--         else
--             if not IsVehicleSeatFree(closestVehicle, -1) then
--                 TriggerServerEvent('interaction:server:Door', true, plate, door)
--             else
--                 SetVehicleDoorOpen(closestVehicle, door, false, false)
--             end
--         end
--     else
--         NetworkRequestControlOfEntity(closestVehicle)
--         while (NetworkGetEntityOwner(closestVehicle) ~= PlayerId()) and (NetworkGetEntityOwner(closestVehicle) ~= -1) do
--             Citizen.Wait(0)
--         end
--         if GetVehicleDoorAngleRatio(closestVehicle, door) > 0.0 then
--             SetVehicleDoorShut(closestVehicle, door, false)
--         else
--             SetVehicleDoorOpen(closestVehicle, door, false, false)
--         end
--     end
-- end)

RegisterNetEvent('interaction:client:setExtra')
AddEventHandler('interaction:client:setExtra', function(data)
    local string = data.id
    local replace = string:gsub("extra", "")
    local extra = tonumber(replace)
    local ped = GetPlayerPed(-1)
    local veh = GetVehiclePedIsIn(ped)
    local enginehealth = 1000.0
    local bodydamage = 1000.0

    if veh ~= nil then
        local plate = GetVehicleNumberPlateText(closestVehicle)
    
        if GetPedInVehicleSeat(veh, -1) == GetPlayerPed(-1) then
            if DoesExtraExist(veh, extra) then 
                if IsVehicleExtraTurnedOn(veh, extra) then
                    enginehealth = GetVehicleEngineHealth(veh)
                    bodydamage = GetVehicleBodyHealth(veh)
                    SetVehicleExtra(veh, extra, 1)
                    SetVehicleEngineHealth(veh, enginehealth)
                    SetVehicleBodyHealth(veh, bodydamage)
                    Kernel.Functions.Notify('Extras ' .. extra .. ' dezaktywowany/', 'error', 2500)
                else
                    enginehealth = GetVehicleEngineHealth(veh)
                    bodydamage = GetVehicleBodyHealth(veh)
                    SetVehicleExtra(veh, extra, 0)
                    SetVehicleEngineHealth(veh, enginehealth)
                    SetVehicleBodyHealth(veh, bodydamage)
                    Kernel.Functions.Notify('Extras ' .. extra .. ' aktywowany', 'success', 2500)
                end    
            else
                Kernel.Functions.Notify('Extras ' .. extra .. ' nie istnieje w tym pojeździe', 'error', 2500)
            end
        else
            Kernel.Functions.Notify('Nie jesteś kierowcą!', 'error', 2500)
        end
    end
end)

RegisterNetEvent('interaction:client:tryUncuff')
AddEventHandler('interaction:client:tryUncuff', function(plysrc, difficulty)
    local success = exports['rm_minigames']:quickTimeEvent("easy")
    if success then
        TriggerServerEvent("origen_police:server:cuffuncuffplayer", plysrc)
    else
        local item = exports.inv:Search('count', 'advancedlockpick') > 0 and 'advancedlockpick' or 'lockpick'
        TriggerServerEvent('interaction:server:RemoveItem', item, 1)
        Kernel.Functions.Notify('Nie udało ci się rozwiązać tej osoby.', 'error')
    end
end)

-- RegisterNetEvent('interaction:client:Door')
-- AddEventHandler('interaction:client:Door', function(plate, door, open)
--     local veh = GetVehiclePedIsIn(GetPlayerPed(-1))
--     if veh ~= 0 then
--         local pl = GetVehicleNumberPlateText(veh)
--         if pl == plate then
--             if open then
--                 SetVehicleDoorOpen(veh, door, false, false)
--             else
--                 SetVehicleDoorShut(veh, door, false)
--             end
--         end
--     end
-- end)

-- RegisterNetEvent('interaction:client:ChangeSeat')
-- AddEventHandler('interaction:client:ChangeSeat', function(veh,seat,walk)
--     if not walk then
--         local IsSeatFree = IsVehicleSeatFree(veh, seat)
--         local speed = GetEntitySpeed(veh)
--         local HasHarnass = exports['inf-smallresources']:HasHarness()
--         if not HasHarnass then
--             local kmh = (speed * 3.6);  

--             if IsSeatFree then
--                 if kmh <= 100.0 then
--                     SetPedIntoVehicle(GetPlayerPed(-1), veh, data.id)
--                     Kernel.Functions.Notify('Ahora estas en el '..data.title..'!')
--                 else
--                     Kernel.Functions.Notify('El vehiculo se esta moviendo muy rapido..')
--                 end
--             else
--                 Kernel.Functions.Notify('Este asiento esta ocupado..')
--             end
--         else
--             Kernel.Functions.Notify('Estas usando un arnes de carreras, no puedes cambiarte..', 'error')
--         end
--     else
--         TaskEnterVehicle(GetPlayerPed(-1), veh, -1, seat, 1.0, 1, 0)
--     end
-- end)