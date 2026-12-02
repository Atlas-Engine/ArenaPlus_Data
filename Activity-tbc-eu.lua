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
	built = 1796245162,
	builtText = "2026-12-02 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 1, 0, 7, 49 },
			["Shadøwsfall|thunderstrike"] = { 1, 0, 7, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 9, 3, 61, 49 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 49 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 138 },
			["Vidykravicka|thunderstrike"] = { 5, 2, -19, 138 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 9, 3, 61, 49 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 49 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 138 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 138 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 9, 3, 61, 49 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 49 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 138 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 138 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 21, 18, 1250 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 1248 },
			["Ellilol|thunderstrike"] = { 18, 11, 47, 49 },
			["Shadøwsfall|thunderstrike"] = { 18, 11, 47, 49 },
			["Mblol|spineshatter"] = { 13, 9, 22, 1340 },
			["Notagainqt|spineshatter"] = { 13, 9, 22, 1305 },
			["Vidykravicka|thunderstrike"] = { 14, 6, -22, 138 },
			["Agaj|thunderstrike"] = { 12, 7, 53, 1305 },
			["Sprö|spineshatter"] = { 10, 9, 13, 1305 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 1305 },
			["Zapahsexa|thunderstrike"] = { 12, 7, 53, 1307 },
			["Amahasala|spineshatter"] = { 9, 7, 46, 1301 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 1326 },
			["Lyswr|spineshatter"] = { 8, 8, 30, 1405 },
			["Nudl|spineshatter"] = { 9, 7, 14, 1302 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 1334 },
			["Zalguu|spineshatter"] = { 8, 8, 30, 1404 },
			["Ilovejade|spineshatter"] = { 9, 6, -57, 1400 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 1361 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 1287 },
			["Brubru|spineshatter"] = { 7, 6, 43, 1305 },
			["Forksache|spineshatter"] = { 6, 7, -38, 1360 },
			["Lorsh|spineshatter"] = { 7, 6, 26, 1383 },
			["Nennx|spineshatter"] = { 6, 7, -9, 1359 },
			["Itsrng|spineshatter"] = { 6, 6, 81, 1413 },
			["Weavex|spineshatter"] = { 6, 6, -30, 1305 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 1305 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 1329 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 1359 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 138 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 1305 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 1360 },
			["Orcabrina|spineshatter"] = { 6, 3, 11, 1434 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 1320 },
			["Sustanøn|spineshatter"] = { 6, 3, 10, 1434 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 1370 },
			["Léxington|spineshatter"] = { 1, 2, -18, 1252 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 1251 },
			["Fikozui|spineshatter"] = { 1, 1, 2, 1439 },
		},
		[3] = {
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 1284 },
			["Palabola|spineshatter"] = { 14, 0, 54, 1284 },
			["Crabzxtrapzx|spineshatter"] = { 9, 1, -15, 1411 },
			["Moscuerta|spineshatter"] = { 5, 5, -90, 1402 },
			["Tbchypè|spineshatter"] = { 9, 1, 6, 1411 },
			["Tchadow|spineshatter"] = { 9, 1, 30, 1377 },
			["Íspøvéð|spineshatter"] = { 4, 1, -17, 1408 },
		},
	},
}

