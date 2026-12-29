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
	built = 1798534759,
	builtText = "2026-12-29 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 430 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 417 },
			["Quzy|spineshatter"] = { 28, 20, -129, 571 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 435 },
			["Сократ|anniversary"] = { 23, 19, -18, 436 },
			["Mblol|spineshatter"] = { 22, 14, -9, 437 },
			["Noope|spineshatter"] = { 15, 13, 196, 468 },
			["Zeby|spineshatter"] = { 15, 13, -79, 467 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 636 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 437 },
			["Darkmid|spineshatter"] = { 7, 10, -54, 646 },
			["Guzimir|spineshatter"] = { 10, 7, 43, 571 },
			["Imgæy|spineshatter"] = { 6, 6, -29, 694 },
			["Primár|spineshatter"] = { 6, 6, -26, 694 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 675 },
			["Nutcracky|spineshatter"] = { 2, 8, -66, 584 },
			["Pearon|spineshatter"] = { 6, 4, 19, 500 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 584 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 621 },
			["Tìes|spineshatter"] = { 6, 4, -6, 611 },
			["Togt|spineshatter"] = { 6, 4, 19, 499 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 584 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 584 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 525 },
			["Queterror|spineshatter"] = { 3, 3, -14, 571 },
			["Chimas|spineshatter"] = { 0, 5, 0, 603 },
			["Matteex|spineshatter"] = { 2, 1, 8, 639 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 430 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 417 },
			["Mblol|spineshatter"] = { 36, 18, 73, 437 },
			["Quzy|spineshatter"] = { 28, 20, -129, 571 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 435 },
			["Сократ|anniversary"] = { 23, 19, -18, 436 },
			["Zeby|spineshatter"] = { 21, 17, -155, 467 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 437 },
			["Noope|spineshatter"] = { 15, 13, 196, 468 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 636 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 571 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 646 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 764 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 855 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 584 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 824 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 870 },
			["Icehell|spineshatter"] = { 9, 7, -69, 764 },
			["Queterror|spineshatter"] = { 9, 7, 4, 571 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 694 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 764 },
			["Primár|spineshatter"] = { 7, 6, -13, 694 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 764 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 675 },
			["Luxani|spineshatter"] = { 3, 7, -30, 861 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 764 },
			["Pearon|spineshatter"] = { 6, 4, 19, 500 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 584 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 621 },
			["Tìes|spineshatter"] = { 6, 4, -6, 611 },
			["Togt|spineshatter"] = { 6, 4, 19, 499 },
			["Weavex|spineshatter"] = { 3, 7, -27, 789 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 944 },
			["Matteex|spineshatter"] = { 5, 4, 33, 639 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 840 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 786 },
			["Quernx|spineshatter"] = { 4, 4, -2, 913 },
			["Scratm|spineshatter"] = { 3, 5, -66, 764 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 584 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 584 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 525 },
			["Chimas|spineshatter"] = { 0, 5, 0, 603 },
			["Koeter|spineshatter"] = { 3, 0, 18, 770 },
			["Tamár|spineshatter"] = { 3, 0, 19, 770 },
		},
	},
}

