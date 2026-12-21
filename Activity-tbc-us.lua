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
	built = 1797832713,
	builtText = "2026-12-21 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Coneily|nightslayer"] = { 7, 5, 37, 66 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 105 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 130 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 132 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 160 },
			["Grazmelkan|dreamscythe"] = { 1, 1, -9, 160 },
			["Quirkydomes|dreamscythe"] = { 1, 1, -9, 160 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 160 },
			["Leafless|nightslayer"] = { 1, 0, 3, 160 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 93 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 93 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Coneily|nightslayer"] = { 7, 5, 37, 66 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 105 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 130 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 132 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 160 },
			["Grazmelkan|dreamscythe"] = { 1, 1, -9, 160 },
			["Quirkydomes|dreamscythe"] = { 1, 1, -9, 160 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 160 },
			["Leafless|nightslayer"] = { 1, 0, 3, 160 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 93 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 93 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Coneily|nightslayer"] = { 7, 5, 37, 66 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 105 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 130 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 132 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 160 },
			["Grazmelkan|dreamscythe"] = { 1, 1, -9, 160 },
			["Quirkydomes|dreamscythe"] = { 1, 1, -9, 160 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 160 },
			["Leafless|nightslayer"] = { 1, 0, 3, 160 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 93 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 93 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 16, 4, 61, 1347 },
			["Yodead|nightslayer"] = { 16, 4, 38, 1347 },
			["Coneily|nightslayer"] = { 7, 5, 37, 66 },
			["Thundersháft|nightslayer"] = { 7, 5, 31, 105 },
			["Hillarybankz|nightslayer"] = { 5, 4, 8, 130 },
			["Woodbugs|nightslayer"] = { 8, 1, 44, 132 },
			["Nîckolas|nightslayer"] = { 6, 2, -1, 1420 },
			["Dillytree|dreamscythe"] = { 0, 4, -26, 1331 },
			["Gzlol|dreamscythe"] = { 0, 4, -21, 1240 },
			["Lockyoualot|nightslayer"] = { 0, 3, -44, 160 },
			["Grazmelkan|dreamscythe"] = { 1, 1, -9, 160 },
			["Quirkydomes|dreamscythe"] = { 1, 1, -9, 160 },
			["Ashleybankz|nightslayer"] = { 1, 0, 3, 160 },
			["Bananaphon|nightslayer"] = { 0, 1, -8, 1417 },
			["Leafless|nightslayer"] = { 1, 0, 3, 160 },
			["Shigekazu|nightslayer"] = { 1, 0, 0, 93 },
			["Wílleh|nightslayer"] = { 1, 0, 0, 93 },
		},
	},
}

