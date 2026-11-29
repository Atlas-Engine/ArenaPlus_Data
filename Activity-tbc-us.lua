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
	built = 1795942713,
	builtText = "2026-11-29 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 8, 1, 32, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 11, 4, 40, 57 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 115 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 112 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 112 },
			["Gzlol|dreamscythe"] = { 5, 2, 4, 161 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 11, 4, 40, 57 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 115 },
			["Gzlol|dreamscythe"] = { 5, 3, -4, 161 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 112 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 112 },
			["Notwzbx|dreamscythe"] = { 1, 6, -9, 341 },
			["Ryanin|dreamscythe"] = { 5, 2, -14, 261 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 314 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 316 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 261 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 341 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 161 },
			["Möxie|dreamscythe"] = { 11, 4, 40, 57 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 115 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 575 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 112 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 112 },
			["Belgas|nightslayer"] = { 6, 0, 27, 458 },
			["Nesq|nightslayer"] = { 6, 0, 26, 460 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 314 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 316 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 261 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 341 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 161 },
			["Möxie|dreamscythe"] = { 11, 4, 40, 57 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 115 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 575 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 112 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 112 },
			["Belgas|nightslayer"] = { 6, 0, 27, 458 },
			["Nesq|nightslayer"] = { 6, 0, 26, 460 },
			["Jgwentwertj|dreamscythe"] = { 0, 5, -22, 1421 },
			["Pwnsaur|dreamscythe"] = { 0, 5, -25, 1421 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 314 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 316 },
		},
	},
}

