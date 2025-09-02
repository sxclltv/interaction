deportes = false
local balls = {"prop_beachball_01","prop_beachball_02", "prop_beach_volball01", "prop_beach_volball02", "prop_bskball_01" }
local soccerball = {"p_ld_soc_ball_01"}
local Dragballs = {"prop_beachball_01","prop_beachball_02", "prop_beach_volball01", "prop_beach_volball02", "prop_bskball_01","p_ld_soc_ball_01" }

RegisterNetEvent('pelotas:client:spawn')
AddEventHandler('pelotas:client:spawn',function(prop)
    CreateBall(prop)
end)

RegisterNetEvent('pelota:client:guardar')
AddEventHandler('pelota:client:guardar',function(hit,model)
    local pos = GetEntityCoords(GetPlayerPed(-1))
    BallProp = GetClosestObjectOfType(pos.x, pos.y, pos.z, 5.0, GetHashKey(model), false, false, false)
    if not IsEntityAttached(BallProp) then
        NetworkRequestControlOfEntity(BallProp)
        while (NetworkGetEntityOwner(BallProp) ~= PlayerId()) and (NetworkGetEntityOwner(BallProp) ~= -1) do
            Citizen.Wait(0)
        end
        DetachEntity(BallProp, true, true)
        SetEntityAsMissionEntity(object, true, true)
        SetEntityCollision(BallProp, false, true)
        while DoesEntityExist(BallProp) do
            DeleteObject(BallProp)
            DeleteEntity(BallProp)
            Wait(1)
        end
        TriggerServerEvent('pelota:server:guardar',model)
    end
end)

function CreateBall(prop)
    local ped = GetPlayerPed(-1)
    ox, oy, oz = table.unpack(GetOffsetFromEntityInWorldCoords(ped, 0, 1.0, -1.0))
    item = GetHashKey(prop)
    object = CreateObject(item, ox, oy, oz, true, true, false)
    PlaceObjectOnGroundProperly(object)
    SetEntityHeading(object, h)
    SetEntityAsMissionEntity(object, true, true)
    exports.interaction:AddTargetEntity(object,{
        menu = {
            {
                texto = 'Podnieś piłke',
                ctype = "cevent",
                cname = "pelota:client:guardar",
                args = {object,prop}
            },
        },
    })
   --[[  {
        texto = 'Guardar Pelota',
        ctype = "cevent",
        cname = "pelota:client:guardar",
        args = {hit,prop}
    }, ]]
end

local function loadAnimDict( dict )
    while ( not HasAnimDictLoaded( dict ) ) do
        RequestAnimDict( dict )
        Citizen.Wait(0)
    end
end

GetBall = function(dist)
    local ball = false
    local pos = GetEntityCoords(PlayerPedId())
    for c,v in pairs(Dragballs) do     
        if v == "p_ld_soc_ball_01" then  
            ball = GetClosestObjectOfType(pos.x, pos.y, pos.z,dist and dist or 2.0, GetHashKey(v), false, false, false)
            if ball and ball ~= 0 then 
                return ball, true
            end
        else
            ball = GetClosestObjectOfType(pos.x, pos.y, pos.z,dist and dist or 1.5, GetHashKey(v), false, false, false)
            if ball and ball ~= 0 then 
                return ball, false
            end
        end
    end  
    return false  
end

local cargar = false
local agarrada = false
local isRolling = false
local isDribbling = false

RegisterCommand('+rebotar1',function()
    if not deportes or SelObject then return; end
    Rebotar()
end, false)

RegisterCommand('+rotarpelota1',function()
    if not deportes or SelObject then return; end
    Rotar()
end, false)

RegisterCommand('+agarrar1',function()
    if not deportes or SelObject then return; end
    Levantar()
end, false)

RegisterCommand('+patear1',function()
    if not deportes or SelObject then return; end
    Patear(false)
end, false)

RegisterCommand('-patear1',function()
    if not deportes or SelObject then return; end
    cargar = false
end, false)

RegisterCommand('+patearalto1',function()
    if not deportes or SelObject then return; end
    Patear(true)
end, false)

RegisterCommand('-patearalto1',function()
    if not deportes or SelObject then return; end
    cargar = false
end, false)

RegisterKeyMapping('+agarrar1', '(deportes): Podnieś', 'keyboard','E')
RegisterKeyMapping('+patear1', '(deportes): Rzucanie/Kopanie', 'mouse_button','MOUSE_LEFT')
RegisterKeyMapping('+patearalto1', '(deportes): Rzuty/kopnięcia wysokie', 'mouse_button','MOUSE_RIGHT')
RegisterKeyMapping('+rotarpelota1', '(deportes): Obracanie piłki', 'keyboard','Q')
RegisterKeyMapping('+rebotar1', '(deportes): Kozłowanie piłki', 'keyboard','F')



