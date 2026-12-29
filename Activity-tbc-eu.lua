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
	built = 1798559961,
	builtText = "2026-12-29 10:59 AM",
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
			["Clivv|spineshatter"] = { 25, 29, 0, 850 },
			["Daisyqt|spineshatter"] = { 25, 29, 0, 837 },
			["Mblol|spineshatter"] = { 36, 18, 73, 857 },
			["Quzy|spineshatter"] = { 28, 20, -129, 991 },
			["Пиноккио|anniversary"] = { 23, 19, -18, 855 },
			["Сократ|anniversary"] = { 23, 19, -18, 856 },
			["Zeby|spineshatter"] = { 21, 17, -155, 887 },
			["Fbiopenop|spineshatter"] = { 24, 10, 124, 857 },
			["Noope|spineshatter"] = { 15, 13, 196, 888 },
			["Crazybloom|spineshatter"] = { 15, 6, 203, 1056 },
			["Guzimir|spineshatter"] = { 12, 8, 51, 991 },
			["Darkmid|spineshatter"] = { 7, 12, -73, 1066 },
			["Mdmaxlockx|spineshatter"] = { 7, 11, -48, 1184 },
			["Nimmsi|thunderstrike"] = { 10, 8, -3, 1275 },
			["Nutcracky|spineshatter"] = { 6, 12, -53, 1004 },
			["Phukkhislife|thunderstrike"] = { 10, 8, 1, 1244 },
			["Elizondax|spineshatter"] = { 9, 7, -69, 1291 },
			["Icehell|spineshatter"] = { 9, 7, -69, 1184 },
			["Queterror|spineshatter"] = { 9, 7, 4, 991 },
			["Imgæy|spineshatter"] = { 7, 6, -16, 1114 },
			["Nosoxx|thunderstrike"] = { 7, 6, 22, 1184 },
			["Primár|spineshatter"] = { 7, 6, -13, 1114 },
			["Tchiin|thunderstrike"] = { 7, 6, 16, 1184 },
			["Iogaila|spineshatter"] = { 4, 6, -13, 1095 },
			["Luxani|spineshatter"] = { 3, 7, -30, 1281 },
			["Mymétis|spineshatter"] = { 8, 2, 47, 1184 },
			["Pearon|spineshatter"] = { 6, 4, 19, 920 },
			["Spartanvx|spineshatter"] = { 4, 6, -46, 1004 },
			["Stupidänimal|spineshatter"] = { 6, 4, -23, 1041 },
			["Tìes|spineshatter"] = { 6, 4, -6, 1031 },
			["Togt|spineshatter"] = { 6, 4, 19, 919 },
			["Weavex|spineshatter"] = { 3, 7, -27, 1209 },
			["Kalimar|thunderstrike"] = { 4, 5, -20, 1364 },
			["Matteex|spineshatter"] = { 5, 4, 33, 1059 },
			["Abyzctrl|spineshatter"] = { 4, 4, -16, 1260 },
			["Lôlgroundit|spineshatter"] = { 4, 4, -2, 1206 },
			["Quernx|spineshatter"] = { 4, 4, -2, 1333 },
			["Scratm|spineshatter"] = { 3, 5, -66, 1184 },
			["Amadeeus|spineshatter"] = { 2, 5, -32, 1004 },
			["Batsingo|spineshatter"] = { 2, 5, -20, 1004 },
			["Enhbeastx|spineshatter"] = { 3, 4, 1, 945 },
			["Chimas|spineshatter"] = { 0, 5, 0, 1023 },
			["Koeter|spineshatter"] = { 3, 0, 18, 1190 },
			["Tamár|spineshatter"] = { 3, 0, 19, 1190 },
		},
	},
}

