

local data = {}

GenerateId = function(length, usecapital, usenumbers)
    local result = ''

    for i = 1, length do
        local randomised = string.char(math.random(97, 122))
        if usecapital then
            if math.random(1, 2) == 1 then
                randomised = randomised:upper()
            end
        end
        if usenumbers then
            if math.random(1, 2) == 1 then
                randomised = tostring(math.random(0, 9))
            end
        end
        result = result .. randomised
    end

    return result
end

VolumeCheck = function(id)
    if data[id]['DUI'] then
        if data[id]['ActualVolume'] ~= data[id]['Volume'] then
            local duiLong = data[id]['DUI']['Long']
            if not data[id]['DUI'] or not data[id]['DUI']['Long'] or not IsDuiAvailable(duiLong) then return;end
            SendDuiMouseMove(duiLong, 75, 700)
            Wait(250)
            if not data[id]['DUI'] or not data[id]['DUI']['Long'] or not IsDuiAvailable(duiLong) then return;end
            SendDuiMouseMove(duiLong, 95 + math.ceil(data[id]['Volume'] * 5), 702)
            Wait(5)
            SendDuiMouseDown(duiLong, 'left')
            Wait(7)
            SendDuiMouseUp(duiLong, 'left')

            SendDuiMouseMove(duiLong, 75, 500)

            data[id]['ActualVolume'] = data[id]['Volume']
        end
    end
end

CreateVideo = function(id, url, object, coords, scale, offset, time, volume, rot, link)
    if data[id] then
        if data[id]['DUI'] and data[id]['DUI']['Long'] and IsDuiAvailable(data[id]['DUI']['Long']) then
            DestroyDui(data[id]['DUI']['Long'])
        end
        data[id] = nil
        Wait(500)
    end

    local distance = 10.0

    for k, v in pairs(Config['Objects']) do
        if v['Object'] == object then
            Distance = v['Distance']
            break
        end
    end

    data[id] = {
        ['URL'] = url,
        ['Time'] = time,
        ['Started'] = math.ceil(GetGameTimer() / 1000) + 1,
        ['Object'] = object,
        ['Coords'] = coords,
        ['Offset'] = offset,
        ['Scale'] = scale,
        ['Rot'] = rot or false,
        ['Volume'] = volume,
        ['ActualVolume'] = 0,
        ['Distance'] = Distance,
        ['Link'] = link or false
    }
end

RegisterNetEvent('interaction_tv:update')
AddEventHandler('interaction_tv:update', function(players)
    for k, v in pairs(players) do
        if v ~= nil then
            local duiLong = data[k] and data[k]['DUI'] and data[k]['DUI']['Long'] or false
            if not duiLong or not IsDuiAvailable(duiLong) then
                CreateVideo(k, v['URL'], v['Object'], v['Coords'], v['Scale'], v['Offset'], v['Time'], v['Volume'], v['Rot'], v['Link'])

                if v['Duration'] then
                    data[k]['Duration'] = v['Duration']
                end
            else
                if data[k]['URL'] ~= v['URL'] then
                    CreateVideo(k, v['URL'], v['Object'], v['Coords'], v['Scale'], v['Offset'], v['Time'], v['Volume'], v['Rot'], v['Link'])

                    if v['Duration'] then
                        data[k]['Duration'] = v['Duration']
                    end
                end
            end
        end
    end
end)

function CreateNamedRenderTargetForModel(name, model)
	local handle = 0
	if not IsNamedRendertargetRegistered(name) then
		RegisterNamedRendertarget(name, 0)
	end
	if not IsNamedRendertargetLinked(model) then
		LinkNamedRendertarget(model)
	end
	if IsNamedRendertargetRegistered(name) then
		handle = GetNamedRendertargetRenderId(name)
	end

	return handle
end

