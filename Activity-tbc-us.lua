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
	built = 1796540315,
	builtText = "2026-12-06 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 26 },
			["Willinek|nightslayer"] = { 12, 7, 37, 40 },
			["Morepower|nightslayer"] = { 3, 2, -5, 40 },
			["Yodead|nightslayer"] = { 3, 2, -5, 40 },
			["Shigekazu|nightslayer"] = { 2, 0, 14, 40 },
			["Wílleh|nightslayer"] = { 2, 0, 14, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 26 },
			["Willinek|nightslayer"] = { 12, 7, 37, 40 },
			["Morepower|nightslayer"] = { 3, 2, -5, 40 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 40 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 40 },
			["Yodead|nightslayer"] = { 3, 2, -5, 40 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 136 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 26 },
			["Willinek|nightslayer"] = { 12, 7, 37, 40 },
			["Gzlol|dreamscythe"] = { 12, 0, 42, 220 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 285 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 357 },
			["Morepower|nightslayer"] = { 3, 2, -5, 40 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 40 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 40 },
			["Yodead|nightslayer"] = { 3, 2, -5, 40 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 220 },
			["Triyl|nightslayer"] = { 2, 0, 4, 334 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 136 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 26 },
			["Gzlol|dreamscythe"] = { 13, 7, -14, 220 },
			["Willinek|nightslayer"] = { 12, 7, 37, 40 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 285 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 357 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 650 },
			["Morepower|nightslayer"] = { 3, 2, -5, 40 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 40 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 40 },
			["Yodead|nightslayer"] = { 3, 2, -5, 40 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 220 },
			["Triyl|nightslayer"] = { 2, 0, 4, 334 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 136 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 26 },
			["Gzlol|dreamscythe"] = { 13, 7, -14, 220 },
			["Willinek|nightslayer"] = { 12, 7, 37, 40 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 285 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 357 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 650 },
			["Morepower|nightslayer"] = { 3, 2, -5, 40 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 40 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 40 },
			["Yodead|nightslayer"] = { 3, 2, -5, 40 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 220 },
			["Triyl|nightslayer"] = { 2, 0, 4, 334 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 136 },
		},
	},
}

