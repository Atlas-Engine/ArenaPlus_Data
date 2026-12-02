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
	built = 1796227162,
	builtText = "2026-12-02 10:59 AM",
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
			["Ellilol|thunderstrike"] = { 24, 24, -78, 1061 },
			["Shadøwsfall|thunderstrike"] = { 24, 24, -78, 1065 },
			["Clivv|spineshatter"] = { 21, 21, 18, 950 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 948 },
			["Brubru|spineshatter"] = { 25, 14, 172, 1005 },
			["Lorsh|spineshatter"] = { 25, 14, 88, 1083 },
			["Agaj|thunderstrike"] = { 19, 12, 61, 1005 },
			["Zapahsexa|thunderstrike"] = { 19, 12, 61, 1007 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 1105 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 1104 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 1001 },
			["Mblol|spineshatter"] = { 13, 10, 1, 1040 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 1005 },
			["Sprö|spineshatter"] = { 10, 9, 13, 1005 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 1005 },
			["Delivers|spineshatter"] = { 11, 7, 32, 1203 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 1185 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 1026 },
			["Nudl|spineshatter"] = { 9, 7, 14, 1002 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 1034 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 1100 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 1061 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 1113 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 987 },
			["Forksache|spineshatter"] = { 6, 7, -38, 1060 },
			["Nennx|spineshatter"] = { 6, 7, -9, 1059 },
			["Weavex|spineshatter"] = { 6, 6, -30, 1005 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 1405 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 1169 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 1005 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 1365 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 1134 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 1029 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 1059 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 1005 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 1134 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 1060 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 1005 },
			["Doko|spineshatter"] = { 6, 3, 15, 1237 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 1020 },
			["Walida|spineshatter"] = { 6, 3, 15, 1237 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 1246 },
			["Klissang|spineshatter"] = { 3, 5, -33, 1185 },
			["Djznx|thunderstrike"] = { 5, 2, 23, 1322 },
			["Flobby|spineshatter"] = { 4, 3, 34, 1160 },
			["Maraani|thunderstrike"] = { 5, 2, 17, 1317 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 1160 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 1070 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 1249 },
			["Praysx|spineshatter"] = { 2, 2, -39, 1250 },
			["Léxington|spineshatter"] = { 1, 2, -18, 952 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 951 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 1143 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 1139 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 1202 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 1270 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 1249 },
			["Praysx|spineshatter"] = { 1, 0, 3, 1250 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 1077 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 984 },
			["Palabola|spineshatter"] = { 14, 0, 54, 984 },
			["Bonjohny|spineshatter"] = { 8, 3, -30, 1270 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 1249 },
			["Praysx|spineshatter"] = { 8, 3, 5, 1250 },
			["Scratm|spineshatter"] = { 8, 3, -47, 1263 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 1111 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 1102 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 1111 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 1108 },
		},
	},
}

