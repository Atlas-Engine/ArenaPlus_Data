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
	built = 1798091912,
	builtText = "2026-12-24 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 17, 8, 38, 13 },
			["Triylz|nightslayer"] = { 17, 8, 30, 13 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 13 },
			["Triylz|nightslayer"] = { 23, 11, 35, 13 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 67 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 35 },
			["Morepower|nightslayer"] = { 10, 6, -17, 159 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 83 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 83 },
			["Xpectdeath|nightslayer"] = { 5, 7, -48, 62 },
			["Gzlol|dreamscythe"] = { 4, 2, 22, 159 },
			["Yodead|nightslayer"] = { 3, 3, -23, 143 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 13 },
			["Triylz|nightslayer"] = { 23, 11, 35, 13 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 62 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 67 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 35 },
			["Morepower|nightslayer"] = { 10, 6, -17, 159 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 83 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 83 },
			["Yodead|nightslayer"] = { 7, 3, 2, 143 },
			["Gzlol|dreamscythe"] = { 4, 2, 22, 159 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 13 },
			["Triylz|nightslayer"] = { 23, 11, 35, 13 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 62 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 67 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 35 },
			["Morepower|nightslayer"] = { 10, 6, -17, 159 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 83 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 83 },
			["Yodead|nightslayer"] = { 7, 3, 2, 143 },
			["Gzlol|dreamscythe"] = { 4, 2, 22, 159 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 13 },
			["Triylz|nightslayer"] = { 23, 11, 35, 13 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 62 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 1312 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 67 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 35 },
			["Morepower|nightslayer"] = { 10, 6, -17, 159 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 83 },
			["Gzlol|dreamscythe"] = { 7, 6, -8, 159 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 83 },
			["Yodead|nightslayer"] = { 7, 3, 2, 143 },
			["Peachnut|nightslayer"] = { 5, 3, 17, 1239 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 1419 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 1419 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 1419 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 1436 },
			["Qantas|nightslayer"] = { 1, 0, 4, 1419 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 1437 },
		},
	},
}

