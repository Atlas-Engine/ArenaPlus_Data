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
	built = 1798088312,
	builtText = "2026-12-23 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Peacemanx|nightslayer"] = { 11, 6, 21, 7 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 23 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 23 },
			["Xpectdeath|nightslayer"] = { 5, 5, -27, 14 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Xpectdeath|nightslayer"] = { 10, 9, -45, 14 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 7 },
			["Morepower|nightslayer"] = { 10, 6, -17, 99 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 23 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 23 },
			["Yodead|nightslayer"] = { 7, 3, 2, 83 },
			["Doobmaxtwo|nightslayer"] = { 6, 3, 9, 99 },
			["Triylz|nightslayer"] = { 6, 3, 5, 99 },
			["Gzlol|dreamscythe"] = { 4, 2, 22, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Xpectdeath|nightslayer"] = { 10, 9, -45, 14 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 7 },
			["Morepower|nightslayer"] = { 10, 6, -17, 99 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 23 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 23 },
			["Yodead|nightslayer"] = { 7, 3, 2, 83 },
			["Doobmaxtwo|nightslayer"] = { 6, 3, 9, 99 },
			["Triylz|nightslayer"] = { 6, 3, 5, 99 },
			["Gzlol|dreamscythe"] = { 4, 2, 22, 99 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Xpectdeath|nightslayer"] = { 10, 9, -45, 14 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 7 },
			["Morepower|nightslayer"] = { 10, 6, -17, 99 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 23 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 23 },
			["Yodead|nightslayer"] = { 7, 3, 2, 83 },
			["Doobmaxtwo|nightslayer"] = { 6, 3, 9, 99 },
			["Triylz|nightslayer"] = { 6, 3, 5, 99 },
			["Gzlol|dreamscythe"] = { 4, 2, 22, 99 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 16, 12, 63, 23 },
			["Redubbed|nightslayer"] = { 16, 12, 63, 23 },
			["Xpectdeath|nightslayer"] = { 10, 9, -45, 14 },
			["Kipesh|nightslayer"] = { 8, 10, 7, 1252 },
			["Peachnut|nightslayer"] = { 8, 10, 7, 1179 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 7 },
			["Morepower|nightslayer"] = { 10, 6, -17, 99 },
			["Gzlol|dreamscythe"] = { 7, 6, -8, 99 },
			["Yodead|nightslayer"] = { 7, 3, 2, 83 },
			["Doobmaxtwo|nightslayer"] = { 6, 3, 9, 99 },
			["Triylz|nightslayer"] = { 6, 3, 5, 99 },
			["Clothfaté|nightslayer"] = { 7, 0, 53, 1359 },
			["Kasupi|nightslayer"] = { 7, 0, 38, 1359 },
			["Clothfate|nightslayer"] = { 1, 0, 4, 1359 },
			["Magechamp|nightslayer"] = { 0, 1, -8, 1376 },
			["Qantas|nightslayer"] = { 1, 0, 4, 1359 },
			["Shigekazu|nightslayer"] = { 1, 0, 1, 1383 },
			["Wílleh|nightslayer"] = { 1, 0, 1, 1384 },
			["Xandxr|nightslayer"] = { 0, 1, -7, 1377 },
		},
	},
}

