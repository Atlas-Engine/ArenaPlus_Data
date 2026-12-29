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
	built = 1798531158,
	builtText = "2026-12-29 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 8, 15, -52, 357 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 370 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 357 },
			["Quzy|spineshatter"] = { 28, 20, -129, 511 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 375 },
			["Сократ|anniversary"] = { 23, 19, -18, 376 },
			["Mblol|spineshatter"] = { 22, 14, -9, 377 },
			["Noope|spineshatter"] = { 15, 13, 196, 408 },
			["Zeby|spineshatter"] = { 15, 13, -79, 407 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 576 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 586 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 377 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 704 },
			["Guzimir|spineshatter"] = { 10, 7, 43, 511 },
			["Queterror|spineshatter"] = { 9, 7, 4, 511 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 634 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 704 },
			["Primár|spineshatter"] = { 7, 6, -13, 634 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 704 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 615 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 704 },
			["Nutcracky|spineshatter"] = { 2, 8, -66, 524 },
			["Pearon|spineshatter"] = { 6, 4, 19, 440 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 524 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 561 },
			["Tìes|spineshatter"] = { 6, 4, -6, 551 },
			["Togt|spineshatter"] = { 6, 4, 19, 439 },
			["Matteex|spineshatter"] = { 5, 4, 33, 578 },
			["Icehell|spineshatter"] = { 5, 3, -10, 704 },
			["Scratm|spineshatter"] = { 3, 5, -66, 704 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 524 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 524 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 465 },
			["Chimas|spineshatter"] = { 0, 5, 0, 543 },
			["Koeter|spineshatter"] = { 3, 0, 18, 710 },
			["Tamár|spineshatter"] = { 3, 0, 19, 710 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 370 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 357 },
			["Mblol|spineshatter"] = { 36, 18, 73, 377 },
			["Quzy|spineshatter"] = { 28, 20, -129, 511 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 375 },
			["Сократ|anniversary"] = { 23, 19, -18, 376 },
			["Zeby|spineshatter"] = { 21, 17, -155, 407 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 377 },
			["Noope|spineshatter"] = { 15, 13, 196, 408 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 576 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 511 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 586 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 704 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 795 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 524 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 764 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 810 },
			["Icehell|spineshatter"] = { 9, 7, -69, 704 },
			["Queterror|spineshatter"] = { 9, 7, 4, 511 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 634 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 704 },
			["Primár|spineshatter"] = { 7, 6, -13, 634 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 704 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 615 },
			["Luxani|spineshatter"] = { 3, 7, -30, 801 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 704 },
			["Pearon|spineshatter"] = { 6, 4, 19, 440 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 524 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 561 },
			["Tìes|spineshatter"] = { 6, 4, -6, 551 },
			["Togt|spineshatter"] = { 6, 4, 19, 439 },
			["Weavex|spineshatter"] = { 3, 7, -27, 729 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 884 },
			["Matteex|spineshatter"] = { 5, 4, 33, 578 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 780 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 726 },
			["Quernx|spineshatter"] = { 4, 4, -2, 853 },
			["Scratm|spineshatter"] = { 3, 5, -66, 704 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 524 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 524 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 465 },
			["Chimas|spineshatter"] = { 0, 5, 0, 543 },
			["Koeter|spineshatter"] = { 3, 0, 18, 710 },
			["Tamár|spineshatter"] = { 3, 0, 19, 710 },
		},
	},
}

