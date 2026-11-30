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
	built = 1796079565,
	builtText = "2026-11-30 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 6, 10, -21, 43 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 8, 11, -5, 43 },
			["Shadøwsfall|thunderstrike"] = { 12, 5, 54, 168 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 165 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 165 },
			["Forksache|spineshatter"] = { 7, 4, 15, 119 },
			["Nennx|spineshatter"] = { 7, 4, 47, 120 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 161 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 162 },
			["Votrex|spineshatter"] = { 7, 3, 32, 95 },
			["Ellilol|thunderstrike"] = { 6, 1, 52, 163 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 165 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 165 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 165 },
			["Mblol|spineshatter"] = { 6, 0, 79, 165 },
			["Doko|spineshatter"] = { 0, 1, -15, 158 },
			["Walida|spineshatter"] = { 0, 1, -15, 158 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 43 },
			["Ellilol|thunderstrike"] = { 13, 5, 62, 163 },
			["Shadøwsfall|thunderstrike"] = { 12, 5, 54, 168 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 165 },
			["Clivv|spineshatter"] = { 10, 2, 75, 231 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 165 },
			["Forksache|spineshatter"] = { 7, 4, 15, 119 },
			["Nennx|spineshatter"] = { 7, 4, 47, 120 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 161 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 162 },
			["Votrex|spineshatter"] = { 7, 3, 32, 95 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 165 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 165 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 165 },
			["Mblol|spineshatter"] = { 6, 0, 79, 165 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 277 },
			["Doko|spineshatter"] = { 0, 1, -15, 158 },
			["Walida|spineshatter"] = { 0, 1, -15, 158 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 43 },
			["Ellilol|thunderstrike"] = { 13, 5, 62, 163 },
			["Shadøwsfall|thunderstrike"] = { 12, 5, 54, 168 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 165 },
			["Clivv|spineshatter"] = { 10, 2, 75, 231 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 165 },
			["Forksache|spineshatter"] = { 7, 4, 15, 119 },
			["Nennx|spineshatter"] = { 7, 4, 47, 120 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 161 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 162 },
			["Votrex|spineshatter"] = { 7, 3, 32, 95 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 165 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 165 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 165 },
			["Mblol|spineshatter"] = { 6, 0, 79, 165 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 277 },
			["Doko|spineshatter"] = { 0, 1, -15, 158 },
			["Walida|spineshatter"] = { 0, 1, -15, 158 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 11, 108, 163 },
			["Shadøwsfall|thunderstrike"] = { 23, 11, 100, 168 },
			["Clivv|spineshatter"] = { 16, 15, 38, 231 },
			["Daisyqt|spineshatter"] = { 16, 15, 32, 165 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 43 },
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 1262 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 1285 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 1368 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 1338 },
			["Zanven|spineshatter"] = { 9, 14, -104, 1368 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 165 },
			["Sprö|spineshatter"] = { 7, 6, 27, 1439 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 1438 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 1417 },
			["Forksache|spineshatter"] = { 7, 4, 15, 119 },
			["Nennx|spineshatter"] = { 7, 4, 47, 120 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 161 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 162 },
			["Votrex|spineshatter"] = { 7, 3, 32, 95 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 1430 },
			["Primár|spineshatter"] = { 6, 3, -3, 1430 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 165 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 1434 },
			["Сократ|anniversary"] = { 5, 2, 27, 1425 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 165 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 165 },
			["Mblol|spineshatter"] = { 6, 0, 79, 165 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 277 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 1245 },
			["Doko|spineshatter"] = { 0, 1, -15, 158 },
			["Walida|spineshatter"] = { 0, 1, -15, 158 },
		},
	},
}

