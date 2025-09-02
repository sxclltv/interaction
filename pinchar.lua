local allowedWeapons = {"WEAPON_KNIFE", "WEAPON_BOTTLE", "WEAPON_DAGGER", "WEAPON_HATCHET", "WEAPON_MACHETE", "WEAPON_SWITCHBLADE"}

local function loadAnimDict(dict)
    while (not HasAnimDictLoaded(dict)) do
        RequestAnimDict(dict)
        Citizen.Wait(0)
    end
end

RegisterNetEvent("interaction:client:pincharRueda")
AddEventHandler("interaction:client:pincharRueda", function()
    local ply = PlayerPedId()
    local closestVeh = GetClosestVehicleToPlayer()
    local anims = {
        dict = "melee@knife@streamed_core_fps",
        anim = "ground_attack_on_spot",
    }

    if closestVeh ~= 0 then
        -- if SelectedWeaponIsAllowed() then
            local ruedaCercana = GetClosestVehicleTire(closestVeh)

            if ruedaCercana ~= nil then
                if IsVehicleTyreBurst(closestVeh, ruedaCercana.tireIndex, 0) == false then
					
					loadAnimDict(anims.dict)

					TaskPlayAnim(PlayerPedId(), anims.dict, anims.anim, 8.0, 8.0, -1, 51, 1, false, false, false)

                    Citizen.Wait(500)

                    local driverOfVehicle = GetDriverOfVehicle(closestVeh)
                    local driverServer = GetPlayerServerId(driverOfVehicle)

                    if driverServer == 0 then
						while not NetworkHasControlOfEntity(closestVeh) do
							Citizen.Wait(250)
							NetworkRequestControlOfEntity(closestVeh)
						end
                        SetVehicleTyreBurst(closestVeh, ruedaCercana.tireIndex, 0, 100.0)
                    else
                        TriggerServerEvent("interaction:server:RuedaToClient", driverServer, ruedaCercana.tireIndex)
                    end

					TriggerEvent('InteractSound_CL:PlayOnOne', 'pinchar', 0.4)

                    Citizen.Wait(500)

                    ClearPedTasks(ply)
                end
			else
				Kernel.Functions.Notify("W pobliżu nie znaleziono żadnych kół!", "error")
            end
        -- end
    end
end)

SelectedWeaponIsAllowed = function()
    local val = false

    for c,v in pairs(allowedWeapons) do
        if GetHashKey(v) == GetSelectedPedWeapon(PlayerPedId()) then
            val = true
            break
        end
    end

    return val
end

RegisterNetEvent("interaction:client:PincharCliente")
AddEventHandler("interaction:client:PincharCliente", function(tireIndex)
	Kernel.Functions.Notify("Ktoś przebił Twoją opone!", "info")
	local plyPed = PlayerPedId()
	local vehicle = GetVehiclePedIsIn(plyPed, false)
	SetVehicleTyreBurst(vehicle, tireIndex, 0, 100.0)
end)

function GetDriverOfVehicle(vehicle)
	local dPed = GetPedInVehicleSeat(vehicle, -1)
	for a = 0, 32 do
		if dPed == GetPlayerPed(a) then
			return a
		end
	end
	return -1
end

function GetClosestVehicleToPlayer()
	local player = PlayerId()
	local plyPed = GetPlayerPed(player)
	local plyPos = GetEntityCoords(plyPed, false)
	local plyOffset = GetOffsetFromEntityInWorldCoords(plyPed, 0.0, 1.0, 0.0)
	local radius = 3.0
	local rayHandle = StartShapeTestCapsule(plyPos.x, plyPos.y, plyPos.z, plyOffset.x, plyOffset.y, plyOffset.z, radius, 10, plyPed, 7)
	local _, _, _, _, vehicle = GetShapeTestResult(rayHandle)
	return vehicle
end

function GetClosestVehicleTire(vehicle)
	local tireBones = {"wheel_lf", "wheel_rf", "wheel_lm1", "wheel_rm1", "wheel_lm2", "wheel_rm2", "wheel_lm3", "wheel_rm3", "wheel_lr", "wheel_rr"}
	local tireIndex = {
		["wheel_lf"] = 0,
		["wheel_rf"] = 1,
		["wheel_lm1"] = 2,
		["wheel_rm1"] = 3,
		["wheel_lm2"] = 45,
		["wheel_rm2"] = 47,
		["wheel_lm3"] = 46,
		["wheel_rm3"] = 48,
		["wheel_lr"] = 4,
		["wheel_rr"] = 5,
	}
	local player = PlayerId()
	local plyPed = GetPlayerPed(player)
	local plyPos = GetEntityCoords(plyPed, false)
	local minDistance = 1.0
	local closestTire = nil
	
	for a = 1, #tireBones do
		local bonePos = GetWorldPositionOfEntityBone(vehicle, GetEntityBoneIndexByName(vehicle, tireBones[a]))
		local distance = Vdist(plyPos.x, plyPos.y, plyPos.z, bonePos.x, bonePos.y, bonePos.z)

		if closestTire == nil then
			if distance <= minDistance then
				closestTire = {bone = tireBones[a], boneDist = distance, bonePos = bonePos, tireIndex = tireIndex[tireBones[a]]}
			end
		else
			if distance < closestTire.boneDist then
				closestTire = {bone = tireBones[a], boneDist = distance, bonePos = bonePos, tireIndex = tireIndex[tireBones[a]]}
			end
		end
	end

	return closestTire
end