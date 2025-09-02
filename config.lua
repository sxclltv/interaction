Keys = {
    ["ESC"] = 322, ["F1"] = 288, ["F2"] = 289, ["F3"] = 170, ["F5"] = 166, ["F6"] = 167, ["F7"] = 168, ["F8"] = 169, ["F9"] = 56, ["F10"] = 57,
    ["~"] = 243, ["1"] = 157, ["2"] = 158, ["3"] = 160, ["4"] = 164, ["5"] = 165, ["6"] = 159, ["7"] = 161, ["8"] = 162, ["9"] = 163, ["-"] = 84, ["="] = 83, ["BACKSPACE"] = 177,
    ["TAB"] = 37, ["Q"] = 44, ["W"] = 32, ["E"] = 38, ["R"] = 45, ["T"] = 245, ["Y"] = 246, ["U"] = 303, ["P"] = 199, ["["] = 39, ["]"] = 40, ["ENTER"] = 18,
    ["CAPS"] = 137, ["A"] = 34, ["S"] = 8, ["D"] = 9, ["F"] = 23, ["G"] = 47, ["H"] = 74, ["K"] = 311, ["L"] = 182,
    ["LEFTSHIFT"] = 21, ["Z"] = 20, ["X"] = 73, ["C"] = 26, ["V"] = 0, ["B"] = 29, ["N"] = 249, ["M"] = 244, [","] = 82, ["."] = 81,
    ["LEFTCTRL"] = 36, ["LEFTALT"] = 19, ["SPACE"] = 22, ["RIGHTCTRL"] = 70,
    ["HOME"] = 213, ["PAGEUP"] = 10, ["PAGEDOWN"] = 11, ["DELETE"] = 178,
    ["LEFT"] = 174, ["RIGHT"] = 175, ["TOP"] = 27, ["DOWN"] = 173,
}

Config = {}

Config.IgnoreMe = false
Config.MaxDistance = 50

Config.TrunkClasses = {
    [0]  = { allowed = true, x = 0.0, y = -1.5, z = 0.0 }, --Coupes  
    [1]  = { allowed = true, x = 0.0, y = -2.0, z = 0.0 }, --Sedans  
    [2]  = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --SUVs  
    [3]  = { allowed = true, x = 0.0, y = -1.5, z = 0.0 }, --Coupes  
    [4]  = { allowed = true, x = 0.0, y = -2.0, z = 0.0 }, --Muscle  
    [5]  = { allowed = true, x = 0.0, y = -2.0, z = 0.0 }, --Sports Classics  
    [6]  = { allowed = true, x = 0.0, y = -2.0, z = 0.0 }, --Sports  
    [7]  = { allowed = true, x = 0.0, y = -2.0, z = 0.0 }, --Super  
    [8]  = { allowed = false, x = 0.0, y = -1.0, z = 0.25 }, --Motorcycles  
    [9]  = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Off-road  
    [10] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Industrial  
    [11] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Utility  
    [12] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Vans  
    [13] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Cycles  
    [14] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Boats  
    [15] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Helicopters  
    [16] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Planes  
    [17] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Service  
    [18] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Emergency  
    [19] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Military  
    [20] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Commercial  
    [21] = { allowed = true, x = 0.0, y = -1.0, z = 0.25 }, --Trains  
}

Config["VendingObjects"] = {
    "v_68_broeknvend",
    "prop_vend_soda_01",
    "prop_vend_soda_02",
    "prop_vend_fridge01",

    "prop_vend_water_01",
    "ch_chint02_watercooler",
    "prop_watercooler",
    "prop_watercooler_dark",

    "prop_vend_snak_01",
    "prop_vend_snak_01_tu",

    "prop_vend_coffe_01",

    "p_ld_coffee_vend_01",

    "prop_fruitstand_b",
}

Config['pelotas'] = {
    "prop_beachball_01",
    "prop_beachball_02",
    "prop_beach_volball01",
    "prop_beach_volball02", 
    "prop_bskball_01",
    "p_ld_soc_ball_01"
}

Config['ItemObjects'] = {
    --[[ ["prop_vend_fags_01"] = {
        {
            item = "preservativos",
            price = 10,
        },
        {
            item = "emergencia",
            price = 10,
        },
        {
            item = "anticonceptivas",
            price = 10,
        },
    }, ]]
}