Rebotar = function()
    if agarrada and not isRolling and not isDribbling and GetEntityModel(agarrada) == GetHashKey('prop_bskball_01') then
        local playerPed = PlayerPedId()
        isDribbling = true
        loadAnimDict('anim@move_m@trash')
        TaskPlayAnim(PlayerPedId(), 'anim@move_m@trash', 'walk', 8.0, 8.0, -1, 51, 1, false, false, false)
        if IsPedWalking(playerPed) then
            DetachEntity(agarrada)
            local direction = RotationToDirection(GetGameplayCamRot())
            SetEntityVelocity(agarrada, direction.x * 2, direction.y * 2, -3.8)
            Citizen.Wait(300)
            direction = RotationToDirection(GetGameplayCamRot())
            if agarrada then SetEntityVelocity(agarrada, direction.x * 1.9, direction.y * 1.9, 4.0); end
            Citizen.Wait(350)
            if agarrada then AttachEntityToEntity(agarrada, playerPed, GetPedBoneIndex(playerPed, 28422), 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, true, true, true, false, 0.0, true); end
        elseif IsPedRunning(playerPed) then
            DetachEntity(agarrada)
            local direction = RotationToDirection(GetGameplayCamRot())
            SetEntityVelocity(agarrada, direction.x * 6, direction.y * 6, -7.0)
            Citizen.Wait(200)
            direction = RotationToDirection(GetGameplayCamRot())
            if agarrada then SetEntityVelocity(agarrada, direction.x * 5, direction.y * 5, 3.0); end
            Citizen.Wait(300)
            if agarrada then AttachEntityToEntity(agarrada, playerPed, GetPedBoneIndex(playerPed, 28422), 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, true, true, true, false, 0.0, true); end
        elseif IsPedSprinting(playerPed) then
            DetachEntity(agarrada)
            local direction = RotationToDirection(GetGameplayCamRot())
            SetEntityVelocity(agarrada, direction.x * 9, direction.y * 9, -10.0)
            Citizen.Wait(200)
            direction = RotationToDirection(GetGameplayCamRot())
            if agarrada then SetEntityVelocity(agarrada, direction.x * 8, direction.y * 8, 3.0); end
            Citizen.Wait(300)
            if agarrada then AttachEntityToEntity(agarrada, playerPed, GetPedBoneIndex(playerPed, 28422), 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, true, true, true, false, 0.0, true); end
        else 
            DetachEntity(agarrada)
            SetEntityVelocity(agarrada, 0.0, 0.0, -3.8)
            Citizen.Wait(250)
            if agarrada then SetEntityVelocity(agarrada, 0, 0, 4.0); end
            Citizen.Wait(350)
            if agarrada then AttachEntityToEntity(agarrada, playerPed, GetPedBoneIndex(playerPed, 28422), 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, true, true, true, false, 0.0, true); end
        end
        isDribbling = false
        if agarrada then 
            Citizen.SetTimeout(1500, function()
                if not isDribbling and agarrada and not isRolling then 
                    local bone = GetPedBoneIndex(PlayerPedId(), 28422)
                    AttachEntityToEntity(agarrada, PlayerPedId(), bone, 0.2,0.0,0.0,0.0,0.0,0.0, true, true, false, true, 1, true)
                    TaskPlayAnim(PlayerPedId(), "missfinale_c2mcs_1","fin_c2_mcs_1_camman", 4.0, -1, -1, 48 , 0, false, false, false); 
                end
            end)
        end
    end
end

Rotar = function()
    if agarrada then
        if not isRolling then
            isRolling = true
            loadAnimDict('amb@world_human_mobile_film_shocking@male@base')
            TaskPlayAnim(PlayerPedId(), 'amb@world_human_mobile_film_shocking@male@base', 'base', 8.0, 8.0, -1, 51, 0, false, false, false)
            local ballRotation = 0.0
            Citizen.CreateThread(function()
                local bal = agarrada
                while isRolling do
                    if ballRotation > 360 then
                        ballRotation = 0.0
                        AttachEntityToEntity(agarrada, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 28422), 0.0, 0.0, 0.1, 0.0, 0.0, 0.0, true, true, true, false, 0.0, false)
                    else
                        ballRotation = ballRotation + 60
                        AttachEntityToEntity(agarrada, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 28422), 0.0, 0.0, 0.1, 0.0, 0.0, ballRotation, true, true, true, false, 0.0, false)
                    end
                    Citizen.Wait(0)
                end
                if not agarrada then
                    DetachEntity(bal)
                end
            end)
            Citizen.CreateThread(function()
                Citizen.Wait(8000)
                if isRolling then
                    ClearPedTasks(PlayerPedId())
                    DetachEntity(agarrada)
                    isRolling = false
                end
            end)
        else
            ClearPedTasks(PlayerPedId())
            isRolling = false
            local bone = GetPedBoneIndex(PlayerPedId(), 28422)
            AttachEntityToEntity(agarrada, PlayerPedId(), bone, 0.2,0.0,0.0,0.0,0.0,0.0, true, true, false, true, 1, true)
            TaskPlayAnim(PlayerPedId(), "missfinale_c2mcs_1","fin_c2_mcs_1_camman", 4.0, -1, -1, 48 , 0, false, false, false)
        end
    end
