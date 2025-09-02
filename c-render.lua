local self = {}

-- DEBUG MODE. If you want to modify the UI and test the changes in real-time,
-- run "npm run dev" in the ui and then set this variable to true so that the
-- DUI renders the dev server content rather than the build.
local DEBUG_MODE = false

self.DUI_OBJ = nil
self.CURR_RENDER_COORDS = nil
self.CURR_SPRITE_ALPHA = 255
self.CURR_VEH_SEL_LOC = nil
self.TRANSITION_TO_VEH_LOC = nil
self.DETECTED_COLLISIONS = {} -- (T, F, B, L, R)
self.PREFERRED_LOC_IF_ANY = {} -- (T, F, B, L, R)
self.IS_OWN_VEHICLE = false
self.IS_OWN_CHARACTER = false
self.FINAL_SPRITE_DIM_X = nil
self.FINAL_SPRITE_DIM_Y = nil
self.ENTITY_BASED_INTERACTION = nil
self.ENTITY = nil
self.IS_INTERACTION_RUNNING = false
self.COLLISION_DETECTABLE_DIST = 2.0

AddEventHandler('interaction:render:openUI', function(_data, clickData)
    self.IS_INTERACTION_RUNNING = false
    W(100)
    self.ENTITY = clickData.hit
    self.ENTITY_BASED_INTERACTION = (self.ENTITY ~= nil and DoesEntityExist(self.ENTITY) and not clickData.zone)
    self.CURR_RENDER_COORDS = clickData.coords()
    self.IS_INTERACTION_RUNNING = true
    self.IS_OWN_VEHICLE = (GetVehiclePedIsIn(PlayerPedId()) ~= 0)
    self.TickCollisionDectector(self.ENTITY,1.0)
    local docking = false
    for c,v in pairs(self.DETECTED_COLLISIONS) do
        if v then
            docking = opposite(c)
        end
    end

    if not self.IS_OWN_VEHICLE and GetEntityType(self.ENTITY) ~= 2 then
        docking = GetEntityCoords(PlayerPedId()).z - GetEntityCoords(self.ENTITY).z > 0.1 and "top" or false
    end
    
    Citizen.CreateThread(self.RunInteractionMainController)
    Citizen.CreateThread(self.RunInteractionDrawing)
    self.SDM({ action = 'ui', data = {status = true, data = _data, docking = docking} })
end)

AddEventHandler('interaction:render:closeUI', function(_instant)
    self.SDM({ action = 'ui', data = {status = false, instant = _instant} })
    W(1000)
    -- Reset
    self.IS_INTERACTION_RUNNING = false
    self.ENTITY = nil
    self.ENTITY_BASED_INTERACTION = false
    self.CURR_RENDER_COORDS = nil
    self.IS_OWN_VEHICLE = false
end)

AddEventHandler('interaction:render:reset', function()
    self.IS_INTERACTION_RUNNING = false
    self.ENTITY = nil
    self.ENTITY_BASED_INTERACTION = false
    self.CURR_RENDER_COORDS = nil
    self.IS_OWN_VEHICLE = false
end)


AddEventHandler('interaction:render:keyPress', function(key)
    self.SDM({ action = 'input', data = {which = key} })
end)


self.BuildDuiObject = function()
    local sX, sY = GetActiveScreenResolution()
    local baseWidth, baseHeight = 2560, 1440
    local scaleMultiplier = 1.2
    local widthDuiPx = 1920
    local heightDuiPx = sY - 200
    local interactionSpriteWidth = widthDuiPx / sX
    local interactionSpriteHeight = heightDuiPx / sY
    local widthScale = (sX / baseWidth) * scaleMultiplier
    local heightScale = (sY / baseHeight) * scaleMultiplier

    self.FINAL_SPRITE_DIM_X = interactionSpriteWidth * widthScale
    self.FINAL_SPRITE_DIM_Y = interactionSpriteHeight * heightScale

    self.DUI_OBJ = CreateDui(DEBUG_MODE and "http://localhost:5173" or "https://cfx-nui-" .. GetCurrentResourceName() .. "/web/build/index.html", widthDuiPx, heightDuiPx)
    local interactionDuiHandle = GetDuiHandle(self.DUI_OBJ)
    local txd = CreateRuntimeTxd('is_interaction2')
    CreateRuntimeTextureFromDuiHandle(txd, 'interaction2', interactionDuiHandle)
    while not IsDuiAvailable(self.DUI_OBJ) do
        Wait(100)
    end
