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
	built = 1795989511,
	builtText = "2026-11-29 04:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 11, -14, 41 },
			["Kiyt|dreamscythe"] = { 13, 9, 89, 41 },
			["Ryanin|dreamscythe"] = { 13, 9, -80, 41 },
			["Xczv|dreamscythe"] = { 13, 9, 0, 41 },
			["Notwzbx|dreamscythe"] = { 2, 4, -27, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 11, -14, 41 },
			["Kiyt|dreamscythe"] = { 13, 9, 89, 41 },
			["Ryanin|dreamscythe"] = { 13, 9, -80, 41 },
			["Xczv|dreamscythe"] = { 13, 9, 0, 41 },
			["Notwzbx|dreamscythe"] = { 2, 4, -27, 41 },
			["Möxie|dreamscythe"] = { 0, 3, -25, 124 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 11, -14, 41 },
			["Kiyt|dreamscythe"] = { 13, 9, 89, 41 },
			["Ryanin|dreamscythe"] = { 13, 9, -80, 41 },
			["Xczv|dreamscythe"] = { 13, 9, 0, 41 },
			["Notwzbx|dreamscythe"] = { 2, 4, -27, 41 },
			["Möxie|dreamscythe"] = { 0, 3, -25, 124 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 11, -14, 41 },
			["Kiyt|dreamscythe"] = { 13, 9, 89, 41 },
			["Ryanin|dreamscythe"] = { 13, 9, -80, 41 },
			["Xczv|dreamscythe"] = { 13, 9, 0, 41 },
			["Notwzbx|dreamscythe"] = { 2, 4, -27, 41 },
			["Möxie|dreamscythe"] = { 0, 3, -25, 124 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 34, 21, -99, 41 },
			["Gzlol|dreamscythe"] = { 23, 26, -113, 41 },
			["Notwzbx|dreamscythe"] = { 18, 14, 58, 41 },
			["Xczv|dreamscythe"] = { 17, 15, -51, 41 },
			["Kiyt|dreamscythe"] = { 13, 9, 89, 41 },
			["Möxie|dreamscythe"] = { 12, 7, 17, 124 },
			["Allbirds|nightslayer"] = { 11, 1, 16, 895 },
			["Pays|nightslayer"] = { 11, 1, 0, 898 },
			["Shigekazu|nightslayer"] = { 2, 6, -35, 892 },
			["Wílleh|nightslayer"] = { 2, 6, -35, 892 },
			["Belgas|nightslayer"] = { 6, 0, 27, 1238 },
			["Nesq|nightslayer"] = { 6, 0, 26, 1240 },
			["Kohhan|nightslayer"] = { 2, 0, 14, 1094 },
			["Tnyni|nightslayer"] = { 2, 0, 14, 1096 },
			["Chankus|nightslayer"] = { 0, 1, -14, 761 },
		},
	},
}

