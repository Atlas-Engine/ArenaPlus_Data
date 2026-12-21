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
	built = 1797829112,
	builtText = "2026-12-20 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Coneily|nightslayer"] = { 4, 4, 11, 6 },
			["Thundersháft|nightslayer"] = { 4, 4, 6, 45 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 33 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 33 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Coneily|nightslayer"] = { 7, 5, 37, 6 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 45 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 70 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 72 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 100 },
			["Grazmelkan|dreamscythe"] = { 1, 1, -9, 100 },
			["Quirkydomes|dreamscythe"] = { 1, 1, -9, 100 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 100 },
			["Leafless|nightslayer"] = { 1, 0, 3, 100 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 33 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 33 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Coneily|nightslayer"] = { 7, 5, 37, 6 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 45 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 70 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 72 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 100 },
			["Grazmelkan|dreamscythe"] = { 1, 1, -9, 100 },
			["Quirkydomes|dreamscythe"] = { 1, 1, -9, 100 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 100 },
			["Leafless|nightslayer"] = { 1, 0, 3, 100 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 33 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 33 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Coneily|nightslayer"] = { 7, 5, 37, 6 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 45 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 70 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 72 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 100 },
			["Grazmelkan|dreamscythe"] = { 1, 1, -9, 100 },
			["Quirkydomes|dreamscythe"] = { 1, 1, -9, 100 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 100 },
			["Leafless|nightslayer"] = { 1, 0, 3, 100 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 33 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 33 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 16, 4, 61, 1287 },
			["Yodead|nightslayer"] = { 16, 4, 38, 1287 },
			["Coneily|nightslayer"] = { 7, 5, 37, 6 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 45 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 70 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 72 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 1360 },
			["Dillytree|dreamscythe"] = { 0, 4, -26, 1271 },
			["Gzlol|dreamscythe"] = { 0, 4, -21, 1180 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 100 },
			["Grazmelkan|dreamscythe"] = { 1, 1, -9, 100 },
			["Quirkydomes|dreamscythe"] = { 1, 1, -9, 100 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 100 },
			["Bananaphon|nightslayer"] = { 0, 1, -8, 1357 },
			["Doobmaxtwo|nightslayer"] = { 1, 0, 10, 1405 },
			["Leafless|nightslayer"] = { 1, 0, 3, 100 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 33 },
			["Triylz|nightslayer"] = { 1, 0, 10, 1405 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 33 },
		},
	},
}

