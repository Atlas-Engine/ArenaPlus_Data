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
	built = 1798520361,
	builtText = "2026-12-28 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 8, 15, -52, 177 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 190 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 177 },
			["Quzy|spineshatter"] = { 28, 20, -129, 331 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 195 },
			["Mblol|spineshatter"] = { 22, 13, 4, 197 },
			["Noope|spineshatter"] = { 15, 13, 196, 228 },
			["Zeby|spineshatter"] = { 15, 13, -79, 227 },
			["Сократ|anniversary"] = { 18, 10, 62, 196 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 197 },
			["Guzimir|spineshatter"] = { 10, 7, 43, 331 },
			["Nutcracky|spineshatter"] = { 2, 8, -66, 344 },
			["Pearon|spineshatter"] = { 6, 4, 19, 260 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 344 },
			["Togt|spineshatter"] = { 6, 4, 19, 259 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 344 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 344 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 285 },
			["Queterror|spineshatter"] = { 3, 3, -14, 331 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 190 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 177 },
			["Mblol|spineshatter"] = { 36, 18, 73, 197 },
			["Quzy|spineshatter"] = { 28, 20, -129, 331 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 195 },
			["Сократ|anniversary"] = { 23, 19, -18, 196 },
			["Zeby|spineshatter"] = { 21, 17, -155, 227 },
			["Fbiopenop|spineshatter"] = { 20, 8, 103, 197 },
			["Noope|spineshatter"] = { 15, 13, 196, 228 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 396 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 331 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 406 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 524 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 615 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 344 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 584 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 631 },
			["Icehell|spineshatter"] = { 9, 7, -69, 524 },
			["Queterror|spineshatter"] = { 9, 7, 4, 331 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 454 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 524 },
			["Primár|spineshatter"] = { 7, 6, -13, 454 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 524 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 435 },
			["Luxani|spineshatter"] = { 3, 7, -30, 621 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 524 },
			["Pearon|spineshatter"] = { 6, 4, 19, 260 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 344 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 381 },
			["Tìes|spineshatter"] = { 6, 4, -6, 371 },
			["Togt|spineshatter"] = { 6, 4, 19, 259 },
			["Weavex|spineshatter"] = { 3, 7, -27, 549 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 704 },
			["Matteex|spineshatter"] = { 5, 4, 33, 399 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 600 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 546 },
			["Quernx|spineshatter"] = { 4, 4, -2, 673 },
			["Scratm|spineshatter"] = { 3, 5, -66, 524 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 344 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 344 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 285 },
			["Chimas|spineshatter"] = { 0, 5, 0, 363 },
			["Koeter|spineshatter"] = { 3, 0, 18, 530 },
			["Tamár|spineshatter"] = { 3, 0, 19, 530 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 190 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 177 },
			["Mblol|spineshatter"] = { 36, 18, 73, 197 },
			["Quzy|spineshatter"] = { 28, 20, -129, 331 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 195 },
			["Сократ|anniversary"] = { 23, 19, -18, 196 },
			["Zeby|spineshatter"] = { 21, 17, -155, 227 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 197 },
			["Noope|spineshatter"] = { 15, 13, 196, 228 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 396 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 331 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 406 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 524 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 615 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 344 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 584 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 631 },
			["Icehell|spineshatter"] = { 9, 7, -69, 524 },
			["Queterror|spineshatter"] = { 9, 7, 4, 331 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 454 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 524 },
			["Primár|spineshatter"] = { 7, 6, -13, 454 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 524 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 435 },
			["Luxani|spineshatter"] = { 3, 7, -30, 621 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 524 },
			["Pearon|spineshatter"] = { 6, 4, 19, 260 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 344 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 381 },
			["Tìes|spineshatter"] = { 6, 4, -6, 371 },
			["Togt|spineshatter"] = { 6, 4, 19, 259 },
			["Weavex|spineshatter"] = { 3, 7, -27, 549 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 704 },
			["Matteex|spineshatter"] = { 5, 4, 33, 399 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 600 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 546 },
			["Quernx|spineshatter"] = { 4, 4, -2, 673 },
			["Scratm|spineshatter"] = { 3, 5, -66, 524 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 344 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 344 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 285 },
			["Chimas|spineshatter"] = { 0, 5, 0, 363 },
			["Koeter|spineshatter"] = { 3, 0, 18, 530 },
			["Tamár|spineshatter"] = { 3, 0, 19, 530 },
		},
	},
}

