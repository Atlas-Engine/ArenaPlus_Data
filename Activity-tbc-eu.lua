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
	built = 1798545561,
	builtText = "2026-12-29 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 15, -52, 610 },
			["Daisyqt|spineshatter"] = { 8, 15, -52, 597 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 617 },
			["Mblol|spineshatter"] = { 12, 7, -5, 617 },
			["Пиноккио|anniversary"] = { 11, 8, 25, 615 },
			["Сократ|anniversary"] = { 11, 8, 25, 616 },
			["Noope|spineshatter"] = { 8, 10, 68, 648 },
			["Zeby|spineshatter"] = { 8, 8, -34, 647 },
			["Pearon|spineshatter"] = { 6, 4, 19, 680 },
			["Togt|spineshatter"] = { 6, 4, 19, 679 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 610 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 597 },
			["Mblol|spineshatter"] = { 36, 18, 73, 617 },
			["Quzy|spineshatter"] = { 28, 20, -129, 751 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 615 },
			["Сократ|anniversary"] = { 23, 19, -18, 616 },
			["Zeby|spineshatter"] = { 21, 17, -155, 647 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 617 },
			["Noope|spineshatter"] = { 15, 13, 196, 648 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 816 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 751 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 826 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 944 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 1035 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 764 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 1004 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 1051 },
			["Icehell|spineshatter"] = { 9, 7, -69, 944 },
			["Queterror|spineshatter"] = { 9, 7, 4, 751 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 874 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 944 },
			["Primár|spineshatter"] = { 7, 6, -13, 874 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 944 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 855 },
			["Luxani|spineshatter"] = { 3, 7, -30, 1041 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 944 },
			["Pearon|spineshatter"] = { 6, 4, 19, 680 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 764 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 801 },
			["Tìes|spineshatter"] = { 6, 4, -6, 791 },
			["Togt|spineshatter"] = { 6, 4, 19, 679 },
			["Weavex|spineshatter"] = { 3, 7, -27, 969 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 1124 },
			["Matteex|spineshatter"] = { 5, 4, 33, 819 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 1020 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 966 },
			["Quernx|spineshatter"] = { 4, 4, -2, 1093 },
			["Scratm|spineshatter"] = { 3, 5, -66, 944 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 764 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 764 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 705 },
			["Chimas|spineshatter"] = { 0, 5, 0, 783 },
			["Koeter|spineshatter"] = { 3, 0, 18, 950 },
			["Tamár|spineshatter"] = { 3, 0, 19, 950 },
		},
	},
}

