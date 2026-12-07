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
	built = 1796623114,
	builtText = "2026-12-07 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 6, -15, 28 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 6, -15, 28 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 86 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 86 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 61 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 61 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 10, -38, 340 },
			["Ryanin|dreamscythe"] = { 8, 6, -15, 28 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 340 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 86 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 86 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 61 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 61 },
			["Dillytree|dreamscythe"] = { 1, 2, -13, 342 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 11, -53, 340 },
			["Dillytree|dreamscythe"] = { 11, 7, -25, 342 },
			["Ryanin|dreamscythe"] = { 8, 6, -15, 28 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 340 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 86 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 86 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 61 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 61 },
			["Homewardbone|nightslayer"] = { 2, 2, -23, 502 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 11, -53, 340 },
			["Faeriejane|nightslayer"] = { 13, 7, -22, 1406 },
			["Willinek|nightslayer"] = { 12, 7, 37, 1420 },
			["Dillytree|dreamscythe"] = { 11, 7, -25, 342 },
			["Ryanin|dreamscythe"] = { 8, 6, -15, 28 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 340 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 86 },
			["Morepower|nightslayer"] = { 7, 2, 4, 1378 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 86 },
			["Yodead|nightslayer"] = { 7, 2, 4, 1377 },
			["Shigekazu|nightslayer"] = { 7, 1, 12, 61 },
			["Wílleh|nightslayer"] = { 7, 1, 12, 61 },
			["Homewardbone|nightslayer"] = { 2, 2, -23, 502 },
		},
	},
}

