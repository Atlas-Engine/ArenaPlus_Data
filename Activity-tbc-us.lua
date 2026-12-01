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
	built = 1796090315,
	builtText = "2026-11-30 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Fannypacker|nightslayer"] = { 5, 0, 0, 42 },
			["Tycat|nightslayer"] = { 5, 0, 0, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 11, 1, 17, 170 },
			["Gzlol|dreamscythe"] = { 8, 3, -2, 101 },
			["Notwzbx|dreamscythe"] = { 6, 4, -27, 101 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 42 },
			["Tycat|nightslayer"] = { 5, 0, 0, 42 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 24, 2, 51, 170 },
			["Gzlol|dreamscythe"] = { 21, 4, 57, 101 },
			["Notwzbx|dreamscythe"] = { 6, 4, -27, 101 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 42 },
			["Tycat|nightslayer"] = { 5, 0, 0, 42 },
			["Johnn|nightslayer"] = { 1, 0, 6, 281 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 281 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 24, 2, 51, 170 },
			["Gzlol|dreamscythe"] = { 21, 4, 57, 101 },
			["Notwzbx|dreamscythe"] = { 6, 4, -27, 101 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 42 },
			["Tycat|nightslayer"] = { 5, 0, 0, 42 },
			["Johnn|nightslayer"] = { 1, 0, 6, 281 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 281 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 35, 7, 50, 170 },
			["Gzlol|dreamscythe"] = { 26, 9, 50, 101 },
			["Notwzbx|dreamscythe"] = { 12, 4, 6, 101 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 1073 },
			["Ðade|nightslayer"] = { 11, 2, 39, 1077 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 1312 },
			["Mopz|nightslayer"] = { 8, 3, 36, 1305 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 1151 },
			["Fannypacker|nightslayer"] = { 5, 0, 0, 42 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 1092 },
			["Tycat|nightslayer"] = { 5, 0, 0, 42 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 1145 },
			["Johnn|nightslayer"] = { 1, 0, 6, 281 },
			["Probear|nightslayer"] = { 0, 1, -6, 1261 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 281 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 1262 },
			["Probear|nightslayer"] = { 4, 0, 7, 1261 },
			["Showhan|nightslayer"] = { 4, 0, 8, 1268 },
		},
	},
}

