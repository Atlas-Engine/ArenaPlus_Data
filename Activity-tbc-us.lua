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
	built = 1798433913,
	builtText = "2026-12-27 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Henra|nightslayer"] = { 4, 3, -23, 37 },
			["Sllan|nightslayer"] = { 5, 0, 35, 56 },
			["Shigekazu|nightslayer"] = { 1, 1, -6, 54 },
			["Wílleh|nightslayer"] = { 1, 1, -6, 55 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ptp|nightslayer"] = { 11, 5, 9, 61 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 84 },
			["Sllan|nightslayer"] = { 11, 5, 33, 56 },
			["Gzlol|dreamscythe"] = { 9, 5, 29, 99 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 95 },
			["Triylz|nightslayer"] = { 6, 6, -3, 96 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 99 },
			["Willinek|nightslayer"] = { 5, 5, -1, 172 },
			["Henra|nightslayer"] = { 5, 3, -23, 37 },
			["Shigekazu|nightslayer"] = { 4, 1, 19, 54 },
			["Wílleh|nightslayer"] = { 4, 1, 19, 55 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 79 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ptp|nightslayer"] = { 11, 5, 9, 61 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 84 },
			["Sllan|nightslayer"] = { 11, 5, 33, 56 },
			["Gzlol|dreamscythe"] = { 9, 5, 29, 99 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 95 },
			["Triylz|nightslayer"] = { 6, 6, -3, 96 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 99 },
			["Willinek|nightslayer"] = { 5, 5, -1, 172 },
			["Henra|nightslayer"] = { 5, 3, -23, 37 },
			["Shigekazu|nightslayer"] = { 4, 1, 19, 54 },
			["Wílleh|nightslayer"] = { 4, 1, 19, 55 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 228 },
			["Tycat|nightslayer"] = { 2, 0, 3, 229 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 79 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ptp|nightslayer"] = { 11, 5, 9, 61 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 84 },
			["Sllan|nightslayer"] = { 11, 5, 33, 56 },
			["Gzlol|dreamscythe"] = { 9, 5, 29, 99 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 95 },
			["Triylz|nightslayer"] = { 6, 6, -3, 96 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 99 },
			["Willinek|nightslayer"] = { 5, 5, -1, 172 },
			["Henra|nightslayer"] = { 5, 3, -23, 37 },
			["Shigekazu|nightslayer"] = { 4, 1, 19, 54 },
			["Wílleh|nightslayer"] = { 4, 1, 19, 55 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 228 },
			["Tycat|nightslayer"] = { 2, 0, 3, 229 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 79 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ptp|nightslayer"] = { 11, 5, 9, 61 },
			["Ryanin|dreamscythe"] = { 11, 5, 19, 84 },
			["Sllan|nightslayer"] = { 11, 5, 33, 56 },
			["Gzlol|dreamscythe"] = { 10, 5, 36, 99 },
			["Doobmaxtwo|nightslayer"] = { 6, 6, -2, 95 },
			["Triylz|nightslayer"] = { 6, 6, -3, 96 },
			["Piecezz|nightslayer"] = { 5, 5, 5, 99 },
			["Willinek|nightslayer"] = { 5, 5, -1, 172 },
			["Henra|nightslayer"] = { 5, 3, -23, 37 },
			["Shigekazu|nightslayer"] = { 4, 1, 19, 54 },
			["Wílleh|nightslayer"] = { 4, 1, 19, 55 },
			["Fannypacker|nightslayer"] = { 2, 0, 3, 228 },
			["Tycat|nightslayer"] = { 2, 0, 3, 229 },
			["Couchman|dreamscythe"] = { 1, 0, 6, 1225 },
			["Palapapa|nightslayer"] = { 0, 1, -11, 79 },
		},
	},
}

