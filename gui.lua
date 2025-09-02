Gui = { }
Gui.__index = Gui

Color = { }
Color.__index = Color

Color.BLIP_WHITE = 0
Color.BLIP_RED = 1
Color.BLIP_GREEN = 2
Color.BLIP_BLUE = 3
Color.BLIP_YELLOW = 5
Color.BLIP_ORANGE = 17
Color.BLIP_PURPLE = 19
Color.BLIP_GREY = 20
Color.BLIP_BROWN = 21
Color.BLIP_PINK = 23
Color.BLIP_LIME = 24
Color.BLIP_LIGHT_BLUE = 26
Color.BLIP_LIGHT_RED = 35
Color.BLIP_LIGHT_GREY = 45
Color.BLIP_DARK_GREEN = 52
Color.BLIP_DARK_BLUE = 54

local _blipColors = {
	{ 254, 254, 254, 255 },
	{ 224, 50, 50, 255 },
	{ 114, 204, 114, 255 },
	{ 93, 182, 229, 255 },
	{ 240, 240, 240, 255 },
	{ 240, 200, 80, 255 },
	{ 194, 80, 80, 255 },
	{ 156, 110, 175, 255 },
	{ 255, 123, 196, 255 },
	{ 247, 159, 123, 255 },
	{ 178, 144, 132, 255 },
	{ 141, 206, 167, 255 },
	{ 113, 169, 175, 255 },
	{ 211, 209, 231, 255 },
	{ 144, 127, 153, 255 },
	{ 106, 196, 191, 255 },
	{ 214, 196, 153, 255 },
	{ 234, 142, 80, 255 },
	{ 152, 203, 234, 255 },
	{ 178, 98, 135, 255 },
	{ 144, 142, 122, 255 },
	{ 166, 117, 94, 255 },
	{ 175, 168, 168, 255 },
	{ 232, 142, 155, 255 },
	{ 187, 214, 91, 255 },
	{ 12, 123, 86, 255 },
	{ 123, 196, 255, 255 },
	{ 171, 60, 230, 255 },
	{ 206, 169, 13, 255 },
	{ 71, 99, 173, 255 },
	{ 42, 166, 185, 255 },
	{ 186, 157, 125, 255 },
	{ 201, 225, 255, 255 },
	{ 240, 240, 150, 255 },
	[46] = { 240, 240, 240, 255 }, -- Lazy bitch
	[53] = { 66, 109, 66, 255 }, -- Lazy bitch
	[55] = { 57, 100, 121, 255 }, -- Lazy bitch
}


local function blipToHudColor(blipColor)
	return _blipColors[blipColor + 1]
end

Color.WHITE = blipToHudColor(Color.BLIP_WHITE)
Color.RED = blipToHudColor(Color.BLIP_RED)
Color.GREEN = blipToHudColor(Color.BLIP_GREEN)
Color.BLUE = blipToHudColor(Color.BLIP_BLUE)
Color.YELLOW = blipToHudColor(Color.BLIP_YELLOW)
Color.ORANGE = blipToHudColor(Color.BLIP_ORANGE)
Color.PURPLE = blipToHudColor(Color.BLIP_PURPLE)
Color.GREY = blipToHudColor(Color.BLIP_GREY)
Color.BROWN = blipToHudColor(Color.BLIP_BROWN)
Color.PINK = blipToHudColor(Color.BLIP_PINK)
Color.LIME = blipToHudColor(Color.BLIP_LIME)
Color.LIGHT_BLUE = blipToHudColor(Color.BLIP_LIGHT_BLUE)
Color.LIGHT_GREY = blipToHudColor(Color.BLIP_LIGHT_GREY)
Color.DARK_GREEN = blipToHudColor(Color.BLIP_DARK_GREEN)
Color.DARK_BLUE = blipToHudColor(Color.BLIP_DARK_BLUE)

local _menuStyle = {
	subTitleColor = Color.WHITE,
}

function Gui.GetPlayerName(serverId, color, lowercase)
	if Player.ServerId() == serverId then
		if lowercase then
			return 'tu'
		else
			return 'tu'
		end
	else
		if not color then
			if Player.CrewMembers[serverId] then
				color = '~b~'
			elseif serverId == World.BeastPlayer or serverId == World.HotPropertyPlayer or serverId == World.KingOfTheCastlePlayer then
				color = '~r~'
			else
				color = '~w~'
			end
		end

		local playerName = PlayerData.IsExists(serverId) and PlayerData.GetName(serverId) or GetPlayerName(GetPlayerFromServerId(serverId))
		return color..'<C>'..playerName..'</C>~w~'
	end
end

function Gui.CreateMenu(id, title)
	WarMenu.CreateMenu(id, title)
	WarMenu.SetMenuStyle(id, _menuStyle)
	WarMenu.SetMenuMaxOptionCountOnScreen(id, Settings.maxMenuOptionCount)
end

function Gui.OpenMenu(id)
	if not WarMenu.IsAnyMenuOpened() and Player.IsActive() then
		WarMenu.OpenMenu(id)
	end
end

function Gui.ToolTip(text, width, flipHorizontal)
	WarMenu.ToolTip(text, width, flipHorizontal)
end

function Gui.GetTextInputResultAsync(titleLabel, maxInputLength, defaultText)
	DisplayOnscreenKeyboard(1, titleLabel or 'FMMC_MPM_NA', '', defaultText or '', '', '', '', maxInputLength)

	while true do
		Citizen.Wait(0)
		DisableAllControlActions(0)

		local status = UpdateOnscreenKeyboard()
		if status == 2 then
			return nil
		elseif status == 1 then
			return GetOnscreenKeyboardResult()
		end
	end
end

