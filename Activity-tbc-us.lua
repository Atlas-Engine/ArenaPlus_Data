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
	built = 1798444712,
	builtText = "2026-12-28 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Quirkydomes|dreamscythe"] = { 3, 2, 16, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 66 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 49 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 84 },
			["Shigekazu|nightslayer"] = { 5, 1, 29, 75 },
			["Wílleh|nightslayer"] = { 5, 1, 29, 74 },
			["Gzlol|dreamscythe"] = { 2, 0, 10, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 66 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 49 },
			["Gzlol|dreamscythe"] = { 11, 5, 39, 99 },
			["Ptp|nightslayer"] = { 11, 5, 9, 241 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 264 },
			["Sllan|nightslayer"] = { 11, 5, 33, 236 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 84 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 275 },
			["Triylz|nightslayer"] = { 6, 6, -3, 276 },
			["Shigekazu|nightslayer"] = { 9, 2, 48, 75 },
			["Wílleh|nightslayer"] = { 9, 2, 48, 74 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 279 },
			["Willinek|nightslayer"] = { 5, 5, -1, 352 },
			["Henra|nightslayer"] = { 5, 3, -23, 217 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 259 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 66 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 49 },
			["Gzlol|dreamscythe"] = { 11, 5, 39, 99 },
			["Ptp|nightslayer"] = { 11, 5, 9, 241 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 264 },
			["Sllan|nightslayer"] = { 11, 5, 33, 236 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 84 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 275 },
			["Triylz|nightslayer"] = { 6, 6, -3, 276 },
			["Shigekazu|nightslayer"] = { 9, 2, 48, 75 },
			["Wílleh|nightslayer"] = { 9, 2, 48, 74 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 279 },
			["Willinek|nightslayer"] = { 5, 5, -1, 352 },
			["Henra|nightslayer"] = { 5, 3, -23, 217 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 408 },
			["Tycat|nightslayer"] = { 2, 0, 3, 409 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 259 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 24, 18, 54, 66 },
			["Quirkydomes|dreamscythe"] = { 24, 18, 57, 49 },
			["Gzlol|dreamscythe"] = { 12, 5, 46, 99 },
			["Ptp|nightslayer"] = { 11, 5, 9, 241 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 264 },
			["Sllan|nightslayer"] = { 11, 5, 33, 236 },
			["Jarvilber|nightslayer"] = { 10, 3, -16, 84 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 275 },
			["Triylz|nightslayer"] = { 6, 6, -3, 276 },
			["Shigekazu|nightslayer"] = { 9, 2, 48, 75 },
			["Wílleh|nightslayer"] = { 9, 2, 48, 74 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 279 },
			["Willinek|nightslayer"] = { 5, 5, -1, 352 },
			["Henra|nightslayer"] = { 5, 3, -23, 217 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 408 },
			["Tycat|nightslayer"] = { 2, 0, 3, 409 },
			["Couchman|dreamscythe"] = { 1, 0, 6, 1405 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 259 },
		},
	},
}

