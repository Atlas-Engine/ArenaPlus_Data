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
	built = 1798477113,
	builtText = "2026-12-28 11:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 606 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 589 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 624 },
			["Shigekazu|nightslayer"] = { 5, 1, 29, 615 },
			["Wílleh|nightslayer"] = { 5, 1, 29, 614 },
			["Gzlol|dreamscythe"] = { 2, 0, 10, 639 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 606 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 589 },
			["Gzlol|dreamscythe"] = { 11, 5, 39, 639 },
			["Ptp|nightslayer"] = { 11, 5, 9, 781 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 804 },
			["Sllan|nightslayer"] = { 11, 5, 33, 776 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 624 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 815 },
			["Triylz|nightslayer"] = { 6, 6, -3, 816 },
			["Shigekazu|nightslayer"] = { 9, 2, 48, 615 },
			["Wílleh|nightslayer"] = { 9, 2, 48, 614 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 819 },
			["Willinek|nightslayer"] = { 5, 5, -1, 892 },
			["Henra|nightslayer"] = { 5, 3, -23, 757 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 948 },
			["Tycat|nightslayer"] = { 2, 0, 3, 949 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 799 },
		},
	},
}

