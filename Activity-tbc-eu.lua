-- Who has been playing, written by tools\UpdateActivity.ps1. Do not edit by hand.
--
-- Built from the activity log the ladder pass keeps, which records a row each
-- time a character's win or loss count moves between two polls. It costs no
-- requests: every figure here was already paid for by that pass.
--
-- Keyed by the display name exactly as the leaderboard carries it, joined to
-- the log on the generator's side. Do NOT lowercase a name to look it up:
-- Lua's :lower() folds only A-Z and would miss every accented character.
--
-- [hours][bracket]["Name|realm"] = { won, lost, rating moved, minutes ago }
--
-- "Minutes ago" counts back from `built` below, not from now, and it is when
-- the character was last SEEN to have played rather than when they played.
-- The ladder is polled on a timer, so a game is noticed at the next poll --
-- accurate to fifteen minutes on Mists and to the hour on Anniversary.
ArenaPlusData = ArenaPlusData or {}
local ns = ArenaPlusData

ns.ACTIVITY_BY_REGION = ns.ACTIVITY_BY_REGION or {}

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1796072358,
	builtText = "2026-11-30 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 12, 5, 54, 48 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 45 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 45 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 41 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 42 },
			["Ellilol|thunderstrike"] = { 6, 1, 52, 42 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 45 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 45 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 45 },
			["Mblol|spineshatter"] = { 6, 0, 79, 45 },
			["Izabelyrg|spineshatter"] = { 2, 1, 16, 45 },
			["Forksache|spineshatter"] = { 2, 0, 17, 45 },
			["Nennx|spineshatter"] = { 2, 0, 25, 45 },
			["Doko|spineshatter"] = { 0, 1, -15, 38 },
			["Walida|spineshatter"] = { 0, 1, -15, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 13, 5, 62, 42 },
			["Shadøwsfall|thunderstrike"] = { 12, 5, 54, 48 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 45 },
			["Clivv|spineshatter"] = { 10, 2, 75, 111 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 45 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 41 },
			["Izabelyrg|spineshatter"] = { 4, 6, -43, 45 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 42 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 45 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 45 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 45 },
			["Mblol|spineshatter"] = { 6, 0, 79, 45 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 157 },
			["Forksache|spineshatter"] = { 2, 0, 17, 45 },
			["Nennx|spineshatter"] = { 2, 0, 25, 45 },
			["Doko|spineshatter"] = { 0, 1, -15, 38 },
			["Walida|spineshatter"] = { 0, 1, -15, 38 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 13, 5, 62, 42 },
			["Shadøwsfall|thunderstrike"] = { 12, 5, 54, 48 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 45 },
			["Clivv|spineshatter"] = { 10, 2, 75, 111 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 45 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 41 },
			["Izabelyrg|spineshatter"] = { 4, 6, -43, 45 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 42 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 45 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 45 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 45 },
			["Mblol|spineshatter"] = { 6, 0, 79, 45 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 157 },
			["Forksache|spineshatter"] = { 2, 0, 17, 45 },
			["Nennx|spineshatter"] = { 2, 0, 25, 45 },
			["Doko|spineshatter"] = { 0, 1, -15, 38 },
			["Walida|spineshatter"] = { 0, 1, -15, 38 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 13, 5, 62, 42 },
			["Shadøwsfall|thunderstrike"] = { 12, 5, 54, 48 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 45 },
			["Clivv|spineshatter"] = { 10, 2, 75, 111 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 45 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 41 },
			["Izabelyrg|spineshatter"] = { 4, 6, -43, 45 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 42 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 45 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 45 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 45 },
			["Mblol|spineshatter"] = { 6, 0, 79, 45 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 157 },
			["Forksache|spineshatter"] = { 2, 0, 17, 45 },
			["Nennx|spineshatter"] = { 2, 0, 25, 45 },
			["Doko|spineshatter"] = { 0, 1, -15, 38 },
			["Walida|spineshatter"] = { 0, 1, -15, 38 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 11, 108, 42 },
			["Shadøwsfall|thunderstrike"] = { 23, 11, 100, 48 },
			["Clivv|spineshatter"] = { 16, 15, 38, 111 },
			["Daisyqt|spineshatter"] = { 16, 15, 32, 45 },
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 1142 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 1165 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 1247 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 1218 },
			["Zanven|spineshatter"] = { 9, 14, -104, 1248 },
			["Primár|spineshatter"] = { 13, 5, -38, 1310 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 45 },
			["Sprö|spineshatter"] = { 7, 6, 27, 1319 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 1318 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 1297 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 41 },
			["Izabelyrg|spineshatter"] = { 4, 6, -43, 45 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 42 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 1310 },
			["Therín|spineshatter"] = { 7, 2, -14, 1420 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 45 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 1314 },
			["Сократ|anniversary"] = { 5, 2, 27, 1305 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 45 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 45 },
			["Mblol|spineshatter"] = { 6, 0, 79, 45 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 157 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 1125 },
			["Forksache|spineshatter"] = { 2, 0, 17, 45 },
			["Nennx|spineshatter"] = { 2, 0, 25, 45 },
			["Doko|spineshatter"] = { 0, 1, -15, 38 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 1417 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 1416 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 1401 },
			["Walida|spineshatter"] = { 0, 1, -15, 38 },
		},
	},
}

