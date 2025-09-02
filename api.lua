local api = setmetatable({}, {
    __newindex = function(self, index, value)
        rawset(self, index, value)
        exports(index, value)
    end
})

local function exportHandler(exportName, func)
    AddEventHandler(('__cfx_export_ox_target_%s'):format(exportName), function(setCB)
        setCB(func)
    end)
end

local function exportHandler2(exportName, func)
    AddEventHandler(('__cfx_export_qtarget_%s'):format(exportName), function(setCB)
        setCB(func)
    end)
end

local function convert(options)
    local distance = options.distance
    options = options.options

    -- People may pass options as a hashmap (or mixed, even)
    for k, v in pairs(options) do
        if type(k) ~= 'number' then
            table.insert(options, v)
        end
    end

    for id, v in pairs(options) do
        if type(id) ~= 'number' then
            options[id] = nil
            goto continue
        end

        v.onSelect = v.action
        v.distance = v.distance or distance
        v.texto = v.name or v.label

        if v.event and v.type then
            if v.type == 'server' then
                v.cname = v.event
                v.ctype = 'sevent'
            elseif v.type == 'client' then
                v.cname = v.event
                v.ctype = 'cevent'
            elseif v.type == 'command' then
                v.command = v.event
            end

            v.event = nil
            v.type = nil
        end

        v.action = nil
        v.job = nil
        v.item = nil
        v.required_item = nil
        v.qtarget = true

        ::continue::
    end

    return options
end

function api.addPolyZone(data)
    data.resource = GetInvokingResource()
    return lib.zones.poly(data).id
end

function api.addBoxZone(data)
    data.resource = GetInvokingResource()
    return lib.zones.box(data).id
end

function api.addSphereZone(data)
    data.resource = GetInvokingResource()
    return lib.zones.sphere(data).id
end

function api.removeZone(id, suppressWarning)
    if Zones then
        if type(id) == 'string' then
            local foundZone

            for _, v in pairs(Zones) do
                if v.name == id then
                    foundZone = true
                    v:remove()
                end
            end

            if foundZone then return end
        elseif Zones[id] then
            return Zones[id]:remove()
        end
    end

    if suppressWarning then return end

    warn(('attempted to remove a zone that does not exist (id: %s)'):format(id))
end

local function removeTarget(target, remove, resource, showWarning)
    local menus = target.menus or {}
    if type(remove) ~= 'table' then remove = { remove } end
    for i = #menus, 1, -1 do
        local option = menus[i]
        if option.resource == resource then
            for j = #remove, 1, -1 do
                if option.name == remove[j] then
                    table.remove(menus, i)
                    if showWarning then
                        warn(("Eliminando opcion del int '%s'."):format(option.name))
                    end
                end
            end
        end
    end
end

