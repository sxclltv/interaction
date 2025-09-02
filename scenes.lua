local hidden = false
scenes = {}

local settingScene = false
local coords = {}

RegisterNetEvent('nh-scenes:send', function(sent)
    scenes = sent
end)

RegisterCommand('+scenecreate', function()
    if settingScene then settingScene = false return end
    local placement = SceneTarget()
    coords = nil
    settingScene = true

    while settingScene do
        Wait(5)
        DisableControlAction(0, 200, true)
        DisableControlAction(0, 24, true)
        placement = SceneTarget()
        if placement ~= nil then
            DrawMarker(28, placement.x, placement.y, placement.z, 0, 0, 0, 0, 0, 0, 0.15, 0.15, 0.15, 93, 17, 100, 255, false, false)
        end
        if IsControlJustReleased(0, 202) then
            settingScene = false
            return
        elseif IsDisabledControlJustPressed(0,24) and placement ~= nil then
            settingScene = false
            break
        end
    end

    if placement == nil then return end
    coords = placement

    local input = lib.inputDialog('Utwórz opis', {
        {type = 'input', label = 'Tekst', description = 'Wpisz tekst', required = true, min = 2, max = 100},
        {type = 'color', label = 'Kolor', description = 'Wybierz kolor', required = true, default = '#ffffff' },
        {type = 'slider', label = 'Dystans', description = 'Odległość widzenia', required = true, default = 2, min = 1.1, max = 10.0, step = 0.5 }
    })

    if not input then return end

    input[2] = input[2]:sub(2)
    local color = {
        tonumber(input[2]:sub(1, 2), 16),
        tonumber(input[2]:sub(3, 4), 16),
        tonumber(input[2]:sub(5, 6), 16)
    }

    TriggerServerEvent('nh-scenes:add', coords, input[1], color, input[3])
end)

RegisterCommand('+scenehide', function()
    hidden = not hidden
    if hidden then
        Kernel.Functions.Notify("Wyłączono widoczność opisów",'error',3000)
    else
        Kernel.Functions.Notify("Włączono widoczność opisów",'success',3000)
    end
end)


RegisterCommand('+scenedelete', function()
    local scene = ClosestSceneLooking()
    if scene ~= nil then
        TriggerServerEvent('nh-scenes:delete', scene)
    end
end)


Citizen.CreateThread(function()
    while true do
        Wait(3)
        if #scenes > 0 then
            if not hidden then
                local plyCoords = GetEntityCoords(PlayerPedId())
                local closest = ClosestScene()
                if closest > 10.0 then
                    Wait(250)
                else
                    for k, v in pairs(scenes) do
                        distance = #(plyCoords - v.coords)
                        if distance <= v.distance then
                            DrawScene(v.coords, v.message, v.color, distance)
                        end
                    end
                end
            else
                Wait(250)
            end
        else
            Wait(1000)
        end
    end
end)

TriggerServerEvent('nh-scenes:fetch')
RegisterKeyMapping('+scenecreate', '(escenas): Ustawianie opisu', "NONE", "NONE")
RegisterKeyMapping('+scenehide', '(escenas): Wyłączanie/wyłączanie opisów', "NONE", "NONE")
RegisterKeyMapping('+scenedelete', '(escenas): Usuń opis', "NONE", "NONE")