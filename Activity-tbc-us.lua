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
	built = 1795939111,
	builtText = "2026-11-29 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shigekazu|nightslayer"] = { 2, 5, -23, 52 },
			["Wílleh|nightslayer"] = { 2, 5, -23, 52 },
			["Allbirds|nightslayer"] = { 5, 1, 7, 55 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Allbirds|nightslayer"] = { 11, 1, 16, 55 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 52 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 52 },
			["Gzlol|dreamscythe"] = { 5, 2, 4, 101 },
			["Möxie|dreamscythe"] = { 3, 3, 8, 101 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Allbirds|nightslayer"] = { 11, 1, 16, 55 },
			["Gzlol|dreamscythe"] = { 5, 3, -4, 101 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 52 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 52 },
			["Notwzbx|dreamscythe"] = { 1, 6, -9, 281 },
			["Ryanin|dreamscythe"] = { 5, 2, -14, 201 },
			["Möxie|dreamscythe"] = { 3, 3, 8, 101 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 254 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 256 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 12, -19, 201 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 281 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 101 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 55 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 515 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 52 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 52 },
			["Belgas|nightslayer"] = { 6, 0, 27, 398 },
			["Möxie|dreamscythe"] = { 3, 3, 8, 101 },
			["Nesq|nightslayer"] = { 6, 0, 26, 400 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 254 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 256 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 28, 14, -14, 201 },
			["Notwzbx|dreamscythe"] = { 16, 10, 85, 281 },
			["Gzlol|dreamscythe"] = { 9, 15, -99, 101 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 55 },
			["Xczv|dreamscythe"] = { 4, 6, -51, 515 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 52 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 52 },
			["Belgas|nightslayer"] = { 6, 0, 27, 398 },
			["Möxie|dreamscythe"] = { 3, 3, 8, 101 },
			["Nesq|nightslayer"] = { 6, 0, 26, 400 },
			["Jgwentwertj|dreamscythe"] = { 0, 5, -22, 1361 },
			["Pwnsaur|dreamscythe"] = { 0, 5, -25, 1361 },
			["Bbangzz|dreamscythe"] = { 2, 0, 19, 1401 },
			["Kasupi|nightslayer"] = { 2, 0, 9, 1435 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 254 },
			["Shikumunss|dreamscythe"] = { 2, 0, 19, 1403 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 256 },
		},
	},
}

