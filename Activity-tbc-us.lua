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
	built = 1796014715,
	builtText = "2026-11-29 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lizzygrey|nightslayer"] = { 6, 2, 37, 52 },
			["Mopz|nightslayer"] = { 6, 2, 35, 45 },
			["Ryanin|dreamscythe"] = { 3, 4, -34, 60 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 2 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 52 },
			["Mopz|nightslayer"] = { 8, 3, 36, 45 },
			["Ryanin|dreamscythe"] = { 5, 5, -34, 60 },
			["Gzlol|dreamscythe"] = { 2, 1, 8, 101 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 2 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 52 },
			["Mopz|nightslayer"] = { 8, 3, 36, 45 },
			["Ryanin|dreamscythe"] = { 5, 5, -34, 60 },
			["Notwzbx|dreamscythe"] = { 5, 3, 19, 281 },
			["Gzlol|dreamscythe"] = { 2, 1, 8, 101 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 2 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 24, 17, -104, 60 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 374 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 375 },
			["Gzlol|dreamscythe"] = { 16, 12, -6, 101 },
			["Notwzbx|dreamscythe"] = { 7, 7, -8, 281 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 52 },
			["Mopz|nightslayer"] = { 8, 3, 36, 45 },
			["Möxie|dreamscythe"] = { 0, 3, -25, 544 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 2 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 24, 17, -104, 60 },
			["Gzlol|dreamscythe"] = { 21, 14, -2, 101 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 374 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 375 },
			["Möxie|dreamscythe"] = { 12, 7, 17, 544 },
			["Notwzbx|dreamscythe"] = { 7, 7, -8, 281 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 1315 },
			["Pays|nightslayer"] = { 11, 1, 0, 1318 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 52 },
			["Mopz|nightslayer"] = { 8, 3, 36, 45 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 1312 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 1312 },
			["Chankus|nightslayer"] = { 0, 1, -14, 1181 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 2 },
		},
	},
}

