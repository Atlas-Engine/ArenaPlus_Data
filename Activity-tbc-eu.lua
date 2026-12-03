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
	built = 1796313563,
	builtText = "2026-12-03 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Léxington|spineshatter"] = { 2, 0, 13, 15 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Léxington|spineshatter"] = { 2, 0, 13, 15 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 15 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Léxington|spineshatter"] = { 2, 0, 13, 15 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 15 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Léxington|spineshatter"] = { 2, 0, 13, 15 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 15 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 1005 },
			["Ellilol|thunderstrike"] = { 9, 3, 61, 1189 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 1189 },
			["Hurtie|spineshatter"] = { 9, 2, 37, 936 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 1108 },
			["Primár|spineshatter"] = { 6, 5, -34, 1108 },
			["Zanven|spineshatter"] = { 9, 2, 34, 936 },
			["Clivv|spineshatter"] = { 3, 7, -30, 920 },
			["Daisyqt|spineshatter"] = { 3, 7, -31, 918 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 1278 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 1278 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 1072 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 1074 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 1137 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 1005 },
			["Léxington|spineshatter"] = { 2, 0, 13, 15 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 15 },
			["Japuni|spineshatter"] = { 1, 0, 2, 1175 },
			["Morphh|spineshatter"] = { 1, 0, 2, 1179 },
			["Takbirlol|spineshatter"] = { 0, 1, -15, 1005 },
		},
	},
}

