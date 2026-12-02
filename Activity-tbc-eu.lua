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
	built = 1796252364,
	builtText = "2026-12-02 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 52 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Imgæy|spineshatter"] = { 6, 5, -27, 88 },
			["Primár|spineshatter"] = { 6, 5, -34, 88 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 52 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 54 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 117 },
			["Ellilol|thunderstrike"] = { 1, 0, 7, 169 },
			["Japuni|spineshatter"] = { 1, 0, 2, 155 },
			["Morphh|spineshatter"] = { 1, 0, 2, 159 },
			["Shadøwsfall|thunderstrike"] = { 1, 0, 7, 169 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 9, 3, 61, 169 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 169 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 88 },
			["Primár|spineshatter"] = { 6, 5, -34, 88 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 258 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 258 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 52 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 54 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 117 },
			["Japuni|spineshatter"] = { 1, 0, 2, 155 },
			["Morphh|spineshatter"] = { 1, 0, 2, 159 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 9, 3, 61, 169 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 169 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 88 },
			["Primár|spineshatter"] = { 6, 5, -34, 88 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 258 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 258 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 52 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 54 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 117 },
			["Japuni|spineshatter"] = { 1, 0, 2, 155 },
			["Morphh|spineshatter"] = { 1, 0, 2, 159 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 21, 21, 18, 1370 },
			["Daisyqt|spineshatter"] = { 21, 21, 17, 1368 },
			["Notagainqt|spineshatter"] = { 13, 9, 22, 1425 },
			["Vidykravicka|thunderstrike"] = { 14, 6, -22, 258 },
			["Agaj|thunderstrike"] = { 12, 7, 53, 1425 },
			["Sprö|spineshatter"] = { 10, 9, 13, 1425 },
			["ßéstcømp|spineshatter"] = { 10, 9, -29, 1425 },
			["Zapahsexa|thunderstrike"] = { 12, 7, 53, 1427 },
			["Amahasala|spineshatter"] = { 9, 7, 46, 1421 },
			["Nudl|spineshatter"] = { 9, 7, 14, 1422 },
			["Sákuråßurst|spineshatter"] = { 9, 5, -78, 1407 },
			["Brubru|spineshatter"] = { 7, 6, 43, 1425 },
			["Ellilol|thunderstrike"] = { 9, 3, 61, 169 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 169 },
			["Weavex|spineshatter"] = { 6, 6, -30, 1425 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 88 },
			["Primár|spineshatter"] = { 6, 5, -34, 88 },
			["Enhbeastx|spineshatter"] = { 7, 3, 37, 1425 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 258 },
			["Senikss|thunderstrike"] = { 6, 4, -27, 1425 },
			["Setupxd|spineshatter"] = { 6, 3, -7, 1440 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 52 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 54 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 117 },
			["Léxington|spineshatter"] = { 1, 2, -18, 1372 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 1371 },
			["Japuni|spineshatter"] = { 1, 0, 2, 155 },
			["Morphh|spineshatter"] = { 1, 0, 2, 159 },
		},
		[3] = {
			["Lôlgroundit|spineshatter"] = { 15, 0, 61, 1404 },
			["Palabola|spineshatter"] = { 14, 0, 54, 1404 },
		},
	},
}

