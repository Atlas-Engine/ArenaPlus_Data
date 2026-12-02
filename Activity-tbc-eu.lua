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
	built = 1796248763,
	builtText = "2026-12-02 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Imgæy|spineshatter"] = { 6, 5, -27, 28 },
			["Primár|spineshatter"] = { 6, 5, -34, 28 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 9, 3, 61, 109 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 109 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 28 },
			["Primár|spineshatter"] = { 6, 5, -34, 28 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 57 },
			["Japuni|spineshatter"] = { 1, 0, 2, 95 },
			["Morphh|spineshatter"] = { 1, 0, 2, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 9, 3, 61, 109 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 109 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 28 },
			["Primár|spineshatter"] = { 6, 5, -34, 28 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 198 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 198 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 57 },
			["Japuni|spineshatter"] = { 1, 0, 2, 95 },
			["Morphh|spineshatter"] = { 1, 0, 2, 99 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 9, 3, 61, 109 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 109 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 28 },
			["Primár|spineshatter"] = { 6, 5, -34, 28 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 198 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 198 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 57 },
			["Japuni|spineshatter"] = { 1, 0, 2, 95 },
			["Morphh|spineshatter"] = { 1, 0, 2, 99 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 21, 18, 1310 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 1308 },
			["Ellilol|thunderstrike"] = { 18, 11, 47, 109 },
			["Shadøwsfall|thunderstrike"] = { 18, 11, 47, 109 },
			["Mblol|spineshatter"] = { 13, 9, 22, 1400 },
			["Notagainqt|spineshatter"] = { 13, 9, 22, 1365 },
			["Vidykravicka|thunderstrike"] = { 14, 6, -22, 198 },
			["Agaj|thunderstrike"] = { 12, 7, 53, 1365 },
			["Sprö|spineshatter"] = { 10, 9, 13, 1365 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 1365 },
			["Zapahsexa|thunderstrike"] = { 12, 7, 53, 1367 },
			["Amahasala|spineshatter"] = { 9, 7, 46, 1361 },
			["Izabelyrg|spineshatter"] = { 9, 7, 83, 1386 },
			["Nudl|spineshatter"] = { 9, 7, 14, 1362 },
			["Pinkwidow|spineshatter"] = { 9, 7, 56, 1394 },
			["Invinciblexx|spineshatter"] = { 9, 6, -57, 1421 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 1347 },
			["Brubru|spineshatter"] = { 7, 6, 43, 1365 },
			["Forksache|spineshatter"] = { 6, 7, -38, 1420 },
			["Nennx|spineshatter"] = { 6, 7, -9, 1419 },
			["Weavex|spineshatter"] = { 6, 6, -30, 1365 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 28 },
			["Primár|spineshatter"] = { 6, 5, -34, 28 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 1365 },
			["Reakwon|spineshatter"] = { 7, 3, 81, 1389 },
			["Rotarepmi|thunderstrike"] = { 6, 4, 5, 1419 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 198 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 1365 },
			["Vetó|thunderstrike"] = { 6, 4, 17, 1420 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 1380 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 57 },
			["Imzomba|spineshatter"] = { 1, 3, -37, 1430 },
			["Léxington|spineshatter"] = { 1, 2, -18, 1312 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 1311 },
			["Japuni|spineshatter"] = { 1, 0, 2, 95 },
			["Morphh|spineshatter"] = { 1, 0, 2, 99 },
		},
		[3] = {
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 1344 },
			["Palabola|spineshatter"] = { 14, 0, 54, 1344 },
			["Tchadow|spineshatter"] = { 9, 1, 30, 1437 },
		},
	},
}