CreateThread(function()
    while not NetworkIsSessionStarted() do Wait(50) end

    local screenModel = GetHashKey('v_ilev_cin_screen')
    local handle = CreateNamedRenderTargetForModel('cinscreen', screenModel)

    local SFHandle = RequestScaleformMovie('generic_texture_renderer')
    while not HasScaleformMovieLoaded(SFHandle) do Wait(1000) end
    TriggerServerEvent('interaction_tv:fetch')

    CreateThread(function()
        while true do
            Wait(1000)

            for k, v in pairs(data) do
                Wait(100)
                local obj = GetClosestObjectOfType(GetEntityCoords(PlayerPedId()), v['Distance'], GetHashKey(v['Object']))

                if v ~= nil then
                    local obj = GetClosestObjectOfType(v['Coords'], v['Distance'], GetHashKey(v['Object']))
                    if DoesEntityExist(obj) then
                        Wait(2500)
                        while #(GetEntityCoords(PlayerPedId()) - v['Coords']) <= v['Distance'] and data[k] ~= nil and DoesEntityExist(obj) do
                            VolumeCheck(k)
                            Wait(500)
                        end
                    end
                end
            end
        end
    end)

    CreateThread(function()
        while true do
            local s = 1000

            for k, v in pairs(data) do
                Wait(0)
                if v ~= nil then
                    local obj = GetClosestObjectOfType(v['Coords'], v['Distance'], GetHashKey(v['Object']))
                    if DoesEntityExist(obj) then
                        if #(GetEntityCoords(PlayerPedId()) - v['Coords']) <= v['Distance'] then
                            if v['Object'] == 'v_ilev_cin_screen' then
                                if not HasEntityClearLosToEntity(PlayerPedId(),obj,17) then
                                    s = 1500
                                    break
                                end
                            end
                            if SFHandle ~= nil then
                                s = 500
                                v.playing = true
                                local duiLong = nil
                                if v['Link'] then
                                    duiLong = CreateDui(v['URL'], 1280, 720)
                                else
                                    -- if v['Object'] == 'v_ilev_cin_screen' then 
                                    --     duiLong = CreateDui(Config['URL']:format(v['URL'], (math.floor(GetGameTimer() / 1000) + v['Time']) - v['Started']), math.floor(1920 / 2.0) , math.floor(1080 / 2.0))
                                    -- else
                                    -- end
                                    duiLong = CreateDui(Config['URL']:format(v['URL'], (math.floor(GetGameTimer() / 1000) + v['Time']) - v['Started']), 1280, 720)

                                end
                                local dui = GetDuiHandle(duiLong)

                                local txd, txn = GenerateId(25, true, false), GenerateId(25, true, false)
                                if v['Object'] == 'v_ilev_cin_screen' then 
                                    CreateRuntimeTextureFromDuiHandle(CreateRuntimeTxd('video'), 'test', dui)
                                else
                                    CreateRuntimeTextureFromDuiHandle(CreateRuntimeTxd(txd), txn, dui)
                                end
                                
                                v['DUI'] = {
                                    ['Long'] = duiLong,
                                    ['Obj'] = dui,
                                }

                                v['Texture'] = {
                                    ['txd'] = txd,
                                    ['txn'] = txn,
                                }

                                PushScaleformMovieFunction(SFHandle, 'SET_TEXTURE')
                                PushScaleformMovieMethodParameterString(v['Texture']['txd'])
                                PushScaleformMovieMethodParameterString(v['Texture']['txn'])

                                PushScaleformMovieFunctionParameterInt(0)
                                PushScaleformMovieFunctionParameterInt(0)
                                PushScaleformMovieFunctionParameterInt(1920)
                                PushScaleformMovieFunctionParameterInt(1080)

                                PopScaleformMovieFunctionVoid()
                                local CheckPlaying = GetGameTimer()
                                while #(GetEntityCoords(PlayerPedId()) - v['Coords']) <= v['Distance'] and DoesEntityExist(obj) and data[k] ~= nil do
                                    Wait(0)
                                    if v['Duration'] then
                                        if (math.ceil(GetGameTimer() / 1000) - v['Started']) > v['Duration'] then
                                            DestroyDui(v['DUI']['Long'])
                                            data[k] = nil
                                            break
                                        end
                                    end
                                    local rot = GetEntityRotation(obj,2)
                                    if v['Rot'] then
                                        rot = rot + v.Rot
                                    end

                                    if v['Object'] == 'v_ilev_cin_screen' then
                                        SetTextRenderId(handle)
                                        Set_2dLayer(4)
                                        SetScriptGfxDrawBehindPausemenu(1)
                                        DrawRect(0.5, 0.5, 1.0, 1.0, 0, 0, 0, 255)
                                        DrawSprite("video", "test", 0.5, 0.5, 1.0, 1.0, 0.0, 255, 255, 255, 255)
                                        SetTextRenderId(GetDefaultScriptRendertargetRenderId()) -- reset
                                        SetScriptGfxDrawBehindPausemenu(0)
                                        
                                        if CheckPlaying <= GetGameTimer() then
                                            CheckPlaying = GetGameTimer() + 1000
                                            if not HasEntityClearLosToEntity(PlayerPedId(),obj,17) then
                                                break                                                
                                            end
                                        end
                                    else
                                        DrawScaleformMovie_3dNonAdditive(SFHandle, GetOffsetFromEntityInWorldCoords(obj, v['Offset']), rot[1]*-1,rot[2]*-1,rot[3]*-1, 1.0, 1.0, 2, v['Scale'] * 1, v['Scale'] * (9 / 16), 1, 2)
                                    end
                                end 
                                v.playing = false
                                if data[k] then
                                    -- destroy browser (we are no longer close to the tv)
                                    DestroyDui(v['DUI']['Long'])

                                    v['DUI'] = {}
                                    v['Texture'] = {}
                                end
                            end
                        end
                    end
                end
            end
            Wait(s)
        end
    end)
end)

