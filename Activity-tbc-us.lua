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
	built = 1797839911,
	builtText = "2026-12-21 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 9, 0, 32, 31 },
			["Yodead|nightslayer"] = { 9, 0, 30, 27 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 11, 15, -76, 100 },
			["Quirkydomes|dreamscythe"] = { 11, 15, -75, 100 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 81 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 81 },
			["Morepower|nightslayer"] = { 12, 2, 11, 31 },
			["Yodead|nightslayer"] = { 12, 2, 7, 27 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 16, -85, 100 },
			["Quirkydomes|dreamscythe"] = { 12, 16, -84, 100 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 81 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 81 },
			["Morepower|nightslayer"] = { 12, 2, 11, 31 },
			["Yodead|nightslayer"] = { 12, 2, 7, 27 },
			["Coneily|nightslayer"] = { 7, 5, 37, 186 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 225 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 250 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 252 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 100 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 280 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 280 },
			["Leafless|nightslayer"] = { 1, 0, 3, 280 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 213 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 213 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 16, -85, 100 },
			["Quirkydomes|dreamscythe"] = { 12, 16, -84, 100 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 81 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 81 },
			["Morepower|nightslayer"] = { 12, 2, 11, 31 },
			["Yodead|nightslayer"] = { 12, 2, 7, 27 },
			["Coneily|nightslayer"] = { 7, 5, 37, 186 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 225 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 250 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 252 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 100 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 280 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 280 },
			["Leafless|nightslayer"] = { 1, 0, 3, 280 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 213 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 213 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 12, 16, -85, 100 },
			["Quirkydomes|dreamscythe"] = { 12, 16, -84, 100 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 81 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 81 },
			["Morepower|nightslayer"] = { 12, 2, 11, 31 },
			["Yodead|nightslayer"] = { 12, 2, 7, 27 },
			["Coneily|nightslayer"] = { 7, 5, 37, 186 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 225 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 250 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 252 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 100 },
			["Gzlol|dreamscythe"] = { 0, 4, -21, 1360 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 280 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 280 },
			["Leafless|nightslayer"] = { 1, 0, 3, 280 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 213 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 213 },
		},
	},
}

