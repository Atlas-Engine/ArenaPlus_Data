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
	built = 1796075914,
	builtText = "2026-11-30 04:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 1, 59, 41 },
			["Ryanin|dreamscythe"] = { 13, 1, 34, 41 },
			["Johnn|nightslayer"] = { 1, 0, 6, 41 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 1, 59, 41 },
			["Ryanin|dreamscythe"] = { 13, 1, 34, 41 },
			["Johnn|nightslayer"] = { 1, 0, 6, 41 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 41 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 1, 59, 41 },
			["Ryanin|dreamscythe"] = { 13, 1, 34, 41 },
			["Johnn|nightslayer"] = { 1, 0, 6, 41 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 41 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 13, 1, 59, 41 },
			["Ryanin|dreamscythe"] = { 13, 1, 34, 41 },
			["Johnn|nightslayer"] = { 1, 0, 6, 41 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 41 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 30, 9, 43, 41 },
			["Gzlol|dreamscythe"] = { 18, 6, 52, 41 },
			["Notwzbx|dreamscythe"] = { 11, 3, 52, 941 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 833 },
			["Ðade|nightslayer"] = { 11, 2, 39, 836 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 1072 },
			["Mopz|nightslayer"] = { 8, 3, 36, 1065 },
			["Kiyt|dreamscythe"] = { 3, 5, -15, 1394 },
			["Xczv|dreamscythe"] = { 3, 5, -36, 1395 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 911 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 852 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 905 },
			["Johnn|nightslayer"] = { 1, 0, 6, 41 },
			["Probear|nightslayer"] = { 0, 1, -6, 1021 },
			["Safeduelist|nightslayer"] = { 1, 0, 6, 41 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 1022 },
			["Probear|nightslayer"] = { 4, 0, 7, 1021 },
			["Showhan|nightslayer"] = { 4, 0, 8, 1028 },
		},
	},
}

