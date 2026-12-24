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
	built = 1798084712,
	builtText = "2026-12-23 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 10, 6, -17, 39 },
			["Doobmaxtwo|nightslayer"] = { 6, 3, 9, 39 },
			["Triylz|nightslayer"] = { 6, 3, 5, 39 },
			["Gzlol|dreamscythe"] = { 4, 2, 22, 39 },
			["Yodead|nightslayer"] = { 3, 3, -23, 23 },
			["Xpectdeath|nightslayer"] = { 0, 1, -10, 60 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 10, 6, -17, 39 },
			["Yodead|nightslayer"] = { 7, 3, 2, 23 },
			["Doobmaxtwo|nightslayer"] = { 6, 3, 9, 39 },
			["Triylz|nightslayer"] = { 6, 3, 5, 39 },
			["Xpectdeath|nightslayer"] = { 5, 4, -18, 60 },
			["Gzlol|dreamscythe"] = { 4, 2, 22, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 10, 6, -17, 39 },
			["Yodead|nightslayer"] = { 7, 3, 2, 23 },
			["Doobmaxtwo|nightslayer"] = { 6, 3, 9, 39 },
			["Triylz|nightslayer"] = { 6, 3, 5, 39 },
			["Xpectdeath|nightslayer"] = { 5, 4, -18, 60 },
			["Gzlol|dreamscythe"] = { 4, 2, 22, 39 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 10, 6, -17, 39 },
			["Yodead|nightslayer"] = { 7, 3, 2, 23 },
			["Doobmaxtwo|nightslayer"] = { 6, 3, 9, 39 },
			["Triylz|nightslayer"] = { 6, 3, 5, 39 },
			["Xpectdeath|nightslayer"] = { 5, 4, -18, 60 },
			["Gzlol|dreamscythe"] = { 4, 2, 22, 39 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kipesh|nightslayer"] = { 8, 10, 7, 1192 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 1119 },
			["Morepower|nightslayer"] = { 10, 6, -17, 39 },
			["Fanthom|nightslayer"] = { 9, 6, 44, 1349 },
			["Redubbed|nightslayer"] = { 9, 6, 44, 1349 },
			["Gzlol|dreamscythe"] = { 7, 6, -8, 39 },
			["Yodead|nightslayer"] = { 7, 3, 2, 23 },
			["Doobmaxtwo|nightslayer"] = { 6, 3, 9, 39 },
			["Triylz|nightslayer"] = { 6, 3, 5, 39 },
			["Xpectdeath|nightslayer"] = { 5, 4, -18, 60 },
			["Palapapa|nightslayer"] = { 7, 1, -21, 1402 },
			["Rjp|nightslayer"] = { 7, 1, -18, 1403 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 1299 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 1299 },
			["Ryanin|dreamscythe"] = { 3, 4, -40, 1438 },
			["Shigekazu|nightslayer"] = { 2, 0, 5, 1323 },
			["Wílleh|nightslayer"] = { 2, 0, 5, 1324 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 1299 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 1316 },
			["Qantas|nightslayer"] = { 1, 0, 4, 1299 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 1317 },
		},
	},
}

