PlayerData = nil
isLoggedIn = true
Int = Interaction()

Citizen.CreateThread(function()
	while Kernel == nil do
		Citizen.Wait(100)
	end
	PlayerData = Kernel.Functions.GetPlayerData()
	Int.Start()
end)

RegisterNetEvent('Kernel:Client:OnPlayerLoaded')
AddEventHandler('Kernel:Client:OnPlayerLoaded', function()
	PlayerData = Kernel.Functions.GetPlayerData()
	isLoggedIn = true
end)

RegisterNetEvent('Kernel:Client:OnPlayerUnload')
AddEventHandler('Kernel:Client:OnPlayerUnload', function()
    isLoggedIn = false
end)

RegisterNetEvent('Kernel:Client:OnJobUpdate')
AddEventHandler('Kernel:Client:OnJobUpdate', function(JobInfo)
    PlayerData.job = JobInfo
end)

Citizen.CreateThread(function()
	SetCustomNuiFocus(false, false)
	repeat Wait(5) until Int ~= nil
	keybind = lib.addKeybind({
		name = 'interaccion',
		description = 'OTWÓRZ MENU INTERAKCJI',
		defaultKey = "OEM_3",
		onPressed = function(self)
			if isLoggedIn and not Int.HasOpenMenu then
				Int.IntPressed()
			end
		end,
		onReleased = function(self)
			if isLoggedIn and not Int.HasOpenMenu then
				Int.IntReleased()
			end
		end
	})
end)

RegisterNUICallback('menureturn', function(data)
	InputResult = data
end)

RegisterNUICallback('close', function(data)
	Int.CloseMenu(data.static)
end)

RegisterNUICallback('callback', function(data)
	if not data.noclose then
		Int.CloseMenu()
	end
	if not data.args then
		data.args = {data.hit}
	else
		data.args[#data.args+1] = data.hit
	end
	if data.onSelectId then
		if data.args and #data.args > 0 then
			local arguments = {data.hit, table.unpack(data.args)}
			Int.FunctionsMenu[data.onSelectId](table.unpack(arguments))
		else
			Int.FunctionsMenu[data.onSelectId](data.hit)
		end
	elseif data.ctype == "cevent" then
		TriggerEvent(data.cname,table.unpack(data.args))
	elseif data.ctype == "sevent" then
		TriggerServerEvent(data.cname,table.unpack(data.args))
	elseif data.ctype == "command" then
		ExecuteCommand(data.cname)
	end
	if not data.noclose then
		Int.FunctionsMenu = {}
	end
end)