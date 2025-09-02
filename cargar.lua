local isEscorted, isEscorting, isHandcuffed, cuffType = false, false, false, 16

Citizen.CreateThread(function()
    while true do 
        Citizen.Wait(1)
        if isEscorted then
            DisableAllControlActions(0)
            EnableControlAction(0, 1, true)
            EnableControlAction(0, 2, true)
            EnableControlAction(0, Keys['N'], true)
            EnableControlAction(0, Keys['T'], true)
            EnableControlAction(0, Keys['E'], true)
            EnableControlAction(0, Keys['ESC'], true)
            DisableControlAction(0, Keys['X'], true) -- Attack
            
            if not IsEntityPlayingAnim(GetPlayerPed(-1), "nm", "firemans_carry", 3) then
                TaskPlayAnim(GetPlayerPed(-1), "nm", "firemans_carry", 8.0, -8.0, 100000, 33, 0, false, false, false)
            end
        end

        if isHandcuffed then
            DisableControlAction(0, 24, true) -- Attack
			DisableControlAction(0, 257, true) -- Attack 2
			DisableControlAction(0, 25, true) -- Aim
            DisableControlAction(0, 263, true) -- Melee Attack 1
            DisableControlAction(0, Keys['~'], true) -- actions

			DisableControlAction(0, Keys['R'], true) -- Reload
			DisableControlAction(0, Keys['SPACE'], true) -- Jump
			DisableControlAction(0, Keys['Q'], true) -- Cover
			DisableControlAction(0, Keys['TAB'], true) -- Select Weapon
			DisableControlAction(0, Keys['F'], true) -- Also 'enter'?

			DisableControlAction(0, Keys['F1'], true) -- Disable phone
			DisableControlAction(0, Keys['F2'], true) -- Inventory
			DisableControlAction(0, Keys['F3'], true) -- Animations
			DisableControlAction(0, Keys['F6'], true) -- Job

			DisableControlAction(0, Keys['C'], true) -- Disable looking behind
			DisableControlAction(0, Keys['X'], true) -- Disable clearing animation
			DisableControlAction(2, Keys['P'], true) -- Disable pause screen

			DisableControlAction(0, 59, true) -- Disable steering in vehicle
			DisableControlAction(0, 71, true) -- Disable driving forward in vehicle
			DisableControlAction(0, 72, true) -- Disable reversing in vehicle

			DisableControlAction(2, Keys['LEFTCTRL'], true) -- Disable going stealth

			DisableControlAction(0, 264, true) -- Disable melee
			DisableControlAction(0, 257, true) -- Disable melee
			DisableControlAction(0, 140, true) -- Disable melee
			DisableControlAction(0, 141, true) -- Disable melee
			DisableControlAction(0, 142, true) -- Disable melee
			DisableControlAction(0, 143, true) -- Disable melee
			DisableControlAction(0, 75, true)  -- Disable exit vehicle
			DisableControlAction(27, 75, true) -- Disable exit vehicle

            if (not IsEntityPlayingAnim(GetPlayerPed(-1), "mp_arresting", "idle", 3) and not IsEntityPlayingAnim(GetPlayerPed(-1), "mp_arrest_paired", "crook_p2_back_right", 3)) and not Kernel.Functions.GetPlayerData().metadata["isdead"] then
                loadAnimDict("mp_arresting")
                TaskPlayAnim(GetPlayerPed(-1), "mp_arresting", "idle", 8.0, -8, -1, cuffType, 0, 0, 0, 0)
            end
        end
        if not isHandcuffed and not isEscorted then
            Citizen.Wait(2000)
        end
    end
end)

function IsHandcuffed()
    return isHandcuffed
end

RegisterNetEvent('police:client:KidnapPlayer')
AddEventHandler('police:client:KidnapPlayer', function(player)
    local playerId = GetPlayerServerId(player)
    if not IsPedInAnyVehicle(GetPlayerPed(player)) then
        if not isHandcuffed and not isEscorted then
            TriggerServerEvent("police:server:KidnapPlayer", playerId)
        end
    end
end)

