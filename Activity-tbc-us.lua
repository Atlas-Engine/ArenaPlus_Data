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
	built = 1798430312,
	builtText = "2026-12-27 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 11, 5, 19, 24 },
			["Gzlol|dreamscythe"] = { 9, 5, 29, 39 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 35 },
			["Triylz|nightslayer"] = { 6, 6, -3, 36 },
			["Ptp|nightslayer"] = { 6, 5, -22, 39 },
			["Sllan|nightslayer"] = { 6, 5, -2, 39 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 39 },
			["Shigekazu|nightslayer"] = { 3, 0, 25, 39 },
			["Wílleh|nightslayer"] = { 3, 0, 25, 39 },
			["Henra|nightslayer"] = { 1, 0, 0, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 11, 5, 19, 24 },
			["Gzlol|dreamscythe"] = { 9, 5, 29, 39 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 35 },
			["Triylz|nightslayer"] = { 6, 6, -3, 36 },
			["Ptp|nightslayer"] = { 6, 5, -22, 39 },
			["Sllan|nightslayer"] = { 6, 5, -2, 39 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 39 },
			["Willinek|nightslayer"] = { 5, 5, -1, 112 },
			["Shigekazu|nightslayer"] = { 3, 0, 25, 39 },
			["Wílleh|nightslayer"] = { 3, 0, 25, 39 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 168 },
			["Tycat|nightslayer"] = { 2, 0, 3, 169 },
			["Henra|nightslayer"] = { 1, 0, 0, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 11, 5, 19, 24 },
			["Gzlol|dreamscythe"] = { 9, 5, 29, 39 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 35 },
			["Triylz|nightslayer"] = { 6, 6, -3, 36 },
			["Ptp|nightslayer"] = { 6, 5, -22, 39 },
			["Sllan|nightslayer"] = { 6, 5, -2, 39 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 39 },
			["Willinek|nightslayer"] = { 5, 5, -1, 112 },
			["Shigekazu|nightslayer"] = { 3, 0, 25, 39 },
			["Wílleh|nightslayer"] = { 3, 0, 25, 39 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 168 },
			["Tycat|nightslayer"] = { 2, 0, 3, 169 },
			["Henra|nightslayer"] = { 1, 0, 0, 39 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 11, 5, 19, 24 },
			["Gzlol|dreamscythe"] = { 9, 5, 29, 39 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 35 },
			["Triylz|nightslayer"] = { 6, 6, -3, 36 },
			["Ptp|nightslayer"] = { 6, 5, -22, 39 },
			["Sllan|nightslayer"] = { 6, 5, -2, 39 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 39 },
			["Willinek|nightslayer"] = { 5, 5, -1, 112 },
			["Shigekazu|nightslayer"] = { 3, 0, 25, 39 },
			["Wílleh|nightslayer"] = { 3, 0, 25, 39 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 168 },
			["Tycat|nightslayer"] = { 2, 0, 3, 169 },
			["Henra|nightslayer"] = { 1, 0, 0, 39 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 11, 5, 19, 24 },
			["Gzlol|dreamscythe"] = { 10, 5, 36, 39 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 35 },
			["Triylz|nightslayer"] = { 6, 6, -3, 36 },
			["Ptp|nightslayer"] = { 6, 5, -22, 39 },
			["Sllan|nightslayer"] = { 6, 5, -2, 39 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 39 },
			["Willinek|nightslayer"] = { 5, 5, -1, 112 },
			["Shigekazu|nightslayer"] = { 3, 0, 25, 39 },
			["Wílleh|nightslayer"] = { 3, 0, 25, 39 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 168 },
			["Tycat|nightslayer"] = { 2, 0, 3, 169 },
			["Couchman|dreamscythe"] = { 1, 0, 6, 1165 },
			["Henra|nightslayer"] = { 1, 0, 0, 39 },
		},
	},
}

