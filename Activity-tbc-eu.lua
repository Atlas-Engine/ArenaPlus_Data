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
	built = 1796237964,
	builtText = "2026-12-02 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 18 },
			["Vidykravicka|thunderstrike"] = { 5, 2, -19, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 18 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 18 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 18 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 18 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 18 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 22, 24, -96, 1241 },
			["Shadøwsfall|thunderstrike"] = { 22, 24, -96, 1245 },
			["Clivv|spineshatter"] = { 21, 21, 18, 1130 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 1128 },
			["Brubru|spineshatter"] = { 19, 12, 120, 1185 },
			["Lorsh|spineshatter"] = { 18, 9, 96, 1263 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 1285 },
			["Zalguu|spineshatter"] = { 15, 12, 50, 1284 },
			["Mblol|spineshatter"] = { 13, 10, 1, 1220 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 1185 },
			["Vidykravicka|thunderstrike"] = { 14, 6, -22, 18 },
			["Agaj|thunderstrike"] = { 12, 7, 53, 1185 },
			["Sprö|spineshatter"] = { 10, 9, 13, 1185 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 1185 },
			["Zapahsexa|thunderstrike"] = { 12, 7, 53, 1187 },
			["Delivers|spineshatter"] = { 11, 7, 32, 1383 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 1365 },
			["Amahasala|spineshatter"] = { 9, 7, 46, 1181 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 1206 },
			["Nudl|spineshatter"] = { 9, 7, 14, 1182 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 1214 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 1281 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 1241 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 1293 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 1167 },
			["Forksache|spineshatter"] = { 6, 7, -38, 1240 },
			["Nennx|spineshatter"] = { 6, 7, -9, 1239 },
			["Weavex|spineshatter"] = { 6, 6, -30, 1185 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 1349 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 1185 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 1314 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 1209 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 1239 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 18 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 1185 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 1314 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 1240 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 1200 },
			["Blazedx|spineshatter"] = { 3, 5, -33, 1426 },
			["Doko|spineshatter"] = { 6, 2, 31, 1418 },
			["Klissang|spineshatter"] = { 3, 5, -33, 1365 },
			["Walida|spineshatter"] = { 6, 2, 31, 1417 },
			["Flobby|spineshatter"] = { 4, 3, 34, 1340 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 1340 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 1250 },
			["Mdmaxlockx|spineshatter"] = { 2, 2, 6, 1429 },
			["Praysx|spineshatter"] = { 2, 2, -39, 1430 },
			["Léxington|spineshatter"] = { 1, 2, -18, 1132 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 1131 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 1323 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 1319 },
			["Soulmoo|spineshatter"] = { 1, 1, -13, 1382 },
		},
		[2] = {
			["Mdmaxlockx|spineshatter"] = { 1, 0, 3, 1429 },
			["Praysx|spineshatter"] = { 1, 0, 3, 1430 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 1257 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 1164 },
			["Palabola|spineshatter"] = { 14, 0, 54, 1164 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 1291 },
			["Mdmaxlockx|spineshatter"] = { 7, 3, -35, 1429 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 1282 },
			["Praysx|spineshatter"] = { 7, 3, 0, 1430 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 1291 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 1288 },
		},
	},
}

