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
	built = 1798563556,
	builtText = "2026-12-29 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Myrtilles|spineshatter"] = { 5, 4, -4, 35 },
			["Nutcracky|spineshatter"] = { 4, 2, 25, 11 },
			["Scratm|spineshatter"] = { 1, 1, -14, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Myrtilles|spineshatter"] = { 5, 4, -4, 35 },
			["Nutcracky|spineshatter"] = { 4, 2, 25, 11 },
			["Scratm|spineshatter"] = { 1, 1, -14, 37 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Myrtilles|spineshatter"] = { 5, 4, -4, 35 },
			["Nutcracky|spineshatter"] = { 4, 2, 25, 11 },
			["Scratm|spineshatter"] = { 1, 1, -14, 37 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Myrtilles|spineshatter"] = { 5, 4, -4, 35 },
			["Nutcracky|spineshatter"] = { 4, 2, 25, 11 },
			["Scratm|spineshatter"] = { 1, 1, -14, 37 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 910 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 897 },
			["Mblol|spineshatter"] = { 36, 18, 73, 917 },
			["Quzy|spineshatter"] = { 28, 20, -129, 1051 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 915 },
			["Сократ|anniversary"] = { 23, 19, -18, 916 },
			["Zeby|spineshatter"] = { 21, 17, -155, 947 },
			["Fbiopenop|spineshatter"] = { 20, 8, 103, 917 },
			["Noope|spineshatter"] = { 15, 13, 196, 948 },
			["Nutcracky|spineshatter"] = { 10, 14, -28, 11 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 1116 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 1051 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 1126 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 1244 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 1335 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 1304 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 1350 },
			["Icehell|spineshatter"] = { 9, 7, -69, 1244 },
			["Queterror|spineshatter"] = { 9, 7, 4, 1051 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 1174 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 1244 },
			["Primár|spineshatter"] = { 7, 6, -13, 1174 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 1244 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 1155 },
			["Luxani|spineshatter"] = { 3, 7, -30, 1341 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 1244 },
			["Pearon|spineshatter"] = { 6, 4, 19, 980 },
			["Scratm|spineshatter"] = { 4, 6, -80, 37 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 1064 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 1101 },
			["Tìes|spineshatter"] = { 6, 4, -6, 1091 },
			["Togt|spineshatter"] = { 6, 4, 19, 979 },
			["Weavex|spineshatter"] = { 3, 7, -27, 1269 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 1424 },
			["Matteex|spineshatter"] = { 5, 4, 33, 1118 },
			["Myrtilles|spineshatter"] = { 5, 4, -4, 35 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 1320 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 1266 },
			["Quernx|spineshatter"] = { 4, 4, -2, 1393 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 1064 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 1064 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 1005 },
			["Chimas|spineshatter"] = { 0, 5, 0, 1083 },
			["Koeter|spineshatter"] = { 3, 0, 18, 1250 },
			["Tamár|spineshatter"] = { 3, 0, 19, 1250 },
		},
	},
}

