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
	built = 1796594318,
	builtText = "2026-12-06 04:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 2, 2, -23, 22 },
			["Gzlol|dreamscythe"] = { 0, 1, -15, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 2, 2, -23, 22 },
			["Gzlol|dreamscythe"] = { 0, 1, -15, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 2, 2, -23, 22 },
			["Gzlol|dreamscythe"] = { 0, 1, -15, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Homewardbone|nightslayer"] = { 2, 2, -23, 22 },
			["Gzlol|dreamscythe"] = { 0, 1, -15, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 926 },
			["Willinek|nightslayer"] = { 12, 7, 37, 940 },
			["Gzlol|dreamscythe"] = { 13, 3, -12, 40 },
			["Morepower|nightslayer"] = { 7, 2, 4, 898 },
			["Yodead|nightslayer"] = { 7, 2, 4, 897 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 1185 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 1257 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 940 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 940 },
			["Homewardbone|nightslayer"] = { 2, 2, -23, 22 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 1120 },
			["Triyl|nightslayer"] = { 2, 0, 4, 1234 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 1036 },
		},
	},
}

