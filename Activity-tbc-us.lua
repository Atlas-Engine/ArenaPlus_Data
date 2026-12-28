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
	built = 1798462714,
	builtText = "2026-12-28 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Quirkydomes|dreamscythe"] = { 3, 2, 16, 349 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 366 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 349 },
			["Gzlol|dreamscythe"] = { 11, 5, 39, 399 },
			["Ptp|nightslayer"] = { 11, 5, 9, 541 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 564 },
			["Sllan|nightslayer"] = { 11, 5, 33, 536 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 384 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 575 },
			["Triylz|nightslayer"] = { 6, 6, -3, 576 },
			["Shigekazu|nightslayer"] = { 9, 2, 48, 375 },
			["Wílleh|nightslayer"] = { 9, 2, 48, 374 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 579 },
			["Willinek|nightslayer"] = { 5, 5, -1, 652 },
			["Henra|nightslayer"] = { 5, 3, -23, 517 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 708 },
			["Tycat|nightslayer"] = { 2, 0, 3, 709 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 559 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 366 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 349 },
			["Gzlol|dreamscythe"] = { 11, 5, 39, 399 },
			["Ptp|nightslayer"] = { 11, 5, 9, 541 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 564 },
			["Sllan|nightslayer"] = { 11, 5, 33, 536 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 384 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 575 },
			["Triylz|nightslayer"] = { 6, 6, -3, 576 },
			["Shigekazu|nightslayer"] = { 9, 2, 48, 375 },
			["Wílleh|nightslayer"] = { 9, 2, 48, 374 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 579 },
			["Willinek|nightslayer"] = { 5, 5, -1, 652 },
			["Henra|nightslayer"] = { 5, 3, -23, 517 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 708 },
			["Tycat|nightslayer"] = { 2, 0, 3, 709 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 559 },
		},
	},
}

