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
	built = 1796119112,
	builtText = "2026-12-01 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Notwzbx|dreamscythe"] = { 1, 1, -15, 41 },
			["Gzlol|dreamscythe"] = { 1, 0, 10, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ariiana|nightslayer"] = { 8, 0, 9, 93 },
			["Swåcked|nightslayer"] = { 8, 0, 50, 94 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 83 },
			["Notwzbx|dreamscythe"] = { 1, 1, -15, 41 },
			["Gzlol|dreamscythe"] = { 1, 0, 10, 41 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Notwzbx|dreamscythe"] = { 12, 6, -35, 41 },
			["Ryanin|dreamscythe"] = { 12, 6, -60, 192 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 93 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 221 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 94 },
			["Duudah|nightslayer"] = { 4, 3, -21, 341 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 83 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 200 },
			["Gzlol|dreamscythe"] = { 2, 3, -12, 41 },
			["Cemog|nightslayer"] = { 0, 1, -10, 221 },
			["Vism|nightslayer"] = { 0, 1, -10, 221 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 5, 1, 0, 353 },
			["Ärk|dreamscythe"] = { 5, 1, 6, 352 },
			["Healtheory|dreamscythe"] = { 5, 1, 1, 352 },
			["Nashraketh|dreamscythe"] = { 5, 1, 0, 272 },
			["Windprocs|dreamscythe"] = { 5, 1, 1, 349 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 31, 10, -55, 192 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 41 },
			["Gzlol|dreamscythe"] = { 17, 8, -4, 41 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 93 },
			["Duudah|nightslayer"] = { 6, 4, -29, 341 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 221 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 385 },
			["Mopz|nightslayer"] = { 8, 2, 35, 375 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 94 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 83 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 200 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 522 },
			["Tycat|nightslayer"] = { 5, 0, 0, 522 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 483 },
			["Ploh|nightslayer"] = { 1, 1, 13, 423 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 401 },
			["Cemog|nightslayer"] = { 0, 1, -10, 221 },
			["Vism|nightslayer"] = { 0, 1, -10, 221 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 353 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 352 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 352 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 272 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 349 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 44, 11, -21, 192 },
			["Gzlol|dreamscythe"] = { 30, 9, 55, 41 },
			["Notwzbx|dreamscythe"] = { 19, 11, -62, 41 },
			["Ariiana|nightslayer"] = { 10, 0, 17, 93 },
			["Duudah|nightslayer"] = { 6, 4, -29, 341 },
			["Kinkysblues|nightslayer"] = { 9, 1, 42, 221 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 385 },
			["Mopz|nightslayer"] = { 8, 2, 35, 375 },
			["Swåcked|nightslayer"] = { 10, 0, 78, 94 },
			["Erestala|dreamscythe"] = { 4, 3, 12, 83 },
			["Dillytree|dreamscythe"] = { 2, 3, 14, 200 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 522 },
			["Tycat|nightslayer"] = { 5, 0, 0, 522 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 483 },
			["Ploh|nightslayer"] = { 1, 1, 13, 423 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 401 },
			["Cemog|nightslayer"] = { 0, 1, -10, 221 },
			["Johnn|nightslayer"] = { 1, 0, 6, 761 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 761 },
			["Vism|nightslayer"] = { 0, 1, -10, 221 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 353 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 352 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 352 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 272 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 349 },
		},
	},
}

