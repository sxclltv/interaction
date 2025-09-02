RegisterKeyMapping('+record_re', '(Rockstar Editor): Rozpoczęcie/zatrzymanie nagrywania', 'keyboard', '')
RegisterKeyMapping('+stop_re', '(Rockstar Editor): Otwórz edytor', 'keyboard', '')

RegisterCommand('+record_re',function() end, false)
RegisterCommand('+stop_re',function() end, false)

RegisterCommand('-record_re',function()
	Citizen.CreateThread(function()
		if IsRecording() then
			StopRecordingAndSaveClip()
		else
			StartRecording(1)
		end
	end)
end, false)

RegisterCommand('-stop_re',function()
	Citizen.CreateThread(function()
		NetworkSessionLeaveSinglePlayer()
		ActivateRockstarEditor()
	end)
end, false)