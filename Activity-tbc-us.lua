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
	built = 1797847112,
	builtText = "2026-12-21 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 2, 8, -30, 126 },
			["Quirkydomes|dreamscythe"] = { 2, 8, -29, 125 },
			["Morepower|nightslayer"] = { 9, 0, 32, 151 },
			["Yodead|nightslayer"] = { 9, 0, 30, 147 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 13, 23, -106, 126 },
			["Quirkydomes|dreamscythe"] = { 13, 23, -104, 125 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 201 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 201 },
			["Morepower|nightslayer"] = { 12, 2, 11, 151 },
			["Yodead|nightslayer"] = { 12, 2, 7, 147 },
			["Coneily|nightslayer"] = { 4, 4, 11, 306 },
			["Thundersháft|nightslayer"] = { 4, 4, 6, 345 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 220 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 333 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 333 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 24, -115, 126 },
			["Quirkydomes|dreamscythe"] = { 14, 24, -113, 125 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 201 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 201 },
			["Morepower|nightslayer"] = { 12, 2, 11, 151 },
			["Yodead|nightslayer"] = { 12, 2, 7, 147 },
			["Coneily|nightslayer"] = { 7, 5, 37, 306 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 345 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 370 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 372 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 220 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 400 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 400 },
			["Leafless|nightslayer"] = { 1, 0, 3, 400 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 333 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 333 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 24, -115, 126 },
			["Quirkydomes|dreamscythe"] = { 14, 24, -113, 125 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 201 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 201 },
			["Morepower|nightslayer"] = { 12, 2, 11, 151 },
			["Yodead|nightslayer"] = { 12, 2, 7, 147 },
			["Coneily|nightslayer"] = { 7, 5, 37, 306 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 345 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 370 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 372 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 220 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 400 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 400 },
			["Leafless|nightslayer"] = { 1, 0, 3, 400 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 333 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 333 },
		},
	},
}