end

Levantar = function()
    if cargar then return; end
    if not agarrada then
        local ped = PlayerPedId()
        local Ball, football = GetBall()
        if Ball and ((football and not IsEntityAttached(Ball)) or (not football and not IsEntityAttached(Ball))) then
            local animAgarrar = IsEntityInAir(Ball)
            loadAnimDict("missfinale_c2mcs_1")
            loadAnimDict('anim@mp_snowball')
            NetworkRequestControlOfEntity(Ball)
            while (NetworkGetEntityOwner(Ball) ~= PlayerId()) and (NetworkGetEntityOwner(Ball) ~= -1) do
                Citizen.Wait(0)
            end
            if not animAgarrar then
                TaskPlayAnim(ped, 'anim@mp_snowball', 'pickup_snowball', 8.0, 8.0, -1, 32, 1, false, false, false)
                Wait(200)
                local bone = GetPedBoneIndex(ped, 28422)
                AttachEntityToEntity(Ball, ped, bone, 0.2,0.0,0.0,0.0,0.0,0.0, true, true, false, true, 1, true)        
                Wait(500)
                agarrada = Ball
                TaskPlayAnim(ped, "missfinale_c2mcs_1","fin_c2_mcs_1_camman", 4.0, -1, -1, 48 , 0, false, false, false)
            else
                local bone = GetPedBoneIndex(ped, 28422)
                AttachEntityToEntity(Ball, ped, bone, 0.2,0.0,0.0,0.0,0.0,0.0, true, true, false, true, 1, true)        
                TaskPlayAnim(ped, "missfinale_c2mcs_1","fin_c2_mcs_1_camman", 4.0, -1, -1, 48 , 0, false, false, false)
                agarrada = Ball
            end
            AgarradaLoop()
        elseif Ball and (not football and IsEntityAttached(Ball) and math.random(0,100) > 90) then
            loadAnimDict( "missfinale_c2mcs_1" )
            NetworkRequestControlOfEntity(Ball)
            while (NetworkGetEntityOwner(Ball) ~= PlayerId()) and (NetworkGetEntityOwner(Ball) ~= -1) do
                Citizen.Wait(0)
            end
            local bone = GetPedBoneIndex(ped, 28422)
            AttachEntityToEntity(Ball, ped, bone, 0.2,0.0,0.0,0.0,0.0,0.0, true, true, false, true, 1, true)        
            TaskPlayAnim(ped, "missfinale_c2mcs_1","fin_c2_mcs_1_camman", 4.0, -1, -1, 48 , 0, false, false, false)
            agarrada = Ball
            AgarradaLoop()
        end
    else
        isRolling = false
        local ped = PlayerPedId()
        DetachEntity(agarrada)
        ClearPedTasks(ped)   
    end
end

AgarradaLoop = function()
    Citizen.CreateThread(function()
        while agarrada do
            Citizen.Wait(200)
            if not IsEntityAttachedToEntity(agarrada,PlayerPedId()) and not isDribbling then
                agarrada = false
                isRolling = false
            end
        end
    end)
end