Config['Arcades'] = {
    "ch_prop_arcade_degenatron_01a",
    "ch_prop_arcade_monkey_01a",
    "ch_prop_arcade_penetrator_01a",
    "ch_prop_arcade_invade_01a",
    "ch_prop_arcade_space_01a",
    "ch_prop_arcade_street_01a",
    "ch_prop_arcade_street_01a_off",
    "ch_prop_arcade_street_01b",
    "ch_prop_arcade_street_01b_off",
    "ch_prop_arcade_street_01c",
    "ch_prop_arcade_street_01c_off",
    "ch_prop_arcade_street_01d",
    "ch_prop_arcade_street_01d_off",
    "ch_prop_arcade_wizard_01a",
    "sum_prop_arcade_qub3d_01a",
}

Config['RetroMachine'] = {
    {
        name = "Betrayal",
        link = "https://betrayal.io/",
    },
    {
        name = 'Pinturillo 2',
        link = 'https://www.pinturillo2.com/',
    },
    {
        name = '2024',
        link = 'https://play2048.co/',
    },
    {
        name = 'Higher or Lower',
        link = 'https://www.higherlowergame.com/',
    },
    {
        name = 'Paper.io',
        link = 'https://paper-io.com/',
    },
    {
        name = "Pacman",
        link = "https://xogos.robinko.eu/PACMAN/",
    },
    {
        name = "Tetris",
        link = "https://xogos.robinko.eu/TETRIS/",
    },
    {
        name = "Ping Pong",
        link = "https://xogos.robinko.eu/PONG/",
    },
    -- {
    --     name = "DOOM",
    --     link = string.format("nui://rcore_arcade/html/msdos.html?url=%s&params=%s", "https://www.retrogames.cz/dos/zip/Doom.zip", "./DOOM.EXE"),
    -- },
    -- {
    --     name = "Duke Nukem 3D",
    --     link = string.format("nui://rcore_arcade/html/msdos.html?url=%s&params=%s", "https://www.retrogames.cz/dos/zip/duke3d.zip", "./DUKE3D.EXE"),
    -- },
    -- {
    --     name = "Wolfenstein 3D",
    --     link = string.format("nui://rcore_arcade/html/msdos.html?url=%s&params=%s", "https://www.retrogames.cz/dos/zip/Wolfenstein3D.zip", "./WOLF3D.EXE"),
    -- },
    {
        name = "Slide a Lama",
        link = "https://lama.robinko.eu/fullscreen.html",
    },
    {
        name = "Uno",
        link = "https://duowfriends.eu/",
    },
    {
        name = "Ants",
        link = "https://ants.robinko.eu/fullscreen.html",
    },
    {
        name = "FlappyParrot",
        link = "https://xogos.robinko.eu/FlappyParrot/",
    },
    {
        name = "Zoopaloola",
        link = "https://zoopaloola.robinko.eu/Embed/fullscreen.html"
    }
}

Config['URL'] = 'https://www.youtube.com/embed/%s?autoplay=1&controls=1&disablekb=1&fs=0&rel=0&showinfo=0&iv_load_policy=3&start=%s'
--Config['URL'] = 'https://www.youtube.com/watch?v=%s&t=%s' -- use this if you want to be able to play copyrighted stuff. please note that ads will pop up every now and again, and full screen doesn't work
Config['API'] = {
    ['URL'] = 'https://www.googleapis.com/youtube/v3/videos?id=%s&part=contentDetails&key=%s',
    ['Key'] = 'AIzaSyCgA3i6-I_Y2WLiqQ4Kgxez4dwauHje_gM'
}
Config['DurationCheck'] = false

