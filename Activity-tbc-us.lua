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
	built = 1797836312,
	builtText = "2026-12-21 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 11, 15, -76, 40 },
			["Quirkydomes|dreamscythe"] = { 11, 15, -75, 40 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 21 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 21 },
			["Morepower|nightslayer"] = { 3, 2, -21, 40 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 40 },
			["Yodead|nightslayer"] = { 3, 2, -23, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 11, 15, -76, 40 },
			["Quirkydomes|dreamscythe"] = { 11, 15, -75, 40 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 21 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 21 },
			["Coneily|nightslayer"] = { 4, 4, 11, 126 },
			["Thundersháft|nightslayer"] = { 4, 4, 6, 165 },
			["Morepower|nightslayer"] = { 3, 2, -21, 40 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 40 },
			["Yodead|nightslayer"] = { 3, 2, -23, 40 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 153 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 153 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 16, -85, 40 },
			["Quirkydomes|dreamscythe"] = { 12, 16, -84, 40 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 21 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 21 },
			["Coneily|nightslayer"] = { 7, 5, 37, 126 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 165 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 190 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 192 },
			["Morepower|nightslayer"] = { 3, 2, -21, 40 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 40 },
			["Yodead|nightslayer"] = { 3, 2, -23, 40 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 220 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 220 },
			["Leafless|nightslayer"] = { 1, 0, 3, 220 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 153 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 153 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 16, -85, 40 },
			["Quirkydomes|dreamscythe"] = { 12, 16, -84, 40 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 21 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 21 },
			["Coneily|nightslayer"] = { 7, 5, 37, 126 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 165 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 190 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 192 },
			["Morepower|nightslayer"] = { 3, 2, -21, 40 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 40 },
			["Yodead|nightslayer"] = { 3, 2, -23, 40 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 220 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 220 },
			["Leafless|nightslayer"] = { 1, 0, 3, 220 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 153 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 153 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 16, -85, 40 },
			["Quirkydomes|dreamscythe"] = { 12, 16, -84, 40 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 21 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 21 },
			["Coneily|nightslayer"] = { 7, 5, 37, 126 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 165 },
			["Morepower|nightslayer"] = { 8, 2, 6, 40 },
			["Yodead|nightslayer"] = { 8, 2, -1, 40 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 190 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 192 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 40 },
			["Dillytree|dreamscythe"] = { 0, 4, -26, 1391 },
			["Gzlol|dreamscythe"] = { 0, 4, -21, 1300 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 220 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 220 },
			["Leafless|nightslayer"] = { 1, 0, 3, 220 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 153 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 153 },
		},
	},
}

