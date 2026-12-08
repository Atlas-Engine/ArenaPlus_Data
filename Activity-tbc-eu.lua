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
	built = 1796749162,
	builtText = "2026-12-08 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lazymann|spineshatter"] = { 8, 7, 91, 47 },
			["Nutcracky|spineshatter"] = { 0, 1, -8, 39 },
			["Saptain|spineshatter"] = { 0, 1, -10, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lazymann|spineshatter"] = { 8, 7, 91, 47 },
			["Tìes|spineshatter"] = { 5, 2, -7, 95 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 103 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 165 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 165 },
			["Saptain|spineshatter"] = { 0, 3, -29, 15 },
			["Nutcracky|spineshatter"] = { 0, 2, -14, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lazymann|spineshatter"] = { 8, 7, 91, 47 },
			["Tìes|spineshatter"] = { 5, 2, -7, 95 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 103 },
			["Brubru|spineshatter"] = { 0, 3, -22, 257 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 165 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 165 },
			["Saptain|spineshatter"] = { 0, 3, -29, 15 },
			["Nutcracky|spineshatter"] = { 0, 2, -14, 39 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lazymann|spineshatter"] = { 8, 7, 91, 47 },
			["Tìes|spineshatter"] = { 5, 2, -7, 95 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 103 },
			["Brubru|spineshatter"] = { 0, 3, -22, 257 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 165 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 165 },
			["Saptain|spineshatter"] = { 0, 3, -29, 15 },
			["Nutcracky|spineshatter"] = { 0, 2, -14, 39 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 999 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 1148 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 1009 },
			["Nutcracky|spineshatter"] = { 11, 18, -46, 39 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 1153 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 1022 },
			["Clivv|spineshatter"] = { 12, 9, 36, 998 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 992 },
			["Quernx|spineshatter"] = { 18, 3, -3, 998 },
			["Tìes|spineshatter"] = { 15, 5, 54, 95 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 1094 },
			["Lazymann|spineshatter"] = { 8, 7, 91, 47 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 1245 },
			["Primár|spineshatter"] = { 10, 2, 85, 1245 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 1141 },
			["Delivers|spineshatter"] = { 6, 5, -11, 1245 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 1251 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 1201 },
			["Koeter|spineshatter"] = { 6, 4, -25, 1065 },
			["Tamár|spineshatter"] = { 6, 4, -26, 1065 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 1119 },
			["Premier|spineshatter"] = { 4, 5, -14, 1120 },
			["Brubru|spineshatter"] = { 4, 4, 14, 257 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 1156 },
			["Forksache|spineshatter"] = { 5, 3, 16, 1170 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 1376 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 1378 },
			["Nennx|spineshatter"] = { 5, 3, 23, 1193 },
			["Visender|spineshatter"] = { 4, 4, 20, 1158 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 1099 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 1103 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 103 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 1086 },
			["Skullords|spineshatter"] = { 0, 5, -52, 1065 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 165 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 1129 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 165 },
			["Saptain|spineshatter"] = { 0, 3, -29, 15 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 1303 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 1425 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 1102 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 1327 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 992 },
			["Mblol|spineshatter"] = { 4, 0, 21, 989 },
			["Brubru|spineshatter"] = { 0, 1, -11, 974 },
		},
	},
}