CheckIfPlaying = function(obj)
    local playing = false
    local objcoords = GetEntityCoords(obj)
    for k, v in pairs(data) do
        if v['Coords'] == objcoords then
            playing = true
            break
        end
    end
    return playing
end


-- Citizen.CreateThread(function()
--     for k, v in pairs(Config['Objects']) do
--         local obj = GetClosestObjectOfType(GetEntityCoords(PlayerPedId()), 40.0, GetHashKey(v['Object']))
--         if DoesEntityExist(obj) then
--             TriggerServerEvent('interaction_tv:add', 'Kqg8zLgESyQ', v['Object'], GetEntityCoords(obj), v['Scale'], v['Offset'], v['Rot'])
--             break
--         end
--     end
-- end)


RegisterNetEvent('interaction:client:EncenderTVLink')
AddEventHandler('interaction:client:EncenderTVLink', function(obj)
    exports["interaction"]:OpenInput({
            {
                id = 0,
                type = "input",
                title = 'Introduce Link (no funcionara el volumen ni la sincronizacion)"'
            },
    }, function(resp)
        for k, v in pairs(Config['Objects']) do
            if GetHashKey(v['Object']) == GetEntityModel(obj) then
                TriggerServerEvent('interaction_tv:add', resp[0], v['Object'], GetEntityCoords(obj), v['Scale'], v['Offset'], v['Rot'] or false, true)
                break
            end
        end
    end)
end)

RegisterNetEvent('interaction:client:EncenderTV')
AddEventHandler('interaction:client:EncenderTV', function(obj)
    exports["interaction"]:OpenInput({
            {
                id = 0,
                type = "input",
                title = 'Wprowadź identyfikator filmu YouTube, który następuje po "www.youtube.com/watch?v="'
            },
    }, function(resp)
        for k, v in pairs(Config['Objects']) do
            if GetHashKey(v['Object']) == GetEntityModel(obj) then
                TriggerServerEvent('interaction_tv:add', resp[0], v['Object'], GetEntityCoords(obj), v['Scale'], v['Offset'], v['Rot'])
                break
            end
        end
    end)
end)

RegisterNetEvent('interaction:client:Volumen')
AddEventHandler('interaction:client:Volumen', function(obj,volume)
    for k, v in pairs(data) do
        if GetEntityCoords(obj) == v['Coords'] then
            if volume == 1 then volume = 1.5 end
            if volume > 10 then volume = 10 end
            TriggerServerEvent('interaction_tv:setvolume', k, volume)
            break
        end
    end
end)

RegisterNetEvent('interaction:client:Apagar')
AddEventHandler('interaction:client:Apagar', function(obj)
    for k, v in pairs(data) do
        if GetEntityCoords(obj) == v['Coords'] then
            TriggerServerEvent('interaction_tv:destroy', k)
            break
        end
    end
end)

RegisterNetEvent('interaction:client:Sync')
AddEventHandler('interaction:client:Sync', function(obj)
    for k, v in pairs(data) do
        if GetEntityCoords(obj) == v['Coords'] then
            CreateThread(function()
                if v['DUI'] and v['DUI']['Long'] and IsDuiAvailable(v['DUI']['Long']) then
                    SetDuiUrl(v['DUI']['Long'], Config['URL']:format(v['URL'], (math.floor(GetGameTimer() / 1000) + v['Time']) - v['Started']))
                end
            end)
            break
        end
    end
end)

