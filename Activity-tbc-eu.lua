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
	built = 1796338756,
	builtText = "2026-12-03 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 25 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 44 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 43 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 25 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 165 },
			["Clivv|spineshatter"] = { 10, 6, 79, 165 },
			["Daisyqt|spineshatter"] = { 10, 6, 79, 165 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 165 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 84 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 44 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 43 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 70 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 165 },
			["Wushen|spineshatter"] = { 3, 5, -55, 165 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 165 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 165 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 114 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 25 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 165 },
			["Clivv|spineshatter"] = { 10, 6, 79, 165 },
			["Daisyqt|spineshatter"] = { 10, 6, 79, 165 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 165 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 84 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 44 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 43 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 70 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 283 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 165 },
			["Wushen|spineshatter"] = { 3, 5, -55, 165 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 284 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 165 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 165 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 114 },
			["Szh|spineshatter"] = { 3, 0, 21, 345 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 25 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 165 },
			["Clivv|spineshatter"] = { 10, 6, 79, 165 },
			["Daisyqt|spineshatter"] = { 10, 6, 79, 165 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 165 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 84 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 44 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 43 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 70 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 283 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 165 },
			["Wushen|spineshatter"] = { 3, 5, -55, 165 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 284 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 165 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 165 },
			["Takbirlol|spineshatter"] = { 3, 3, -15, 114 },
			["Szh|spineshatter"] = { 3, 0, 21, 345 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 345 },
			["Léxington|spineshatter"] = { 2, 0, 13, 435 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 435 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 13, 13, 49, 165 },
			["Daisyqt|spineshatter"] = { 13, 13, 48, 165 },
			["Shadowteenx|spineshatter"] = { 15, 6, 59, 25 },
			["Xiaohong|spineshatter"] = { 13, 5, 67, 165 },
			["Izabelyrg|spineshatter"] = { 13, 3, 71, 165 },
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 1425 },
			["Hurtie|spineshatter"] = { 9, 2, 37, 1356 },
			["Nutcracky|spineshatter"] = { 4, 7, -24, 84 },
			["Zanven|spineshatter"] = { 9, 2, 34, 1356 },
			["Ilovejade|spineshatter"] = { 7, 3, -39, 44 },
			["Invinciblexx|spineshatter"] = { 7, 3, -39, 43 },
			["Sheezlong|spineshatter"] = { 6, 4, 44, 70 },
			["Agaj|thunderstrike"] = { 5, 3, -22, 283 },
			["Bheorn|spineshatter"] = { 3, 5, -61, 165 },
			["Wushen|spineshatter"] = { 3, 5, -55, 165 },
			["Zapahsexa|thunderstrike"] = { 5, 3, -22, 284 },
			["Itsrng|spineshatter"] = { 4, 3, 32, 165 },
			["Takbirlol|spineshatter"] = { 3, 4, -30, 114 },
			["Pørksláyer|spineshatter"] = { 4, 2, -8, 165 },
			["Szh|spineshatter"] = { 3, 0, 21, 345 },
			["Thadoraa|spineshatter"] = { 3, 0, 22, 345 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 1425 },
			["Léxington|spineshatter"] = { 2, 0, 13, 435 },
			["Tiffster|spineshatter"] = { 2, 0, 15, 435 },
		},
	},
}

