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
	built = 1796331557,
	builtText = "2026-12-03 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 13, 5, 67, 45 },
			["Clivv|spineshatter"] = { 10, 6, 79, 45 },
			["Daisyqt|spineshatter"] = { 10, 6, 79, 45 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 45 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 45 },
			["Wushen|spineshatter"] = { 3, 5, -55, 45 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 45 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 45 },
			["Nutcracky|spineshatter"] = { 0, 1, -10, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 13, 5, 67, 45 },
			["Clivv|spineshatter"] = { 10, 6, 79, 45 },
			["Daisyqt|spineshatter"] = { 10, 6, 79, 45 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 45 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 163 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 45 },
			["Wushen|spineshatter"] = { 3, 5, -55, 45 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 164 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 45 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 45 },
			["Nutcracky|spineshatter"] = { 0, 1, -10, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 13, 5, 67, 45 },
			["Clivv|spineshatter"] = { 10, 6, 79, 45 },
			["Daisyqt|spineshatter"] = { 10, 6, 79, 45 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 45 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 163 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 45 },
			["Wushen|spineshatter"] = { 3, 5, -55, 45 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 164 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 45 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 45 },
			["Szh|spineshatter"] = { 3, 0, 21, 225 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 225 },
			["Léxington|spineshatter"] = { 2, 0, 13, 315 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 315 },
			["Nutcracky|spineshatter"] = { 0, 1, -10, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 13, 5, 67, 45 },
			["Clivv|spineshatter"] = { 10, 6, 79, 45 },
			["Daisyqt|spineshatter"] = { 10, 6, 79, 45 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 45 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 163 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 45 },
			["Wushen|spineshatter"] = { 3, 5, -55, 45 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 164 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 45 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 45 },
			["Szh|spineshatter"] = { 3, 0, 21, 225 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 225 },
			["Léxington|spineshatter"] = { 2, 0, 13, 315 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 315 },
			["Nutcracky|spineshatter"] = { 0, 1, -10, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 13, 13, 49, 45 },
			["Daisyqt|spineshatter"] = { 13, 13, 48, 45 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 45 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 45 },
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 1305 },
			["Hurtie|spineshatter"] = { 9, 2, 37, 1236 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 1408 },
			["Primár|spineshatter"] = { 6, 5, -34, 1408 },
			["Zanven|spineshatter"] = { 9, 2, 34, 1236 },
			["Nutcracky|spineshatter"] = { 5, 4, 7, 45 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 163 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 45 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 1372 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 1437 },
			["Wushen|spineshatter"] = { 3, 5, -55, 45 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 164 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 45 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 45 },
			["Szh|spineshatter"] = { 3, 0, 21, 225 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 225 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 1305 },
			["Léxington|spineshatter"] = { 2, 0, 13, 315 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 315 },
			["Takbirlol|spineshatter"] = { 0, 1, -15, 1305 },
		},
	},
}

