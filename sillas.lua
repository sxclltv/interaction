sentado = false
currentSitObj = nil
local currentScenario = nil
local lastPos = nil

RegisterNetEvent('interaction:client:Sentarse')
AddEventHandler('interaction:client:Sentarse', function(object,model,data)
    local pos = GetEntityCoords(object)
	local id = pos.x .. pos.y .. pos.z
	Kernel.Functions.TriggerCallback('interaction:server:CheckSilla', function(ocupada)
		if ocupada then
			Kernel.Functions.Notify("Miejsce zajęte",'error')
		else
			local playerPed = GetPlayerPed(-1)
			lastPos = GetEntityCoords(playerPed)
			currentSitObj = id

			TriggerServerEvent('interaction:server:takeSilla', id)
			FreezeEntityPosition(object, true)

			currentScenario = data.scenario
            local post = GetOffsetFromEntityInWorldCoords(object,data.xOffset,data.yOffset,data.verticalOffset)
			TaskStartScenarioAtPosition(playerPed, currentScenario, post.x, post.y, pos.z - data.verticalOffset + 0.05, GetEntityHeading(object)+(data.hOffset and -90.0 or 180.0), 0, true, true)

			sentado = true
            Citizen.Wait(2000)
            Citizen.CreateThread(function()
                while sentado do
                    if not IsPedUsingScenario(PlayerPedId(), currentScenario) then
                        TriggerEvent('interaction:client:levantarse')
                    end
                    Citizen.Wait(100)
                end
            end)
		end

	end,id)
end)

RegisterNetEvent('interaction:client:levantarse')
AddEventHandler('interaction:client:levantarse', function()
    if sentado then
        local playerPed = PlayerPedId()
        ClearPedTasks(playerPed)
        sentado = false
        SetEntityCoords(playerPed, lastPos)
        FreezeEntityPosition(playerPed, false)
        FreezeEntityPosition(currentSitObj, false)
        TriggerServerEvent('interaction:server:leavePlace', currentSitObj)
        currentSitObj = nil
        currentScenario = nil
    end
end)