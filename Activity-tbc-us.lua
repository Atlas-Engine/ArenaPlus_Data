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

ns.ACTIVITY_BY_REGION["tbc-us"] = {
	built = 1796111915,
	builtText = "2026-12-01 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 12, 6, -60, 72 },
			["Notwzbx|dreamscythe"] = { 11, 5, -20, 101 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 101 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 80 },
			["Gzlol|dreamscythe"] = { 1, 3, -22, 101 },
			["Ariiana|nightslayer"] = { 2, 0, 8, 101 },
			["Swåcked|nightslayer"] = { 2, 0, 28, 101 },
			["Cemog|nightslayer"] = { 0, 1, -10, 101 },
			["Vism|nightslayer"] = { 0, 1, -10, 101 },
		},
		[3] = {
			["Nashraketh|dreamscythe"] = { 5, 1, 0, 152 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 20, 9, -72, 72 },
			["Notwzbx|dreamscythe"] = { 12, 6, -20, 101 },
			["Gzlol|dreamscythe"] = { 8, 5, -12, 101 },
			["Duudah|nightslayer"] = { 6, 4, -29, 221 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 101 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 265 },
			["Mopz|nightslayer"] = { 8, 2, 35, 255 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 80 },
			["Ariiana|nightslayer"] = { 2, 0, 8, 101 },
			["Ploh|nightslayer"] = { 1, 1, 13, 303 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 281 },
			["Swåcked|nightslayer"] = { 2, 0, 28, 101 },
			["Cemog|nightslayer"] = { 0, 1, -10, 101 },
			["Vism|nightslayer"] = { 0, 1, -10, 101 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 233 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 233 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 232 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 152 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 229 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 44, 11, -21, 72 },
			["Gzlol|dreamscythe"] = { 29, 9, 45, 101 },
			["Notwzbx|dreamscythe"] = { 18, 10, -47, 101 },
			["Duudah|nightslayer"] = { 6, 4, -29, 221 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 101 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 265 },
			["Mopz|nightslayer"] = { 8, 2, 35, 255 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 80 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 402 },
			["Tycat|nightslayer"] = { 5, 0, 0, 402 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 363 },
			["Ariiana|nightslayer"] = { 2, 0, 8, 101 },
			["Ploh|nightslayer"] = { 1, 1, 13, 303 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 281 },
			["Swåcked|nightslayer"] = { 2, 0, 28, 101 },
			["Cemog|nightslayer"] = { 0, 1, -10, 101 },
			["Johnn|nightslayer"] = { 1, 0, 6, 641 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 641 },
			["Vism|nightslayer"] = { 0, 1, -10, 101 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 233 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 233 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 232 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 152 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 229 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 44, 11, -21, 72 },
			["Gzlol|dreamscythe"] = { 29, 9, 45, 101 },
			["Notwzbx|dreamscythe"] = { 18, 10, -47, 101 },
			["Couchman|dreamscythe"] = { 2, 8, -29, 1433 },
			["Ðade|nightslayer"] = { 8, 2, 25, 1437 },
			["Duudah|nightslayer"] = { 6, 4, -29, 221 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 101 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 265 },
			["Mopz|nightslayer"] = { 8, 2, 35, 255 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 80 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 402 },
			["Tycat|nightslayer"] = { 5, 0, 0, 402 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 363 },
			["Ariiana|nightslayer"] = { 2, 0, 8, 101 },
			["Ploh|nightslayer"] = { 1, 1, 13, 303 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 281 },
			["Swåcked|nightslayer"] = { 2, 0, 28, 101 },
			["Cemog|nightslayer"] = { 0, 1, -10, 101 },
			["Johnn|nightslayer"] = { 1, 0, 6, 641 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 641 },
			["Vism|nightslayer"] = { 0, 1, -10, 101 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 233 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 233 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 232 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 152 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 229 },
		},
	},
}