function Gui.DisplayHelpText(text)
	BeginTextCommandDisplayHelp('TWOSTRINGS')
	AddTextComponentString(tostring(text))
	EndTextCommandDisplayHelp(0, 0, 1, -1)
end

function Gui.DisplayNotification(text, pic, title, subtitle, icon)
	BeginTextCommandThefeedPost('TWOSTRINGS')
	AddTextComponentString(tostring(text))

	if pic then
		EndTextCommandThefeedPostMessagetext(pic, pic, false, icon or 4, title or '', subtitle or '')
	else
		EndTextCommandThefeedPostTicker(true, true)
	end
end

function Gui.DisplayPersonalNotification(text, pic, title, subtitle, icon, backgroundColor)
	BeginTextCommandThefeedPost('TWOSTRINGS')
	AddTextComponentString(tostring(text))
	ThefeedNextPostBackgroundColor(backgroundColor or 200)

	if pic then
		EndTextCommandThefeedPostMessagetext(pic, pic, false, icon or 4, title or '', subtitle or '')
	else
		EndTextCommandThefeedPostTicker(true, true)
	end
end

function Gui.DrawRect(position, width, height, color)
	DrawRect(position[1], position[2], width, height, color[1], color[2], color[3], color[4] or 255)
end

function Gui.SetTextParams(font, color, scale, shadow, outline, center)
	SetTextFont(font)
	SetTextColour(color[1], color[2], color[3], color[4] or 255)
	SetTextScale(scale, scale)

	if shadow then
		SetTextDropShadow()
	end

	if outline then
		SetTextOutline()
	end

	if center then
		SetTextCentre(true)
	end
end

function Gui.DrawText(text, x, y, width)
	BeginTextCommandDisplayText('TWOSTRINGS')
	AddTextComponentString(tostring(text))

	if width then
		SetTextRightJustify(true)
		SetTextWrap(x - width, x)
	end

	EndTextCommandDisplayText(x, y)
end

function Gui.DrawTextEntry(entry, x, y, ...)
	BeginTextCommandDisplayText(entry)

	local params = { ... }
	for _, param in ipairs(params) do
		local paramType = type(param)
		if paramType == 'string' then
			AddTextComponentString(param)
		elseif paramType == 'number' then
			if math.is_integer(param) then
				AddTextComponentInteger(param)
			else
				AddTextComponentFloat(param, 2)
			end
		end
	end

	EndTextCommandDisplayText(x, y)
end

function Gui.DrawNumeric(number, x, y)
	Gui.DrawTextEntry('NUMBER', x, y, number)
end

function Gui.DisplayObjectiveText(text)
	BeginTextCommandPrint('TWOSTRINGS')
	AddTextComponentString('<C>'..text..'</C>')
	EndTextCommandPrint(1, true)
end

function Gui.DrawMarker(type, position, color, radius, height, bobUpAndDown)
	if not radius then
		radius = Settings.placeMarker.radius
	end

	if IsSphereVisible(position.x, position.y, position.z, radius) then
		DrawMarker(type, position.x, position.y, position.z - 1, 0, 0, 0, 0, 0, 0, radius * 2, radius * 2, height or radius * 2, color[1], color[2], color[3], color[4] or Settings.placeMarker.opacity, bobUpAndDown, true, nil, false)
	end
end

function Gui.DrawEntityMarker(position, color, heightOffset)
	heightOffset = heightOffset or 0.25
	DrawMarker(20, position.x, position.y, position.z + heightOffset, 0.0, 0.0, 0.0, 0.0, 180.0, 0.0, 0.85, 0.85, 0.85, color[1], color[2], color[3], 96, true, true)
end

function Gui.DrawPlaceMarker(position, color, radius, height)
	Gui.DrawMarker(1, position, color, radius, height)
end

function Gui.StartEvent(name, message)
	PlaySoundFrontend(-1, 'MP_5_SECOND_TIMER', 'HUD_FRONTEND_DEFAULT_SOUNDSET', true)

	Citizen.CreateThread(function()
		local scaleform = Scaleform.NewAsync('MIDSIZED_MESSAGE')
		scaleform:call('SHOW_SHARD_MIDSIZED_MESSAGE', name..' ha iniciado', message)
		scaleform:renderFullscreenTimed(10000)
	end)

	FlashMinimapDisplay()
end

function Gui.StartMission(name, message)
	PlaySoundFrontend(-1, 'EVENT_START_TEXT', 'GTAO_FM_EVENTS_SOUNDSET', true)

	Citizen.CreateThread(function()
		local scaleform = Scaleform.NewAsync('MIDSIZED_MESSAGE')
		scaleform:call('SHOW_SHARD_MIDSIZED_MESSAGE', name, message or '')
		scaleform:renderFullscreenTimed(10000)
	end)

	FlashMinimapDisplay()
end

function Gui.FinishMission(name, success, reason)
	if success then
		PlaySoundFrontend(-1, 'Mission_Pass_Notify', 'DLC_HEISTS_GENERAL_FRONTEND_SOUNDS', true)
	else
		PlaySoundFrontend(-1, 'ScreenFlash', 'MissionFailedSounds', true)
	end

	if not reason then
		return
	end

	if Player.IsActive() then
		local status = success and 'TERMINADO' or 'FALLIDO'
		local scaleform = Scaleform.NewAsync('MIDSIZED_MESSAGE')
		scaleform:call('SHOW_SHARD_MIDSIZED_MESSAGE', string.upper(name)..' '..status, reason)
		scaleform:renderFullscreenTimed(7000)
	else
		local message = name
		if success then
			message = message..' Ukończono'
		else
			message = message..' Niepowodzenie'
		end

		if string.len(reason) ~= 0 then
			message = message..'\n'..reason
		end

		Gui.DisplayPersonalNotification(message)
	end
end
