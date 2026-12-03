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
	built = 1796255961,
	builtText = "2026-12-02 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 45 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 45 },
			["Takbirlol|spineshatter"] = { 0, 1, -15, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 45 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 148 },
			["Primár|spineshatter"] = { 6, 5, -34, 148 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 112 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 114 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 177 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 45 },
			["Takbirlol|spineshatter"] = { 0, 1, -15, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 45 },
			["Ellilol|thunderstrike"] = { 9, 3, 61, 229 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 229 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 148 },
			["Primár|spineshatter"] = { 6, 5, -34, 148 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 318 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 112 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 114 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 177 },
			["Vidykravicka|thunderstrike"] = { 5, 2, -19, 318 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 45 },
			["Japuni|spineshatter"] = { 1, 0, 2, 215 },
			["Morphh|spineshatter"] = { 1, 0, 2, 219 },
			["Takbirlol|spineshatter"] = { 0, 1, -15, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 45 },
			["Ellilol|thunderstrike"] = { 9, 3, 61, 229 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 229 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 148 },
			["Primár|spineshatter"] = { 6, 5, -34, 148 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 318 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 318 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 112 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 114 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 177 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 45 },
			["Japuni|spineshatter"] = { 1, 0, 2, 215 },
			["Morphh|spineshatter"] = { 1, 0, 2, 219 },
			["Takbirlol|spineshatter"] = { 0, 1, -15, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 45 },
			["Ellilol|thunderstrike"] = { 9, 3, 61, 229 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 229 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 148 },
			["Primár|spineshatter"] = { 6, 5, -34, 148 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 318 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 318 },
			["Clivv|spineshatter"] = { 6, 2, 31, 1430 },
			["Daisyqt|spineshatter"] = { 6, 2, 31, 1428 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 112 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 114 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 177 },
			["Léxington|spineshatter"] = { 1, 2, -18, 1432 },
			["Tiffster|spineshatter"] = { 1, 2, -14, 1431 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 45 },
			["Japuni|spineshatter"] = { 1, 0, 2, 215 },
			["Morphh|spineshatter"] = { 1, 0, 2, 219 },
			["Takbirlol|spineshatter"] = { 0, 1, -15, 45 },
		},
	},
}

