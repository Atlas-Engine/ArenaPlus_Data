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
	built = 1796565519,
	builtText = "2026-12-06 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 446 },
			["Willinek|nightslayer"] = { 12, 7, 37, 460 },
			["Gzlol|dreamscythe"] = { 12, 0, 42, 640 },
			["Morepower|nightslayer"] = { 7, 2, 4, 418 },
			["Yodead|nightslayer"] = { 7, 2, 4, 417 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 705 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 460 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 460 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 640 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 556 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Faeriejane|nightslayer"] = { 13, 7, -22, 446 },
			["Gzlol|dreamscythe"] = { 13, 7, -14, 640 },
			["Willinek|nightslayer"] = { 12, 7, 37, 460 },
			["Morepower|nightslayer"] = { 7, 2, 4, 418 },
			["Yodead|nightslayer"] = { 7, 2, 4, 417 },
			["Dillytree|dreamscythe"] = { 6, 0, 32, 705 },
			["Ryanin|dreamscythe"] = { 6, 0, 12, 777 },
			["Allbirds|nightslayer"] = { 5, 0, 5, 1070 },
			["Shigekazu|nightslayer"] = { 5, 0, 17, 460 },
			["Wílleh|nightslayer"] = { 5, 0, 17, 460 },
			["Kohhan|nightslayer"] = { 2, 0, 4, 640 },
			["Triyl|nightslayer"] = { 2, 0, 4, 754 },
			["Swkslee|nightslayer"] = { 1, 0, 0, 556 },
		},
	},
}

