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
	built = 1797904712,
	builtText = "2026-12-21 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Varedis|dreamscythe"] = { 3, 2, -11, 43 },
			["Methie|nightslayer"] = { 1, 1, -14, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Varedis|dreamscythe"] = { 8, 2, -1, 43 },
			["Gzlol|dreamscythe"] = { 5, 0, 20, 100 },
			["Methie|nightslayer"] = { 1, 1, -14, 48 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Varedis|dreamscythe"] = { 8, 2, -1, 43 },
			["Gzlol|dreamscythe"] = { 5, 0, 20, 100 },
			["Methie|nightslayer"] = { 1, 1, -14, 48 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Varedis|dreamscythe"] = { 8, 2, -1, 43 },
			["Gzlol|dreamscythe"] = { 5, 0, 20, 100 },
			["Methie|nightslayer"] = { 1, 1, -14, 48 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 24, -115, 1086 },
			["Quirkydomes|dreamscythe"] = { 14, 24, -113, 1085 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 1161 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 1161 },
			["Morepower|nightslayer"] = { 12, 2, 11, 1111 },
			["Yodead|nightslayer"] = { 12, 2, 7, 1107 },
			["Coneily|nightslayer"] = { 7, 5, 37, 1266 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 1305 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 43 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 1330 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 1332 },
			["Gzlol|dreamscythe"] = { 5, 0, 20, 100 },
			["Ryybo|dreamscythe"] = { 3, 2, -20, 1180 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 1360 },
			["Methie|nightslayer"] = { 1, 1, -14, 48 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 1360 },
			["Leafless|nightslayer"] = { 1, 0, 3, 1360 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 1293 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 1293 },
		},
	},
}

