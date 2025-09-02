local PlayerJob
local PlayerGang

AddEventHandler('onResourceStart', function(resource) --if you restart the resource
    if resource == GetCurrentResourceName() then
        Wait(200)
        PlayerJob = Kernel.Functions.GetPlayerData().job
        PlayerGang = Kernel.Functions.GetPlayerData().gang
    end
end)

RegisterNetEvent('Kernel:Client:OnPlayerLoaded', function()
    PlayerJob = Kernel.Functions.GetPlayerData().job
    PlayerGang = Kernel.Functions.GetPlayerData().gang
end)

RegisterNetEvent('Kernel:Client:OnJobUpdate', function(JobInfo)
    PlayerJob = JobInfo
end)

RegisterNetEvent('Kernel:Client:OnGangUpdate', function(GangInfo)
    PlayerGang = GangInfo
end)

local EmployeeList = function ()
    local EmployeesMenu = {}
    local Employees = nil

    Kernel.Functions.TriggerCallback("interaction:server:GetEmployees", function(data)
        Employees = data
    end, PlayerJob.name)
    
    repeat Wait(1) until Employees ~= nil

    for _, v in pairs(Employees) do
        local JobRanks = {}
        for grade, gdata in pairs(Kernel.Shared.Jobs[PlayerJob.name].grades) do
            JobRanks[#JobRanks + 1] = {
                texto = gdata.name,
                desc = "Stopień: " .. grade,
                fas = 'fa-solid fa-file-pen',
                cname = 'interaction:server:GradeUpdate',
                ctype = 'sevent',
                args = {{cid = v.empSource, grade = tonumber(grade), gradename = gdata.name},true},
            }
        end
        local EmployeeMenu = {
            {
                texto = "Awansuj",
                fas = 'fa-solid fa-up',
                menu = JobRanks
            },
            {
                texto = 'Zwolnij z pracy',
                fas = 'fa-solid fa-user-large-slash',
                cname = 'interaction:server:FireEmployee',
                ctype = 'sevent',
                args = {v.empSource,true},
            }
        }
        EmployeesMenu[#EmployeesMenu + 1] = {
            texto = v.name,
            desc = "Stopień: "..v.grade.name,
            fas = 'fa-solid fa-circle-user',
            menu = EmployeeMenu,
        }
    end
    return EmployeesMenu
end

local HireMenu = function ()
    local HireMenu = {}
    local players =  nil

    Kernel.Functions.TriggerCallback('interaction:server:getplayers', function(data)
        players = data
    end)

    repeat Wait(0) until players ~= nil

    for _, v in pairs(players) do
        if v and v ~= PlayerId() then
            HireMenu[#HireMenu + 1] = {
                texto = v.name,
                desc = "DNI: " .. v.citizenid .. ' - ID: ' .. v.sourceplayer,
                fas = 'fa-solid fa-user-check',
                cname = 'interaction:server:HireEmployee',
                ctype = 'sevent',
                args = {v.sourceplayer,true},
            }
        end
    end 
    if #HireMenu > 0 then
        return HireMenu
    else
        return {
            {
                texto = "Wokół nie ma żadnych ludzi",
                desc = "Aby móc wynająć, potrzebujesz osoby, która jest w pobliżu.",
                fas = 'fa-solid fa-circle-user',
            }
        }
    end
end

local BankManage = function ()
    local Balance = nil

    Kernel.Functions.TriggerCallback('interaction:server:GetAccount', function(data)
        Balance = data
    end, PlayerJob.name)

    repeat Wait(0) until Balance ~= nil

    local MenuEntry = {
        texto = "Bilans Spółki",
        fas = 'fa-solid fa-building-columns',
        desc = "Bilans: $" .. comma_value(Balance),
        menu = {
            {
                texto = "Depozyt",
                fas = "fa-light fa-hand-holding-dollar",
                onSelect = function ()
                    local amount = lib.inputDialog('Depozyt', {{type = 'input', label = 'Jaką kwotę chcesz wpłacić?', placeholder = "0", required = true, min = 0}})
                    if not amount or not amount[1] then return end
                    TriggerServerEvent("interaction:server:depositMoney", tonumber(amount[1]), true)
                end
            },
            {
                texto = "Wypłać",
                fas = "fa-light fa-hands-holding-dollar",
                onSelect = function ()
                    local amount = lib.inputDialog('Wypłata', {{type = 'input', label = 'Jaką kwotę chcesz wypłacić?', placeholder = "0", required = true, min = 0, max = tonumber(Balance)}})  
                    if not amount or not amount[1] then return end
                    TriggerServerEvent("interaction:server:withdrawMoney", tonumber(amount[1]), true)
                end
            },
        }
    }
    return MenuEntry
end