Config['Objects'] = {
    {
        ['Object'] = 'prop_tv_flat_01',
        ['Scale'] = 0.057,
        ['Offset'] = vec3(-1.05, -0.055, 1.06),
        ['Distance'] = 7.5,
    },  
    {
        ['Object'] = 'prop_tv_flat_michael',
        ['Scale'] = 0.0392,
        ['Offset'] = vec3(-0.72, -0.055, 0.45),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'prop_trev_tv_01',
        ['Scale'] = 0.0135,
        ['Offset'] = vec3(-0.245, -0.01, 0.278),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'prop_tv_flat_03b',
        ['Scale'] = 0.0181,
        ['Offset'] = vec3(-0.326, -0.062, 0.21),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'prop_tv_flat_03',
        ['Scale'] = 0.018,
        ['Offset'] = vec3(-0.326, -0.01, 0.407),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'prop_tv_flat_02b',
        ['Scale'] = 0.0295,
        ['Offset'] = vec3(-0.54, -0.014, 0.55),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'prop_tv_flat_02',
        ['Scale'] = 0.0295,
        ['Offset'] = vec3(-0.54, -0.014, 0.55),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'xm_prop_x17_tv_flat_02',
        ['Scale'] = 0.057,
        ['Offset'] = vec3(-1.05, -0.055, 1.06),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'xm_prop_x17_tv_flat_01',
        ['Scale'] = 0.040,
        ['Offset'] = vec3(-0.69, -0.050, 0.98),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'apa_mp_h_str_avunitm_03',
        ['Scale'] = 0.057,
        ['Offset'] = vec3(-1.05, -0.295, 2.12),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'apa_mp_h_str_avunits_01',
        ['Scale'] = 0.057,
        ['Offset'] = vec3(-1.05, -0.295, 2.12),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'apa_mp_h_str_avunits_04',
        ['Scale'] = 0.057,
        ['Offset'] = vec3(-1.00, -0.33, 2.005),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'ex_prop_ex_tv_flat_01',
        ['Scale'] = 0.057,
        ['Offset'] = vec3(-1.05, -0.055, 1.06),
        ['Distance'] = 7.5,
    }, 
    {
        ['Object'] = 'ex_prop_monitor_01_ex',
        ['Scale'] = 0.0213,
        ['Offset'] = vec3(-0.388, -0.00, 0.56),
        ['Rot'] = vec3(-5.0, 180.0, 260.0),
        ['Distance'] = 7.5,
    },
    {
        ['Object'] = 'v_ilev_mm_scre_off',
        ['Scale'] = 0.086,
        ['Offset'] = vec3(-1.57, 0.02, -0.09),
        ['Distance'] = 7.5,
    }, 
    {
        ['Object'] = 'v_ilev_cin_screen',
        ['Scale'] = 1.5,
        ['Offset'] = vec3(-1.57, -1.02, -0.09),
        ['Distance'] = 40.5,
    }, 

}

Config.HoseVehicles = {
    'firetruk2',
    'fdl300',
    'mtlusar1',
    'TCFiretruck',
    'mmladder',
    'slrr',
    'firerescue2',
    "emsswift",
    "safdsupervolito",
}

Config.PumpVehicles = {
    ["pengine"] = {
        disable = {},
        enable = {11},
    },
    ["prescue"] = {
        disable = {1},
        enable = {8, 10},
    },
    ["pladder"] = {
        disable = {},
        enable = {11},
    },
}

Config.LadderVehicles = {
    ["pladder"] = {
        disable = {3, 8},
        enable = {4, 12},
    },
}

