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
	built = 1796230761,
	builtText = "2026-12-02 11:59 AM",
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
			["Ellilol|thunderstrike"] = { 24, 24, -78, 1121 },
			["Shadøwsfall|thunderstrike"] = { 24, 24, -78, 1125 },
			["Clivv|spineshatter"] = { 21, 21, 18, 1010 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 1008 },
			["Brubru|spineshatter"] = { 25, 14, 172, 1065 },
			["Lorsh|spineshatter"] = { 25, 14, 88, 1143 },
			["Agaj|thunderstrike"] = { 19, 12, 61, 1065 },
			["Zapahsexa|thunderstrike"] = { 19, 12, 61, 1067 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 1165 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 1164 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 1061 },
			["Mblol|spineshatter"] = { 13, 10, 1, 1100 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 1065 },
			["Sprö|spineshatter"] = { 10, 9, 13, 1065 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 1065 },
			["Delivers|spineshatter"] = { 11, 7, 32, 1263 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 1245 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 1086 },
			["Nudl|spineshatter"] = { 9, 7, 14, 1062 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 1094 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 1160 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 1121 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 1173 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 1047 },
			["Forksache|spineshatter"] = { 6, 7, -38, 1120 },
			["Nennx|spineshatter"] = { 6, 7, -9, 1119 },
			["Weavex|spineshatter"] = { 6, 6, -30, 1065 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 1229 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 1065 },
			["Monstertilin|thunderstrike"] = { 5, 5, 7, 1425 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 1194 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 1089 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 1119 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 1065 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 1194 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 1120 },
			["Vidykravicka|thunderstrike"] = { 6, 4, -14, 1065 },
			["Doko|spineshatter"] = { 6, 3, 15, 1297 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 1080 },
			["Walida|spineshatter"] = { 6, 3, 15, 1297 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 1306 },
			["Klissang|spineshatter"] = { 3, 5, -33, 1245 },
			["Djznx|thunderstrike"] = { 5, 2, 23, 1382 },
			["Flobby|spineshatter"] = { 4, 3, 34, 1220 },
			["Maraani|thunderstrike"] = { 5, 2, 17, 1377 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 1220 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 1130 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 1309 },
			["Praysx|spineshatter"] = { 2, 2, -39, 1310 },
			["Léxington|spineshatter"] = { 1, 2, -18, 1012 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 1011 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 1203 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 1199 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 1262 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 1330 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 1309 },
			["Praysx|spineshatter"] = { 1, 0, 3, 1310 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 1137 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 1044 },
			["Palabola|spineshatter"] = { 14, 0, 54, 1044 },
			["Bonjohny|spineshatter"] = { 8, 3, -30, 1330 },
			["Mdmaxlockx|spineshatter"] = { 8, 3, -31, 1309 },
			["Praysx|spineshatter"] = { 8, 3, 5, 1310 },
			["Scratm|spineshatter"] = { 8, 3, -47, 1323 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 1171 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 1162 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 1170 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 1168 },
		},
	},
}