RegisterNetEvent('police:client:GetKidnappedTarget')
AddEventHandler('police:client:GetKidnappedTarget', function(playerId)
    Kernel.Functions.GetPlayerData(function(PlayerData)
        if not isEscorted then
            isEscorted = playerId
            draggerId = playerId
            local dragger = GetPlayerPed(GetPlayerFromServerId(playerId))
            local heading = GetEntityHeading(dragger)
            RequestAnimDict("nm")

            while not HasAnimDictLoaded("nm") do
                Citizen.Wait(10)
            end
            -- AttachEntityToEntity(GetPlayerPed(-1), dragger, 11816, 0.45, 0.45, 0.0, 0.0, 0.0, 0.0, false, false, false, false, 2, true)
            AttachEntityToEntity(GetPlayerPed(-1), dragger, 0, 0.27, 0.15, 0.63, 0.5, 0.5, 0.0, false, false, false, false, 2, false)
            TaskPlayAnim(GetPlayerPed(-1), "nm", "firemans_carry", 8.0, -8.0, 100000, 33, 0, false, false, false)
        else
            isEscorted = false
            DetachEntity(GetPlayerPed(-1), true, false)
            ClearPedTasksImmediately(GetPlayerPed(-1))
        end
        TriggerEvent('hospital:client:isEscorted', isEscorted)
    end)
end)

IsCargando = function()
    return isEscorting
end

exports("IsCargando",IsCargando)

RegisterNetEvent('police:client:GetKidnappedDragger')
AddEventHandler('police:client:GetKidnappedDragger', function(playerId)
    Kernel.Functions.GetPlayerData(function(PlayerData)
        if not isEscorting then
            draggerId = playerId
            local dragger = GetPlayerPed(-1)
            RequestAnimDict("missfinale_c2mcs_1")

            while not HasAnimDictLoaded("missfinale_c2mcs_1") do
                Citizen.Wait(10)
            end
            TaskPlayAnim(dragger, "missfinale_c2mcs_1", "fin_c2_mcs_1_camman", 8.0, -8.0, 100000, 49, 0, false, false, false)
            isEscorting = playerId
            LocalPlayer.state.canUseWeapons = false
        else
            local dragger = GetPlayerPed(-1)
            ClearPedSecondaryTask(dragger)
            ClearPedTasksImmediately(dragger)
            isEscorting = false
            LocalPlayer.state.canUseWeapons = true
        end
        TriggerEvent('hospital:client:SetEscortingState', isEscorting)
    end)
end)


