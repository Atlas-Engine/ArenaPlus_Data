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
	built = 1796745558,
	builtText = "2026-12-08 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Tìes|spineshatter"] = { 5, 2, -7, 35 },
			["Träkniv|spineshatter"] = { 4, 1, 29, 43 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Tìes|spineshatter"] = { 5, 2, -7, 35 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 43 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 105 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 105 },
			["Saptain|spineshatter"] = { 0, 2, -19, 105 },
			["Nutcracky|spineshatter"] = { 0, 1, -6, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Tìes|spineshatter"] = { 5, 2, -7, 35 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 43 },
			["Brubru|spineshatter"] = { 0, 3, -22, 197 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 105 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 105 },
			["Saptain|spineshatter"] = { 0, 2, -19, 105 },
			["Nutcracky|spineshatter"] = { 0, 1, -6, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Tìes|spineshatter"] = { 5, 2, -7, 35 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 43 },
			["Brubru|spineshatter"] = { 0, 3, -22, 197 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 105 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 105 },
			["Saptain|spineshatter"] = { 0, 2, -19, 105 },
			["Nutcracky|spineshatter"] = { 0, 1, -6, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 939 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 1088 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 949 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 1092 },
			["Nutcracky|spineshatter"] = { 11, 17, -38, 105 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 962 },
			["Clivv|spineshatter"] = { 12, 9, 36, 938 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 932 },
			["Quernx|spineshatter"] = { 18, 3, -3, 938 },
			["Tìes|spineshatter"] = { 15, 5, 54, 35 },
			["Visender|spineshatter"] = { 12, 4, 76, 1098 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 1034 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 1185 },
			["Primár|spineshatter"] = { 10, 2, 85, 1185 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 1081 },
			["Delivers|spineshatter"] = { 6, 5, -11, 1185 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 1191 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 1141 },
			["Koeter|spineshatter"] = { 6, 4, -25, 1005 },
			["Luxani|spineshatter"] = { 8, 2, -14, 1411 },
			["Tamár|spineshatter"] = { 6, 4, -26, 1005 },
			["Weavex|spineshatter"] = { 8, 2, -12, 1390 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 1059 },
			["Premier|spineshatter"] = { 4, 5, -14, 1060 },
			["Brubru|spineshatter"] = { 4, 4, 14, 197 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 1096 },
			["Forksache|spineshatter"] = { 5, 3, 16, 1110 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 1316 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 1318 },
			["Nennx|spineshatter"] = { 5, 3, 23, 1132 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 1039 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 1043 },
			["Skullords|spineshatter"] = { 0, 7, -64, 1005 },
			["Träkniv|spineshatter"] = { 6, 1, 41, 43 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 1026 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 105 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 1069 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 105 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 1392 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 1243 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 1365 },
			["Saptain|spineshatter"] = { 0, 2, -19, 105 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 1042 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 1267 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 932 },
			["Mblol|spineshatter"] = { 4, 0, 21, 929 },
			["Brubru|spineshatter"] = { 0, 1, -11, 914 },
		},
	},
}

