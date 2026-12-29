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
	built = 1798502312,
	builtText = "2026-12-28 06:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Sparqr|nightslayer"] = { 5, 1, 21, 478 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 1026 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 1009 },
			["Gzlol|dreamscythe"] = { 11, 5, 39, 1059 },
			["Ptp|nightslayer"] = { 11, 5, 9, 1201 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 1224 },
			["Sllan|nightslayer"] = { 11, 5, 33, 1196 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 1044 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 1235 },
			["Triylz|nightslayer"] = { 6, 6, -3, 1236 },
			["Shigekazu|nightslayer"] = { 9, 2, 48, 1035 },
			["Wílleh|nightslayer"] = { 9, 2, 48, 1034 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 1239 },
			["Willinek|nightslayer"] = { 5, 5, -1, 1312 },
			["Henra|nightslayer"] = { 5, 3, -23, 1177 },
			["Sparqr|nightslayer"] = { 5, 1, 21, 478 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 1368 },
			["Tycat|nightslayer"] = { 2, 0, 3, 1369 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 1219 },
		},
	},
}

