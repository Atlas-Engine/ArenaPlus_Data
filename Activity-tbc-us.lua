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
	built = 1796011113,
	builtText = "2026-11-29 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 2, 1, 8, 41 },
			["Lizzygrey|nightslayer"] = { 2, 1, 3, 41 },
			["Mopz|nightslayer"] = { 2, 1, 1, 41 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 2, 1, 8, 41 },
			["Lizzygrey|nightslayer"] = { 2, 1, 3, 41 },
			["Mopz|nightslayer"] = { 2, 1, 1, 41 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 41 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 4, 10, 41 },
			["Kiyt|dreamscythe"] = { 3, 5, -15, 314 },
			["Notwzbx|dreamscythe"] = { 5, 3, 19, 221 },
			["Xczv|dreamscythe"] = { 3, 5, -36, 315 },
			["Gzlol|dreamscythe"] = { 2, 1, 8, 41 },
			["Lizzygrey|nightslayer"] = { 2, 1, 3, 41 },
			["Mopz|nightslayer"] = { 2, 1, 1, 41 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 21, 13, -70, 41 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 314 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 315 },
			["Gzlol|dreamscythe"] = { 16, 12, -6, 41 },
			["Notwzbx|dreamscythe"] = { 7, 7, -8, 221 },
			["Lizzygrey|nightslayer"] = { 2, 1, 3, 41 },
			["Mopz|nightslayer"] = { 2, 1, 1, 41 },
			["Möxie|dreamscythe"] = { 0, 3, -25, 484 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 26, 15, -84, 41 },
			["Gzlol|dreamscythe"] = { 21, 14, -2, 41 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 314 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 315 },
			["Möxie|dreamscythe"] = { 12, 7, 17, 484 },
			["Notwzbx|dreamscythe"] = { 7, 7, -8, 221 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 1255 },
			["Pays|nightslayer"] = { 11, 1, 0, 1258 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 1252 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 1252 },
			["Lizzygrey|nightslayer"] = { 2, 1, 3, 41 },
			["Mopz|nightslayer"] = { 2, 1, 1, 41 },
			["Chankus|nightslayer"] = { 0, 1, -14, 1121 },
		},
	},
}

