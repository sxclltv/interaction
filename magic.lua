function MagicFunction(screenCoord, camPos, camRot, ignore)
    raycastToDist = Config.MaxDistance;
    raycastFromDist = 1;
    local target3D = ScreenRelToWorld(camPos, camRot, screenCoord);
    local source3D = camPos;
    local dir = (target3D - source3D);
	dir = normalize2(dir)
	local raycastResults = StartShapeTestRay(source3D + dir  * raycastFromDist, target3D + dir * raycastToDist, -1,ignore or Config.IgnoreMe and PlayerPedId() or nil);--(1 or 16 or 256 or 2 or 4 or 8), ignore);
	local retval, hit, endCoords, surfaceNormal, entityHit = GetShapeTestResult(raycastResults)
    return entityHit, endCoords, target3D ;
end

normalize2 = function(v) 
    local mag = magnitude(v);
    if mag ~= 0 then
        return vector3(v.x/mag, v.y/mag, v.z/mag);
    else
        return vector3(0, 0, 0); -- Otra opción: return vector3(0, 0, 1); o algún otro vector unitario válido.
    end
end

magnitude = function (v) 
    return math.sqrt(v.x * v.x + v.y * v.y + v.z * v.z)
end

function WorldToScreenRel(pos)
	local success,x2dp,y2dp = GetScreenCoordFromWorldCoord(pos.x,pos.y,pos.z);
	result = vector2(x2dp, y2dp);
	return success,result;
end

function ScreenRelToWorld(camPos, camRot, coord)
    local camForward = RotationToDirection(camRot);
    local rotUp = camRot + vector3(10, 0, 0);
    local rotDown = camRot + vector3(-10, 0, 0);
    local rotLeft = camRot + vector3(0, 0, -10);
    local rotRight = camRot + vector3(0, 0, 10);

    local camRight = RotationToDirection(rotRight) - RotationToDirection(rotLeft);
    local camUp = RotationToDirection(rotUp) - RotationToDirection(rotDown);

    local rollRad = -DegToRad(camRot.y);

    local camRightRoll = camRight * math.cos(rollRad) - camUp * math.sin(rollRad);
    local camUpRoll = camRight * math.sin(rollRad) + camUp * math.cos(rollRad);

    local point3D = camPos + camForward * 10.0 + camRightRoll + camUpRoll;
    local worldtoscreen, point2D = WorldToScreenRel(point3D)
    if (not worldtoscreen) then
        return camPos + camForward * 10.0;
    end
    local point3DZero = camPos + camForward * 10.0;
    local worldtoscreen2, point2DZero = WorldToScreenRel(point3DZero)
    if (not worldtoscreen2) then
        return camPos + camForward * 10.0;
    end

    local eps = 0.001;
    if (math.abs(point2D.x - point2DZero.x) < eps or math.abs(point2D.y - point2DZero.y) < eps) then
        return camPos + camForward * 10.0;
    end
    local scaleX = (coord.x - point2DZero.x) / (point2D.x - point2DZero.x);
    local scaleY = (coord.y - point2DZero.y) / (point2D.y - point2DZero.y);
    local point3Dret = camPos + camForward * 10.0 + camRightRoll * scaleX + camUpRoll * scaleY;
    return point3Dret;
end

function RotationToDirection(rotation)
    local z = DegToRad(rotation.z);
    local x = DegToRad(rotation.x);
    local num = math.abs(math.cos(x));
    return vector3((-math.sin(z) * num),(math.cos(z) * num), math.sin(x));
end

function DegToRad(deg)
    return deg * (math.pi / 180.0);
end

function GetClosestPlayer()
    local closestPlayers = Kernel.Functions.GetPlayersFromCoords()
    local closestDistance = -1
    local closestPlayer = -1
    local coords = GetEntityCoords(GetPlayerPed(-1))

    for i=1, #closestPlayers, 1 do
        if closestPlayers[i] ~= PlayerId() then
            local pos = GetEntityCoords(GetPlayerPed(closestPlayers[i]))
            local distance = GetDistanceBetweenCoords(pos.x, pos.y, pos.z, coords.x, coords.y, coords.z, true)

            if closestDistance == -1 or closestDistance > distance then
                closestPlayer = closestPlayers[i]
                closestDistance = distance
            end
        end
	end

	return closestPlayer, closestDistance
end

local HasNuiFocus

function SetCustomNuiFocus(hasKeyboard, hasMouse,static)
    HasNuiFocus = hasKeyboard or hasMouse

    SetNuiFocus(hasKeyboard, hasMouse)
    SetNuiFocusKeepInput(HasNuiFocus)

    if HasNuiFocus then
        Citizen.CreateThread(function()
            while HasNuiFocus do
                if hasKeyboard then
					if static then
						DisableAllControlActions(0)
						EnableControlAction(0, 249, true)   -- N
						EnableControlAction(0, 137, true)   -- Block Mayus
						EnableControlAction(0, 38, true)
					else
						DisableControlAction(0, 1, true)
						DisableControlAction(0, 2, true)
						DisableControlAction(0, 24, true)
						DisableControlAction(0, 25, true)
						DisableControlAction(1, 24, true)
						DisableControlAction(1, 25, true)
						DisableControlAction(0, 142, true)
						DisableControlAction(0, 200, true) -- esc key
						DisablePlayerFiring(PlayerId(), true)
					end                   
                end

                if not hasKeyboard and hasMouse then
                    DisableControlAction(0, 1, true)
                    DisableControlAction(0, 2, true)
                elseif hasKeyboard and not hasMouse then
                    EnableControlAction(0, 1, true)
                    EnableControlAction(0, 2, true)
                end

                Citizen.Wait(0)
			end
			local time = 20
			while time > 0 do
				time = time - 1
				DisableControlAction(0, 24, true) -- click
				DisableControlAction(0, 25, true) -- click
				DisableControlAction(0, 142, true)
				DisablePlayerFiring(PlayerId(), true)
				Citizen.Wait(0)
			end
        end)
    end
end