Config.Interactables = {
	'prop_bar_stool_01',"ba_prop_int_edgy_stool","ba_prop_int_glam_stool","v_res_d_highchair","v_res_fh_barcchair","v_res_fh_singleseat","v_res_fa_chair01","v_res_fa_chair02","v_res_fh_easychair","v_res_tre_chair","v_ret_chair_white","v_ret_chair","v_res_fh_dineeamesa","v_res_fh_dineeamesb","v_res_fh_dineeamesc","v_res_j_dinechair","v_res_mbchair","v_res_m_dinechair","v_res_trev_framechair","v_res_fh_kitnstool","v_res_j_stool","v_res_tre_stool","v_res_tre_stool_scuz","v_ret_ta_stool","v_res_tre_stool_leather","xm_prop_x17_corp_offchair","imp_prop_impexp_offchair_01a","prop_bench_01b","prop_bench_01c","prop_bench_02","prop_bench_03","prop_bench_04","prop_bench_05","prop_bench_06","prop_bench_05","prop_bench_08","prop_bench_09","prop_bench_10","prop_bench_11","prop_fib_3b_bench","prop_ld_bench01","prop_wait_bench_01","hei_prop_heist_off_chair","hei_prop_hei_skid_chair","prop_chair_01a","prop_chair_01b","prop_chair_02","prop_chair_03","prop_chair_04a","prop_chair_04b","prop_chair_05","prop_chair_06","prop_chair_05","prop_chair_08","prop_chair_09","prop_chair_10","prop_chateau_chair_01","prop_clown_chair","prop_cs_office_chair","prop_direct_chair_01","prop_direct_chair_02","prop_gc_chair02","prop_off_chair_01","prop_off_chair_03","prop_off_chair_04","prop_off_chair_04b","prop_off_chair_04_s","prop_off_chair_05","prop_old_deck_chair","prop_old_wood_chair","prop_rock_chair_01","prop_skid_chair_01","prop_skid_chair_02","prop_skid_chair_03","prop_sol_chair","prop_wheelchair_01","prop_wheelchair_01_s","p_armchair_01_s","p_clb_officechair_s","p_dinechair_01_s","p_ilev_p_easychair_s","p_soloffchair_s","p_yacht_chair_01_s","v_club_officechair","v_corp_bk_chair3","v_corp_cd_chair","v_corp_offchair","v_ilev_chair02_ped","v_ilev_hd_chair","v_ilev_p_easychair","v_ret_gc_chair03","prop_ld_farm_chair01","prop_table_04_chr","prop_table_05_chr","prop_table_06_chr","v_ilev_leath_chr","prop_table_01_chr_a","prop_table_01_chr_b","prop_table_02_chr","prop_table_03b_chr","prop_table_03_chr","v_ilev_fh_dineeamesa","v_ilev_fh_kitchenstool","v_ilev_tort_stool","v_ilev_fh_kitchenstool","v_ilev_fh_kitchenstool","v_ilev_fh_kitchenstool","v_ilev_fh_kitchenstool","hei_prop_yah_seat_01","hei_prop_yah_seat_02","hei_prop_yah_seat_03","prop_waiting_seat_01","prop_yacht_seat_01","prop_yacht_seat_02","prop_yacht_seat_03","prop_hobo_seat_01","prop_rub_couch01","miss_rub_couch_01","prop_ld_farm_couch01","prop_ld_farm_couch02","prop_rub_couch02","prop_rub_couch03","prop_rub_couch04","p_lev_sofa_s","p_res_sofa_l_s","p_v_med_p_sofa_s","p_yacht_sofa_01_s","v_ilev_m_sofa","v_res_tre_sofa_s","v_tre_sofa_mess_a_s","v_tre_sofa_mess_b_s","v_tre_sofa_mess_c_s","prop_roller_car_01","prop_roller_car_02","prop_stool_01","bkr_prop_clubhouse_chair_03","v_res_jarmchair","v_res_m_armchair","v_med_p_easychair","v_res_study_chair","v_res_tre_officechair","v_med_p_deskchair","prop_cs_office_chair","v_med_whickerchair1",'ex_prop_offchair_exec_01',"prop_direct_chair_01",'prop_direct_chair_01','xm_prop_x17_avengerchair_02','ex_prop_offchair_exec_04','v_corp_lazychair','ex_prop_offchair_exec_03','bkr_prop_biker_boardchair01','v_club_officechair','v_corp_offchair','ba_prop_battle_club_chair_01'
}

