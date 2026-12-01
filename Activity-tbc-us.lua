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
	built = 1796101115,
	builtText = "2026-11-30 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 4, 3, -21, 41 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 5, 1, 0, 53 },
			["Ärk|dreamscythe"] = { 5, 1, 6, 53 },
			["Healtheory|dreamscythe"] = { 5, 1, 1, 52 },
			["Windprocs|dreamscythe"] = { 5, 1, 1, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 3, -12, 101 },
			["Duudah|nightslayer"] = { 6, 4, -29, 41 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 85 },
			["Mopz|nightslayer"] = { 8, 2, 35, 75 },
			["Gzlol|dreamscythe"] = { 7, 2, 10, 101 },
			["Notwzbx|dreamscythe"] = { 1, 1, 0, 101 },
			["Ploh|nightslayer"] = { 1, 1, 13, 123 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 101 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 53 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 53 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 52 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 49 },
			["Nashraketh|dreamscythe"] = { 6, 0, 26, 101 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 19, 4, 5, 101 },
			["Gzlol|dreamscythe"] = { 15, 5, 8, 101 },
			["Notwzbx|dreamscythe"] = { 7, 5, -27, 101 },
			["Duudah|nightslayer"] = { 6, 4, -29, 41 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 85 },
			["Mopz|nightslayer"] = { 8, 2, 35, 75 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 222 },
			["Tycat|nightslayer"] = { 5, 0, 0, 222 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 183 },
			["Ploh|nightslayer"] = { 1, 1, 13, 123 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 101 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 53 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 53 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 52 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 49 },
			["Nashraketh|dreamscythe"] = { 6, 0, 26, 101 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 32, 5, 39, 101 },
			["Gzlol|dreamscythe"] = { 28, 6, 67, 101 },
			["Notwzbx|dreamscythe"] = { 7, 5, -27, 101 },
			["Duudah|nightslayer"] = { 6, 4, -29, 41 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 85 },
			["Mopz|nightslayer"] = { 8, 2, 35, 75 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 222 },
			["Tycat|nightslayer"] = { 5, 0, 0, 222 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 183 },
			["Ploh|nightslayer"] = { 1, 1, 13, 123 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 101 },
			["Johnn|nightslayer"] = { 1, 0, 6, 461 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 461 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 53 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 53 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 52 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 49 },
			["Nashraketh|dreamscythe"] = { 6, 0, 26, 101 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 38, 5, 72, 101 },
			["Gzlol|dreamscythe"] = { 31, 10, 52, 101 },
			["Notwzbx|dreamscythe"] = { 13, 5, 6, 101 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 1253 },
			["Ðade|nightslayer"] = { 11, 2, 39, 1257 },
			["Duudah|nightslayer"] = { 6, 4, -29, 41 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 85 },
			["Mopz|nightslayer"] = { 8, 2, 35, 75 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 1331 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 222 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 1272 },
			["Tycat|nightslayer"] = { 5, 0, 0, 222 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 183 },
			["Ploh|nightslayer"] = { 1, 1, 13, 123 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 101 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 1325 },
			["Johnn|nightslayer"] = { 1, 0, 6, 461 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 461 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 53 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 53 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 52 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 49 },
			["Nashraketh|dreamscythe"] = { 6, 0, 26, 101 },
		},
	},
}

