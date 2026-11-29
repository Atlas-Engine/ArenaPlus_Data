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
	built = 1795931911,
	builtText = "2026-11-29 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Notwzbx|dreamscythe"] = { 1, 6, -9, 161 },
			["Ryanin|dreamscythe"] = { 5, 2, -14, 81 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 134 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 136 },
			["Gzlol|dreamscythe"] = { 0, 1, -8, 161 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 81 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 161 },
			["Gzlol|dreamscythe"] = { 4, 13, -103, 161 },
			["Belgas|nightslayer"] = { 6, 0, 27, 278 },
			["Nesq|nightslayer"] = { 6, 0, 26, 280 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 134 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 136 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 81 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 161 },
			["Gzlol|dreamscythe"] = { 4, 13, -103, 161 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 395 },
			["Belgas|nightslayer"] = { 6, 0, 27, 278 },
			["Nesq|nightslayer"] = { 6, 0, 26, 280 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 134 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 136 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 40, 23, -17, 81 },
			["Gzlol|dreamscythe"] = { 18, 23, -56, 161 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 161 },
			["Xczv|dreamscythe"] = { 15, 9, -27, 395 },
			["Shigekazu|nightslayer"] = { 14, 8, -17, 1421 },
			["Wílleh|nightslayer"] = { 14, 8, -17, 1421 },
			["Floridachico|nightslayer"] = { 3, 6, -1, 1372 },
			["Belgas|nightslayer"] = { 6, 0, 27, 278 },
			["Nesq|nightslayer"] = { 6, 0, 26, 280 },
			["Jgwentwertj|dreamscythe"] = { 0, 5, -22, 1241 },
			["Pwnsaur|dreamscythe"] = { 0, 5, -25, 1241 },
			["Bbangzz|dreamscythe"] = { 2, 0, 19, 1281 },
			["Clothfaté|nightslayer"] = { 2, 0, 14, 1327 },
			["Kasupi|nightslayer"] = { 2, 0, 9, 1315 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 134 },
			["Shikumunss|dreamscythe"] = { 2, 0, 19, 1283 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 136 },
		},
	},
}

