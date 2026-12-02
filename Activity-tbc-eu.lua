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
	built = 1796234358,
	builtText = "2026-12-02 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Vidykravicka|thunderstrike"] = { 3, 0, 11, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Vidykravicka|thunderstrike"] = { 3, 0, 11, 15 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Vidykravicka|thunderstrike"] = { 3, 0, 11, 15 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Vidykravicka|thunderstrike"] = { 3, 0, 11, 15 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 22, 24, -96, 1181 },
			["Shadøwsfall|thunderstrike"] = { 22, 24, -96, 1185 },
			["Clivv|spineshatter"] = { 21, 21, 18, 1070 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 1068 },
			["Brubru|spineshatter"] = { 19, 12, 120, 1125 },
			["Lorsh|spineshatter"] = { 18, 9, 96, 1203 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 1225 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 1224 },
			["Amahasala|spineshatter"] = { 14, 12, 17, 1121 },
			["Mblol|spineshatter"] = { 13, 10, 1, 1160 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 1125 },
			["Agaj|thunderstrike"] = { 12, 7, 53, 1125 },
			["Sprö|spineshatter"] = { 10, 9, 13, 1125 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 1125 },
			["Zapahsexa|thunderstrike"] = { 12, 7, 53, 1127 },
			["Delivers|spineshatter"] = { 11, 7, 32, 1323 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 1305 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 1146 },
			["Nudl|spineshatter"] = { 9, 7, 14, 1122 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 1154 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 1220 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 1181 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 1233 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 1107 },
			["Forksache|spineshatter"] = { 6, 7, -38, 1179 },
			["Nennx|spineshatter"] = { 6, 7, -9, 1179 },
			["Vidykravicka|thunderstrike"] = { 9, 4, -3, 15 },
			["Weavex|spineshatter"] = { 6, 6, -30, 1125 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 1289 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 1125 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 1253 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 1149 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 1178 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 1125 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 1254 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 1180 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 1139 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 1366 },
			["Doko|spineshatter"] = { 6, 2, 31, 1357 },
			["Klissang|spineshatter"] = { 3, 5, -33, 1305 },
			["Walida|spineshatter"] = { 6, 2, 31, 1357 },
			["Flobby|spineshatter"] = { 4, 3, 34, 1280 },
			["Maraani|thunderstrike"] = { 5, 2, 17, 1437 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 1280 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 1189 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 1369 },
			["Praysx|spineshatter"] = { 2, 2, -39, 1370 },
			["Léxington|spineshatter"] = { 1, 2, -18, 1071 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 1071 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 1263 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 1259 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 1322 },
		},
		[2] = {
			["Bonjohny|spineshatter"] = { 1, 0, 4, 1390 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 1369 },
			["Praysx|spineshatter"] = { 1, 0, 3, 1370 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 1197 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 1104 },
			["Palabola|spineshatter"] = { 14, 0, 54, 1103 },
			["Bonjohny|spineshatter"] = { 7, 3, -34, 1390 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 1231 },
			["Mdmaxlockx|spineshatter"] = { 7, 3, -35, 1369 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 1222 },
			["Praysx|spineshatter"] = { 7, 3, 0, 1370 },
			["Scratm|spineshatter"] = { 7, 3, -50, 1383 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 1230 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 1227 },
		},
	},
}

