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
	built = 1796104717,
	builtText = "2026-12-01 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[3] = {
			["Nashraketh|dreamscythe"] = { 5, 1, 0, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Duudah|nightslayer"] = { 6, 4, -29, 101 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 145 },
			["Mopz|nightslayer"] = { 8, 2, 35, 135 },
			["Gzlol|dreamscythe"] = { 7, 2, 10, 161 },
			["Ryanin|dreamscythe"] = { 2, 3, -31, 161 },
			["Notwzbx|dreamscythe"] = { 1, 1, 0, 161 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 161 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 113 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 113 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 113 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 32 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 109 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 15, 5, 8, 161 },
			["Notwzbx|dreamscythe"] = { 7, 5, -27, 161 },
			["Ryanin|dreamscythe"] = { 8, 3, -12, 161 },
			["Duudah|nightslayer"] = { 6, 4, -29, 101 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 145 },
			["Mopz|nightslayer"] = { 8, 2, 35, 135 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 282 },
			["Tycat|nightslayer"] = { 5, 0, 0, 282 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 243 },
			["Ploh|nightslayer"] = { 1, 1, 13, 183 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 161 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 113 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 113 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 113 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 32 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 109 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 32, 5, 39, 161 },
			["Gzlol|dreamscythe"] = { 28, 6, 67, 161 },
			["Notwzbx|dreamscythe"] = { 7, 5, -27, 161 },
			["Duudah|nightslayer"] = { 6, 4, -29, 101 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 145 },
			["Mopz|nightslayer"] = { 8, 2, 35, 135 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 282 },
			["Tycat|nightslayer"] = { 5, 0, 0, 282 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 243 },
			["Ploh|nightslayer"] = { 1, 1, 13, 183 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 161 },
			["Johnn|nightslayer"] = { 1, 0, 6, 521 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 521 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 113 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 113 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 113 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 32 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 109 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 38, 5, 72, 161 },
			["Gzlol|dreamscythe"] = { 31, 10, 52, 161 },
			["Notwzbx|dreamscythe"] = { 13, 5, 6, 161 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 1313 },
			["Ðade|nightslayer"] = { 11, 2, 39, 1317 },
			["Duudah|nightslayer"] = { 6, 4, -29, 101 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 145 },
			["Mopz|nightslayer"] = { 8, 2, 35, 135 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 1391 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 282 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 1332 },
			["Tycat|nightslayer"] = { 5, 0, 0, 282 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 243 },
			["Ploh|nightslayer"] = { 1, 1, 13, 183 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 161 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 1385 },
			["Johnn|nightslayer"] = { 1, 0, 6, 521 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 521 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 11, 1, 27, 113 },
			["Ärk|dreamscythe"] = { 11, 1, 41, 113 },
			["Healtheory|dreamscythe"] = { 11, 1, 29, 113 },
			["Nashraketh|dreamscythe"] = { 11, 1, 26, 32 },
			["Windprocs|dreamscythe"] = { 11, 1, 29, 109 },
		},
	},
}