RegisterNetEvent('interaction_tv:delete')
AddEventHandler('interaction_tv:delete', function(id)
    if data[id] then
        if data[id]['DUI'] and data[id]['DUI']['Long'] then
            if IsDuiAvailable(data[id]['DUI']['Long']) then
                DestroyDui(data[id]['DUI']['Long'])
            end
        end
        data[id] = nil
    end
end)

RegisterNetEvent('interaction_tv:updatevolume')
AddEventHandler('interaction_tv:updatevolume', function(id, volume)
    if data[id] then
        data[id]['Volume'] = volume
    end
end)

CreateMenuControlTV = function(control)
    local hit
    for k, v in pairs(data) do
        local obj = GetClosestObjectOfType(GetEntityCoords(control), v['Distance'], GetHashKey(v['Object']))
        if v ~= nil then
            local obj = GetClosestObjectOfType(v['Coords'], v['Distance'], GetHashKey(v['Object']))
            if DoesEntityExist(obj) then
                if #(GetEntityCoords(control) - v['Coords']) <= v['Distance'] then
                    hit = obj
                end
            end
        end
    end
    if hit then
        return PlayingMenu(hit)
    end
    for k, v in pairs(Config['Objects']) do
        local obj = GetClosestObjectOfType(GetEntityCoords(PlayerPedId()), v['Distance'], GetHashKey(v['Object']))
        if DoesEntityExist(obj) then
            hit = obj
            break
        end
    end
    if hit then
        return NotPlayingMenu(hit) 
    end
end
         
GetMenusTV = function(hit)
    return {
        function(hit) 
            if CheckIfPlaying(hit) then
                return PlayingMenu(hit)
            else
                return NotPlayingMenu(hit) 
            end
        end,
    }
end

NotPlayingMenu = function(hit)
    return {
        {
            texto = "Włącz Youtube",
            ctype = "cevent",
            cname = "interaction:client:EncenderTV",
            args = {hit}
        },
        {
            texto = "Włącz łącze",
            ctype = "cevent",
            cname = "interaction:client:EncenderTVLink",
            args = {hit}
        },
    }
end

PlayingMenu = function(hit)
    return {
        {
            texto = "Zmień łącze",
            ctype = "cevent",
            cname = "interaction:client:EncenderTVLink",
            args = {hit}
        },
        {
            texto = "Zmień wideo",
            ctype = "cevent",
            cname = "interaction:client:EncenderTV",
            args = {hit}
        },
        {
            texto = "Objętość",
            menu = {
                {
                    texto = "1",
                    ctype = "cevent",
                    cname = "interaction:client:Volumen",
                    args = {hit,1}
                },
                {
                    texto = "2",
                    ctype = "cevent",
                    cname = "interaction:client:Volumen",
                    args = {hit,2}
                },
                {
                    texto = "3",
                    ctype = "cevent",
                    cname = "interaction:client:Volumen",
                    args = {hit,3}
                },
                {
                    texto = "4",
                    ctype = "cevent",
                    cname = "interaction:client:Volumen",
                    args = {hit,4}
                },
                {
                    texto = "5",
                    ctype = "cevent",
                    cname = "interaction:client:Volumen",
                    args = {hit,5}
                },
                {
                    texto = "6",
                    ctype = "cevent",
                    cname = "interaction:client:Volumen",
                    args = {hit,6}
                },
                {
                    texto = "7",
                    ctype = "cevent",
                    cname = "interaction:client:Volumen",
                    args = {hit,7}
                },
                {
                    texto = "8",
                    ctype = "cevent",
                    cname = "interaction:client:Volumen",
                    args = {hit,8}
                },
                {
                    texto = "9",
                    ctype = "cevent",
                    cname = "interaction:client:Volumen",
                    args = {hit,9}
                },
                {
                    texto = "10",
                    ctype = "cevent",
                    cname = "interaction:client:Volumen",
                    args = {hit,10}
                },
            }
        },						
        {
            texto = "Synchronizacja",
            ctype = "cevent",
            cname = "interaction:client:Sync",
            args = {hit}
        },
        {
            texto = "Wyłącz",
            ctype = "cevent",
            cname = "interaction:client:Apagar",
            args = {hit}
        },
    }
end
