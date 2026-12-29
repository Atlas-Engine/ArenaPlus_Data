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
	built = 1798513156,
	builtText = "2026-12-28 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 8, 15, -52, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 15, -52, 70 },
			["Daisyqt|spineshatter"] = { 8, 15, -52, 57 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 77 },
			["Mblol|spineshatter"] = { 12, 7, -5, 77 },
			["Пиноккио|anniversary"] = { 11, 8, 25, 75 },
			["Сократ|anniversary"] = { 11, 8, 25, 76 },
			["Noope|spineshatter"] = { 8, 10, 68, 108 },
			["Zeby|spineshatter"] = { 8, 8, -34, 107 },
			["Pearon|spineshatter"] = { 6, 4, 19, 140 },
			["Togt|spineshatter"] = { 6, 4, 19, 139 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 70 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 57 },
			["Quzy|spineshatter"] = { 28, 20, -129, 211 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 75 },
			["Сократ|anniversary"] = { 23, 19, -18, 76 },
			["Mblol|spineshatter"] = { 22, 14, -9, 77 },
			["Noope|spineshatter"] = { 15, 13, 196, 108 },
			["Zeby|spineshatter"] = { 15, 13, -79, 107 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 276 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 77 },
			["Darkmid|spineshatter"] = { 7, 10, -54, 286 },
			["Guzimir|spineshatter"] = { 10, 7, 43, 211 },
			["Imgæy|spineshatter"] = { 6, 6, -29, 334 },
			["Primár|spineshatter"] = { 6, 6, -26, 334 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 315 },
			["Nutcracky|spineshatter"] = { 2, 8, -66, 224 },
			["Pearon|spineshatter"] = { 6, 4, 19, 140 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 224 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 261 },
			["Tìes|spineshatter"] = { 6, 4, -6, 251 },
			["Togt|spineshatter"] = { 6, 4, 19, 139 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 224 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 224 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 165 },
			["Queterror|spineshatter"] = { 3, 3, -14, 211 },
			["Chimas|spineshatter"] = { 0, 5, 0, 243 },
			["Matteex|spineshatter"] = { 2, 1, 8, 278 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 70 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 57 },
			["Mblol|spineshatter"] = { 36, 18, 73, 77 },
			["Quzy|spineshatter"] = { 28, 20, -129, 211 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 75 },
			["Сократ|anniversary"] = { 23, 19, -18, 76 },
			["Zeby|spineshatter"] = { 21, 17, -155, 107 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 77 },
			["Noope|spineshatter"] = { 15, 13, 196, 108 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 276 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 211 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 286 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 404 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 495 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 224 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 464 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 510 },
			["Icehell|spineshatter"] = { 9, 7, -69, 404 },
			["Queterror|spineshatter"] = { 9, 7, 4, 211 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 334 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 404 },
			["Primár|spineshatter"] = { 7, 6, -13, 334 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 404 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 315 },
			["Luxani|spineshatter"] = { 3, 7, -30, 501 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 404 },
			["Pearon|spineshatter"] = { 6, 4, 19, 140 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 224 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 261 },
			["Tìes|spineshatter"] = { 6, 4, -6, 251 },
			["Togt|spineshatter"] = { 6, 4, 19, 139 },
			["Weavex|spineshatter"] = { 3, 7, -27, 429 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 584 },
			["Matteex|spineshatter"] = { 5, 4, 33, 278 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 480 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 426 },
			["Quernx|spineshatter"] = { 4, 4, -2, 553 },
			["Scratm|spineshatter"] = { 3, 5, -66, 404 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 224 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 224 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 165 },
			["Chimas|spineshatter"] = { 0, 5, 0, 243 },
			["Koeter|spineshatter"] = { 3, 0, 18, 410 },
			["Tamár|spineshatter"] = { 3, 0, 19, 410 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 70 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 57 },
			["Mblol|spineshatter"] = { 36, 18, 73, 77 },
			["Quzy|spineshatter"] = { 28, 20, -129, 211 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 75 },
			["Сократ|anniversary"] = { 23, 19, -18, 76 },
			["Zeby|spineshatter"] = { 21, 17, -155, 107 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 77 },
			["Noope|spineshatter"] = { 15, 13, 196, 108 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 276 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 211 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 286 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 404 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 495 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 224 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 464 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 510 },
			["Icehell|spineshatter"] = { 9, 7, -69, 404 },
			["Queterror|spineshatter"] = { 9, 7, 4, 211 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 334 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 404 },
			["Primár|spineshatter"] = { 7, 6, -13, 334 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 404 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 315 },
			["Luxani|spineshatter"] = { 3, 7, -30, 501 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 404 },
			["Pearon|spineshatter"] = { 6, 4, 19, 140 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 224 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 261 },
			["Tìes|spineshatter"] = { 6, 4, -6, 251 },
			["Togt|spineshatter"] = { 6, 4, 19, 139 },
			["Weavex|spineshatter"] = { 3, 7, -27, 429 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 584 },
			["Matteex|spineshatter"] = { 5, 4, 33, 278 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 480 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 426 },
			["Quernx|spineshatter"] = { 4, 4, -2, 553 },
			["Scratm|spineshatter"] = { 3, 5, -66, 404 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 224 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 224 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 165 },
			["Chimas|spineshatter"] = { 0, 5, 0, 243 },
			["Koeter|spineshatter"] = { 3, 0, 18, 410 },
			["Tamár|spineshatter"] = { 3, 0, 19, 410 },
		},
	},
}

