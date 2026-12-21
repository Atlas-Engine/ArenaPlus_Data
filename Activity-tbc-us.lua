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
	built = 1797857912,
	builtText = "2026-12-21 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 2, 8, -30, 306 },
			["Quirkydomes|dreamscythe"] = { 2, 8, -29, 305 },
			["Morepower|nightslayer"] = { 9, 0, 32, 331 },
			["Yodead|nightslayer"] = { 9, 0, 30, 327 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 24, -115, 306 },
			["Quirkydomes|dreamscythe"] = { 14, 24, -113, 305 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 381 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 381 },
			["Morepower|nightslayer"] = { 12, 2, 11, 331 },
			["Yodead|nightslayer"] = { 12, 2, 7, 327 },
			["Coneily|nightslayer"] = { 7, 5, 37, 486 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 525 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 550 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 552 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 400 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 580 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 580 },
			["Leafless|nightslayer"] = { 1, 0, 3, 580 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 513 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 513 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 24, -115, 306 },
			["Quirkydomes|dreamscythe"] = { 14, 24, -113, 305 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 381 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 381 },
			["Morepower|nightslayer"] = { 12, 2, 11, 331 },
			["Yodead|nightslayer"] = { 12, 2, 7, 327 },
			["Coneily|nightslayer"] = { 7, 5, 37, 486 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 525 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 550 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 552 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 400 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 580 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 580 },
			["Leafless|nightslayer"] = { 1, 0, 3, 580 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 513 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 513 },
		},
	},
}

