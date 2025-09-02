local _barWidth = 0.155
local _barHeight = 0.035
local _barSpacing = 0

local _barProgressWidth = _barWidth / 2.65
local _barProgressHeight = _barHeight / 3.25

local _barTexture = 'all_black_bg'
local _barTextureDict = 'timerbars'

SafeZone = { }
SafeZone.__index = SafeZone

function SafeZone.Size()
	return GetSafeZoneSize()
end

function SafeZone.Left()
	return (1.0 - SafeZone.Size()) * 0.5
end

function SafeZone.Right()
	return 1.0 - SafeZone.Left()
end

SafeZone.Top = SafeZone.Left
SafeZone.Bottom = SafeZone.Right

Prompt = { }
Prompt.__index = Prompt

local _isDisplaying = false

function Prompt.Show(message, type)
	if _isDisplaying then
		return
	end

	BeginTextCommandBusyString('TWOSTRINGS')
	AddTextComponentString(message or 'Transacción pendiente')
	EndTextCommandBusyString(type or 4)
end

function Prompt.ShowAsync(message, type)
	if _isDisplaying then
		return
	end

	Prompt.Show(message, type)

	_isDisplaying = true
	while _isDisplaying do
		Citizen.Wait(0)
	end
end

function Prompt.IsDisplaying()
	return _isDisplaying
end

function Prompt.Hide()
	_isDisplaying = false
	RemoveLoadingPrompt()
end



function Gui.DrawBar(title, text, barPosition, color, isPlayerText, isMonospace)
	RequestStreamedTextureDict(_barTextureDict)
	if not HasStreamedTextureDictLoaded(_barTextureDict) then
		return
	end

	HideHudComponentThisFrame(6) -- VEHICLE_NAME
	HideHudComponentThisFrame(7) -- AREA_NAME
	HideHudComponentThisFrame(8) -- VEHICLE_CLASS
	HideHudComponentThisFrame(9) -- STREET_NAME

	local x = SafeZone.Right() - _barWidth / 2

	local y = SafeZone.Bottom() - _barHeight / 2 - (barPosition - 1) * (_barHeight + _barSpacing)
	if Prompt.IsDisplaying() then
		y = y - 0.05
	end

	local color = color or Color.WHITE
	local font = isPlayerText and 4 or 0
	local scale = isPlayerText and 0.5 or 0.3
	local margin = isPlayerText and 0.015 or 0.007

	DrawSprite(_barTextureDict, _barTexture, x, y, _barWidth, _barHeight, 0.0, 255, 255, 255, 160)

	Gui.SetTextParams(font, color, scale, isPlayerText, false, false)
	Gui.DrawText(title, SafeZone.Right() - _barWidth / 2, y - margin, SafeZone.Size() - _barWidth / 2)
	Gui.SetTextParams(isMonospace and 5 or 0, color, 0.5, false, false, false)
	Gui.DrawText(text, SafeZone.Right() - 0.00285, y - 0.0175, _barWidth / 2)
end

function Gui.DrawTimerBar(text, ms, barPosition, isPlayerText, color, highAccuracy)
	if ms < 0 then
		return
	end

	if not color then
		color = ms <= 10000 and Color.RED or Color.WHITE
	end

	Gui.DrawBar(text, string.from_ms(ms, highAccuracy), barPosition, color, isPlayerText, true)
end

function Gui.DrawProgressBar(title, progress, barPosition, color)
	RequestStreamedTextureDict(_barTextureDict)
	if not HasStreamedTextureDictLoaded(_barTextureDict) then
		return
	end

	local x = SafeZone.Right() - _barWidth / 2

	local y = SafeZone.Bottom() - _barHeight / 2 - (barPosition - 1) * (_barHeight + _barSpacing)
	if Prompt.IsDisplaying() then
		y = y - 0.05
	end

	DrawSprite(_barTextureDict, _barTexture, x, y, _barWidth, _barHeight, 0.0, 255, 255, 255, 160)

	Gui.SetTextParams(0, Color.WHITE, 0.3, false, false, false)
	Gui.DrawText(title, SafeZone.Right() - _barWidth / 2, y - 0.011, SafeZone.Size() - _barWidth / 2)

	local r = color and color[1] or 255
	local g = color and color[2] or 255
	local b = color and color[3] or 255
	local progressX = x + _barWidth / 2 - _barProgressWidth / 2 - 0.00285 * 2
	DrawRect(progressX, y, _barProgressWidth, _barProgressHeight, r, g, b, 96)

	local progress = math.max(0.0, math.min(1.0, progress))
	local progressWidth = _barProgressWidth * progress
	DrawRect(progressX - (_barProgressWidth - progressWidth) / 2, y, progressWidth, _barProgressHeight, r, g, b, 255)
end

function string.from_ms(ms, highAccuracy)
	local roundMs = ms / 1000

	local minutes = math.floor(roundMs / 60)
	local seconds = math.floor(roundMs % 60)

	local result = string.format('%02.f', minutes)..':'..string.format('%02.f', math.floor(seconds))
	if highAccuracy then
		result = result..'.'..string.format('%02.f', math.floor((ms - (minutes * 60000) - (seconds * 1000)) / 10))
	end

	return result
end

function string.to_speed(speed)
	if ShouldUseMetricMeasurements() then
		return string.format('%dkm/h', math.floor(speed * 3.6))
	else
		return string.format('%dmp/h', math.floor(speed * 2.236936))
	end
end

