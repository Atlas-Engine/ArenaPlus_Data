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
	built = 1796648313,
	builtText = "2026-12-07 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 6, -15, 448 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 506 },
			["Gzlol|dreamscythe"] = { 6, 3, 17, 400 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 506 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 400 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 481 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 481 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 400 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 400 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 400 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 20, 14, -36, 400 },
			["Dillytree|dreamscythe"] = { 11, 7, -25, 762 },
			["Ryanin|dreamscythe"] = { 8, 6, -15, 448 },
			["Spicyarmpits|dreamscythe"] = { 10, 1, 63, 760 },
			["Ariiana|nightslayer"] = { 7, 2, -18, 506 },
			["Swåcked|nightslayer"] = { 7, 2, 50, 506 },
			["Notwzbx|dreamscythe"] = { 3, 5, -23, 400 },
			["Shigekazu|nightslayer"] = { 5, 1, -2, 481 },
			["Wílleh|nightslayer"] = { 5, 1, -2, 481 },
			["Wzbx|dreamscythe"] = { 3, 2, -12, 400 },
			["Homewardbone|nightslayer"] = { 2, 2, -23, 922 },
			["Lilburrxo|nightslayer"] = { 1, 0, 13, 400 },
			["Mewandya|nightslayer"] = { 1, 0, 17, 400 },
		},
	},
}

