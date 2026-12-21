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
	built = 1797854312,
	builtText = "2026-12-21 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 13, 23, -106, 246 },
			["Quirkydomes|dreamscythe"] = { 13, 23, -104, 245 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 321 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 321 },
			["Morepower|nightslayer"] = { 12, 2, 11, 271 },
			["Yodead|nightslayer"] = { 12, 2, 7, 267 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 24, -115, 246 },
			["Quirkydomes|dreamscythe"] = { 14, 24, -113, 245 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 321 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 321 },
			["Morepower|nightslayer"] = { 12, 2, 11, 271 },
			["Yodead|nightslayer"] = { 12, 2, 7, 267 },
			["Coneily|nightslayer"] = { 7, 5, 37, 426 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 465 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 490 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 492 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 340 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 520 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 520 },
			["Leafless|nightslayer"] = { 1, 0, 3, 520 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 453 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 453 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 24, -115, 246 },
			["Quirkydomes|dreamscythe"] = { 14, 24, -113, 245 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 321 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 321 },
			["Morepower|nightslayer"] = { 12, 2, 11, 271 },
			["Yodead|nightslayer"] = { 12, 2, 7, 267 },
			["Coneily|nightslayer"] = { 7, 5, 37, 426 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 465 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 490 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 492 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 340 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 520 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 520 },
			["Leafless|nightslayer"] = { 1, 0, 3, 520 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 453 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 453 },
		},
	},
}

