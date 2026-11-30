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
	built = 1796075961,
	builtText = "2026-11-30 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Forksache|spineshatter"] = { 5, 4, -2, 59 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 13, 5, 62, 102 },
			["Shadøwsfall|thunderstrike"] = { 12, 5, 54, 108 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 105 },
			["Clivv|spineshatter"] = { 10, 2, 75, 171 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 105 },
			["Forksache|spineshatter"] = { 7, 4, 15, 59 },
			["Nennx|spineshatter"] = { 7, 4, 47, 60 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 101 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 102 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 105 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 105 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 105 },
			["Mblol|spineshatter"] = { 6, 0, 79, 105 },
			["Izabelyrg|spineshatter"] = { 2, 1, 16, 105 },
			["Doko|spineshatter"] = { 0, 1, -15, 98 },
			["Walida|spineshatter"] = { 0, 1, -15, 98 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 13, 5, 62, 102 },
			["Shadøwsfall|thunderstrike"] = { 12, 5, 54, 108 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 105 },
			["Clivv|spineshatter"] = { 10, 2, 75, 171 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 105 },
			["Forksache|spineshatter"] = { 7, 4, 15, 59 },
			["Nennx|spineshatter"] = { 7, 4, 47, 60 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 101 },
			["Izabelyrg|spineshatter"] = { 4, 6, -43, 105 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 102 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 105 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 105 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 105 },
			["Mblol|spineshatter"] = { 6, 0, 79, 105 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 217 },
			["Doko|spineshatter"] = { 0, 1, -15, 98 },
			["Walida|spineshatter"] = { 0, 1, -15, 98 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 13, 5, 62, 102 },
			["Shadøwsfall|thunderstrike"] = { 12, 5, 54, 108 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 105 },
			["Clivv|spineshatter"] = { 10, 2, 75, 171 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 105 },
			["Forksache|spineshatter"] = { 7, 4, 15, 59 },
			["Nennx|spineshatter"] = { 7, 4, 47, 60 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 101 },
			["Izabelyrg|spineshatter"] = { 4, 6, -43, 105 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 102 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 105 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 105 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 105 },
			["Mblol|spineshatter"] = { 6, 0, 79, 105 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 217 },
			["Doko|spineshatter"] = { 0, 1, -15, 98 },
			["Walida|spineshatter"] = { 0, 1, -15, 98 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 11, 108, 102 },
			["Shadøwsfall|thunderstrike"] = { 23, 11, 100, 108 },
			["Clivv|spineshatter"] = { 16, 15, 38, 171 },
			["Daisyqt|spineshatter"] = { 16, 15, 32, 105 },
			["Mfkaxx|spineshatter"] = { 18, 7, 108, 1202 },
			["Crúyff|spineshatter"] = { 18, 6, 134, 1225 },
			["Hurtie|spineshatter"] = { 9, 14, -93, 1308 },
			["Moscuerta|spineshatter"] = { 16, 7, 50, 1278 },
			["Zanven|spineshatter"] = { 9, 14, -104, 1308 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 105 },
			["Sprö|spineshatter"] = { 7, 6, 27, 1379 },
			["ßéstcømp|spineshatter"] = { 7, 6, -17, 1378 },
			["Systemhack|spineshatter"] = { 10, 3, 30, 1357 },
			["Forksache|spineshatter"] = { 7, 4, 15, 59 },
			["Nennx|spineshatter"] = { 7, 4, 47, 60 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 101 },
			["Izabelyrg|spineshatter"] = { 4, 6, -43, 105 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 102 },
			["Imgæy|spineshatter"] = { 6, 3, 16, 1370 },
			["Primár|spineshatter"] = { 6, 3, -3, 1370 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 105 },
			["Пиноккио|anniversary"] = { 5, 2, 27, 1374 },
			["Сократ|anniversary"] = { 5, 2, 27, 1365 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 105 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 105 },
			["Mblol|spineshatter"] = { 6, 0, 79, 105 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 217 },
			["Sákuråßurst|spineshatter"] = { 1, 2, -33, 1185 },
			["Doko|spineshatter"] = { 0, 1, -15, 98 },
			["Walida|spineshatter"] = { 0, 1, -15, 98 },
		},
	},
}