RegisterNetEvent('interaction:client:OpenBossMenu', function(CoordsOrEntity)
    if not PlayerJob.name or not PlayerJob.isboss then return end

    local bossMenu = {
        {
            texto = "Zarządzanie pracownikami",
            fas = 'fa-solid fa-people-roof',
            menu = EmployeeList(),
        },
        {
            texto = "Zatrudnienie pracownika",
            fas = 'fa-solid fa-hand-holding',
            menu = HireMenu(),
        },
        {
            texto = "Szafka",
            fas = 'fa-solid fa-box-open',
            onSelect = function ()
                exports.inv:openInventory('stash', 'boss_'..PlayerData.job.name)
            end,
        },
        
        exports['clothes']:OutfitManagementMenu(PlayerJob.name),

        BankManage()
    }

    if PlayerJob.name == 'fire' then
        bossMenu[#bossMenu+1] = {
            texto = 'Pożary',
            fas = 'fa-solid fa-fire',
            menu = {
                {
                    texto = 'Wyłączenie/włączenie automatycznych pożarów',
                    cname = 'interaction:server:toggleAutofire',
                    fas = 'fa-solid fa-fire-flame-curved',
                    ctype ='sevent',
                },
                {
                    texto = 'Włączanie automatycznych pożarów',
                    cname = 'interaction:server:startAutofire',
                    fas = 'fa-solid fa-fire-flame-curved',
                    ctype ='sevent',
                },
                {
                    texto = 'Gaszenie wszystkich pożarów',
                    cname = 'interaction:server:stopAllFires',
                    fas = 'fa-solid fa-fire-extinguisher',
                    ctype ='sevent',
                },
                
            }
        }
    end

    exports['interaction']:OpenMenu(CoordsOrEntity or PlayerPedId(),bossMenu)
end)

function comma_value(amount)
    local formatted = amount
    while true do  
        formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
        if (k==0) then
            break
        end
    end
    return formatted
end


RegisterCommand("szef",function ()
    TriggerEvent('interaction:client:OpenBossMenu')
end)

--- BANDA ---

local GangMembersList = function ()
    local GangMenu = {}
    local Members = nil

    Kernel.Functions.TriggerCallback("interaction:server:GetGangMembers", function(data)
        Members = data
    end, PlayerGang.name)
    
    repeat Wait(1) until Members ~= nil

    for _, v in pairs(Members) do
        local GangRanks = {}
        for grade, gdata in pairs(Kernel.Shared.Gangs[PlayerGang.name].grades) do
            GangRanks[#GangRanks + 1] = {
                texto = gdata.name,
                desc = "Stopień: " .. grade,
                fas = 'fa-solid fa-file-pen',
                cname = 'interaction:server:GradeUpdateGangMember',
                ctype = 'sevent',
                args = {{cid = v.empSource, grade = tonumber(grade), gradename = gdata.name},true},
            }
        end
        local MemberMenu = {
            {
                texto = "Awansuj",
                fas = 'fa-solid fa-up',
                menu = GangRanks
            },
            {
                texto = 'Wyrzuć',
                fas = 'fa-solid fa-user-large-slash',
                cname = 'interaction:server:FireGangMember',
                ctype = 'sevent',
                args = {v.empSource,true},
            }
        }
        GangMenu[#GangMenu + 1] = {
            texto = v.name,
            desc = "Stopień: "..v.grade.name,
            fas = 'fa-solid fa-circle-user',
            menu = MemberMenu,
        }
    end
    return GangMenu
end

local HireGangMenu = function ()
    local HireMenu = {}
    local players =  nil

    Kernel.Functions.TriggerCallback('interaction:server:getplayers', function(data)
        players = data
    end)

    repeat Wait(0) until players ~= nil

    for _, v in pairs(players) do
        if v and v ~= PlayerId() then
            HireMenu[#HireMenu + 1] = {
                texto = v.name,
                desc = "DNI: " .. v.citizenid .. ' - ID: ' .. v.sourceplayer,
                fas = 'fa-solid fa-user-check',
                cname = 'interaction:server:HireGangMember',
                ctype = 'sevent',
                args = {v.sourceplayer,true},
            }
        end
    end 
    if #HireMenu > 0 then
        return HireMenu
    else
        return {
            {
                texto = "Nie ma nikogo w pobliżu",
                desc = "Aby zatrudnić nowego pracownika musi  być w pobliżu.",
                fas = 'fa-solid fa-circle-user',
            }
        }
    end
end

RegisterNetEvent('interaction:client:OpenGangMenu', function(CoordsOrEntity)
    if not PlayerGang.name or not PlayerGang.isboss then return end

    local bossMenu = {
        {
            texto = "Zarządzaj członkami",
            fas = 'fa-solid fa-people-roof',
            menu = GangMembersList(),
        },
        {
            texto = "Rekrutacja członków",
            fas = 'fa-solid fa-hand-holding',
            menu = HireGangMenu(),
        },
    }

    exports['interaction']:OpenMenu(CoordsOrEntity or PlayerPedId(),bossMenu)
end)

RegisterCommand("gang",function ()
    TriggerEvent('interaction:client:OpenGangMenu')
end)