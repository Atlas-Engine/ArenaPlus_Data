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
	built = 1798549163,
	builtText = "2026-12-29 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 8, 15, -52, 670 },
			["Daisyqt|spineshatter"] = { 8, 15, -52, 658 },
			["Fbiopenop|spineshatter"] = { 12, 7, 14, 677 },
			["Mblol|spineshatter"] = { 12, 7, -5, 677 },
			["Пиноккио|anniversary"] = { 11, 8, 25, 675 },
			["Сократ|anniversary"] = { 11, 8, 25, 676 },
			["Noope|spineshatter"] = { 8, 10, 68, 708 },
			["Zeby|spineshatter"] = { 8, 8, -34, 707 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 670 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 658 },
			["Mblol|spineshatter"] = { 36, 18, 73, 677 },
			["Quzy|spineshatter"] = { 28, 20, -129, 811 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 675 },
			["Сократ|anniversary"] = { 23, 19, -18, 676 },
			["Zeby|spineshatter"] = { 21, 17, -155, 707 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 677 },
			["Noope|spineshatter"] = { 15, 13, 196, 708 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 876 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 811 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 886 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 1004 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 1095 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 824 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 1064 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 1111 },
			["Icehell|spineshatter"] = { 9, 7, -69, 1004 },
			["Queterror|spineshatter"] = { 9, 7, 4, 811 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 934 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 1004 },
			["Primár|spineshatter"] = { 7, 6, -13, 934 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 1004 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 915 },
			["Luxani|spineshatter"] = { 3, 7, -30, 1101 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 1004 },
			["Pearon|spineshatter"] = { 6, 4, 19, 740 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 824 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 861 },
			["Tìes|spineshatter"] = { 6, 4, -6, 852 },
			["Togt|spineshatter"] = { 6, 4, 19, 739 },
			["Weavex|spineshatter"] = { 3, 7, -27, 1029 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 1184 },
			["Matteex|spineshatter"] = { 5, 4, 33, 879 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 1080 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 1026 },
			["Quernx|spineshatter"] = { 4, 4, -2, 1153 },
			["Scratm|spineshatter"] = { 3, 5, -66, 1004 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 824 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 824 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 765 },
			["Chimas|spineshatter"] = { 0, 5, 0, 843 },
			["Koeter|spineshatter"] = { 3, 0, 18, 1010 },
			["Tamár|spineshatter"] = { 3, 0, 19, 1010 },
		},
	},
}