Patear = function(alto)
    if cargar then return; end
    Citizen.CreateThread(function()
        cargar = true
        local duration = 0
        while cargar and not Int.active do
            Citizen.Wait(0)                   
            duration = duration + 0.50
            local color = Color.GREEN
            if duration > 10 and duration < 20 then
                color = Color.YELLOW
            elseif duration > 20 and duration < 30 then
                color = Color.ORANGE
            elseif duration > 30 then
                color = Color.RED
            end
            Gui.DrawProgressBar('Siła',duration/40,1,color)
        end
        if Int.active then return; end
        local ped = PlayerPedId()
        local pos = GetEntityCoords(ped)
        local Ball, football = GetBall()
        if football then
            if Ball and ((not agarrada and not IsEntityAttached(Ball) or (agarrada and IsEntityAttached(Ball)))) then
                NetworkRequestControlOfEntity(Ball)
                while (NetworkGetEntityOwner(Ball) ~= PlayerId()) and (NetworkGetEntityOwner(Ball) ~= -1) do
                    Citizen.Wait(0)
                end
                SetEntityLodDist(Ball,150)
                local entitypos = GetEntityCoords(Ball)
                local dist = #(pos - entitypos)
                ClearPedTasks(GetPlayerPed(-1))
                pos = GetEntityCoords(ped)
                if dist < 3.0 then
                    local direction = RotationToDirection(GetGameplayCamRot())
                    loadAnimDict( "misstrevor3_beatup" )
                    TaskPlayAnim(ped, "misstrevor3_beatup","guard_beatup_kickidle_guard1", 4.0, -1, -1, 47, 0, false, false, false)
                    if duration > 40.0 then
                        duration = 40.0
                    end
                    Citizen.Wait(500)
                    DetachEntity(Ball)
                    SetEntityVelocity(Ball, direction.x*duration,direction.y*duration, alto and (0.5*duration) or (0.15*duration))
                    ClearPedTasks(ped)
                end
            end
        else
            if Ball and (agarrada and (IsEntityAttached(Ball) or isDribbling)) then
                NetworkRequestControlOfEntity(Ball)
                while (NetworkGetEntityOwner(Ball) ~= PlayerId()) and (NetworkGetEntityOwner(Ball) ~= -1) do
                    Citizen.Wait(0)
                end
                SetEntityLodDist(Ball,150)
                SetEntityVelocity(Ball, 0.0001, 0.0, 0.0)
                local entitypos = GetEntityCoords(Ball)
                local dist = #(pos - entitypos)
                ClearPedTasks(GetPlayerPed(-1))
                pos = GetEntityCoords(ped)
                if dist < 3.0 then
                    if isDribbling then
                        isDribbling = false
                        TaskPlayAnim(PlayerPedId(), "missfinale_c2mcs_1","fin_c2_mcs_1_camman", 4.0, -1, -1, 48 , 0, false, false, false)
                        Citizen.Wait(200)
                    end
                    local direction = RotationToDirection(GetGameplayCamRot())
                    ClearPedTasks(ped)
                    loadAnimDict( "weapons@projectile@grenade_str" )
                    TaskPlayAnim(ped, "weapons@projectile@grenade_str","throw_h_fb_backward", 4.0, -1, -1, 47, 0, false, false, false)
                    agarrada = false
                    Citizen.Wait(250)
                    DetachEntity(Ball)
                    duration = duration / 2
                    if duration > 20.0 then
                        duration = 20.0
                    end
                    SetEntityVelocity(Ball, direction.x*duration,direction.y*duration, 0.9*duration)
                    ClearPedTasks(ped)
                end
            end
        end
    end)
end

RegisterNetEvent('pelotas:client:mododeportes')
AddEventHandler('pelotas:client:mododeportes',function(val)
    deportes = val
    if val then
        Kernel.Functions.Notify('Teraz możesz wchodzić w interakcje z piłkami do gry na mapie, pamiętaj, że w ustawieniach możesz dostosować sterowanie.', 'info', '8000')
    end
    Citizen.CreateThread(function()
        while deportes do
            DisableControlAction(0,24,true)
            DisableControlAction(0,25,true)
            SetPedMoveRateOverride(PlayerPedId(), 0.8)
            Citizen.Wait(0)
        end
    end)    
    Citizen.CreateThread(function()
        while deportes do
            Citizen.Wait(100)
            if agarrada then
                if IsEntityPlayingAnim(PlayerPedId(),"missfinale_c2mcs_1","fin_c2_mcs_1_camman",3) then
                    Citizen.Wait(200)
                    if not IsEntityAttachedToEntity(agarrada,PlayerPedId()) then
                        StopAnimTask(PlayerPedId(), "missfinale_c2mcs_1","fin_c2_mcs_1_camman", 1.0)
                    end
                end
            else
                if IsEntityPlayingAnim(PlayerPedId(),"missfinale_c2mcs_1","fin_c2_mcs_1_camman",3) then
                    StopAnimTask(PlayerPedId(), "missfinale_c2mcs_1","fin_c2_mcs_1_camman", 1.0)
                end
                if IsEntityPlayingAnim(PlayerPedId(),'amb@world_human_mobile_film_shocking@male@base', 'base',3) then
                    StopAnimTask(PlayerPedId(), 'amb@world_human_mobile_film_shocking@male@base', 'base', 1.0)
                end
                if IsEntityPlayingAnim(PlayerPedId(),'anim@move_m@trash', 'walk',3) then
                    StopAnimTask(PlayerPedId(), 'anim@move_m@trash', 'walk', 1.0)
                end                
            end
        end
    end)  
end)

local function RotationToDirection(rotation)
	local adjustedRotation = 
	{ 
		x = (math.pi / 180) * rotation.x, 
		y = (math.pi / 180) * rotation.y, 
		z = (math.pi / 180) * rotation.z 
	}
	local direction = 
	{
		x = -math.sin(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)), 
		y = math.cos(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)), 
		z = math.sin(adjustedRotation.x)
	}
	return direction
end