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
	built = 1796626717,
	builtText = "2026-12-07 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 6, 3, 17, 40 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 40 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 40 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 40 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 6, -15, 88 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 146 },
			["Gzlol|dreamscythe"] = { 6, 3, 17, 40 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 147 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 40 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 121 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 121 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 40 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 40 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 6, -15, 88 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 146 },
			["Gzlol|dreamscythe"] = { 6, 3, 17, 40 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 147 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 40 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 121 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 121 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 40 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 40 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 20, 14, -36, 40 },
			["Dillytree|dreamscythe"] = { 11, 7, -25, 402 },
			["Ryanin|dreamscythe"] = { 8, 6, -15, 88 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 400 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 146 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 147 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 40 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 121 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 121 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 40 },
			["Homewardbone|nightslayer"] = { 2, 2, -23, 562 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 40 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 20, 14, -36, 40 },
			["Dillytree|dreamscythe"] = { 11, 7, -25, 402 },
			["Ryanin|dreamscythe"] = { 8, 6, -15, 88 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 400 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 146 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 147 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 40 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 121 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 121 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 40 },
			["Homewardbone|nightslayer"] = { 2, 2, -23, 562 },
			["Morepower|nightslayer"] = { 4, 0, 9, 1438 },
			["Yodead|nightslayer"] = { 4, 0, 9, 1437 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 40 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 40 },
		},
	},
}

