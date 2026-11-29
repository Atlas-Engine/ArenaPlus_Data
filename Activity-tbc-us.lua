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
	built = 1795924711,
	builtText = "2026-11-28 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Notwzbx|dreamscythe"] = { 1, 6, -9, 41 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 14 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 16 },
			["Gzlol|dreamscythe"] = { 0, 1, -8, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Notwzbx|dreamscythe"] = { 1, 6, -9, 41 },
			["Ryanin|dreamscythe"] = { 1, 6, -22, 158 },
			["Belgas|nightslayer"] = { 6, 0, 27, 158 },
			["Nesq|nightslayer"] = { 6, 0, 26, 160 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 14 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 16 },
			["Gzlol|dreamscythe"] = { 0, 1, -8, 41 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 41 },
			["Ryanin|dreamscythe"] = { 16, 10, -5, 158 },
			["Gzlol|dreamscythe"] = { 4, 13, -103, 41 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 275 },
			["Belgas|nightslayer"] = { 6, 0, 27, 158 },
			["Nesq|nightslayer"] = { 6, 0, 26, 160 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 14 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 16 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 41 },
			["Ryanin|dreamscythe"] = { 16, 10, -5, 158 },
			["Gzlol|dreamscythe"] = { 4, 13, -103, 41 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 275 },
			["Belgas|nightslayer"] = { 6, 0, 27, 158 },
			["Nesq|nightslayer"] = { 6, 0, 26, 160 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 14 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 16 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 35, 21, -3, 158 },
			["Gzlol|dreamscythe"] = { 18, 23, -56, 41 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 41 },
			["Xczv|dreamscythe"] = { 15, 9, -27, 275 },
			["Shigekazu|nightslayer"] = { 14, 8, -17, 1301 },
			["Wílleh|nightslayer"] = { 14, 8, -17, 1301 },
			["Floridachico|nightslayer"] = { 3, 6, -1, 1252 },
			["Belgas|nightslayer"] = { 6, 0, 27, 158 },
			["Nesq|nightslayer"] = { 6, 0, 26, 160 },
			["Jgwentwertj|dreamscythe"] = { 0, 5, -22, 1121 },
			["Pwnsaur|dreamscythe"] = { 0, 5, -25, 1121 },
			["Thundersháft|nightslayer"] = { 0, 3, -21, 1437 },
			["Bbangzz|dreamscythe"] = { 2, 0, 19, 1161 },
			["Clothfaté|nightslayer"] = { 2, 0, 14, 1207 },
			["Kasupi|nightslayer"] = { 2, 0, 9, 1195 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 14 },
			["Shikumunss|dreamscythe"] = { 2, 0, 19, 1163 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 16 },
		},
	},
}

