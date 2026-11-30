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
	built = 1796018317,
	builtText = "2026-11-30 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 112 },
			["Mopz|nightslayer"] = { 8, 3, 36, 105 },
			["Ryanin|dreamscythe"] = { 5, 5, -34, 120 },
			["Gzlol|dreamscythe"] = { 2, 1, 8, 161 },
			["Probear|nightslayer"] = { 0, 1, -6, 61 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 62 },
			["Probear|nightslayer"] = { 4, 0, 7, 61 },
			["Showhan|nightslayer"] = { 4, 0, 8, 68 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 112 },
			["Mopz|nightslayer"] = { 8, 3, 36, 105 },
			["Ryanin|dreamscythe"] = { 5, 5, -34, 120 },
			["Notwzbx|dreamscythe"] = { 5, 3, 19, 341 },
			["Gzlol|dreamscythe"] = { 2, 1, 8, 161 },
			["Probear|nightslayer"] = { 0, 1, -6, 61 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 62 },
			["Probear|nightslayer"] = { 4, 0, 7, 61 },
			["Showhan|nightslayer"] = { 4, 0, 8, 68 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 24, 17, -104, 120 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 434 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 435 },
			["Gzlol|dreamscythe"] = { 16, 12, -6, 161 },
			["Notwzbx|dreamscythe"] = { 7, 7, -8, 341 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 112 },
			["Mopz|nightslayer"] = { 8, 3, 36, 105 },
			["Möxie|dreamscythe"] = { 0, 3, -25, 604 },
			["Probear|nightslayer"] = { 0, 1, -6, 61 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 62 },
			["Probear|nightslayer"] = { 4, 0, 7, 61 },
			["Showhan|nightslayer"] = { 4, 0, 8, 68 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 24, 17, -104, 120 },
			["Gzlol|dreamscythe"] = { 21, 14, -2, 161 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 434 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 435 },
			["Möxie|dreamscythe"] = { 12, 7, 17, 604 },
			["Notwzbx|dreamscythe"] = { 7, 7, -8, 341 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 1375 },
			["Pays|nightslayer"] = { 11, 1, 0, 1378 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 112 },
			["Mopz|nightslayer"] = { 8, 3, 36, 105 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 1372 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 1372 },
			["Chankus|nightslayer"] = { 0, 1, -14, 1241 },
			["Probear|nightslayer"] = { 0, 1, -6, 61 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 62 },
			["Probear|nightslayer"] = { 4, 0, 7, 61 },
			["Showhan|nightslayer"] = { 4, 0, 8, 68 },
		},
	},
}

