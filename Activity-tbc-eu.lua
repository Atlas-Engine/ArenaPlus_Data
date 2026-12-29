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
	built = 1798523959,
	builtText = "2026-12-29 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 15, -52, 250 },
			["Daisyqt|spineshatter"] = { 8, 15, -52, 237 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 257 },
			["Mblol|spineshatter"] = { 12, 7, -5, 257 },
			["Пиноккио|anniversary"] = { 11, 8, 25, 255 },
			["Сократ|anniversary"] = { 11, 8, 25, 256 },
			["Noope|spineshatter"] = { 8, 10, 68, 288 },
			["Zeby|spineshatter"] = { 8, 8, -34, 287 },
			["Pearon|spineshatter"] = { 6, 4, 19, 320 },
			["Togt|spineshatter"] = { 6, 4, 19, 319 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 250 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 237 },
			["Quzy|spineshatter"] = { 28, 20, -129, 391 },
			["Mblol|spineshatter"] = { 29, 15, 47, 257 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 255 },
			["Сократ|anniversary"] = { 23, 19, -18, 256 },
			["Zeby|spineshatter"] = { 21, 17, -155, 287 },
			["Noope|spineshatter"] = { 15, 13, 196, 288 },
			["Fbiopenop|spineshatter"] = { 17, 7, 80, 257 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 456 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 391 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 466 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 584 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 675 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 644 },
			["Queterror|spineshatter"] = { 9, 7, 4, 391 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 514 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 584 },
			["Primár|spineshatter"] = { 7, 6, -13, 514 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 584 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 495 },
			["Luxani|spineshatter"] = { 3, 7, -30, 681 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 584 },
			["Nutcracky|spineshatter"] = { 2, 8, -66, 404 },
			["Pearon|spineshatter"] = { 6, 4, 19, 320 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 404 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 441 },
			["Tìes|spineshatter"] = { 6, 4, -6, 431 },
			["Togt|spineshatter"] = { 6, 4, 19, 319 },
			["Weavex|spineshatter"] = { 3, 7, -27, 609 },
			["Matteex|spineshatter"] = { 5, 4, 33, 459 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 660 },
			["Elizondax|spineshatter"] = { 5, 3, -10, 690 },
			["Icehell|spineshatter"] = { 5, 3, -10, 584 },
			["Scratm|spineshatter"] = { 3, 5, -66, 584 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 404 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 404 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 345 },
			["Chimas|spineshatter"] = { 0, 5, 0, 423 },
			["Koeter|spineshatter"] = { 3, 0, 18, 590 },
			["Tamár|spineshatter"] = { 3, 0, 19, 590 },
			["Lôlgroundit|spineshatter"] = { 1, 1, 0, 606 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 250 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 237 },
			["Mblol|spineshatter"] = { 36, 18, 73, 257 },
			["Quzy|spineshatter"] = { 28, 20, -129, 391 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 255 },
			["Сократ|anniversary"] = { 23, 19, -18, 256 },
			["Zeby|spineshatter"] = { 21, 17, -155, 287 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 257 },
			["Noope|spineshatter"] = { 15, 13, 196, 288 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 456 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 391 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 466 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 584 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 675 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 404 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 644 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 690 },
			["Icehell|spineshatter"] = { 9, 7, -69, 584 },
			["Queterror|spineshatter"] = { 9, 7, 4, 391 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 514 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 584 },
			["Primár|spineshatter"] = { 7, 6, -13, 514 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 584 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 495 },
			["Luxani|spineshatter"] = { 3, 7, -30, 681 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 584 },
			["Pearon|spineshatter"] = { 6, 4, 19, 320 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 404 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 441 },
			["Tìes|spineshatter"] = { 6, 4, -6, 431 },
			["Togt|spineshatter"] = { 6, 4, 19, 319 },
			["Weavex|spineshatter"] = { 3, 7, -27, 609 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 764 },
			["Matteex|spineshatter"] = { 5, 4, 33, 459 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 660 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 606 },
			["Quernx|spineshatter"] = { 4, 4, -2, 733 },
			["Scratm|spineshatter"] = { 3, 5, -66, 584 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 404 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 404 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 345 },
			["Chimas|spineshatter"] = { 0, 5, 0, 423 },
			["Koeter|spineshatter"] = { 3, 0, 18, 590 },
			["Tamár|spineshatter"] = { 3, 0, 19, 590 },
		},
	},
}

