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
	built = 1798538359,
	builtText = "2026-12-29 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 490 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 477 },
			["Quzy|spineshatter"] = { 28, 20, -129, 631 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 495 },
			["Сократ|anniversary"] = { 23, 19, -18, 496 },
			["Mblol|spineshatter"] = { 22, 14, -9, 497 },
			["Noope|spineshatter"] = { 15, 13, 196, 528 },
			["Zeby|spineshatter"] = { 15, 13, -79, 527 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 696 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 497 },
			["Guzimir|spineshatter"] = { 10, 7, 43, 631 },
			["Nutcracky|spineshatter"] = { 2, 8, -66, 644 },
			["Pearon|spineshatter"] = { 6, 4, 19, 560 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 644 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 681 },
			["Tìes|spineshatter"] = { 6, 4, -6, 671 },
			["Togt|spineshatter"] = { 6, 4, 19, 559 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 644 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 644 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 585 },
			["Queterror|spineshatter"] = { 3, 3, -14, 631 },
			["Chimas|spineshatter"] = { 0, 5, 0, 663 },
			["Darkmid|spineshatter"] = { 2, 1, 7, 706 },
			["Matteex|spineshatter"] = { 2, 1, 8, 699 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 490 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 477 },
			["Mblol|spineshatter"] = { 36, 18, 73, 497 },
			["Quzy|spineshatter"] = { 28, 20, -129, 631 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 495 },
			["Сократ|anniversary"] = { 23, 19, -18, 496 },
			["Zeby|spineshatter"] = { 21, 17, -155, 527 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 497 },
			["Noope|spineshatter"] = { 15, 13, 196, 528 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 696 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 631 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 706 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 824 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 915 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 644 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 884 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 930 },
			["Icehell|spineshatter"] = { 9, 7, -69, 824 },
			["Queterror|spineshatter"] = { 9, 7, 4, 631 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 754 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 824 },
			["Primár|spineshatter"] = { 7, 6, -13, 754 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 824 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 735 },
			["Luxani|spineshatter"] = { 3, 7, -30, 921 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 824 },
			["Pearon|spineshatter"] = { 6, 4, 19, 560 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 644 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 681 },
			["Tìes|spineshatter"] = { 6, 4, -6, 671 },
			["Togt|spineshatter"] = { 6, 4, 19, 559 },
			["Weavex|spineshatter"] = { 3, 7, -27, 849 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 1004 },
			["Matteex|spineshatter"] = { 5, 4, 33, 699 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 900 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 846 },
			["Quernx|spineshatter"] = { 4, 4, -2, 973 },
			["Scratm|spineshatter"] = { 3, 5, -66, 824 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 644 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 644 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 585 },
			["Chimas|spineshatter"] = { 0, 5, 0, 663 },
			["Koeter|spineshatter"] = { 3, 0, 18, 830 },
			["Tamár|spineshatter"] = { 3, 0, 19, 830 },
		},
	},
}

