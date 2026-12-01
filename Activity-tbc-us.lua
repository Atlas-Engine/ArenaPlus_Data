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
	built = 1796097514,
	builtText = "2026-11-30 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 25 },
			["Mopz|nightslayer"] = { 8, 2, 35, 15 },
			["Gzlol|dreamscythe"] = { 7, 2, 10, 41 },
			["Ryanin|dreamscythe"] = { 2, 3, -31, 41 },
			["Duudah|nightslayer"] = { 2, 1, -8, 41 },
			["Notwzbx|dreamscythe"] = { 1, 1, 0, 41 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 41 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 6, 0, 27, 41 },
			["Ärk|dreamscythe"] = { 6, 0, 35, 39 },
			["Healtheory|dreamscythe"] = { 6, 0, 28, 41 },
			["Nashraketh|dreamscythe"] = { 6, 0, 26, 41 },
			["Windprocs|dreamscythe"] = { 6, 0, 28, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 3, -12, 41 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 25 },
			["Mopz|nightslayer"] = { 8, 2, 35, 15 },
			["Gzlol|dreamscythe"] = { 7, 2, 10, 41 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 162 },
			["Tycat|nightslayer"] = { 5, 0, 0, 162 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 123 },
			["Duudah|nightslayer"] = { 2, 1, -8, 41 },
			["Notwzbx|dreamscythe"] = { 1, 1, 0, 41 },
			["Ploh|nightslayer"] = { 1, 1, 13, 63 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 41 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 6, 0, 27, 41 },
			["Ärk|dreamscythe"] = { 6, 0, 35, 39 },
			["Healtheory|dreamscythe"] = { 6, 0, 28, 41 },
			["Nashraketh|dreamscythe"] = { 6, 0, 26, 41 },
			["Windprocs|dreamscythe"] = { 6, 0, 28, 41 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 19, 4, 5, 41 },
			["Gzlol|dreamscythe"] = { 15, 5, 8, 41 },
			["Notwzbx|dreamscythe"] = { 7, 5, -27, 41 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 25 },
			["Mopz|nightslayer"] = { 8, 2, 35, 15 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 162 },
			["Tycat|nightslayer"] = { 5, 0, 0, 162 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 123 },
			["Duudah|nightslayer"] = { 2, 1, -8, 41 },
			["Ploh|nightslayer"] = { 1, 1, 13, 63 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 41 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 6, 0, 27, 41 },
			["Ärk|dreamscythe"] = { 6, 0, 35, 39 },
			["Healtheory|dreamscythe"] = { 6, 0, 28, 41 },
			["Nashraketh|dreamscythe"] = { 6, 0, 26, 41 },
			["Windprocs|dreamscythe"] = { 6, 0, 28, 41 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 32, 5, 39, 41 },
			["Gzlol|dreamscythe"] = { 28, 6, 67, 41 },
			["Notwzbx|dreamscythe"] = { 7, 5, -27, 41 },
			["Lizzygrey|nightslayer"] = { 8, 2, 37, 25 },
			["Mopz|nightslayer"] = { 8, 2, 35, 15 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 162 },
			["Tycat|nightslayer"] = { 5, 0, 0, 162 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 123 },
			["Duudah|nightslayer"] = { 2, 1, -8, 41 },
			["Ploh|nightslayer"] = { 1, 1, 13, 63 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 41 },
			["Johnn|nightslayer"] = { 1, 0, 6, 401 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 401 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 6, 0, 27, 41 },
			["Ärk|dreamscythe"] = { 6, 0, 35, 39 },
			["Healtheory|dreamscythe"] = { 6, 0, 28, 41 },
			["Nashraketh|dreamscythe"] = { 6, 0, 26, 41 },
			["Windprocs|dreamscythe"] = { 6, 0, 28, 41 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 41, 9, 38, 41 },
			["Gzlol|dreamscythe"] = { 31, 10, 52, 41 },
			["Lizzygrey|nightslayer"] = { 14, 4, 74, 25 },
			["Mopz|nightslayer"] = { 14, 4, 70, 15 },
			["Notwzbx|dreamscythe"] = { 13, 5, 6, 41 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 1193 },
			["Ðade|nightslayer"] = { 11, 2, 39, 1196 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 1271 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 162 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 1212 },
			["Tycat|nightslayer"] = { 5, 0, 0, 162 },
			["Duranabolol|nightslayer"] = { 0, 3, -49, 123 },
			["Duudah|nightslayer"] = { 2, 1, -8, 41 },
			["Ploh|nightslayer"] = { 1, 1, 13, 63 },
			["Spiffaru|nightslayer"] = { 1, 1, 9, 41 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 1265 },
			["Johnn|nightslayer"] = { 1, 0, 6, 401 },
			["Probear|nightslayer"] = { 0, 1, -6, 1381 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 401 },
		},
		[3] = {
			["Analitic|dreamscythe"] = { 6, 0, 27, 41 },
			["Ärk|dreamscythe"] = { 6, 0, 35, 39 },
			["Healtheory|dreamscythe"] = { 6, 0, 28, 41 },
			["Nashraketh|dreamscythe"] = { 6, 0, 26, 41 },
			["Windprocs|dreamscythe"] = { 6, 0, 28, 41 },
			["Nytyny|nightslayer"] = { 4, 0, 16, 1382 },
			["Probear|nightslayer"] = { 4, 0, 7, 1381 },
			["Showhan|nightslayer"] = { 4, 0, 8, 1388 },
		},
	},
}

