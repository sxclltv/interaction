ExtraMenus = {}
menus = {
	["me"] = {
		function()
			if PlayerData.job.name == "fire" and PlayerData.job.onduty and not IsPedInAnyVehicle(PlayerPedId(), false) then
				if GetSelectedPedWeapon(PlayerPedId()) == `WEAPON_HOSE` then
					return {
						texto = 'Wł/wył piane',
						ctype = 'sevent',
						cname = 'interaction:server:fireFoam',
						args = {},
						fas = 'fa-solid fa-fire-flame-simple'
					}	
				end
			end
		end,

		{
			texto = "Akcje",
			menu = {
				function ()
					local label = exports['selldrugs']:IsSellingDrugsRetail() and 'Przestań sprzedawać' or 'Sprzedaż produktów'
					return {
						texto = label,
						ctype = 'sevent',
						cname = "SellDrugs:Status_Selling_Drugs",
						canInteract = function ()
							return exports['selldrugs']:HasDrugs()
						end,
					}
				end,
			}
		},

		function(hit)
			if sentado then
				return {
					texto = "Wstań",
					ctype = "cevent",
					cname = "interaction:client:levantarse",
					args = {}
				}
			end
		end,

		function() -- cargando ciudadano
			local carg = exports["interaction"]:IsCargando()
			if carg then
				return  {
					texto = 'Upuść',
					ctype = 'sevent',
					fas = 'fa-regular fa-caret-down',
					cname = 'police:server:KidnapPlayer',
					args = {carg, true}
				}
			else
				--[[ local player, distance = GetClosestPlayer()
				if player ~= -1 and distance < 2.5 then
					if IsEntityAttachedToEntity(GetPlayerPed(player),PlayerPedId()) then
						return  {
							texto = 'Soltar',
							ctype = 'cevent',
							cname = 'police:client:EscortPlayer',
							args = {NetworkGetPlayerIndexFromPed(GetPlayerPed(player))}
						}
					end
				end ]]
			end
		end,

		--------------------------- MENU EXTRAS --------------------------
		{
			texto = "Ogólne",
			menu = {
				{
					texto = "Ubrania",
					fas = 'fa-solid fa-rotate',
					desc = "Zdejmij ubrania",
					menu = {
						{
							texto = 'Menu ubrań',
							fas = 'fa-solid fa-shirt',
							onSelect = function ()
								exports['clothingui']:ShowClothingUI()
							end
						},
						{
							texto = 'Maska',
							fas = 'fa-regular fa-luchador-mask',
							ctype = 'command',
							cname = "maska",
						},
						{
							texto = 'Okulary',
							fas = 'fa-regular fa-glasses',
							ctype = 'command',
							cname = "okulary",
						},
						{
							texto = 'Czapka',
							fas = 'fa-regular fa-hat-witch',
							ctype = 'command',
							cname = "czapka",
						}
					}
				},
				{
					texto = "Opis",
					fas = 'fa-regular fa-message-text',
					menu = {
						{
							texto = 'Utwórz opis',
							ctype = 'command',
							cname = "+scenecreate",
						},
						{
							texto = 'Ukrywanie/pokazywanie opisów',
							ctype = 'command',
							cname = "+scenehide",
						},
						{
							texto = 'Usuń opis',
							ctype = 'command',
							cname = "+scenedelete",
						}
					}
				}
			}
		},

		function(hit)
			local elementos = {}
			local habilidades = exports["inf-gym"]:GetSkillsArray()
			
			if habilidades then
				for c,v in pairs(habilidades) do
					elementos[#elementos+1] = {
						texto = c:upper() .. " - %" .. math.floor(v.val * 10 ^ 1 + 0.5) / 10 ^ 1,
						ctype = "cevent",
						cname = "nil",
						args = {},
						fas = v.icon
					}
				end
			end
		
			return {
				texto = "Sport",
				menu = {
					{
						texto = "Umiejętności",
						menu = elementos
					},
		
					{
						texto = deportes and "Dezaktywacja trybu sportowego" or 'Aktywacja trybu sportowego',
						ctype = "cevent",
						cname = "pelotas:client:mododeportes",
						args = {not deportes},
						fas = 'fas fa-running'
					},
				}
			}
		end,

		function(hit)
			return {
				texto = 'Zwierzęta',
				canInteract = function()
					return not IsPedInAnyVehicle(PlayerPedId(), false)
				end,
				onSelect = function()
					exports.electus_pets:OpenPetHouse()
				end,
				fas = 'fa-solid fa-paw-simple'
			}
		end,
		
		function(veh) -- des/bloquear
			if IsPedInAnyVehicle(PlayerPedId(), false) then
				local veh = GetVehiclePedIsIn(PlayerPedId(),false)
				if not IsThisModelABike(GetVehiclePedIsIn(PlayerPedId(),false)) then
					local vehm = {
						texto = 'Pojazd',
						ctype = "cevent",
						cname = "veh-control:client:open",
						fas = 'fas fa-car-alt',
						args = {veh}
					}
					return vehm
				end
			end
		end,

		function(hit)
			if PlayerData.job.name == "weazel" and not cargan and PlayerData.job.onduty then
				return  {
					texto ="Działania Weazel News",
					menu = {
						{
							texto = 'Pokaż/Ukryj mikrofon',
							ctype ="cevent",
							cname = 'Mic:ToggleMic',
							args = {},
						},
						{
							texto = 'Pokaż/ukryj Boom Mic',
							ctype ="cevent",
							cname = 'Mic:ToggleBMic',
							args = {},
						},
						{
							texto = 'Wyłącz/aktywuj kamerę',
							ctype ="cevent",
							cname = 'Cam:ToggleCam',
							args = {},
						},
						{
							texto ="Obiekty",
							menu = {
								{
									texto = 'Barierka',
									ctype ="cevent",
									cname ='police:client:spawnBarier',
									args = {},
								},
								{
									texto = 'Namiot',
									ctype ="cevent",
									cname ='police:client:spawnTent',
									args = {},
								},
								{
									texto = 'Światła',
									ctype ="cevent",
									cname ='police:client:spawnLight',
									args = {},
								},
								{
									texto = 'Usuń obiekt',
									ctype ="cevent",
									cname ='police:client:deleteObject',
									args = {},
								},
							}
						},
					}
				}
			end
		end,

		function(hit)
			if (PlayerData.job.name == "ambulance" or  PlayerData.job.name == "doctor") and not cargan and PlayerData.job.onduty then
				return  {
					texto ="Działania EMS",
					menu = {
						{
							texto = "Przycisk awaryjny",
							ctype = "cevent",
							cname = "police:client:SendPoliceEmergencyAlert",
							args = {},
						},
						{
							texto = 'Nosze',
							menu = {
								{
									texto = 'Spawn Nosze',
									ctype = 'cevent',
									cname = 'hospital:client:TakeBrancard',
									args = {},
								},
								{
									texto = 'Usuń Nosze',
									ctype = 'cevent',
									cname = 'hospital:client:RemoveBrancard',
									args = {},
								},
							}
						},
					}
				}
			end
		end,

		function()
			if PlayerData.job.name == "fire" and PlayerData.job.onduty and not IsPedInAnyVehicle(PlayerPedId(), false) then
				return {
					texto = 'Działko wodne',
					fas = 'fa-solid fa-hose-reel',
					onSelect = function()
						if lib.progressBar({
							duration = 900,
							label = 'Umieszczanie',
							useWhileDead = false,
							canCancel = true,
							disable = {
								car = true,
								move = true
							},
							anim = {
								dict = 'random@domestic',
								clip = 'pickup_low'
							},
						}) then
							ClearPedTasks(PlayerPedId())
							TriggerEvent('Client:toggleMonitor',true)
						end
					end
				}
			end
		end,

	},
	["player"] = {

		function()
			local SharedAnim = exports['emotes']:SharedAnim()
			if SharedAnim then
				return {
					texto = "Udostępnij animację",
					fas = "fa-solid fa-people-pulling",
					onSelect = function(hit)
						TriggerServerEvent("ServerEmoteRequest", GetPlayerServerId(NetworkGetPlayerIndexFromPed(hit)), SharedAnim)
						Kernel.Functions.Notify('Oczekiwanie na akceptacje')
						exports['emotes']:SetSharingAnim(false)
					end
				}
			end
		end,

		function(hit)
			local ms = {
				texto ="Interakcje",
				menu = {
					--[[ {
						texto = 'Dar numero de telefono',
						ctype = 'cevent',
						cname = 'inf-phone:client:GiveContactDetails',
						args = {NetworkGetPlayerIndexFromPed(hit)},
						fas = 'fas fa-mobile-alt'
					},	
					{
						texto = 'Dar dinero',
						ctype = 'cevent',
						cname = 'banking:client:givemoney',
						args = {NetworkGetPlayerIndexFromPed(hit)},
						fas = 'fas fa-hand-holding-usd'
					},	 ]]	
                    {
                        texto = 'Podnieś',
                        ctype = 'cevent',
                        cname = 'police:client:KidnapPlayer',
                        args = {NetworkGetPlayerIndexFromPed(hit)},
						fas = 'fas fa-hands'
                    },
                    --[[ {
						texto = 'Escoltar',
						ctype = 'cevent',
						cname = 'police:client:EscortPlayer',
						args = {NetworkGetPlayerIndexFromPed(hit)},
						fas = 'fas fa-hand-rock'
					},	 ]]
                    {
                        texto = 'Weź na zakładnika',
                        ctype = 'cevent',
						cname = 'A5:Client:TakeHostage',
						args = {NetworkGetPlayerIndexFromPed(hit)},
						fas = 'fas fa-hand-rock'
					},
					--[[ {
                        texto = 'Des/Esposar Suave',
                        ctype = 'cevent',
						cname = 'police:client:CuffPlayerSoft',
						args = {NetworkGetPlayerIndexFromPed(hit)},
						fas = 'fas fa-sign-language'
                    }, ]]		
				}
			}
			
			if PlayerData.job.name ~= "police" and PlayerData.job.name ~= "fbi" and PlayerData.job.name ~= "sheriff" then
				ms.menu[#ms.menu+1] = {
					texto = 'Przeszukaj',
					ctype = 'cevent',
					cname = 'police:client:RobPlayer',
					args = {NetworkGetPlayerIndexFromPed(hit)},
					fas = 'fas fa-hand-middle-finger'
				}
			end

			local keys = exports.inv:Search('slots', 'vehiclekeys')
			if keys then
				local menullaves = {}
				for k,v in pairs(keys) do
					local plate = v.metadata.plate
					menullaves[#menullaves+1] = {
						texto = v.metadata.label,
                        ctype = 'sevent',
                        cname = 'interaction:server:GiveVehicleKeys',
                        args = {GetPlayerServerId(NetworkGetPlayerIndexFromPed(hit)), plate},
                        fas = 'fas fa-key'
					}
				end

				if #menullaves > 0 then
					ms.menu[#ms.menu+1] = {
						texto = 'Daj klucze',
						fas = 'fas fa-key',
						menu = menullaves
					}
				end
			end
			return ms
		end,

		function(hit)
			if (PlayerData.job.name == "ambulance" or PlayerData.job.name == "doctor") and PlayerData.job.onduty then
				local ms = {
					texto ="Działania EMS",
					menu ={
						{
							texto = 'Sprawdź stan',
							ctype = 'cevent',
							cname = 'hospital:client:CheckStatus',
							args = {NetworkGetPlayerIndexFromPed(hit)},
							fas = 'fas fa-heartbeat'
						},
						{
							texto = 'Opatrz rany',
							ctype = 'cevent',
							cname = 'hospital:client:TreatWounds',
							args = {NetworkGetPlayerIndexFromPed(hit)},
							fas = 'fas fa-briefcase-medical'							
						},	
						{
							texto = 'Reanimuj',
							ctype = 'cevent',
							cname = 'hospital:client:RevivePlayer',
							args = {NetworkGetPlayerIndexFromPed(hit)},
							fas = 'fas fa-user-md'
						}				
					}
				}
				return ms
			end
		end,

		function(hit)
			if (PlayerData.job.name == "police" or PlayerData.job.name == "fbi") and PlayerData.job.onduty then
				return  {
					texto =(PlayerData.job.name == "police" and PlayerData.job.grade.level <= 14) and "Działania LSPD" or PlayerData.job.name == "fbi" and "Działania FBI" or "Działania BCSO",
					menu ={
						{
							texto = 'Sprawdź stan',
							ctype = 'cevent',
							cname = 'hospital:client:CheckStatus',
							args = {NetworkGetPlayerIndexFromPed(hit)},
							fas = 'fas fa-heartbeat'
						},
						--[[ {
							texto = 'Investigar',
							ctype = 'cevent',
							cname = 'police:client:CheckStatus',
							args = {NetworkGetPlayerIndexFromPed(hit)},
							fas = 'fas fa-search'
						},
						{
							texto = 'Cachear',
							ctype = 'cevent',
							cname = 'police:client:SearchPlayer',
							args = {NetworkGetPlayerIndexFromPed(hit)},
							fas = 'fas fa-hands-wash'
						},
						{
							texto = 'Confiscar dinero',
							ctype = 'cevent',
							cname = 'police:client:SeizeCash',
							args = {NetworkGetPlayerIndexFromPed(hit)},
							fas = 'fas fa-hand-holding-usd'
						},
						{
							texto = 'Encarcelar',
							ctype = 'cevent',
							cname = 'police:client:JailPlayer',
							args = {NetworkGetPlayerIndexFromPed(hit)},
							fas = 'fas fa-gavel'
						},
						{
							texto = 'Quitar licencia de conduccion',
							ctype = 'cevent',
							cname = 'police:client:SeizeDriverLicense',
							args = {NetworkGetPlayerIndexFromPed(hit)},
							fas = 'fas fa-id-badge'
						},
						{
							texto = 'Servicio Comunitario',
							ctype = 'cevent',
							cname = 'community:client:SetService',
							args = {NetworkGetPlayerIndexFromPed(hit)},
							fas = 'fas fa-broom'
						}, ]]
					}
				}
			end
		end,

		function(hit)
			if GetSelectedPedWeapon(PlayerPedId()) == `weapon_machete` then
				return {
					texto = "Utnij palec",
					ctype = "sevent",
					cname = "interaction:server:cortarDedo",
					args = {GetPlayerServerId(NetworkGetPlayerIndexFromPed(hit))},
					fas = 'fas fa-cut'
				}
			end
		end,

		function(hit)
			if not Entity(hit).state.cuffed and exports.inv:Search('count', 'ziptie') > 0 then
				return {
					texto = "Opaska kablowa",
					ctype = "cevent",
					fas = 'fas fa-hands-bound',
					onSelect = function(hit)
						TriggerServerEvent('interaction:server:RemoveItem', 'ziptie', 1)
						TriggerEvent("origen_police:client:cuffuncuff", GetPlayerServerId(NetworkGetPlayerIndexFromPed(hit)))
					end
				}
			end
		end,

		function(hit)
			
			if Entity(hit).state.cuffed then
				local hasAdvaLP = exports.inv:Search('count', 'advancedlockpick') > 0
				local hasNormLP = exports.inv:Search('count', 'lockpick') > 0
				if (hasAdvaLP or hasNormLP) then
					return {
						texto = "Rozwiąż",
						ctype = "cevent",
						cname = "interaction:client:tryUncuff",
						args = {GetPlayerServerId(NetworkGetPlayerIndexFromPed(hit)), hasAdvaLP and "easy" or "medium"},
						fas = 'fas fa-scissors'
					}
				end
			end
		end,
	},
	["vehicle"] = {

		function(veh) -- des/bloquear
			local veh = veh
			if not IsThisModelABike(GetVehiclePedIsIn(PlayerPedId(),false)) then
				local vehm = {
					texto = 'Pojazd',
					ctype = "cevent",
					cname = "veh-control:client:open",
					fas = 'fas fa-car-alt',
					args = {veh}
				}
				return vehm
			end
		end,

		function(veh,statedoors) 
			if PlayerData.job.name == "larrys" and PlayerData.job.onduty then
				if exports['inf-cardealer']:InArea() then
					if exports['inf-cardealer']:IsUsed(GetVehicleNumberPlateText(veh)) then
						return {
							texto = 'Oferta Pojazd',
							ctype = 'cevent',
							cname = 'inf-cardealer:client:OfferVehicle',
							args = {GetVehicleNumberPlateText(veh)}
						}
					else
						return {
							texto = 'Propozycja zakupu',
							ctype = 'cevent',
							cname = 'inf-cardealer:client:TryBuyVehicle',
							args = {GetVehicleNumberPlateText(veh)}
						}
					end
				end
			end
		end,

		function(veh,statedoors) -- des/bloquear
			if not statedoors then
				return  {
					texto ="Zamknij",
					fas = 'fas fa-lock',
					onSelect = function(hit)
						exports.carkeys:togglelocks(hit)
					end,
					canInteract = function (hit)
						local val = exports.carkeys:HasKeys(GetVehicleNumberPlateText(hit))
						return val
					end
				}
			else
				return  {
					texto ="Otwórz",
					fas = 'fas fa-lock-open',
					onSelect = function(hit)
						exports.carkeys:togglelocks(hit)
					end,
					canInteract = function (hit)
						local val = exports.carkeys:HasKeys(GetVehicleNumberPlateText(hit))
						return val
					end
				}
			end
		end,

		--[[ function(hit)
			if (PlayerData.job.name == "police" or PlayerData.job.name == "fbi") and PlayerData.job.onduty then
				return  {
					texto =(PlayerData.job.name == "police" and PlayerData.job.grade.level <= 14) and "Działania LSPD" or PlayerData.job.name == "fbi" and "Działania FBI" or "Działania BCSO",
					menu ={
						{
							texto = 'Incautar (deposito policial)',
							ctype = 'cevent',
							cname = 'police:client:ImpoundVehicle',
							args = {true,0,hit}
						},
						{
							texto = 'Enviar al deposito',
							menu = {
								{
									texto = 'Precio manual',
									ctype = 'cevent',
									cname = 'police:client:ImpoundVehicle',
									args = {false,"pago",hit}
								},
								{
									texto = 'Por $1000',
									ctype = 'cevent',
									cname = 'police:client:ImpoundVehicle',
									args = {false,0,hit}
								},
							}
							
						},
					}
				}
			end
		end, ]]

		function(veh) -- sacar herido
			local Herido = false
			for i = -1, GetVehicleMaxNumberOfPassengers(veh) do
				if not IsVehicleSeatFree(veh, i) then
					local ped = GetPedInVehicleSeat(veh,i)
					if ped ~= 0 then
						if Entity(ped).state.cuffed or IsEntityPlayingAnim(ped, "veh@low@front_ps@idle_duck", "sit", 3) or IsEntityPlayingAnim(ped, "mp_arrest_paired", "crook_p2_back_right", 3) or IsEntityPlayingAnim(ped, "mp_arresting", "idle", 3) then
							Herido = NetworkGetPlayerIndexFromPed(ped)
						end
					end
				end
			end
			if Herido then
				return {
					texto = 'Wyciągnij z pojazdu',
					ctype = 'cevent',
					cname = 'police:client:SetPlayerOutVehicle',
					args = {Herido},
					fas = 'fas fa-hands-helping'
				}
			end
		end,

		function(veh,statedoors) -- meter al vehiculo cargando
			local carg = exports["interaction"]:IsCargando()
			if carg then
				return  {
					texto = 'Włóż do pojazdu',
					ctype = 'cevent',
					cname = 'police:client:PutPlayerInVehicle',
					args = {carg,veh},
					fas = 'fas fa-car-alt'
				}
			else
				local player, distance = GetClosestPlayer()
				if player ~= -1 and distance < 1.5 then
					local ped = GetPlayerPed(player)
					if IsEntityAttachedToEntity(ped,PlayerPedId()) or Entity(ped).state.cuffed then
						return  {
							texto = 'Włóż do pojazdu',
							ctype = 'cevent',
							cname = 'police:client:PutPlayerInVehicle',
							args = {GetPlayerServerId(player),veh},
							fas = 'fas fa-car-alt'
						}
					end
				end
			end
		end,

		function(veh)
			local roll = GetEntityRoll(veh)
			if (roll > 75.0 or roll < -75.0) and GetEntitySpeed(veh) < 2.0 then
				return {
					texto = 'Obróć pojazd',
					ctype = 'cevent',
					cname = 'interaction:flipVehicle',
					args = {veh},
					fas = 'fas fa-arrow-up'
				}
			end
		end,

		function(veh)
			if SelectedWeaponIsAllowed() and not IsPedInAnyVehicle(PlayerPedId()) then
				return {
					texto = 'Przebij opone',
					ctype = 'cevent',
					cname = 'interaction:client:pincharRueda',
					args = {},
					fas = 'fas fa-cog'
				}
			end
		end,

		function()
			if PlayerData.job.name == "tow" then
				return  {
					texto ="Działania Holownik",
					menu ={
						{
							texto = 'Podnoszenie/opuszczanie pojazdu',
							ctype = 'cevent',
							cname = 'betratow:client:TowVehicle',
							args = {}
						},						
					}
				}
			end
		end,

		function()
			if PlayerData.job.name == "mechanic" and PlayerData.job.onduty then
				return  {
					texto ="Działania Mechanik",
					menu ={
						{
							texto ="Naprawa",
							ctype ="cevent",
							cname ="vehiclefailure:client:RepairVehicle",
							args = {veh,true},
							fas = 'fas fa-toolbox'
						},
						{
							texto ="Czystość",
							ctype ="cevent",
							cname ="vehiclefailure:client:CleanVehicle",
							args = {veh},
							fas = 'fas fa-hand-sparkles'
						},	
						{
							texto = 'Przejęcie (magazyn policyjny)',
							ctype = 'cevent',
							cname = 'police:client:ImpoundVehicle',
							args = {true,0,hit}
						},
						{
							texto = 'Wyślij do magazynu',
							menu = {
								{
									texto = 'Cena ręczna',
									ctype = 'cevent',
									cname = 'police:client:ImpoundVehicle',
									args = {false,"pago",hit}
								},
								{
									texto = 'Za $1000',
									ctype = 'cevent',
									cname = 'police:client:ImpoundVehicle',
									args = {false,0,hit}
								},
							}
							
						},					
					}
				}
			end
		end,
		
		function(veh)
			if PlayerData.job.name == "fire" and PlayerData.job.onduty then
				for _,v in pairs(Config.HoseVehicles) do
					if IsVehicleModel(veh, GetHashKey(v)) then
						return {
							texto = 'Podnieś/odłóż wąż strażacki',
							ctype = 'sevent',
							cname = 'interaction:server:fireHose', 
							args = {},
							fas = 'fa-solid fa-hose'
						}						
					end
				end
				--[[ for k,v in pairs(Config.PumpVehicles) do
					if IsVehicleModel(veh, GetHashKey(k)) then
						menu[#menu+1] = {
							texto = 'Toma de agua',
							ctype = 'cevent',
							cname = 'fire:client:toggleExtras',
							args = {veh, v},
							fas = 'fa-solid fa-fire-hydrant'
						}
					end
				end ]]
				--[[ for k,v in pairs(Config.LadderVehicles) do
					if IsVehicleModel(veh, GetHashKey(k)) then
						menu[#menu+1] = {
							texto = 'Estabilizadores y Escalera',
							ctype = 'cevent',
							cname = 'fire:client:toggleExtras',
							args = {veh, v},
							fas = 'fa-solid fa-water-ladder'
						}
					end
				end ]]
			end
		end,

		function(veh,statedoors) -- cargando ply
			if not statedoors and PlayerData.metadata["cargando"] and not (GetVehicleNumberOfPassengers(veh) ~= 0 or IsVehicleSeatFree(veh, -1) == false)  then
				return {
						texto = 'Wyciągnij z pojazdu',
						ctype ="cevent",
						cname = 'police:client:SetPlayerOutVehicle',
						args = {veh},
						fas = 'fas fa-hands-helping'
					}
			end
		end,

		-- function(veh,statedoors,cantdoors) -- entrar
		-- 	if not statedoors and not PlayerData.metadata["cargando"] then
		-- 		local puertas = {
		-- 			{
		-- 				texto ="Conductor",
		-- 				ctype ="cevent",
		-- 				cname ="interaction:client:ChangeSeat",
		-- 				args = {veh,-1,true},
		-- 				fas = 'fas fa-sign-in-alt'
		-- 			},
		-- 			{
		-- 				texto ="Acompañante",
		-- 				ctype ="cevent",
		-- 				cname ="interaction:client:ChangeSeat",
		-- 				args = {veh,0,true},
		-- 				fas = 'fas fa-sign-in-alt'
		-- 			},
		-- 			{
		-- 				texto ="Maletero",
		-- 				ctype ="cevent",
		-- 				cname ="inf-trunk:client:GetIn",
		-- 				args = {false,veh},
		-- 				fas = 'fas fa-sign-in-alt'
		-- 			},
		-- 			{
		-- 				texto ="Atras Izquierda",
		-- 				ctype ="cevent",
		-- 				cname ="interaction:client:ChangeSeat",
		-- 				args = {veh,1,true},
		-- 				fas = 'fas fa-sign-in-alt'
		-- 			},
		-- 			{
		-- 				texto ="Atras Derecha",
		-- 				ctype ="cevent",
		-- 				cname ="interaction:client:ChangeSeat",
		-- 				args = {veh,2,true},
		-- 				fas = 'fas fa-sign-in-alt'
		-- 			},
		-- 		}
		-- 		local tab = {}
		-- 		for i=1, (cantdoors - 1) do
		-- 			tab[#tab+1] = puertas[i]
		-- 		end
		-- 		return {
		-- 			texto = "Entrar",
		-- 			menu = tab
		-- 		}
		-- 	end
		-- end,

		-- function(veh,statedoors,cantdoors) -- puertas
		-- 	if not statedoors and not PlayerData.metadata["cargando"] then
		-- 		local dop = function(id)
		-- 			return GetVehicleDoorAngleRatio(veh, id) > 0.0
		-- 		end
		-- 		local entrarp = {
		-- 			{
		-- 				texto = (dop(4) and "Cerrar " or "Abrir ") .. "Capó",
		-- 				ctype = "cevent",
		-- 				cname = "interaction:client:openDoor",
		-- 				args = {veh,4},
		-- 				fas = 'fas fa-lock-open'
		-- 				--noclose = true,
		-- 			},
		-- 			{
		-- 				texto = (dop(0) and "Cerrar " or "Abrir ") .. "Conductor",
		-- 				ctype = "cevent",
		-- 				cname = "interaction:client:openDoor",
		-- 				args = {veh,0},
		-- 				fas = 'fas fa-lock-open'
		-- 				--noclose = true,
		-- 			},
		-- 			{
		-- 				texto = (dop(1) and "Cerrar " or "Abrir ") .. "Acompañante",
		-- 				ctype = "cevent",
		-- 				cname = "interaction:client:openDoor",
		-- 				args = {veh,1},
		-- 				fas = 'fas fa-lock-open'
		-- 				--noclose = true,
		-- 			},
		-- 			{
		-- 				texto = (dop(5) and "Cerrar " or "Abrir ") .. "Maletero",
		-- 				ctype = "cevent",
		-- 				cname = "interaction:client:openDoor",
		-- 				args = {veh,5},
		-- 				fas = 'fas fa-lock-open'
		-- 				--noclose = true,
		-- 			},
		-- 			{
		-- 				texto = (dop(2) and "Cerrar " or "Abrir ") .. "Trasera Izquierda",
		-- 				ctype = "cevent",
		-- 				cname = "interaction:client:openDoor",
		-- 				args = {veh,2},
		-- 				fas = 'fas fa-lock-open'
		-- 				--noclose = true,
		-- 			},
		-- 			{
		-- 				texto = (dop(3) and "Cerrar " or "Abrir ") .. "Trasera Derecha",
		-- 				ctype = "cevent",
		-- 				cname = "interaction:client:openDoor",
		-- 				args = {veh,3},
		-- 				fas = 'fas fa-lock-open'
		-- 				--noclose = true,
		-- 			},
		-- 		}
				
		-- 		local tab = {}
		-- 		for i=1, cantdoors do
		-- 			tab[#tab+1] = entrarp[i]
		-- 		end
		-- 		return {
		-- 			texto = "Puertas",
		-- 			menu = tab
		-- 		}
		-- 	end
		-- end,
	},

	---- PEDS ----
	["ped"] = {

		
	},

	["obj"] = {
		
		[542291840] = {
			function(hit) -- control tv
				return CreateMenuControlTV(hit)
			end,
		},
		
		--[[ [-874338148] = { -- pinchos
			function(hit) 
				if (PlayerData.job.name == "police" or PlayerData.job.name == "fbi") then
					return {
						texto = "Recoger",
						ctype = "cevent",
						cname = "police:spikesup",
						args = {hit},
					}
				end
			end,
		}, ]]

		[1186047406] = {
			function(hit)
				return {
					texto = "Obserwacja przez teleskop",
					ctype = "cevent",
					cname = "binoculars:Toggle",
					args = {},
					fas = "fas fa-binoculars"
				}
			end,
		}
	},

	["prop"] = {
		function(hit)
			return {
				texto = "Usuń prop",
				ctype = "cevent",
				cname = "admin:removeprop",
				args = {hit},
				fas = 'fa-solid fa-trash'
			}
		end,
	},
}


---------------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------------
---------------------------------------------------------------------------------------------------------------------------------------------------------

HouseObjMenu = function()
    return {
        function(hit) -- cargando ply
            return --exports["propiedades"]:HouseObjMenu(hit)
        end,
    }
end

PlantMenu = function()
    return {
        function(hit) -- cargando ply
            return --exports["plantas"]:PlantMenu(hit)
        end,
    }
end

AtmMenu = function()
    return {
        function()
            return {
                texto = "Wprowadź kartę",
                ctype = "cevent",
                cname = "banking2:client:openBanking",
                args = {},
                fas = "fas fa-piggy-bank"
            }
        end,
    }
end

 VendingMenu= function(hit)
    return {
        function(hit) 
            local model = GetEntityModel(hit)
            if model == -654402915 or model == -1034034125 then
                machinetype = 'food'
                text = "Kup przekąski"
            elseif model == 690372739 then
                machinetype = 'coffee'
                text = "Kup kawę"
            elseif model == 858993389 then
                machinetype = 'fruta'
                text = "Kup owoce"
            else
                machinetype = 'drinks'
                text = "Kup drinka"
            end
            return {
				texto = text,
				ctype = "cevent",
				cname = "inventory:client:OpenVending",
				args = {machinetype}
			}
        end,
    }
end

SillaMenu = function(model)
    return {
        function(hit) 
            if not sentado then
                return {
					texto = 'Usiądź',
					ctype = "cevent",
					cname = "interaction:client:Sentarse",
					args = {hit,model,Config.Sitable[model]}
				}
            elseif sentado and currentSitObj then
                return {
					texto = "Wstań",
					ctype = "cevent",
					cname = "interaction:client:levantarse",
					args = {}
				}
            end
        end,
    }
end

ArcadeMenu = function(v)
    return {
        function(hit) 
            local juegos = {}
            for c,v in pairs(Config['RetroMachine']) do
                juegos[#juegos+1] = {
                    texto = v.name,
                    ctype = "cevent",
                    cname = "arcades:server:Play",
                    args = {hit,v.link}
                }
            end
            return {
				texto = 'Gry',
				menu = juegos
			}
        end,
    }
end

ExerciseMenu = function()
    return {
        function(hit) 
            return {
                texto = "Ćwiczenie",
                ctype = "cevent",
                cname = "inf-gym:client:ejercicio",
                args = {hit,GetEntityModel(hit)},
            }
        end,
    }
end

ItemMenu = function(k)
    local menu = {}
	for c,v in pairs (Config['ItemObjects'][k]) do
		local item = v.item:gsub("^%l", string.upper)
		menu[#menu+1] = {
			texto = "Kup " .. item,
			ctype = "sevent",
			cname = "interaction:server:BuyItem",
			args = {item, v.price}, 
		}
	end
	return menu
end

Wait(1000)
--[[ exports['interaction']:addModel({`physics_hat`,`physics_hat2`,`physics_glasses`}, {
    menu = {
        {
            texto = "Usar",
            fas = "fa-solid fa-hand",
			args = {},
            onSelect = function (hit)
				
				local item = NetworkGetNetworkIdFromEntity(hit)
                TriggerServerEvent("interaction:test",item)
            end
        }
    }
}) ]]

-- mxc_bank_prop_fleecashutter

exports.interaction:addModel("mxc_bank_prop_fleecashutter", {
    menu = {
        {
            texto = 'Otwarcie rolety',
            canInteract = function()
                local id = exports["utility_bank"]:GetCurrentBank()
                if id ~= nil and PlayerData.job.type == "leo" and PlayerData.job.onduty then
					return true
				end
            end,
			onSelect = function (hit)
				local id = exports["utility_bank"]:GetCurrentBank()
                if id ~= nil then
					TriggerServerEvent("utility_bank:OpenShutters",id)
				end
			end,
        }
    }
})