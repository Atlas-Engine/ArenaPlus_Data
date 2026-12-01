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
	built = 1796115512,
	builtText = "2026-12-01 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ariiana|nightslayer"] = { 8, 0, 9, 33 },
			["Swåcked|nightslayer"] = { 8, 0, 50, 34 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 23 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 12, 6, -60, 132 },
			["Notwzbx|dreamscythe"] = { 11, 5, -20, 161 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 33 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 161 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 34 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 23 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 140 },
			["Gzlol|dreamscythe"] = { 1, 3, -22, 161 },
			["Cemog|nightslayer"] = { 0, 1, -10, 161 },
			["Vism|nightslayer"] = { 0, 1, -10, 161 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 14, 9, -91, 132 },
			["Notwzbx|dreamscythe"] = { 12, 6, -20, 161 },
			["Gzlol|dreamscythe"] = { 8, 5, -12, 161 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 33 },
			["Duudah|nightslayer"] = { 6, 4, -29, 281 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 161 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 325 },
			["Mopz|nightslayer"] = { 8, 2, 35, 315 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 34 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 23 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 140 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 341 },
			["Cemog|nightslayer"] = { 0, 1, -10, 161 },
			["Vism|nightslayer"] = { 0, 1, -10, 161 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 293 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 292 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 292 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 212 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 289 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 44, 11, -21, 132 },
			["Gzlol|dreamscythe"] = { 29, 9, 45, 161 },
			["Notwzbx|dreamscythe"] = { 18, 10, -47, 161 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 33 },
			["Duudah|nightslayer"] = { 6, 4, -29, 281 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 161 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 325 },
			["Mopz|nightslayer"] = { 8, 2, 35, 315 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 34 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 23 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 140 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 462 },
			["Tycat|nightslayer"] = { 5, 0, 0, 462 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 423 },
			["Ploh|nightslayer"] = { 1, 1, 13, 363 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 341 },
			["Cemog|nightslayer"] = { 0, 1, -10, 161 },
			["Johnn|nightslayer"] = { 1, 0, 6, 701 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 701 },
			["Vism|nightslayer"] = { 0, 1, -10, 161 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 293 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 292 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 292 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 212 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 289 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 44, 11, -21, 132 },
			["Gzlol|dreamscythe"] = { 29, 9, 45, 161 },
			["Notwzbx|dreamscythe"] = { 18, 10, -47, 161 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 33 },
			["Duudah|nightslayer"] = { 6, 4, -29, 281 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 161 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 325 },
			["Mopz|nightslayer"] = { 8, 2, 35, 315 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 34 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 23 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 140 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 462 },
			["Tycat|nightslayer"] = { 5, 0, 0, 462 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 423 },
			["Ploh|nightslayer"] = { 1, 1, 13, 363 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 341 },
			["Cemog|nightslayer"] = { 0, 1, -10, 161 },
			["Johnn|nightslayer"] = { 1, 0, 6, 701 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 701 },
			["Vism|nightslayer"] = { 0, 1, -10, 161 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 293 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 292 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 292 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 212 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 289 },
		},
	},
}

