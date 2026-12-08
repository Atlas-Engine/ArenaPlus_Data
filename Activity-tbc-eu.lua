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
	built = 1796741963,
	builtText = "2026-12-08 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 45 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 45 },
			["Saptain|spineshatter"] = { 0, 2, -19, 45 },
			["Träkniv|spineshatter"] = { 2, 0, 12, 45 },
			["Nutcracky|spineshatter"] = { 0, 1, -6, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 3, -22, 137 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 45 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 45 },
			["Saptain|spineshatter"] = { 0, 2, -19, 45 },
			["Träkniv|spineshatter"] = { 2, 0, 12, 45 },
			["Nutcracky|spineshatter"] = { 0, 1, -6, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 3, -22, 137 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 45 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 45 },
			["Saptain|spineshatter"] = { 0, 2, -19, 45 },
			["Träkniv|spineshatter"] = { 2, 0, 12, 45 },
			["Nutcracky|spineshatter"] = { 0, 1, -6, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 0, 3, -22, 137 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 45 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 45 },
			["Saptain|spineshatter"] = { 0, 2, -19, 45 },
			["Träkniv|spineshatter"] = { 2, 0, 12, 45 },
			["Nutcracky|spineshatter"] = { 0, 1, -6, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 879 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 1028 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 889 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 1033 },
			["Nutcracky|spineshatter"] = { 11, 17, -38, 45 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 902 },
			["Clivv|spineshatter"] = { 12, 9, 36, 878 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 872 },
			["Quernx|spineshatter"] = { 18, 3, -3, 878 },
			["Defaulto|spineshatter"] = { 12, 4, 14, 1036 },
			["Visender|spineshatter"] = { 12, 4, 76, 1038 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 974 },
			["Tìes|spineshatter"] = { 10, 3, 61, 1055 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 1125 },
			["Primár|spineshatter"] = { 10, 2, 85, 1125 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 1021 },
			["Delivers|spineshatter"] = { 6, 5, -11, 1125 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 1131 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 1081 },
			["Koeter|spineshatter"] = { 6, 4, -25, 945 },
			["Luxani|spineshatter"] = { 8, 2, -14, 1351 },
			["Tamár|spineshatter"] = { 6, 4, -26, 945 },
			["Weavex|spineshatter"] = { 8, 2, -12, 1330 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 999 },
			["Premier|spineshatter"] = { 4, 5, -14, 1000 },
			["Brubru|spineshatter"] = { 4, 4, 14, 137 },
			["Forksache|spineshatter"] = { 5, 3, 16, 1050 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 1256 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 1258 },
			["Nennx|spineshatter"] = { 5, 3, 23, 1073 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 979 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 983 },
			["Skullords|spineshatter"] = { 0, 7, -64, 945 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 966 },
			["Chevchenko|thunderstrike"] = { 3, 0, 26, 45 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 1009 },
			["Jokersmoker|thunderstrike"] = { 3, 0, 25, 45 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 1332 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 1183 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 1305 },
			["Saptain|spineshatter"] = { 0, 2, -19, 45 },
			["Träkniv|spineshatter"] = { 2, 0, 12, 45 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 982 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 1207 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 872 },
			["Mblol|spineshatter"] = { 4, 0, 21, 869 },
			["Brubru|spineshatter"] = { 0, 1, -11, 854 },
		},
	},
}

