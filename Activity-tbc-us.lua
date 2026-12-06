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
	built = 1796547517,
	builtText = "2026-12-06 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 146 },
			["Willinek|nightslayer"] = { 12, 7, 37, 160 },
			["Morepower|nightslayer"] = { 7, 2, 4, 118 },
			["Yodead|nightslayer"] = { 7, 2, 4, 117 },
			["Shigekazu|nightslayer"] = { 2, 0, 14, 160 },
			["Wílleh|nightslayer"] = { 2, 0, 14, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 146 },
			["Willinek|nightslayer"] = { 12, 7, 37, 160 },
			["Gzlol|dreamscythe"] = { 12, 0, 42, 340 },
			["Morepower|nightslayer"] = { 7, 2, 4, 118 },
			["Yodead|nightslayer"] = { 7, 2, 4, 117 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 160 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 160 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 340 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 256 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 146 },
			["Gzlol|dreamscythe"] = { 13, 7, -14, 340 },
			["Willinek|nightslayer"] = { 12, 7, 37, 160 },
			["Morepower|nightslayer"] = { 7, 2, 4, 118 },
			["Yodead|nightslayer"] = { 7, 2, 4, 117 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 405 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 477 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 160 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 160 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 340 },
			["Triyl|nightslayer"] = { 2, 0, 4, 454 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 256 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 146 },
			["Gzlol|dreamscythe"] = { 13, 7, -14, 340 },
			["Willinek|nightslayer"] = { 12, 7, 37, 160 },
			["Morepower|nightslayer"] = { 7, 2, 4, 118 },
			["Yodead|nightslayer"] = { 7, 2, 4, 117 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 405 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 477 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 770 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 160 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 160 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 340 },
			["Triyl|nightslayer"] = { 2, 0, 4, 454 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 256 },
		},
	},
}

