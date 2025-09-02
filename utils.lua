local drawZoneSprites = 24
local colour = vector(155, 155, 155, 175)
local drawZones = {}
local drawN = 0
local width = 0.01
local height = width * GetAspectRatio(false)
local dict,text = 'interaction_duiTxd', 'interaction_duiTex'

CreateThread(function()
    local txd = CreateRuntimeTxd('interaction_duiTxd')
    local duiObj = CreateDui("https://cfx-nui-interaction/web/hint.html", 45, 45)
    local dui = GetDuiHandle(duiObj)
    CreateRuntimeTextureFromDuiHandle(txd, 'interaction_duiTex', dui)
    dict,text = lib.requestStreamedTextureDict('interaction_duiTxd'), 'interaction_duiTex'
end)

distPointToLine = function(point, start, endd)
    -- jaja matematicas T_T (magic function v4)
    local px, py, pz = point.x, point.y, point.z
    local x1, y1, z1 = start.x, start.y, start.z
    local x2, y2, z2 = endd.x, endd.y, endd.z

    local dx, dy, dz = x2 - x1, y2 - y1, z2 - z1
    local length = math.sqrt((dx * dx) + (dy * dy) + (dz * dz))
    dx, dy, dz = dx / length, dy / length, dz / length
    local posOnLine = dx * (px - x1) + dy * (py - y1) + dz * (pz - z1)
    if posOnLine < 0 then
        dx, dy, dz = px - x1, py - y1, pz - z1
        return math.sqrt(dx * dx + dy * dy + dz * dz)
    elseif posOnLine > length then
        dx, dy, dz = px - x2, py - y2, pz - z2
        return math.sqrt(dx * dx + dy * dy + dz * dz)
    else
        return math.sqrt((dy * (px - x1) - dx * (py - y1))^2 + (dz * (px - x1) - dx * (pz - z1))^2 + (dz * (py - y1) - dy * (pz - z1))^2)
    end
end

isPointNearLine = function(point, lineStart, lineEnd, threshold)
    local distanceToLine = distPointToLine(point, lineStart, lineEnd)
    if distanceToLine <= threshold then
        return distanceToLine
    end
    return false
end

local Trackers = {}
local Clickables = {}
local PlayerJob = false

RegisterNetEvent('Kernel:Client:OnPlayerLoaded', function()
    PlayerJob = Kernel.Functions.GetPlayerData().job
end)

RegisterNetEvent('Kernel:Client:OnJobUpdate', function(JobInfo)
    PlayerJob = JobInfo
end)

GetNearbyZones = function(coords)
    if not Zones then return false end

    drawN = 0
    Clickables = {}
    drawZones = {}

    for _, zone in pairs(Zones) do
        local IsMouseNearPoint = isPointNearLine(zone.coords, GetGameplayCamCoord(), coords, zone.radius or 0.3)

        local Visible = false
        local JobCheck = true
        if zone.job and PlayerJob then
            JobCheck = zone.job == PlayerJob.name
        end

        if (zone.distance or 3) <  (zone.dist or 3) then
            if  not Trackers[_] and #Trackers <= 64 then
                Trackers[_] = CreateTrackedPoint()
                SetTrackedPointInfo(Trackers[_], zone.coords, zone.radius or 0.3)
            elseif not (#Trackers <= 64) then
                print("Trackers alerta: "..#Trackers)
            elseif Trackers[_] and IsTrackedPointVisible(Trackers[_]) then
                Visible = true
            end
        elseif Trackers[_] then
            DestroyTrackedPoint(Trackers[_])
            Trackers[_] = nil
        end

        if IsMouseNearPoint and Visible and JobCheck and ((zone.distance or 3) < (zone.dist or 3)) then
            zone.mouseDist = IsMouseNearPoint 
            Clickables[#Clickables+1] = zone
        end

        if (drawN <= drawZoneSprites and zone.drawSprite ~= false and ((zone.distance or 3) < 3)) and Visible and JobCheck then
            drawN += 1
            drawZones[drawN] = zone
        end
    end

    if #Clickables > 1 then
        local closest = Clickables[1]
        for c,v in pairs(Clickables) do
            if v.mouseDist < closest.mouseDist then
                closest = v
            end
        end

        return closest
    else
        return Clickables[1] or false
    end
end

ResetTrackers = function ()
    drawZones = {}
    for _,v in pairs(Trackers) do
        DestroyTrackedPoint(v)
    end
    Trackers = {}
end

-- temporal
AddEventHandler('onClientResourceStop', function (resourceName)
    if GetCurrentResourceName() == resourceName then
        for _,v in pairs(Trackers) do
            DestroyTrackedPoint(v)
        end
    end
end)

local hed = 0
DrawZoneSprites = function()
    if drawN == 0 then return end
    for i = 1, drawN do
        local zone = drawZones[i]
        local spriteColour = Zones[zone.id].color or colour
        if zone.drawSprite ~= false then
            SetDrawOrigin(zone.coords)
            hed = hed + 0.05
            if hed == 360 then
                hed = 0
            end
            DrawSprite(dict,text, 0, 0, width, height, hed, spriteColour.r, spriteColour.g, spriteColour.b,spriteColour.a)
        end
    end
    ClearDrawOrigin()
end