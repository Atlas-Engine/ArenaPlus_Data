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
	built = 1796122712,
	builtText = "2026-12-01 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 3, 0, 0, 59 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ariiana|nightslayer"] = { 8, 0, 9, 153 },
			["Swåcked|nightslayer"] = { 8, 0, 50, 154 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 143 },
			["Ryanin|dreamscythe"] = { 3, 0, 0, 59 },
			["Notwzbx|dreamscythe"] = { 1, 1, -15, 101 },
			["Gzlol|dreamscythe"] = { 1, 0, 10, 101 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 15, 6, -60, 59 },
			["Notwzbx|dreamscythe"] = { 12, 6, -35, 101 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 153 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 281 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 154 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 143 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 260 },
			["Gzlol|dreamscythe"] = { 2, 3, -12, 101 },
			["Cemog|nightslayer"] = { 0, 1, -10, 281 },
			["Vism|nightslayer"] = { 0, 1, -10, 281 },
		},
		[3] = {
			["Nashraketh|dreamscythe"] = { 5, 1, 0, 332 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 34, 10, -55, 59 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 101 },
			["Gzlol|dreamscythe"] = { 17, 8, -4, 101 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 153 },
			["Duudah|nightslayer"] = { 6, 4, -29, 401 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 281 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 445 },
			["Mopz|nightslayer"] = { 8, 2, 35, 435 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 154 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 143 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 260 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 582 },
			["Tycat|nightslayer"] = { 5, 0, 0, 582 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 543 },
			["Ploh|nightslayer"] = { 1, 1, 13, 483 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 461 },
			["Cemog|nightslayer"] = { 0, 1, -10, 281 },
			["Vism|nightslayer"] = { 0, 1, -10, 281 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 413 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 412 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 412 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 332 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 409 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 47, 11, -21, 59 },
			["Gzlol|dreamscythe"] = { 30, 9, 55, 101 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 101 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 153 },
			["Duudah|nightslayer"] = { 6, 4, -29, 401 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 281 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 445 },
			["Mopz|nightslayer"] = { 8, 2, 35, 435 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 154 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 143 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 260 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 582 },
			["Tycat|nightslayer"] = { 5, 0, 0, 582 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 543 },
			["Ploh|nightslayer"] = { 1, 1, 13, 483 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 461 },
			["Cemog|nightslayer"] = { 0, 1, -10, 281 },
			["Johnn|nightslayer"] = { 1, 0, 6, 821 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 821 },
			["Vism|nightslayer"] = { 0, 1, -10, 281 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 413 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 412 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 412 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 332 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 409 },
		},
	},
}

