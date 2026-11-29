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
	built = 1795935510,
	builtText = "2026-11-29 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 5, 2, 4, 40 },
			["Allbirds|nightslayer"] = { 6, 0, 9, 40 },
			["Möxie|dreamscythe"] = { 3, 3, 8, 40 },
			["Shigekazu|nightslayer"] = { 0, 1, -12, 40 },
			["Wílleh|nightslayer"] = { 0, 1, -12, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 5, 2, 4, 40 },
			["Ryanin|dreamscythe"] = { 5, 2, -14, 141 },
			["Allbirds|nightslayer"] = { 6, 0, 9, 40 },
			["Möxie|dreamscythe"] = { 3, 3, 8, 40 },
			["Shigekazu|nightslayer"] = { 0, 1, -12, 40 },
			["Wílleh|nightslayer"] = { 0, 1, -12, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 6, 8, -36, 141 },
			["Gzlol|dreamscythe"] = { 5, 3, -4, 40 },
			["Notwzbx|dreamscythe"] = { 1, 6, -9, 220 },
			["Allbirds|nightslayer"] = { 6, 0, 9, 40 },
			["Belgas|nightslayer"] = { 6, 0, 27, 338 },
			["Möxie|dreamscythe"] = { 3, 3, 8, 40 },
			["Nesq|nightslayer"] = { 6, 0, 26, 340 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 193 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 196 },
			["Shigekazu|nightslayer"] = { 0, 1, -12, 40 },
			["Wílleh|nightslayer"] = { 0, 1, -12, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 141 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 220 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 40 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 455 },
			["Allbirds|nightslayer"] = { 6, 0, 9, 40 },
			["Belgas|nightslayer"] = { 6, 0, 27, 338 },
			["Möxie|dreamscythe"] = { 3, 3, 8, 40 },
			["Nesq|nightslayer"] = { 6, 0, 26, 340 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 193 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 196 },
			["Shigekazu|nightslayer"] = { 0, 1, -12, 40 },
			["Wílleh|nightslayer"] = { 0, 1, -12, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 28, 14, -14, 141 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 220 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 40 },
			["Xczv|dreamscythe"] = { 11, 8, -34, 455 },
			["Allbirds|nightslayer"] = { 6, 0, 9, 40 },
			["Belgas|nightslayer"] = { 6, 0, 27, 338 },
			["Floridachico|nightslayer"] = { 1, 5, -6, 1432 },
			["Möxie|dreamscythe"] = { 3, 3, 8, 40 },
			["Nesq|nightslayer"] = { 6, 0, 26, 340 },
			["Jgwentwertj|dreamscythe"] = { 0, 5, -22, 1300 },
			["Pwnsaur|dreamscythe"] = { 0, 5, -25, 1300 },
			["Bbangzz|dreamscythe"] = { 2, 0, 19, 1341 },
			["Clothfaté|nightslayer"] = { 2, 0, 14, 1387 },
			["Kasupi|nightslayer"] = { 2, 0, 9, 1375 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 193 },
			["Shikumunss|dreamscythe"] = { 2, 0, 19, 1343 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 196 },
			["Shigekazu|nightslayer"] = { 0, 1, -12, 40 },
			["Wílleh|nightslayer"] = { 0, 1, -12, 40 },
		},
	},
}

