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
	built = 1797908312,
	builtText = "2026-12-21 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Willinek|nightslayer"] = { 6, 4, 6, 53 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 39 },
			["Cakæter|dreamscythe"] = { 1, 2, -9, 29 },
			["Morepower|nightslayer"] = { 1, 0, 5, 40 },
			["Yodead|nightslayer"] = { 1, 0, 5, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Varedis|dreamscythe"] = { 8, 2, -1, 103 },
			["Willinek|nightslayer"] = { 6, 4, 6, 53 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 39 },
			["Gzlol|dreamscythe"] = { 5, 0, 20, 160 },
			["Cakæter|dreamscythe"] = { 1, 2, -9, 29 },
			["Methie|nightslayer"] = { 1, 1, -14, 108 },
			["Morepower|nightslayer"] = { 1, 0, 5, 40 },
			["Yodead|nightslayer"] = { 1, 0, 5, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Varedis|dreamscythe"] = { 8, 2, -1, 103 },
			["Willinek|nightslayer"] = { 6, 4, 6, 53 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 39 },
			["Gzlol|dreamscythe"] = { 5, 0, 20, 160 },
			["Cakæter|dreamscythe"] = { 1, 2, -9, 29 },
			["Methie|nightslayer"] = { 1, 1, -14, 108 },
			["Morepower|nightslayer"] = { 1, 0, 5, 40 },
			["Yodead|nightslayer"] = { 1, 0, 5, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Varedis|dreamscythe"] = { 8, 2, -1, 103 },
			["Willinek|nightslayer"] = { 6, 4, 6, 53 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 39 },
			["Gzlol|dreamscythe"] = { 5, 0, 20, 160 },
			["Cakæter|dreamscythe"] = { 1, 2, -9, 29 },
			["Methie|nightslayer"] = { 1, 1, -14, 108 },
			["Morepower|nightslayer"] = { 1, 0, 5, 40 },
			["Yodead|nightslayer"] = { 1, 0, 5, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 24, -115, 1146 },
			["Quirkydomes|dreamscythe"] = { 14, 24, -113, 1145 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 1221 },
			["Morepower|nightslayer"] = { 13, 2, 16, 40 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 1221 },
			["Yodead|nightslayer"] = { 13, 2, 12, 40 },
			["Coneily|nightslayer"] = { 7, 5, 37, 1326 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 1365 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 103 },
			["Willinek|nightslayer"] = { 6, 4, 6, 53 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 1390 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 1392 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 39 },
			["Gzlol|dreamscythe"] = { 5, 0, 20, 160 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 1240 },
			["Cakæter|dreamscythe"] = { 1, 2, -9, 29 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 1420 },
			["Methie|nightslayer"] = { 1, 1, -14, 108 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 1420 },
			["Leafless|nightslayer"] = { 1, 0, 3, 1420 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 1353 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 1353 },
		},
	},
}

