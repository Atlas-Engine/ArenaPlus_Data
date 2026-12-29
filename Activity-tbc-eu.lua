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
	built = 1798516758,
	builtText = "2026-12-28 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 15, -52, 130 },
			["Daisyqt|spineshatter"] = { 8, 15, -52, 117 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 137 },
			["Mblol|spineshatter"] = { 12, 7, -5, 137 },
			["Пиноккио|anniversary"] = { 11, 8, 25, 135 },
			["Сократ|anniversary"] = { 11, 8, 25, 136 },
			["Noope|spineshatter"] = { 8, 10, 68, 168 },
			["Zeby|spineshatter"] = { 8, 8, -34, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 130 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 117 },
			["Quzy|spineshatter"] = { 28, 20, -129, 271 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 135 },
			["Сократ|anniversary"] = { 23, 19, -18, 136 },
			["Mblol|spineshatter"] = { 22, 14, -9, 137 },
			["Noope|spineshatter"] = { 15, 13, 196, 168 },
			["Zeby|spineshatter"] = { 15, 13, -79, 167 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 336 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 137 },
			["Guzimir|spineshatter"] = { 10, 7, 43, 271 },
			["Nutcracky|spineshatter"] = { 2, 8, -66, 284 },
			["Pearon|spineshatter"] = { 6, 4, 19, 200 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 284 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 321 },
			["Tìes|spineshatter"] = { 6, 4, -6, 311 },
			["Togt|spineshatter"] = { 6, 4, 19, 199 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 284 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 284 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 225 },
			["Queterror|spineshatter"] = { 3, 3, -14, 271 },
			["Chimas|spineshatter"] = { 0, 5, 0, 303 },
			["Darkmid|spineshatter"] = { 2, 1, 7, 346 },
			["Matteex|spineshatter"] = { 2, 1, 8, 338 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 130 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 117 },
			["Mblol|spineshatter"] = { 36, 18, 73, 137 },
			["Quzy|spineshatter"] = { 28, 20, -129, 271 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 135 },
			["Сократ|anniversary"] = { 23, 19, -18, 136 },
			["Zeby|spineshatter"] = { 21, 17, -155, 167 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 137 },
			["Noope|spineshatter"] = { 15, 13, 196, 168 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 336 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 271 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 346 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 464 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 555 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 284 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 524 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 570 },
			["Icehell|spineshatter"] = { 9, 7, -69, 464 },
			["Queterror|spineshatter"] = { 9, 7, 4, 271 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 394 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 464 },
			["Primár|spineshatter"] = { 7, 6, -13, 394 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 464 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 375 },
			["Luxani|spineshatter"] = { 3, 7, -30, 561 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 464 },
			["Pearon|spineshatter"] = { 6, 4, 19, 200 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 284 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 321 },
			["Tìes|spineshatter"] = { 6, 4, -6, 311 },
			["Togt|spineshatter"] = { 6, 4, 19, 199 },
			["Weavex|spineshatter"] = { 3, 7, -27, 489 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 644 },
			["Matteex|spineshatter"] = { 5, 4, 33, 338 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 540 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 486 },
			["Quernx|spineshatter"] = { 4, 4, -2, 613 },
			["Scratm|spineshatter"] = { 3, 5, -66, 464 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 284 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 284 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 225 },
			["Chimas|spineshatter"] = { 0, 5, 0, 303 },
			["Koeter|spineshatter"] = { 3, 0, 18, 470 },
			["Tamár|spineshatter"] = { 3, 0, 19, 470 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 130 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 117 },
			["Mblol|spineshatter"] = { 36, 18, 73, 137 },
			["Quzy|spineshatter"] = { 28, 20, -129, 271 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 135 },
			["Сократ|anniversary"] = { 23, 19, -18, 136 },
			["Zeby|spineshatter"] = { 21, 17, -155, 167 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 137 },
			["Noope|spineshatter"] = { 15, 13, 196, 168 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 336 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 271 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 346 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 464 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 555 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 284 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 524 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 570 },
			["Icehell|spineshatter"] = { 9, 7, -69, 464 },
			["Queterror|spineshatter"] = { 9, 7, 4, 271 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 394 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 464 },
			["Primár|spineshatter"] = { 7, 6, -13, 394 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 464 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 375 },
			["Luxani|spineshatter"] = { 3, 7, -30, 561 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 464 },
			["Pearon|spineshatter"] = { 6, 4, 19, 200 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 284 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 321 },
			["Tìes|spineshatter"] = { 6, 4, -6, 311 },
			["Togt|spineshatter"] = { 6, 4, 19, 199 },
			["Weavex|spineshatter"] = { 3, 7, -27, 489 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 644 },
			["Matteex|spineshatter"] = { 5, 4, 33, 338 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 540 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 486 },
			["Quernx|spineshatter"] = { 4, 4, -2, 613 },
			["Scratm|spineshatter"] = { 3, 5, -66, 464 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 284 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 284 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 225 },
			["Chimas|spineshatter"] = { 0, 5, 0, 303 },
			["Koeter|spineshatter"] = { 3, 0, 18, 470 },
			["Tamár|spineshatter"] = { 3, 0, 19, 470 },
		},
	},
}