Config.Sitable = {
	--Only verticalOffset works right now!	
	--all scenarios: pastebin.com/6mrYTdQv
    prop_bar_stool_01          = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.7, yOffset = 0.15, xOffset = 0.0},

    --- casas
    prop_direct_chair_01        = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.1, yOffset = 0.05, xOffset = -0.0},
    prop_skid_chair_03          = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.0, yOffset = 0.0, xOffset = 0.0},
    xm_prop_x17_avengerchair_02 = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset =  0.1, yOffset = 0.0, xOffset = 0.0},
    ex_prop_offchair_exec_04    = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset =  0.1, yOffset = -0.1, xOffset = 0.0},
    v_corp_lazychair            = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    ex_prop_offchair_exec_03    = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset =  0.1, yOffset = 0.0, xOffset = 0.0},
    bkr_prop_biker_boardchair01 = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset =  0.1, yOffset = 0.0, xOffset = 0.0},
    v_res_d_highchair           = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.1, yOffset = 0.0, xOffset = 0.0},
    v_res_fh_barcchair          = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_res_fh_singleseat         = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.0, yOffset = -0.2, xOffset = 0.0},
    v_res_fa_chair01            = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.25, yOffset = 0.0, xOffset = 0.0},
    v_res_fa_chair02            = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.42, yOffset = 0.0, xOffset = 0.0},
    v_res_fh_easychair          = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.45, yOffset = 0.0, xOffset = 0.0},
    v_res_study_chair           = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.45, yOffset = 0.0, xOffset = 0.0},
    v_res_tre_chair             = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.0, yOffset = 0.0, xOffset = 0.0},
    v_ret_chair_white           = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_ret_chair                 = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_res_fh_dineeamesa         = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_res_fh_dineeamesb         = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_res_fh_dineeamesc         = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_res_j_dinechair           = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_res_mbchair               = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_res_m_dinechair           = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.45, yOffset = 0.0, xOffset = 0.0},
    v_res_trev_framechair       = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.45, yOffset = 0.0, xOffset = 0.0},
    v_res_fh_kitnstool          = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.8, yOffset = 0.16, xOffset = 0.0},
    v_res_j_stool               = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.4, yOffset = 0.0, xOffset = 0.0},
    v_res_tre_stool             = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.0, yOffset = 0.16, xOffset = 0.0},
    v_res_tre_stool_scuz        = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.0, yOffset = 0.16, xOffset = 0.0},
    v_ret_ta_stool              = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.16, xOffset = 0.0},
    v_res_tre_stool_leather     = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.0, yOffset = 0.1, xOffset = 0.0},
    v_res_jarmchair             = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_res_m_armchair            = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.47, yOffset = -0.1, xOffset = 0.0},
    v_med_p_easychair           = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.4, yOffset = 0.0, xOffset = 0.0},
    v_res_study_chai            = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_res_tre_officechair       = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.0, yOffset = 0.0, xOffset = 0.0},
    v_med_p_deskchair           = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    v_med_whickerchair1         = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.0, yOffset = 0.0, xOffset = 0.0},
    prop_direct_chair_02        = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.1, yOffset = 0.1, xOffset = 0.0},
    prop_yacht_seat_01          = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    prop_yacht_seat_03          = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.6, yOffset = 0.0, xOffset = 0.0},

	-- BENCH
	prop_bench_01a 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_01b 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_01c 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_02 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_03 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_04 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_05 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_06 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_08 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_09 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_10 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_bench_11 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_fib_3b_bench 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_ld_bench01 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_wait_bench_01 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},

	-- CHAIR
	hei_prop_heist_off_chair 	= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	hei_prop_hei_skid_chair 	= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chair_01a 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chair_01b 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chair_02 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chair_03 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chair_04a 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chair_04b 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chair_05 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chair_06 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.4, yOffset = 0.0, xOffset = 0.0},
	prop_chair_08 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chair_09 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chair_10 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_chateau_chair_01 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_clown_chair 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_gc_chair02 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_off_chair_01 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_off_chair_03 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_off_chair_04 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_off_chair_04b 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_off_chair_04_s 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_off_chair_05 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_old_deck_chair 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_old_wood_chair 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_rock_chair_01 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_skid_chair_01 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_skid_chair_02 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.02, yOffset = 0.1, xOffset = 0.0},
	prop_sol_chair 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_wheelchair_01 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_wheelchair_01_s 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	p_armchair_01_s 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	p_clb_officechair_s 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	p_dinechair_01_s 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	p_ilev_p_easychair_s 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	p_soloffchair_s 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	p_yacht_chair_01_s 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_club_officechair 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_corp_bk_chair3 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_corp_cd_chair 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.45, yOffset = 0.0, xOffset = 0.0},
	v_corp_offchair 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_ilev_chair02_ped 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_ilev_hd_chair 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_ilev_p_easychair 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_ret_gc_chair03 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_ld_farm_chair01 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_table_04_chr 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.55, yOffset = -0.05, xOffset = 0.0},
	prop_table_05_chr 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_table_06_chr 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_table_01_chr_a 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = 0.1, yOffset = 0.0, xOffset = 0.0},
	prop_table_01_chr_b 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_table_02_chr 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_table_03b_chr 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_table_03_chr 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_ilev_fh_dineeamesa 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    xm_prop_x17_corp_offchair   = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset =  0.05, yOffset = 0.0, xOffset = 0.0},
    ex_prop_offchair_exec_01    = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset =  0.1, yOffset = 0.0, xOffset = 0.0},
	v_ilev_fh_kitchenstool 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_ilev_tort_stool 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_stool_01 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    

	-- SEAT
	hei_prop_yah_seat_01 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	hei_prop_yah_seat_02 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	hei_prop_yah_seat_03 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_waiting_seat_01 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_yacht_seat_02 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_hobo_seat_01 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.65, yOffset = 0.0, xOffset = 0.0},

	-- COUCH
	prop_rub_couch01 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	miss_rub_couch_01 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_ld_farm_couch01 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_ld_farm_couch02 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_rub_couch02 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_rub_couch03 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_rub_couch04 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    imp_prop_impexp_offchair_01a= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = 0.1, yOffset = 0.0, xOffset = 0.0},

	-- SOFA
	p_lev_sofa_s 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	p_res_sofa_l_s 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	p_v_med_p_sofa_s 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	p_yacht_sofa_01_s 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_ilev_m_sofa 				= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_res_tre_sofa_s 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_tre_sofa_mess_a_s 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_tre_sofa_mess_b_s 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	v_tre_sofa_mess_c_s 		= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},

	-- MISC
	prop_roller_car_01 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	prop_roller_car_02 			= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
	bkr_prop_clubhouse_chair_03 = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.5, yOffset = 0.0, xOffset = 0.0},
    ba_prop_int_glam_stool      = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.7, yOffset = 0.0, xOffset = 0.0},
    ba_prop_int_edgy_stool      = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.7, yOffset = 0.0, xOffset = -0.2, hOffset = true},

    -- MISSION ROW
    v_ilev_leath_chr            = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.45, yOffset = 0.0, xOffset = 0.0},
    prop_cs_office_chair        = { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = -0.45, yOffset = 0.0, xOffset = 0.0},
    ba_prop_battle_club_chair_01= { scenario = 'PROP_HUMAN_SEAT_BENCH', verticalOffset = 0.20, yOffset = 0.0, xOffset = 0.0},
}

