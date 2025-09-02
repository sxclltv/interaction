local api = require 'client.api'

Interaction = function()
    self = {}
    self.active = false
    self.lastEntity = false
    self.lastZone = false
    self.PressedTime = 0
    self.HasOpenMenu = false
    self.NotAlphaModels = {}
    self.Furniture = {}
    self.FunctionsMenu = {}
    self.CtrlDisable = {24,25,47,58,69,70,92,106,329,114,135,140,141,142,143,199,200,202,257,263,264,331}
    self.tipos = {
        [1] = {  -- tipo peds
            maxdistance = 3.0,
        },
        [2] = { -- tipo vehiculos
            maxdistance = 3.5,
        },
        [3] = { -- tipo object
            maxdistance = 2.0,
        },
        [4] = { -- tipo zona
        maxdistance = 3.0,
        },
    }
    self.menuInputs = {
        [172] = {key = 'u', wait = true}, -- up
        [173] = {key = 'd', wait = true}, -- down
        [201] = {key = 'e', wait = false}, -- enter
        [202] = {key = 'r', wait = false}, -- return

        [241] = {key = 'u', wait = false}, -- up
        [242] = {key = 'd', wait = false}, -- down
        [223] = {key = 'e', wait = false}, -- enter
        [222] = {key = 'r', wait = false}, -- return

        [243] = {key = 'r', wait = false} -- return
        
    }
    self.CustomObj = {
        [1729911864] = true, -- equipo  
        [542291840] = true, -- control tv
        [-874338148] = true, -- pinchos
        [1186047406] = true, -- telescopio
    }
    self.CustomDist = {
        [1358323305] = 8.0
    }

    self.AddExtraMenu = function(tab,funcname,index,dist,notalpha)
        for c,v in pairs(tab) do
            local val = index and (index == 'c' and c or v[index]) or v
            local hash = type(val) == 'number' and val or GetHashKey(val)
            if dist then self.CustomDist[hash] = dist; end
            if notalpha then self.NotAlphaModels[hash] = true; end
            self.CustomObj[hash] = true
            menus['obj'][hash] = _G[funcname](val)
        end 
    end

    self.Start = function()
        Citizen.CreateThread(function()
            ExtraMenus = {
                --[[ {
                    tab = exports["propiedades"]:HouseObj(),
                    index = 'c',
                    notalpha = true,
                    dist = 4.0,
                    menu = 'HouseObjMenu',
                }, ]]
                --[[ {
                    tab = Config['Objects'],
                    index = 'Object',
                    menu = 'GetMenusTV',
                }, ]]
                --[[ {
                    tab = Config['VendingObjects'],
                    menu = 'VendingMenu',
                }, 
                {
                    tab = Config['Arcades'],
                    dist = 1.3,
                    menu = 'ArcadeMenu',
                },]]
                {
                    tab = Config['Interactables'],
                    dist = 1.3,
                    menu = 'SillaMenu',
                },
                --[[ {
                    tab = Config['ItemObjects'],
                    dist = 1.3,
                    index = 'c',
                    menu = 'ItemMenu',
                }, ]]
                {
                    tab = exports["inf-gym"]:GetGymObjects(),
                    index = 'c',
                    menu = 'ExerciseMenu',
                },                
            }

            for c,v in pairs(ExtraMenus) do
                self.AddExtraMenu(v.tab,v.menu,v.index or false,v.dist, v.notalpha)
            end
        end)
    end

    self.IntPressed = function()
        self.PressedTime = GetGameTimer()
        self.Furniture = exports['furni']:GetFurniture() or {}
        SetCursorLocation(0.5, 0.5)
        SetMouseCursorSprite(1)
        self.ActiveMouse()
        self.DisableCtrls()
    end

    self.IntReleased = function()
        ResetTrackers()
        self.active = false
        if self.PressedTime + 150 > GetGameTimer() and not (self.ClickData and self.ClickData.active) then 
            self.ClickData = self.CanClick(cache.vehicle or cache.ped, GetEntityCoords(cache.vehicle or cache.ped), cache.vehicle and 2 or 1)
            self.ClickInteraction(); 
        end
        self.resetLastAlpha(true)
        self.PressedTime = 0
        
    end

    self.resetLastAlpha = function(force)
        if self.lastEntity ~= false and (self.lastEntity ~= self.ClickData.hit or force) then
            SetEntityDrawOutline(self.lastEntity,false)
            ResetEntityAlpha(self.lastEntity)
            self.lastEntity = false
        end

        if self.lastZone ~= false and (self.lastZone ~= self.ClickData.zone or force) then
            if Zones[self.lastZone.id] then
                Zones[self.lastZone.id].color = nil
            end
            self.lastZone = false
        end
    end

    self.DisableCtrls = function()
        Citizen.CreateThread( function()
            while self.active do
                Citizen.Wait(0)
                for v in pairs(self.CtrlDisable) do
                    DisableControlAction(0, v, true)
                end
                SetMouseCursorActiveThisFrame()
                DisablePlayerFiring(PlayerId(), true)
            end
        end)
    end

    self.IsPlacedProp = function(entity)
        if PlayerData.job.name ~= 'corp' then
            return false
        end
        
        local props = exports['adminmenu']:getProps()
        for i,v in pairs(props) do
            if v.object == entity then
                return true
            end
        end
        return false
    end

    self.GetMaxDistanceFromType = function(type, hit, model)
        if type == 4 then               -- es una zona
            return self.tipos[type].maxdistance
        elseif self.Furniture[hit] then -- es un mueble
            return 2.0
        else                            -- si existe una disctancia custom del modelo retorna esa, sino la del type
            return api.getCustomDistance(hit, model) or (model and self.CustomDist[model]) or self.tipos[type].maxdistance
        end
    end

    self.HasMenuForEntity = function(model,hit)
        return (model and hit) and (self.CustomObj[model] or self.Furniture[hit]) or false
    end

    self.CanClick = function(hit, coords, type, zone)
        local data = {
            alpha = (zone and false or true),
            hit = hit,
            type = type,
            zone = zone,
            inv = false,
            pass = false
        }
        if type == 0 then return data; end  -- retorna false type es 0 y no estoy sobre ninguna zona

        if self.ClickData and not zone and (self.ClickData.hit ~= hit or not data.model) then -- añade el model una sola vez si no es el mismo hit que el anterior
            data.model = GetEntityModel(hit)
            data.alpha = not self.NotAlphaModels[data.model]
        else
            data.model = nil
        end

        data.distancePass = function(offset)
            return self.CheckDistance(zone and zone.coords or coords, self.GetMaxDistanceFromType(type,hit,data.model), offset)
        end

        if data.distancePass() then
            if type == 3 and self.HasMenuForEntity(data.model,hit) then -- retorna true si la entidad es un objeto y existe menu para ese modelo
                data.pass = true
            elseif type ~= 3 then  --retorna true si la distancia entre el ply y la maxima del type no sea mayor
                data.pass = true
            end

            local hasmenu = api.hasMenu(hit,data.model)
            if hasmenu then
                data.inv = hasmenu.inv or false
                data.pass = true
            end
        end

        if data.pass then
            data.coords = function()
                return self.ClickData.zone and self.ClickData.zone.coords or GetEntityCoords(self.ClickData.hit) 
            end

            data.distancePass = function(offset)
                return self.CheckDistance(data.coords(), self.GetMaxDistanceFromType(type,hit,data.model), offset)
            end
        end

        return data
    end

    self.CheckDistance = function(coords, maxdist, offset)
        local dist = #(coords - GetEntityCoords(PlayerPedId()))
        return dist <= maxdist + (offset or 0.0)
    end

    self.SelectEntity = function()
        self.resetLastAlpha()
        SetMouseCursorSprite(4)

        if self.ClickData.zone then
            self.lastZone = self.ClickData.zone
            Zones[self.ClickData.zone.id].color = vector(0, 0, 0, 175)
        elseif self.ClickData.hit then
            self.lastEntity = self.ClickData.hit
        end

        if self.ClickData.type and self.ClickData.alpha and not self.ClickData.zone then
            if self.ClickData.type ~= 1 then -- estas funciones crashean si se usan sobre un ped/jugador
                SetEntityDrawOutline(self.ClickData.hit,true)
                SetEntityDrawOutlineShader(1)
                SetEntityDrawOutlineColor(255, 255, 255,100)
            end
            if self.ClickData.type ~= 2 then -- si son vehiculos no queremos que se vuelvan transparentes
                SetEntityAlpha(self.ClickData.hit,self.ClickData.alpha and 220 or 255,false); 
            end
        end

        return self.ClickData.zone or self.lastEntity
    end

    self.ActiveMouse = function()
        if self.active or (self.ClickData and self.ClickData.active) then return; end
        self.active = true
        Citizen.CreateThread( function()
            local Timer, BPresed = 0, false
            local veh = not IsPedInAnyVehicle(PlayerPedId(),true)
            while self.active do
                local hit, coords, startcoord = MagicFunction(vector2(GetControlNormal(0,239),GetControlNormal(0,240)),GetGameplayCamCoord(),GetGameplayCamRot(2),veh and cache.ped)
                if BPresed then hit = BPresed end
                local HoverZone = GetNearbyZones(coords,startcoord)
                local type = HoverZone and 4 or GetEntityType(hit)
                self.ClickData = self.CanClick(hit, coords, type, HoverZone)
                if self.ClickData.pass then
                    if self.SelectEntity() then
                        if self.ClickData.inv and false then -- Test mover items con el mouse (no activar)
                            --[[ if (IsDisabledControlJustPressed(0,24) or IsControlJustPressed(0, 24))  then
                                BPresed = hit
                                Timer = GetGameTimer()
                            elseif (IsDisabledControlJustReleased(0,24) or IsControlJustReleased(0, 24)) then
                                if GetGameTimer() - Timer < 150 then
                                    self.ClickInteraction()
                                end
                                BPresed,Timer = false, 0
                            end
                            if BPresed and GetGameTimer() - Timer >= 150 then
                                SetEntityCoords(hit,coords)
                                PlaceObjectOnGroundProperly(hit)
                            end ]]
                        else
                            if (IsDisabledControlJustReleased(0,24) or IsControlJustReleased(0, 24)) then
                                self.ClickInteraction()
                            end
                        end
                        
                    end
                else
                    self.resetLastAlpha()
                    SetMouseCursorSprite(1)
                end
                Citizen.Wait(self.ClickData.pass and 0 or 10)
            end
        end)
        
        Citizen.CreateThread( function()
            while self.active do
                DrawZoneSprites()
                Citizen.Wait(0)
            end
        end)
    end

    self.ClickInteraction = function()
        local PopulateMenu = self.PopulateMenus()
        if #PopulateMenu > 0 then
            self.ClickData.active = true
            self.OpenMenu(PopulateMenu)
            self.active = false
            Wait(150)
            self.resetLastAlpha(true)	
            self.LoopMenu()
            self.LoopControls()
        else
            PlaySoundFrontend(-1,"CANCEL", "HUD_MINI_GAME_SOUNDSET")
        end
    end

    self.FurnitureMenu = function(hit)
        if self.Furniture[hit].interruptor then
            return {
                {
                    texto = "Luces",
                    menu = exports['furni']:GetLightsMenu()
                }
            }
        else
            return {
                {
                    texto = "Abrir",
                    ctype = "cevent",
                    cname = "propiedades:client:OpenInventory",
                    args = {"stash",self.Furniture[hit].name.."."..self.Furniture[hit].id,{maxweight = self.Furniture[hit].kg,slots = self.Furniture[hit].slots}}
                }
            }
        end
    end
    
    self.deep_copy = function(orig)
        local copy
        if type(orig) == 'table' then
            copy = {}
            for orig_key, orig_value in next, orig, nil do
                copy[self.deep_copy(orig_key)] = self.deep_copy(orig_value)
            end
            setmetatable(copy, self.deep_copy(getmetatable(orig)))
        else
            copy = orig
        end
        return copy
    end

    self.CreateMenuTable = function(hit,menu,v1,v2,isZone)
        local tab = {}
        if menu then
            for c,v in pairs(menu) do
                local success, resp = pcall(v,hit,v1,v2)
                if success then -- si la opcion es una funcion y devuelve true
                    local result = v(hit,v1,v2) or false
                    if result then
                        if result.canInteract then
                            if result.canInteract(hit,v1,v2) then
                                --[[ if not isZone then
                                    result.canInteract = nil
                                end ]]
                            else
                                goto continue
                            end
                        end

                        if result.onSelect then
                            local id = #self.FunctionsMenu + 1
                            self.FunctionsMenu[id] = result.onSelect
                            result.onSelectId = id
                            result.hit = hit
                        end

                        if result.menu then
                            local InsideMenu = self.CreateMenuTable(hit,result.menu,v1,v2)
                            if #InsideMenu > 0 then
                                tab[#tab+1] = {
                                    texto = result.texto,
                                    menu = InsideMenu,
                                    fas = result.fas,
                                    desc = result.desc,
                                }
                            end
                        else
                            tab[#tab+1] = {
                                texto = result.texto,
                                desc = result.desc,
                                fas = result.fas,
                                onSelectId = result.onSelectId,
                                hit = hit,
                                cname = result.cname,
                                ctype = result.ctype,
                                args = result.args,
                                noclose = result.noclose,
                            }

                            --[[ tab[#tab+1] = result ]]
                        end
                    end
                else
                    if v.canInteract then
                        if v.canInteract(hit,v1,v2) then
                            --[[ if not isZone then
                                v.canInteract = nil
                            end ]]
                        else
                            goto continue
                        end
                    end
                    if v.onSelect then
                        local id = #self.FunctionsMenu + 1
                        self.FunctionsMenu[id] = v.onSelect
                        v.onSelectId = id
                        v.hit = hit
                    end
                    if v.menu then
                        local InsideMenu = self.CreateMenuTable(hit,v.menu,v1,v2)
                        if #InsideMenu > 0 then
                            tab[#tab+1] = {
                                texto = v.texto,
                                fas = v.fas,
                                menu = InsideMenu,
                                desc = v.desc,
                            }
                        end
                    else
                        tab[#tab+1] = {
                            texto = v.texto,
                            desc = v.desc,
                            fas = v.fas,
                            onSelectId = v.onSelectId,
                            hit = hit,
                            cname = v.cname,
                            ctype = v.ctype,
                            args = v.args,
                            noclose = v.noclose,
                        }

                        --[[ tab[#tab+1] = v ]]
                    end
                    
                end
                ::continue::
            end
        end
        return tab
    end

    self.UtilMenus = function(menu,hit,optionsOriginal,v1,v2)
        --local options = self.deep_copy(optionsOriginal)
        local tab = self.CreateMenuTable(hit,optionsOriginal,v1,v2)
        for c,v in pairs(tab) do
            menu[#menu+1] = v
        end
        return menu
    end

    self.PopulateMenus = function()
        local tipo, hit, zone = self.ClickData.type, self.ClickData.hit, self.ClickData.zone
        local menu = {}

        if zone then
            return self.CreateMenuTable(hit,zone.menu,nil,nil,true)
        end

        if tipo == 1 then -- peds
            if IsPedAPlayer(hit) then
                if PlayerPedId() == hit then
                    menu = self.UtilMenus(menu,hit,menus["me"])
                else
                    menu = self.UtilMenus(menu,hit,menus["player"])
                end
            else
                menu = self.UtilMenus(menu,hit,menus["ped"])
            end
        elseif tipo == 2 then
            if GetVehiclePedIsIn(PlayerPedId(),false) == hit then
                menu = self.UtilMenus(menu,PlayerPedId(),menus["me"])
            else
                local statedoors = GetVehicleDoorLockStatus(hit) == 2 or GetVehicleDoorLockStatus(hit) == 3
                local cantdoors = GetNumberOfVehicleDoors(hit)
                menu = self.UtilMenus(menu,hit,menus["vehicle"],statedoors,cantdoors)
            end
        elseif tipo == 3 then
            if self.Furniture[hit] then
                return self.FurnitureMenu(hit)
            else
                if self.IsPlacedProp(hit) then
                    menu = self.UtilMenus(menu,hit,menus["prop"])
                else
                    menu = self.UtilMenus(menu,hit,menus["obj"][GetEntityModel(hit)])
                end
            end
        end

        local exportOptions = api.getOptions(hit,GetEntityModel(hit),tipo)

        if exportOptions then
            menu = self.UtilMenus(menu,hit,exportOptions)
            
        end

        return menu
    end

    self.OpenMenu = function(datos)
        self.HasOpenMenu = true
        SetCustomNuiFocus(true, false)
        TriggerEvent("interaction:render:openUI", datos, self.ClickData)
    end

    self.CloseUI = function()
        TriggerEvent("interaction:render:closeUI")
    end

    self.CloseMenu = function(static)
        SetCustomNuiFocus(false, false)
        Citizen.SetTimeout(150, function()
            self.HasOpenMenu = false
            if static then InputResult = false; end
            self.ClickData.active = false
            self.active = false
        end)
        TriggerEvent('interaction:render:reset')
    end

    self.CloseInstant = function() 
        TriggerEvent("interaction:render:closeUI", true)
    end

    self.LoopMenu = function()
        Citizen.CreateThread( function()
            local Myself = (self.ClickData.hit == PlayerPedId())
            while self.ClickData.active do
                local dist = self.ClickData.distancePass(1.0)
                if not Myself and not dist then
                    self.CloseUI()
                end    
                Citizen.Wait(50)
            end
        end)
    end

    self.LoopControls = function()
        while self.ClickData.active do
            Citizen.Wait(3)
            DisableControlAction(0, 81, true)
            DisableControlAction(0, 82, true)
            DisableControlAction(0, 200, true)
            DisableControlAction(0, 199, true)
            for c,v in pairs(self.menuInputs) do
                if (v.wait and IsControlPressed(0, c)) or (not v.wait and IsControlJustPressed(0, c)) then
                    TriggerEvent("interaction:render:keyPress", v.key)
                    if v.wait then Citizen.Wait(150); end
                end
            end
        end
    end
    return self
end


OpenMenu = function(EntityOrCoords,arraymenu, maxDist)
    Int.ClickData = {
        active = true,
        hit = type(EntityOrCoords) == 'number' and EntityOrCoords or nil,
        coords = function()
            return type(EntityOrCoords) == 'number' and GetEntityCoords(EntityOrCoords) or EntityOrCoords
        end,
    }
    Int.ClickData.distancePass = function(offset)
        return Int.CheckDistance(type(EntityOrCoords) == 'number' and Int.ClickData.coords() or EntityOrCoords, maxDist or 3.0,offset)
    end
    Int.OpenMenu(Int.CreateMenuTable(EntityOrCoords,arraymenu))
    Int.LoopMenu()
    Int.LoopControls()
end

local InputOpen = false
InputResult = nil

OpenInput = function(data,callback)
    Wait(100)
	if not InputOpen and not IsEntityDead(PlayerPedId()) then
		InputOpen, InputResult = true, nil
		SendNUIMessage({
			showStaticMenuData = data
		})
		SetNuiFocus(true, true)
		Citizen.CreateThread(function ()
			while InputResult == nil do
				Citizen.Wait(1)
			end
			if callback ~= nil then
				local resp = {}
				if InputResult then
					for c,v in pairs(InputResult) do
						resp[v.id] = v.val
					end
				else
					resp = false
				end
				SendNUIMessage({
					showStaticMenuData = false
				})
				SetNuiFocus(false, false)
				InputOpen = false
				InputResult = nil
				callback(resp)
			else
				SendNUIMessage({
					showStaticMenuData = false
				})
				SetNuiFocus(false, false)
				InputOpen = false
				InputResult = nil
			end
		end)
	else
		Kernel.Functions.Notify("Już wykonujesz działanie","error")
	end
end