RegisterNetEvent('police:client:RobPlayer')
AddEventHandler('police:client:RobPlayer', function(player)
    if not player then
        local player, distance = GetClosestPlayer()
        if player ~= -1 and distance < 2.5 then
            local playerPed = GetPlayerPed(player)
            local playerId = GetPlayerServerId(player)
            if IsEntityPlayingAnim(playerPed, "missminuteman_1ig_2", "handsup_base", 3) or IsEntityPlayingAnim(playerPed, "mp_arresting", "idle", 3) or IsTargetDead(playerPed) then
                Kernel.Functions.Progressbar("robbing_player", "Przeszukiwanie..", math.random(5000, 7000), false, true, {
                    disableMovement = true,
                    disableCarMovement = true,
                    disableMouse = false,
                    disableCombat = true,
                }, {
                    animDict = "random@shop_robbery",
                    anim = "robbery_action_b",
                    flags = 16,
                }, {}, {}, function() -- Done
                    local plyCoords = GetEntityCoords(playerPed)
                    local pos = GetEntityCoords(GetPlayerPed(-1))
                    local dist = GetDistanceBetweenCoords(pos.x, pos.y, pos.z, plyCoords.x, plyCoords.y, plyCoords.z, true)
                    if dist < 2.5 then
                        StopAnimTask(GetPlayerPed(-1), "random@shop_robbery", "robbery_action_b", 1.0)
                        TriggerServerEvent("inventory:server:OpenInventory", "otherplayer", playerId)
                        TriggerServerEvent("inventory:server:RobPlayer", playerId)
                    else
                        Kernel.Functions.Notify("W pobliżu nie ma nikogo!", "error")
                    end
                end, function() -- Cancel
                    StopAnimTask(GetPlayerPed(-1), "random@shop_robbery", "robbery_action_b", 1.0)
                    Kernel.Functions.Notify("Anulowane..", "error")
                end)
            end
        else
            Kernel.Functions.Notify("W pobliżu nie ma nikogo!", "error")
        end
    else
        local playerPed = GetPlayerPed(player)
        local playerId = GetPlayerServerId(player)
        local deadply = IsTargetDead(playerId)
        if IsEntityPlayingAnim(playerPed, "random@mugging3", "handsup_standing_base", 3) or IsEntityPlayingAnim(playerPed, "missminuteman_1ig_2", "handsup_base", 3) or IsEntityPlayingAnim(playerPed, "mp_arresting", "idle", 3) then
            Kernel.Functions.Progressbar("robbing_player", "Przeszukiwanie..", math.random(5000, 7000), false, true, {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            }, {
                animDict = "random@shop_robbery",
                anim = "robbery_action_b",
                flags = 16,
            }, {}, {}, function() -- Done
                local plyCoords = GetEntityCoords(playerPed)
                local pos = GetEntityCoords(GetPlayerPed(-1))
                local dist = GetDistanceBetweenCoords(pos.x, pos.y, pos.z, plyCoords.x, plyCoords.y, plyCoords.z, true)
                if dist < 2.5 then
                    StopAnimTask(GetPlayerPed(-1), "random@shop_robbery", "robbery_action_b", 1.0)
                    exports.inv:openInventory('player', playerId)
                else
                    Kernel.Functions.Notify("W pobliżu nie ma nikogo!", "error")
                end
            end, function() -- Cancel
                StopAnimTask(GetPlayerPed(-1), "random@shop_robbery", "robbery_action_b", 1.0)
                Kernel.Functions.Notify("Anulowane..", "error")
            end)
        elseif deadply then
            Kernel.Functions.Notify("Próba kradzieży..", "info")
            TriggerServerEvent('police:server:TryRob', playerId)
        end
    end
end)

function IsTargetDead(playerId)
    local retval = nil
    Kernel.Functions.TriggerCallback('police:server:isPlayerDead', function(result)
        retval = result
    end, playerId)
    while retval == nil do Citizen.Wait(1); end
    return retval
end

RegisterNetEvent('police:client:AskRobAcepted')
AddEventHandler('police:client:AskRobAcepted', function(playerId)
    local playerPed = GetPlayerPed(GetPlayerFromServerId(playerId))
    Kernel.Functions.Progressbar("robbing_player", "Przeszukiwanie..", math.random(5000, 7000), false, true, {
        disableMovement = true,
        disableCarMovement = true,
        disableMouse = false,
        disableCombat = true,
    }, {
        animDict = "random@shop_robbery",
        anim = "robbery_action_b",
        flags = 16,
    }, {}, {}, function() -- Done
        local plyCoords = GetEntityCoords(playerPed)
        local pos = GetEntityCoords(GetPlayerPed(-1))
        local dist = GetDistanceBetweenCoords(pos.x, pos.y, pos.z, plyCoords.x, plyCoords.y, plyCoords.z, true)
        if dist < 3.0 then
            StopAnimTask(GetPlayerPed(-1), "random@shop_robbery", "robbery_action_b", 1.0)
            --TriggerServerEvent("inventory:server:OpenInventory", "otherplayer", playerId)
            exports.inv:openInventory('player', playerId)
        else
            Kernel.Functions.Notify("W pobliżu nie ma nikogo!", "error")
        end
    end, function() -- Cancel
        StopAnimTask(GetPlayerPed(-1), "random@shop_robbery", "robbery_action_b", 1.0)
        Kernel.Functions.Notify("Anulowane..", "error")
    end)
end)