------------------------------------------------------------------------------------------------
--------------------------------------------SCENES----------------------------------------------
------------------------------------------------------------------------------------------------

function SceneTarget()
    local camCoords = GetPedBoneCoords(PlayerPedId(), 37193, 0.0, 0.0, 0.0)    
    local farCoords = camCoords + GetCoordsFromCam()
    local RayHandle = StartExpensiveSynchronousShapeTestLosProbe(camCoords, farCoords, -1, PlayerPedId(), 4)
    local _, hit, endcoords, surfaceNormal, entityHit = GetShapeTestResult(RayHandle)
    if #(camCoords - endcoords) > 10.0 then return end
    if endcoords[1] == 0.0 then return end
    return endcoords
end

function GetCoordsFromCam()
    local coord = GetGameplayCamCoord()
    local rot = GetGameplayCamRot(2)
    local tZ = rot.z * 0.0174532924
    local tX = rot.x * 0.0174532924
    local num = 0.0 + math.abs(math.cos(tX))
    return vector3(0.0 + math.sin(tZ) * num * -1, 0.0 + math.cos(tZ) * num, 0.0 + math.sin(tX)) * 1000
end

function DrawScene(coords, text, color, dist)
    local onScreen, x, y = GetScreenCoordFromWorldCoord(coords.x, coords.y, coords.z)
    if dist < 1.75 then dist = 1.75 end

    local scale = ((1 / dist) * 2) * (1 / GetGameplayCamFov()) * 70

    if onScreen then
        BeginTextCommandDisplayText("STRING")
        AddTextComponentSubstringKeyboardDisplay(text)
        SetTextFont(0)
        SetTextCentre(1)
        SetTextDropshadow(0, 0, 0, 0, 155)
        SetTextEdge(1, 0, 0, 0, 250)
        SetTextScale(0.0 * scale, 0.30 * scale)
        SetTextColour(color[1], color[2], color[3], 255)
        
        local height = GetTextScaleHeight(0.40 * scale, 0)
        local length = string.len(text)
        local limiter = 160
        if length > 98 then
            length = 98
            limiter = 200
        end
        local width = length / limiter * scale
        EndTextCommandDisplayText(x, y)
        DrawRect(x, y + scale / 90, width, height, 0, 0, 0, 90)
    end
end

function ClosestScene()
    local closestscene = 1000.0
    local pcoords = GetEntityCoords(PlayerPedId())
    for i = 1, #scenes do
        local distance = #(scenes[i].coords - pcoords)
        if (distance < closestscene) then
            closestscene = distance
        end
    end
    return closestscene
end

function ClosestSceneLooking()
    local closestscene = 1000.0
    local scanid = nil
    for i = 1, #scenes do
        local target = SceneTarget()
        if target then
            local distance = #(scenes[i].coords - target)
            if (distance < closestscene and distance < scenes[i].distance) then
                scanid = i
                closestscene = distance
            end
        end
    end
    return scanid
end