end

self.RunInteractionMainController = function()
    while self.IS_INTERACTION_RUNNING do
        local s = 0

        if self.ENTITY_BASED_INTERACTION then
            if self.IS_OWN_VEHICLE then
                local minDim, maxDim = GetModelDimensions(GetEntityModel(self.ENTITY))
                local LR_offset = -0.2
                local FB_offset = 0.0
                local T_offset = 0.1
                local LRFB_Z_offset = 0.03
    
                local positions = {
                    ["F"] = GetOffsetFromEntityInWorldCoords(self.ENTITY, 0, maxDim.y + FB_offset, LRFB_Z_offset),
                    ["B"] = GetOffsetFromEntityInWorldCoords(self.ENTITY, 0, minDim.y - FB_offset, LRFB_Z_offset),
                    ["L"] = GetOffsetFromEntityInWorldCoords(self.ENTITY, minDim.x - LR_offset, 0, LRFB_Z_offset),
                    ["R"] = GetOffsetFromEntityInWorldCoords(self.ENTITY, maxDim.x + LR_offset, 0, LRFB_Z_offset),
                    ["T"] = GetOffsetFromEntityInWorldCoords(self.ENTITY, 0, 0, maxDim.z + T_offset),
                }
    
                local relHeading = GetGameplayCamRelativeHeading()
                self.SwitchLocBasedOnRelHeading(relHeading)
    
                -- This is where the magic happens
                self.CURR_RENDER_COORDS = positions[self.CURR_VEH_SEL_LOC]
            else
                local eCoords = GetEntityCoords(self.ENTITY)
                local BoneCoords = IsEntityAPed(self.ENTITY) == 1 and GetWorldPositionOfEntityBone(self.ENTITY, GetPedBoneIndex(self.ENTITY, 24818)) or eCoords
                self.CURR_RENDER_COORDS = BoneCoords
            end
        else
            --print("coords", self.CURR_RENDER_COORDS)
            -- self.CURR_RENDER_COORDS = positions[self.CURR_VEH_SEL_LOC]
        end

        W(s)
    end
end


self.RunInteractionDrawing = function()
    while self.IS_INTERACTION_RUNNING do
        local s = 0
            self.TickDrawDUI(self.CURR_RENDER_COORDS, self.FINAL_SPRITE_DIM_X, self.FINAL_SPRITE_DIM_Y)
        W(s)
    end
end


self.SwitchLocBasedOnRelHeading = function(heading)
    if heading < -60 and heading > -135 then
        self.TransitionToLoc("B")
    elseif heading >= -60 and heading < 50 then
        self.TransitionToLoc("R")
    elseif heading >= 50 and heading < 140 then
        self.TransitionToLoc("F")
    else
        self.TransitionToLoc("L")
    end
end


self.TransitionToLoc = function(newLoc)
    if self.CURR_VEH_SEL_LOC == nil then -- First appearance, do not run transition, instead, hard cut to loc.
        self.CURR_VEH_SEL_LOC = newLoc
        self.TRANSITION_TO_VEH_LOC = newLoc
        return
    end
    
    if self.TRANSITION_TO_VEH_LOC ~= self.CURR_VEH_SEL_LOC then return end -- a transition is currently running (might delete idk)
    if self.CURR_VEH_SEL_LOC == newLoc then return end -- we are already at this location
    if self.TRANSITION_TO_VEH_LOC == newLoc then return end -- we are already going to this location

    self.TRANSITION_TO_VEH_LOC = newLoc -- start the transition
    Citizen.CreateThread(function()
        self.AlphaFadeOut()
        self.CURR_VEH_SEL_LOC = newLoc
        self.AlphaFadeIn()
    end)
end


self.AlphaFadeIn = function()
    for i=0,5 do
        self.CURR_SPRITE_ALPHA = i*51
        W(15)
    end
end


