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
	built = 1797652712,
	builtText = "2026-12-18 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 7, 13, -123, 40 },
			["Peacemanx|nightslayer"] = { 16, 4, 8, 40 },
			["Rmbrain|nightslayer"] = { 16, 4, 53, 40 },
			["Dmlol|nightslayer"] = { 10, 6, 77, 39 },
			["Yodead|nightslayer"] = { 6, 9, -80, 57 },
			["Cokeey|nightslayer"] = { 9, 5, 14, 40 },
			["Fanthom|nightslayer"] = { 5, 5, 83, 40 },
			["Redubbed|nightslayer"] = { 5, 5, 83, 40 },
			["Doobmaxtwo|nightslayer"] = { 6, 1, 57, 40 },
			["Triylz|nightslayer"] = { 6, 1, 33, 40 },
			["Xpectdeath|nightslayer"] = { 1, 3, -41, 40 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 7, 13, -123, 40 },
			["Peacemanx|nightslayer"] = { 16, 4, 8, 40 },
			["Rmbrain|nightslayer"] = { 16, 4, 53, 40 },
			["Dmlol|nightslayer"] = { 10, 6, 77, 39 },
			["Yodead|nightslayer"] = { 6, 9, -80, 57 },
			["Cokeey|nightslayer"] = { 9, 5, 14, 40 },
			["Fanthom|nightslayer"] = { 5, 5, 83, 40 },
			["Redubbed|nightslayer"] = { 5, 5, 83, 40 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 69 },
			["Triyl|nightslayer"] = { 2, 7, -64, 74 },
			["Doobmaxtwo|nightslayer"] = { 6, 1, 57, 40 },
			["Triylz|nightslayer"] = { 6, 1, 33, 40 },
			["Xpectdeath|nightslayer"] = { 1, 3, -41, 40 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 40 },
			["Fannypacker|nightslayer"] = { 1, 0, 1, 177 },
			["Kamí|nightslayer"] = { 0, 1, -22, 156 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 7, 13, -123, 40 },
			["Peacemanx|nightslayer"] = { 16, 4, 8, 40 },
			["Rmbrain|nightslayer"] = { 16, 4, 53, 40 },
			["Dmlol|nightslayer"] = { 10, 6, 77, 39 },
			["Yodead|nightslayer"] = { 6, 9, -80, 57 },
			["Cokeey|nightslayer"] = { 9, 5, 14, 40 },
			["Fanthom|nightslayer"] = { 5, 5, 83, 40 },
			["Redubbed|nightslayer"] = { 5, 5, 83, 40 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 69 },
			["Triyl|nightslayer"] = { 2, 7, -64, 74 },
			["Doobmaxtwo|nightslayer"] = { 6, 1, 57, 40 },
			["Triylz|nightslayer"] = { 6, 1, 33, 40 },
			["Xpectdeath|nightslayer"] = { 1, 3, -41, 40 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 177 },
			["Tycat|nightslayer"] = { 3, 0, 3, 190 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 40 },
			["Kamí|nightslayer"] = { 0, 1, -22, 156 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 7, 13, -123, 40 },
			["Peacemanx|nightslayer"] = { 16, 4, 8, 40 },
			["Rmbrain|nightslayer"] = { 16, 4, 53, 40 },
			["Dmlol|nightslayer"] = { 10, 6, 77, 39 },
			["Yodead|nightslayer"] = { 6, 9, -80, 57 },
			["Cokeey|nightslayer"] = { 9, 5, 14, 40 },
			["Fanthom|nightslayer"] = { 5, 5, 83, 40 },
			["Redubbed|nightslayer"] = { 5, 5, 83, 40 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 69 },
			["Triyl|nightslayer"] = { 2, 7, -64, 74 },
			["Doobmaxtwo|nightslayer"] = { 6, 1, 57, 40 },
			["Triylz|nightslayer"] = { 6, 1, 33, 40 },
			["Xpectdeath|nightslayer"] = { 1, 3, -41, 40 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 177 },
			["Tycat|nightslayer"] = { 3, 0, 3, 190 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 40 },
			["Kamí|nightslayer"] = { 0, 1, -22, 156 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 7, 13, -123, 40 },
			["Peacemanx|nightslayer"] = { 16, 4, 8, 40 },
			["Rmbrain|nightslayer"] = { 16, 4, 53, 40 },
			["Dmlol|nightslayer"] = { 10, 6, 77, 39 },
			["Yodead|nightslayer"] = { 6, 9, -80, 57 },
			["Cokeey|nightslayer"] = { 9, 5, 14, 40 },
			["Couchman|dreamscythe"] = { 5, 5, -45, 1216 },
			["Fanthom|nightslayer"] = { 5, 5, 83, 40 },
			["Redubbed|nightslayer"] = { 5, 5, 83, 40 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 69 },
			["Triyl|nightslayer"] = { 2, 7, -64, 74 },
			["Doobmaxtwo|nightslayer"] = { 6, 1, 57, 40 },
			["Triylz|nightslayer"] = { 6, 1, 33, 40 },
			["Xpectdeath|nightslayer"] = { 1, 3, -41, 40 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 177 },
			["Tycat|nightslayer"] = { 3, 0, 3, 190 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 40 },
			["Kamí|nightslayer"] = { 0, 1, -22, 156 },
		},
	},
}

