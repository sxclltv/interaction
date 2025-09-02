local Ayuntamientos = {
    {
        coords = vector3(-543.580, -197.616, 38.295),
        sprite = 487,
        scale = 0.8,
        color = 0,
        name = 'Rada Miasta Los Santos'
    },
    {
        coords = vector3(-447.4789, 6013.4355, 31.7164),
        sprite = 487,
        scale = 0.8,
        color = 0,
        name = 'Rada Miejska Paleto'
    },
}

Citizen.CreateThread(function()
    for c,v in pairs(Ayuntamientos) do
        local blip = AddBlipForCoord(v.coords)

        SetBlipSprite(blip, v.sprite)
        SetBlipDisplay(blip, 4)
        SetBlipScale(blip, v.scale)
        SetBlipAsShortRange(blip, true)
        SetBlipColour(blip, v.color)

        BeginTextCommandSetBlipName("STRING")
        AddTextComponentSubstringPlayerName(v.name)
        EndTextCommandSetBlipName(blip)

        CreateInteractPoint(v.coords)
    end 
end)

CreateInteractPoint = function(coords)
    exports["ui"]:addInteractionCoords(nil, coords, {
        showInVehicle = false,
        hideCloseSquare = true,
        checkVisibility = true,
        distance = 10.0,
        distanceText = 1.2,
        options = {
            {
                label = 'Wyrób dowód osobisty',
                icon = 'fa-solid fa-id-card',
                key = "E",
                duration = 500,
                onSelect = function()
                    TriggerServerEvent('interaction:server:SolicitarDni', 'id_card')
                end
            },

            {
                label = 'Wyrób prawo jazdy',
                icon = 'fa-solid fa-address-card',
                key = "E",
                duration = 500,
                onSelect = function()
                    TriggerServerEvent('interaction:server:SolicitarDni', 'driver_license')
                end
            },
        }
    })

end