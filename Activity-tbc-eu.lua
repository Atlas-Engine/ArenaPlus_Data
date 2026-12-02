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
	built = 1796241562,
	builtText = "2026-12-02 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 8, 3, 54, 57 },
			["Shadøwsfall|thunderstrike"] = { 8, 3, 54, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 8, 3, 54, 57 },
			["Shadøwsfall|thunderstrike"] = { 8, 3, 54, 57 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 78 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 78 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 8, 3, 54, 57 },
			["Shadøwsfall|thunderstrike"] = { 8, 3, 54, 57 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 78 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 78 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 8, 3, 54, 57 },
			["Shadøwsfall|thunderstrike"] = { 8, 3, 54, 57 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 78 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 78 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 30, 27, -42, 57 },
			["Clivv|spineshatter"] = { 21, 21, 18, 1190 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 1188 },
			["Brubru|spineshatter"] = { 19, 12, 120, 1245 },
			["Ellilol|thunderstrike"] = { 17, 11, 40, 57 },
			["Lorsh|spineshatter"] = { 18, 9, 96, 1323 },
			["Lyswr|spineshatter"] = { 15, 12, 50, 1345 },
			["Mblol|spineshatter"] = { 13, 10, 1, 1280 },
			["Notagainqt|spineshatter"] = { 13, 10, 1, 1245 },
			["Zalguu|spineshatter"] = { 13, 9, 76, 1344 },
			["Vidykravicka|thunderstrike"] = { 14, 6, -22, 78 },
			["Agaj|thunderstrike"] = { 12, 7, 53, 1245 },
			["Sprö|spineshatter"] = { 10, 9, 13, 1245 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 1245 },
			["Zapahsexa|thunderstrike"] = { 12, 7, 53, 1247 },
			["Druidcoachx|spineshatter"] = { 11, 7, -9, 1425 },
			["Amahasala|spineshatter"] = { 9, 7, 46, 1241 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 1266 },
			["Nudl|spineshatter"] = { 9, 7, 14, 1242 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 1274 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 1340 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 1301 },
			["Itsrng|spineshatter"] = { 7, 7, 99, 1353 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 1227 },
			["Forksache|spineshatter"] = { 6, 7, -38, 1300 },
			["Nennx|spineshatter"] = { 6, 7, -9, 1299 },
			["Weavex|spineshatter"] = { 6, 6, -30, 1245 },
			["Cræbxz|spineshatter"] = { 6, 4, -66, 1409 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 1245 },
			["Orcabrina|spineshatter"] = { 6, 4, -7, 1374 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 1269 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 1299 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 78 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 1245 },
			["Sustanøn|spineshatter"] = { 6, 4, -8, 1374 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 1300 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 1260 },
			["Klissang|spineshatter"] = { 3, 5, -33, 1425 },
			["Flobby|spineshatter"] = { 4, 3, 34, 1400 },
			["Rejverka|spineshatter"] = { 4, 3, 33, 1400 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 1310 },
			["Léxington|spineshatter"] = { 1, 2, -18, 1192 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 1191 },
			["Deathdealér|spineshatter"] = { 1, 1, -4, 1383 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 1379 },
		},
		[3] = {
			["Tchadow|spineshatter"] = { 15, 4, -5, 1317 },
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 1224 },
			["Palabola|spineshatter"] = { 14, 0, 54, 1224 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 1351 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 1342 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 1351 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 1348 },
		},
	},
}

