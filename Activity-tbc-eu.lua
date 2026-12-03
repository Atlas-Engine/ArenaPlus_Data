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
	built = 1796335159,
	builtText = "2026-12-03 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nutcracky|spineshatter"] = { 4, 6, -14, 24 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 10 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 13, 5, 67, 105 },
			["Clivv|spineshatter"] = { 10, 6, 79, 105 },
			["Daisyqt|spineshatter"] = { 10, 6, 79, 105 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 105 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 24 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 10 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 105 },
			["Wushen|spineshatter"] = { 3, 5, -55, 105 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 105 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 105 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 54 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 13, 5, 67, 105 },
			["Clivv|spineshatter"] = { 10, 6, 79, 105 },
			["Daisyqt|spineshatter"] = { 10, 6, 79, 105 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 105 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 24 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 10 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 223 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 105 },
			["Wushen|spineshatter"] = { 3, 5, -55, 105 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 224 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 105 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 105 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 54 },
			["Szh|spineshatter"] = { 3, 0, 21, 285 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Xiaohong|spineshatter"] = { 13, 5, 67, 105 },
			["Clivv|spineshatter"] = { 10, 6, 79, 105 },
			["Daisyqt|spineshatter"] = { 10, 6, 79, 105 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 105 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 24 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 10 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 223 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 105 },
			["Wushen|spineshatter"] = { 3, 5, -55, 105 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 224 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 105 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 105 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 54 },
			["Szh|spineshatter"] = { 3, 0, 21, 285 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 285 },
			["Léxington|spineshatter"] = { 2, 0, 13, 375 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 375 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 13, 13, 49, 105 },
			["Daisyqt|spineshatter"] = { 13, 13, 48, 105 },
			["Nutcracky|spineshatter"] = { 9, 10, -7, 24 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 105 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 105 },
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 1365 },
			["Hurtie|spineshatter"] = { 9, 2, 37, 1296 },
			["Zanven|spineshatter"] = { 9, 2, 34, 1296 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 10 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 223 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 105 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 1432 },
			["Wushen|spineshatter"] = { 3, 5, -55, 105 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 224 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 105 },
			["Takbirlol|spineshatter"] = { 3, 4, -30, 54 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 105 },
			["Szh|spineshatter"] = { 3, 0, 21, 285 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 285 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 1365 },
			["Léxington|spineshatter"] = { 2, 0, 13, 375 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 375 },
		},
	},
}