self.AlphaFadeOut = function()
    for i=0,5 do
        self.CURR_SPRITE_ALPHA = 255-(i*51)
        W(15)
    end
end


-- This functions runs a single TICK. Draws the DUI.
self.TickDrawDUI = function(coords, width, height)
    SetScriptGfxAlignParams(0.0, 0.0, 0.0, 0.0)
    SetDrawOrigin(coords.x, coords.y, coords.z)
    DrawSprite('is_interaction2', 'interaction2', 0.0, 0, self.FINAL_SPRITE_DIM_X, self.FINAL_SPRITE_DIM_Y, 0.0, 255, 255, 255, self.CURR_SPRITE_ALPHA)
    ResetScriptGfxAlign()
end


-- This function runs a single TICK. All collision detectors run and listen for their result.
-- Then, the result of all detectors is stored in a table, to be accessible
-- by the rest of the program.
self.TickCollisionDectector = function(entity, dist)
    local coords = GetEntityCoords(entity)
    local distance = dist or self.COLLISION_DETECTABLE_DIST
    local RAYCAST_DIRS = {
        ["F"] = vector3(0.0, distance, 0.0),
        ["B"] = vector3(0.0, -1 * distance, 0.0),
        ["L"] = vector3(-1 * distance, 0.0, 0.0),
        ["R"] = vector3(distance, 0.0, 0.0),
        --[[ ["BOT"] = vector3(0.0, 0.0, -1 * distance), ]]
        ["TOP"] = vector3(0.0, 0.0, distance),
    }

    for c,v in pairs(RAYCAST_DIRS) do
        local offsetCoords = GetOffsetFromEntityInWorldCoords(entity, v)
        local ray = StartShapeTestRay(coords.x, coords.y, coords.z, offsetCoords.x, offsetCoords.y, offsetCoords.z, -1, entity, 0)
        local _, hit = GetShapeTestResult(ray)
        self.DETECTED_COLLISIONS[c] = (hit ~= 0)
    end
end

self.SDM = function(data)
    SendDuiMessage(self.DUI_OBJ, json.encode(data))
end

-- Util function which returns the opposite physicalç
-- position for a given one.
function opposite(pos)
    if pos == "F" then return "top" end
    if pos == "B" then return "top" end
    if pos == "L" then return "right" end
    if pos == "R" then return "left" end
    if pos == "BOT" then return "top" end
    if pos == "TOP" then return false end
    return false
end


Citizen.CreateThread(self.BuildDuiObject)






















-- RegisterCommand("show", function()
--     SendDuiMessage(self.DUI_OBJ, json.encode({
--         type = "ui",
--         status = true,
--         data = {
--             [1] = {["fas"] = "fas fa-lock", ["onSelectId"] = 1, ["texto"] = "Bloquear", ["hit"] = 2563842},
--             [2] = {["fas"] = "fas fa-music",["onSelectId"] = 2, ["texto"] = "Estereo", ["hit"] = 2563842},
--         }
--     }))
-- end, false)


-- RegisterCommand("hide", function()
--     SendDuiMessage(self.DUI_OBJ, json.encode({
--         type = "ui",
--         status = false,
--     }))
--     W(1000)
--     self.IS_INTERACTION_RUNNING = false
-- end, false)


-- RegisterCommand("int", function()
--     self.ENTITY = GetVehiclePedIsIn(PlayerPedId())
--     self.COORD_BASED_INTERACTION = false
--     self.IS_INTERACTION_RUNNING = true

--     Citizen.CreateThread(RunInteractionMainController)
--     Citizen.CreateThread(RunInteractionDrawing)
-- end, false)


AddEventHandler('onResourceStop', function(resourceName)
    if (GetCurrentResourceName() ~= resourceName) then return end
    DestroyDui(self.DUI_OBJ)
end)

-- Thread to check for collisions with raycasting
-- Citizen.CreateThread(function()
--     while true do
--         Citizen.Wait(500) -- Wait 500 ms to avoid excessive raycasting

--         local playerPed = PlayerPedId()
--         local vehicle = GetVehiclePedIsIn(playerPed, false)

--         if vehicle ~= 0 then
--             TickCollisionDectector(vehicle)
--         end
--     end
-- end)