local function addTarget(target, options, resource)
    if not target.menus then
        target.menus = {}
    end

    target.inv = options.inv 
    for c,v in pairs(options.menu) do
        if v.texto == 'Pet Bag' then
            v.texto = 'Torba'
        end
        v.name = v.name or v.texto
        v.resource = resource
        target.menus[#target.menus+1] = v
    end

    if not target.distance then -- no funciona con addglobal.. ya que no hacemos comprobacion de la distancia.
        target.distance = options.distance or nil
    end
end

---------- GLOBAL ----------

local peds = {}

function api.addGlobalPed(options)
    addTarget(peds, options, GetInvokingResource())
end

function api.removeGlobalPed(options)
    removeTarget(peds, options, GetInvokingResource())
end


local vehicles = {}

function api.addGlobalVehicle(options)
    addTarget(vehicles, options, GetInvokingResource())
end

function api.removeGlobalVehicle(options)
    removeTarget(vehicles, options, GetInvokingResource())
end


local players = {}

function api.addGlobalPlayer(options)
    addTarget(players, options, GetInvokingResource())
end

function api.removeGlobalPlayer(options)
    removeTarget(players, options, GetInvokingResource())
end

local me = {}

function api.addGlobalMe(options)
    addTarget(me, options, GetInvokingResource())
end

function api.removeGlobalMe(options)
    removeTarget(me, options, GetInvokingResource())
end

-------------------------------------------------------

local models = {}

function api.addModel(arr, options)
    if type(arr) ~= 'table' then arr = { arr } end
    local resource = GetInvokingResource()

    for i = 1, #arr do
        local model = arr[i]
        model = tonumber(model) or joaat(model)
        if not models[model] then
            models[model] = {}
        end
        addTarget(models[model], options, resource)
    end
end

function api.removeModel(arr, options)
    if type(arr) ~= 'table' then arr = { arr } end
    local resource = GetInvokingResource()

    for i = 1, #arr do
        local model = arr[i]
        model = tonumber(model) or joaat(model)

        if models[model] then
            if options then
                removeTarget(models[model], options, resource)
            end

            if not options then
                models[model] = nil
            end
        end
    end
end

exportHandler('addModel', function (arr, options)
    local menu = {}
    for c,v in pairs(options) do
        menu[#menu+1] = {
            texto = v.label,
            fas = v.icon,
            canInteract = v.canInteract,
            onSelect = function(entity)
                if v.action then
                    return v.action({entity = entity})
                elseif v.onSelect then
                    return v.onSelect({entity = entity})
                end
            end,
        }
    end
    api.addModel(arr,{
        menu = menu
    })
end)

exportHandler('removeModel', api.removeModel)

exportHandler('AddTargetModel', function(arr, data)
    local menu = {}

    for c,v in pairs(data.options) do
        menu[#menu+1] = {
            texto = v.label,
            fas = v.icon,
            canInteract = v.canInteract,
            onSelect = function(entity)
                if v.action then
                    return v.action(entity)
                elseif v.onSelect then
                    return v.onSelect({entity})
                end
            end,
        }
    end
    api.addModel(arr,{
        menu = menu
    })
end)

exportHandler('RemoveTargetEntity', function(entities, labels)
    if type(entities) ~= 'table' then entities = { entities } end

    for i = 1, #entities do
        local entity = entities[i]

        if NetworkGetEntityIsNetworked(entity) then
            api.removeEntity(NetworkGetNetworkIdFromEntity(entity), labels)
        else
            api.removeLocalEntity(entity, labels)
        end
    end
end)

exportHandler2('AddTargetModel', function(arr, data)
    local menu = {}

    for c,v in pairs(data.options) do
        menu[#menu+1] = {
            texto = v.label,
            fas = v.icon,
            canInteract = v.canInteract,
            onSelect = function(entity)
                if v.action then
                    return v.action(entity)
                elseif v.onSelect then
                    return v.onSelect({entity})
                end
            end,
        }
    end
    api.addModel(arr,{
        menu = menu
    })
end)

exportHandler2('AddTargetEntity', function(entities, options)
    if type(entities) ~= 'table' then entities = { entities } end
    options = {menu = convert(options)}

    for i = 1, #entities do
        local entity = entities[i]
        if NetworkGetEntityIsNetworked(entity) then
            api.addEntity(NetworkGetNetworkIdFromEntity(entity), options)
        else
            api.addLocalEntity(entity, options)
        end
    end
end)

exportHandler2('RemoveTargetEntity', function(entities, labels)
    if type(entities) ~= 'table' then entities = { entities } end

    for i = 1, #entities do
        local entity = entities[i]

        if NetworkGetEntityIsNetworked(entity) then
            api.removeEntity(NetworkGetNetworkIdFromEntity(entity), labels)
        else
            api.removeLocalEntity(entity, labels)
        end
    end
end)

local entities = {}

function api.addEntity(arr, options)
    if type(arr) ~= 'table' then arr = { arr } end
    local resource = GetInvokingResource()

    for i = 1, #arr do
        local netId = arr[i]

        if NetworkDoesNetworkIdExist(netId) then
            if not entities[netId] then
                entities[netId] = {}

                if not Entity(NetworkGetEntityFromNetworkId(netId)).state.hasTargetOptions then
                    TriggerServerEvent('interaction:setEntityHasOptions', netId)
                end
            end

            addTarget(entities[netId], options, resource)
        end
    end
end

function api.removeEntity(arr, options)
    if type(arr) ~= 'table' then arr = { arr } end
    local resource = GetInvokingResource()

    for i = 1, #arr do
        local netId = arr[i]

        if entities[netId] then
            if options then
                removeTarget(entities[netId], options, resource)
            end

            if not options then
                entities[netId] = nil
            end
        end
    end
end

RegisterNetEvent('interaction:removeEntity', api.removeEntity)

local localEntities = {}

function api.addLocalEntity(arr, options)
    if type(arr) ~= 'table' then arr = { arr } end
    local resource = GetInvokingResource()
    for i = 1, #arr do
        local entityId = arr[i]

        if DoesEntityExist(entityId) then
            if not localEntities[entityId] then
                localEntities[entityId] = {}
            end

            addTarget(localEntities[entityId], options, resource)
        else
            print(("No entity with id '%s' exists."):format(entityId))
        end
    end
end

function api.removeLocalEntity(arr, options)
    if type(arr) ~= 'table' then arr = { arr } end
    local resource = GetInvokingResource()

    for i = 1, #arr do
        local entity = arr[i]
        
        if localEntities[entity] then
            if options then
                removeTarget(localEntities[entity], options, resource)
            end

            if not options then
                localEntities[entity] = nil
            end
        end
    end
end

exportHandler('addLocalEntity', function (arr, options)
    local menu = {}
    for c,v in pairs(options) do
        menu[#menu+1] = {
            texto = v.label,
            fas = v.icon,
            canInteract = v.canInteract,
            onSelect = v.onSelect
        }
    end
    api.AddTargetEntity(arr,{
        menu = menu
    })
end)

exportHandler('removeLocalEntity', api.RemoveTargetEntity)



CreateThread(function()
    while true do
        Wait(60000)
        for entityId in pairs(localEntities) do
            if not DoesEntityExist(entityId) then
                localEntities[entityId] = nil
            end
        end
    end
end)

------------------------

api.AddTargetEntity = function(entities, options)
    if type(entities) ~= 'table' then entities = { entities } end
    for i = 1, #entities do
        local entity = entities[i]
        if NetworkGetEntityIsNetworked(entity) then
            api.addEntity(NetworkGetNetworkIdFromEntity(entity), options)
        else
            api.addLocalEntity(entity, options)
        end
    end
end

api.RemoveTargetEntity = function(entities, labels)
    if type(entities) ~= 'table' then entities = { entities } end

    for i = 1, #entities do
        local entity = entities[i]

        if NetworkGetEntityIsNetworked(entity) then
            api.removeEntity(NetworkGetNetworkIdFromEntity(entity), labels)
        else
            api.removeLocalEntity(entity, labels)
        end
    end
end

------------------------

local function removeResourceGlobals(resource, target)
    for i = 1, #target do
        local options = target[i].menus or {}

        for j = #options, 1, -1 do
            if options[j].resource == resource then
                table.remove(options, j)
            end
        end
    end
end

local function removeResourceTargets(resource, target)
    for i = 1, #target do
        local tbl = target[i].menus or {}

        for key, options in pairs(tbl) do
            for j = #options, 1, -1 do
                if options[j].resource == resource then
                    table.remove(options, j)
                end
            end

            if #options == 0 then
                tbl[key] = nil
            end
        end
    end
end

AddEventHandler('onClientResourceStop', function(resource)
    removeResourceTargets(resource, { models, entities, localEntities })
    removeResourceGlobals(resource, { peds, players, me, vehicles })
    if Zones then
        for _, v in pairs(Zones) do
            if v.resource == resource then
                v:remove()
            end
        end
    end
end)

local NetworkGetEntityIsNetworked = NetworkGetEntityIsNetworked
local NetworkGetNetworkIdFromEntity = NetworkGetNetworkIdFromEntity

function api.CopyMenuOptions(menu,tab)
    if tab and tab.menus then
        local data = menu or {}
        for _,v in pairs(tab.menus) do
            data[#data+1] = v 
        end
        return data
    else
        return menu
    end
end

function api.getGlobalType(entity, tipo)
    if tipo == 1 then
        if IsPedAPlayer(entity) then
            if PlayerPedId() ~= entity  then
                return players
            else
                return me
            end
        else
            return peds
        end
    elseif tipo == 2 then
        return vehicles
    end
end

function api.getTableFromType(entity, hash, tipo)
    local menu

    local globalMenu = api.getGlobalType(entity, tipo)

    if globalMenu then
        menu = api.CopyMenuOptions(menu,globalMenu)
    end

    if entity then
        local netId = NetworkGetEntityIsNetworked(entity) and NetworkGetNetworkIdFromEntity(entity)
        if netId then
            menu = api.CopyMenuOptions(menu,entities[netId])
        else
            menu = api.CopyMenuOptions(menu,localEntities[entity])
        end
    end

    if hash and models[hash] then
        menu = api.CopyMenuOptions(menu,models[hash])
    end

    return menu
end

function api.hasMenu(entity, hash)
    local find
    if entity then
        local netId = NetworkGetEntityIsNetworked(entity) and NetworkGetNetworkIdFromEntity(entity)
        if netId then
            find = entities[netId]
        else
            find = localEntities[entity]
        end
    end
    if not find and hash then
        find = models[hash]
    end
    return find ~= nil and find or false
end

function api.getCustomDistance(entity, hash)
    local find 
    if entity then
        local netId = NetworkGetEntityIsNetworked(entity) and NetworkGetNetworkIdFromEntity(entity)
        if netId then
            find = entities[netId]
        else
            find = localEntities[entity]
        end
    end
    if not find and hash then
        find = models[hash]
    end
    return find and find.distance or nil
end

function api.getOptions(...)
    return api.getTableFromType(...)
end

return api
