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
	built = 1798441111,
	builtText = "2026-12-28 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 16, 38, 39 },
			["Quirkydomes|dreamscythe"] = { 21, 16, 41, 39 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 24 },
			["Shigekazu|nightslayer"] = { 5, 1, 29, 14 },
			["Wílleh|nightslayer"] = { 5, 1, 29, 14 },
			["Gzlol|dreamscythe"] = { 2, 0, 10, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 16, 38, 39 },
			["Quirkydomes|dreamscythe"] = { 21, 16, 41, 39 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 24 },
			["Shigekazu|nightslayer"] = { 6, 2, 23, 14 },
			["Wílleh|nightslayer"] = { 6, 2, 23, 14 },
			["Henra|nightslayer"] = { 4, 3, -23, 157 },
			["Sllan|nightslayer"] = { 5, 0, 35, 176 },
			["Gzlol|dreamscythe"] = { 2, 0, 10, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 16, 38, 39 },
			["Quirkydomes|dreamscythe"] = { 21, 16, 41, 39 },
			["Gzlol|dreamscythe"] = { 11, 5, 39, 39 },
			["Ptp|nightslayer"] = { 11, 5, 9, 181 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 204 },
			["Sllan|nightslayer"] = { 11, 5, 33, 176 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 24 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 215 },
			["Triylz|nightslayer"] = { 6, 6, -3, 216 },
			["Shigekazu|nightslayer"] = { 9, 2, 48, 14 },
			["Wílleh|nightslayer"] = { 9, 2, 48, 14 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 219 },
			["Willinek|nightslayer"] = { 5, 5, -1, 292 },
			["Henra|nightslayer"] = { 5, 3, -23, 157 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 348 },
			["Tycat|nightslayer"] = { 2, 0, 3, 349 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 199 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 16, 38, 39 },
			["Quirkydomes|dreamscythe"] = { 21, 16, 41, 39 },
			["Gzlol|dreamscythe"] = { 11, 5, 39, 39 },
			["Ptp|nightslayer"] = { 11, 5, 9, 181 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 204 },
			["Sllan|nightslayer"] = { 11, 5, 33, 176 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 24 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 215 },
			["Triylz|nightslayer"] = { 6, 6, -3, 216 },
			["Shigekazu|nightslayer"] = { 9, 2, 48, 14 },
			["Wílleh|nightslayer"] = { 9, 2, 48, 14 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 219 },
			["Willinek|nightslayer"] = { 5, 5, -1, 292 },
			["Henra|nightslayer"] = { 5, 3, -23, 157 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 348 },
			["Tycat|nightslayer"] = { 2, 0, 3, 349 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 199 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 16, 38, 39 },
			["Quirkydomes|dreamscythe"] = { 21, 16, 41, 39 },
			["Gzlol|dreamscythe"] = { 12, 5, 46, 39 },
			["Ptp|nightslayer"] = { 11, 5, 9, 181 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 204 },
			["Sllan|nightslayer"] = { 11, 5, 33, 176 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 24 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 215 },
			["Triylz|nightslayer"] = { 6, 6, -3, 216 },
			["Shigekazu|nightslayer"] = { 9, 2, 48, 14 },
			["Wílleh|nightslayer"] = { 9, 2, 48, 14 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 219 },
			["Willinek|nightslayer"] = { 5, 5, -1, 292 },
			["Henra|nightslayer"] = { 5, 3, -23, 157 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 348 },
			["Tycat|nightslayer"] = { 2, 0, 3, 349 },
			["Couchman|dreamscythe"] = { 1, 0, 6, 1345 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 199 },
		},
	},
}

