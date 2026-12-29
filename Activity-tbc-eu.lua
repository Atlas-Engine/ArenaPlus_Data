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
	built = 1798556357,
	builtText = "2026-12-29 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 25, 29, 0, 790 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 777 },
			["Mblol|spineshatter"] = { 36, 18, 73, 797 },
			["Quzy|spineshatter"] = { 28, 20, -129, 931 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 795 },
			["Сократ|anniversary"] = { 23, 19, -18, 796 },
			["Zeby|spineshatter"] = { 21, 17, -155, 827 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 797 },
			["Noope|spineshatter"] = { 15, 13, 196, 828 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 996 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 931 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 1006 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 1124 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 1215 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 944 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 1184 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 1230 },
			["Icehell|spineshatter"] = { 9, 7, -69, 1124 },
			["Queterror|spineshatter"] = { 9, 7, 4, 931 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 1054 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 1124 },
			["Primár|spineshatter"] = { 7, 6, -13, 1054 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 1124 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 1035 },
			["Luxani|spineshatter"] = { 3, 7, -30, 1221 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 1124 },
			["Pearon|spineshatter"] = { 6, 4, 19, 860 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 944 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 981 },
			["Tìes|spineshatter"] = { 6, 4, -6, 971 },
			["Togt|spineshatter"] = { 6, 4, 19, 859 },
			["Weavex|spineshatter"] = { 3, 7, -27, 1149 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 1304 },
			["Matteex|spineshatter"] = { 5, 4, 33, 998 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 1200 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 1146 },
			["Quernx|spineshatter"] = { 4, 4, -2, 1273 },
			["Scratm|spineshatter"] = { 3, 5, -66, 1124 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 944 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 944 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 885 },
			["Chimas|spineshatter"] = { 0, 5, 0, 963 },
			["Koeter|spineshatter"] = { 3, 0, 18, 1130 },
			["Tamár|spineshatter"] = { 3, 0, 19, 1130 },
		},
	},
}

