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
	built = 1795928312,
	builtText = "2026-11-28 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 5, 2, -14, 21 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Notwzbx|dreamscythe"] = { 1, 6, -9, 101 },
			["Ryanin|dreamscythe"] = { 5, 2, -14, 21 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 74 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 76 },
			["Gzlol|dreamscythe"] = { 0, 1, -8, 101 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 21 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 101 },
			["Gzlol|dreamscythe"] = { 4, 13, -103, 101 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 335 },
			["Belgas|nightslayer"] = { 6, 0, 27, 218 },
			["Nesq|nightslayer"] = { 6, 0, 26, 220 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 74 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 76 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 21 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 101 },
			["Gzlol|dreamscythe"] = { 4, 13, -103, 101 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 335 },
			["Belgas|nightslayer"] = { 6, 0, 27, 218 },
			["Nesq|nightslayer"] = { 6, 0, 26, 220 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 74 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 76 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 40, 23, -17, 21 },
			["Gzlol|dreamscythe"] = { 18, 23, -56, 101 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 101 },
			["Xczv|dreamscythe"] = { 15, 9, -27, 335 },
			["Shigekazu|nightslayer"] = { 14, 8, -17, 1361 },
			["Wílleh|nightslayer"] = { 14, 8, -17, 1361 },
			["Floridachico|nightslayer"] = { 3, 6, -1, 1312 },
			["Belgas|nightslayer"] = { 6, 0, 27, 218 },
			["Nesq|nightslayer"] = { 6, 0, 26, 220 },
			["Jgwentwertj|dreamscythe"] = { 0, 5, -22, 1181 },
			["Pwnsaur|dreamscythe"] = { 0, 5, -25, 1181 },
			["Bbangzz|dreamscythe"] = { 2, 0, 19, 1221 },
			["Clothfaté|nightslayer"] = { 2, 0, 14, 1267 },
			["Kasupi|nightslayer"] = { 2, 0, 9, 1255 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 74 },
			["Shikumunss|dreamscythe"] = { 2, 0, 19, 1223 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 76 },
		},
	},
}

