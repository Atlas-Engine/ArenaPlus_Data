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
	built = 1796324359,
	builtText = "2026-12-03 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Agaj|thunderstrike"] = { 5, 3, -22, 43 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Agaj|thunderstrike"] = { 5, 3, -22, 43 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 44 },
			["Szh|spineshatter"] = { 3, 0, 21, 105 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Agaj|thunderstrike"] = { 5, 3, -22, 43 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 44 },
			["Szh|spineshatter"] = { 3, 0, 21, 105 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 105 },
			["Léxington|spineshatter"] = { 2, 0, 13, 195 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 195 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Agaj|thunderstrike"] = { 5, 3, -22, 43 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 44 },
			["Szh|spineshatter"] = { 3, 0, 21, 105 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 105 },
			["Léxington|spineshatter"] = { 2, 0, 13, 195 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 195 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 1185 },
			["Ellilol|thunderstrike"] = { 9, 3, 61, 1369 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 1369 },
			["Hurtie|spineshatter"] = { 9, 2, 37, 1116 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 1288 },
			["Primár|spineshatter"] = { 6, 5, -34, 1288 },
			["Zanven|spineshatter"] = { 9, 2, 34, 1116 },
			["Clivv|spineshatter"] = { 3, 7, -30, 1100 },
			["Daisyqt|spineshatter"] = { 3, 7, -31, 1098 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 43 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 1252 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 1254 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 1317 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 44 },
			["Szh|spineshatter"] = { 3, 0, 21, 105 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 105 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 1185 },
			["Léxington|spineshatter"] = { 2, 0, 13, 195 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 195 },
			["Japuni|spineshatter"] = { 1, 0, 2, 1355 },
			["Morphh|spineshatter"] = { 1, 0, 2, 1359 },
			["Takbirlol|spineshatter"] = { 0, 1, -15, 1185 },
		},
	},
}