lib.callback.register('cargar:client:ask', function()
    local alert = lib.alertDialog({
        header = 'Ktoś chce cię nieść',
        centered = true,
        cancel = true
    })
    return alert == 'confirm'
end)

RegisterNetEvent('police:client:AskRob')
AddEventHandler('police:client:AskRob', function(playerId)
    local alert = lib.alertDialog({
        header = 'Próbują cię okraść, co chcesz zrobić?',
        centered = true,
        cancel = true
    })
    if alert == 'confirm' then
        TriggerServerEvent("police:server:AskRobResp", playerId, true)
    else
        TriggerServerEvent("police:server:AskRobResp", playerId, false)
    end
end)

RegisterNetEvent('police:client:PutPlayerInVehicle')
AddEventHandler('police:client:PutPlayerInVehicle', function(player,veh)
    if not player then
        local player, distance = GetClosestPlayer()
        if player ~= -1 and distance < 2.5 then
            local playerId = GetPlayerServerId(player)
            if not isHandcuffed and not isEscorted then
                TriggerServerEvent("police:server:PutPlayerInVehicle", playerId,veh)
            end
        else
            Kernel.Functions.Notify("W pobliżu nie ma nikogo!", "error")
        end
    else
        local playerId = player
        if not isHandcuffed and not isEscorted then
            local id = NetworkGetNetworkIdFromEntity(veh)
	        SetNetworkIdCanMigrate(id, true)
            TriggerServerEvent("police:server:PutPlayerInVehicle", playerId,id)
            local dragger = GetPlayerPed(-1)
            ClearPedSecondaryTask(dragger)
            ClearPedTasksImmediately(dragger)
            isEscorting = false
            LocalPlayer.state.canUseWeapons = true
            TriggerEvent('hospital:client:SetEscortingState', false)
        end
    end
end)

RegisterNetEvent('police:client:SetOutVehicle')
AddEventHandler('police:client:SetOutVehicle', function()
    if IsPedInAnyVehicle(GetPlayerPed(-1), false) then
        local vehicle = GetVehiclePedIsIn(GetPlayerPed(-1), false)
        TaskLeaveVehicle(GetPlayerPed(-1), vehicle, 16)
    end
end)

RegisterNetEvent('police:client:PutInVehicle')
AddEventHandler('police:client:PutInVehicle', function(veh)
    Kernel.Functions.GetPlayerData(function(PlayerData)
        if Entity(cache.ped).state.cuffed or PlayerData.metadata["isdead"] or isHandcuffed or PlayerData.metadata["inlaststand"] or isEscorted then
            local veh1 = NetworkGetEntityFromNetworkId(veh)
            local vehicle = veh1 or Kernel.Functions.GetClosestVehicle()
            if DoesEntityExist(vehicle) then
                for i = GetVehicleMaxNumberOfPassengers(vehicle), 0, -1 do
                    if IsVehicleSeatFree(vehicle, i) then
                        isEscorted = false
                        TriggerEvent('hospital:client:isEscorted', isEscorted)
                        ClearPedTasks(cache.ped)
                        DetachEntity(cache.ped, true, false)
                        Citizen.Wait(100)
                        SetPedIntoVehicle(cache.ped, vehicle, i)
                        return
                    end
                end
            end
        end
    end)
end)

RegisterNetEvent('police:client:SetPlayerOutVehicle')
AddEventHandler('police:client:SetPlayerOutVehicle', function(player)
    if not player then
        local player, distance = GetClosestPlayer()
        if player ~= -1 and distance < 2.5 then
            local playerId = GetPlayerServerId(player)
            if not isHandcuffed and not isEscorted then
                TriggerServerEvent("police:server:SetPlayerOutVehicle", playerId)
            end
        else
            Betra.Functions.Notify("W pobliżu nie ma nikogo!", "error")
        end
    else
        local playerId = GetPlayerServerId(player)
        if not isHandcuffed and not isEscorted then
            TriggerServerEvent("police:server:SetPlayerOutVehicle", playerId)
        end
    end
end)
