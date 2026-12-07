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
	built = 1796619516,
	builtText = "2026-12-06 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ariiana|nightslayer"] = { 7, 2, -18, 26 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ariiana|nightslayer"] = { 7, 2, -18, 26 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 26 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 10, -38, 280 },
			["Dillytree|dreamscythe"] = { 11, 7, -25, 282 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 280 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 26 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 26 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 11, -53, 280 },
			["Dillytree|dreamscythe"] = { 11, 7, -25, 282 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 280 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 26 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 26 },
			["Homewardbone|nightslayer"] = { 2, 2, -23, 442 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 11, -53, 280 },
			["Faeriejane|nightslayer"] = { 13, 7, -22, 1346 },
			["Willinek|nightslayer"] = { 12, 7, 37, 1360 },
			["Dillytree|dreamscythe"] = { 11, 7, -25, 282 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 280 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 26 },
			["Morepower|nightslayer"] = { 7, 2, 4, 1318 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 26 },
			["Yodead|nightslayer"] = { 7, 2, 4, 1317 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 1360 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 1360 },
			["Homewardbone|nightslayer"] = { 2, 2, -23, 442 },
		},
	},
}

