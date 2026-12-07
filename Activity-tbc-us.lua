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
	built = 1796637513,
	builtText = "2026-12-07 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 6, -15, 268 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 326 },
			["Gzlol|dreamscythe"] = { 6, 3, 17, 220 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 326 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 220 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 301 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 301 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 220 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 220 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 220 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 20, 13, -21, 220 },
			["Dillytree|dreamscythe"] = { 11, 7, -25, 582 },
			["Ryanin|dreamscythe"] = { 8, 6, -15, 268 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 580 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 326 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 326 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 220 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 301 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 301 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 220 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 220 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 220 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 20, 14, -36, 220 },
			["Dillytree|dreamscythe"] = { 11, 7, -25, 582 },
			["Ryanin|dreamscythe"] = { 8, 6, -15, 268 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 580 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 326 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 326 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 220 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 301 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 301 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 220 },
			["Homewardbone|nightslayer"] = { 2, 2, -23, 742 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 220 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 220 },
		},
	},
}

