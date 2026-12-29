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
	built = 1798552759,
	builtText = "2026-12-29 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 8, 15, -52, 717 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 730 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 717 },
			["Mblol|spineshatter"] = { 36, 18, 73, 737 },
			["Quzy|spineshatter"] = { 28, 20, -129, 871 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 735 },
			["Сократ|anniversary"] = { 23, 19, -18, 736 },
			["Zeby|spineshatter"] = { 21, 17, -155, 767 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 737 },
			["Noope|spineshatter"] = { 15, 13, 196, 768 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 936 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 871 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 946 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 1064 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 1155 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 884 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 1124 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 1170 },
			["Icehell|spineshatter"] = { 9, 7, -69, 1064 },
			["Queterror|spineshatter"] = { 9, 7, 4, 871 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 994 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 1064 },
			["Primár|spineshatter"] = { 7, 6, -13, 994 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 1064 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 975 },
			["Luxani|spineshatter"] = { 3, 7, -30, 1161 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 1064 },
			["Pearon|spineshatter"] = { 6, 4, 19, 800 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 884 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 921 },
			["Tìes|spineshatter"] = { 6, 4, -6, 911 },
			["Togt|spineshatter"] = { 6, 4, 19, 799 },
			["Weavex|spineshatter"] = { 3, 7, -27, 1089 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 1244 },
			["Matteex|spineshatter"] = { 5, 4, 33, 939 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 1140 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 1086 },
			["Quernx|spineshatter"] = { 4, 4, -2, 1213 },
			["Scratm|spineshatter"] = { 3, 5, -66, 1064 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 884 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 884 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 825 },
			["Chimas|spineshatter"] = { 0, 5, 0, 903 },
			["Koeter|spineshatter"] = { 3, 0, 18, 1070 },
			["Tamár|spineshatter"] = { 3, 0, 19, 1070 },
		},
	},
}

