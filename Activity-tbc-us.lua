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
	built = 1796079516,
	builtText = "2026-11-30 05:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 1, 59, 101 },
			["Ryanin|dreamscythe"] = { 13, 1, 34, 101 },
			["Johnn|nightslayer"] = { 1, 0, 6, 101 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 101 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 1, 59, 101 },
			["Ryanin|dreamscythe"] = { 13, 1, 34, 101 },
			["Johnn|nightslayer"] = { 1, 0, 6, 101 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 101 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 1, 59, 101 },
			["Ryanin|dreamscythe"] = { 13, 1, 34, 101 },
			["Johnn|nightslayer"] = { 1, 0, 6, 101 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 101 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 24, 6, 33, 101 },
			["Gzlol|dreamscythe"] = { 18, 6, 52, 101 },
			["Notwzbx|dreamscythe"] = { 11, 3, 52, 1001 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 893 },
			["Ðade|nightslayer"] = { 11, 2, 39, 897 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 1132 },
			["Mopz|nightslayer"] = { 8, 3, 36, 1125 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 971 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 912 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 965 },
			["Johnn|nightslayer"] = { 1, 0, 6, 101 },
			["Probear|nightslayer"] = { 0, 1, -6, 1081 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 101 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 1082 },
			["Probear|nightslayer"] = { 4, 0, 7, 1081 },
			["Showhan|nightslayer"] = { 4, 0, 8, 1088 },
		},
	},
}

