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
	built = 1797656310,
	builtText = "2026-12-18 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Doobmaxtwo|nightslayer"] = { 7, 3, -18, 27 },
			["Triylz|nightslayer"] = { 7, 3, -29, 26 },
			["Morepower|nightslayer"] = { 4, 4, -25, 38 },
			["Xpectdeath|nightslayer"] = { 4, 4, -43, 36 },
			["Cokeey|nightslayer"] = { 2, 5, -6, 33 },
			["Dmlol|nightslayer"] = { 2, 5, 6, 34 },
			["Peacemanx|nightslayer"] = { 2, 0, 13, 58 },
			["Rmbrain|nightslayer"] = { 2, 0, 15, 60 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 38 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 34 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 58 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 60 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 33 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 27 },
			["Triylz|nightslayer"] = { 13, 4, 4, 26 },
			["Yodead|nightslayer"] = { 6, 9, -80, 117 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 36 },
			["Fanthom|nightslayer"] = { 5, 5, 83, 100 },
			["Redubbed|nightslayer"] = { 5, 5, 83, 100 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 129 },
			["Triyl|nightslayer"] = { 2, 7, -64, 134 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 38 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 34 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 58 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 60 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 33 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 27 },
			["Triylz|nightslayer"] = { 13, 4, 4, 26 },
			["Yodead|nightslayer"] = { 6, 9, -80, 117 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 36 },
			["Fanthom|nightslayer"] = { 5, 5, 83, 100 },
			["Redubbed|nightslayer"] = { 5, 5, 83, 100 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 129 },
			["Triyl|nightslayer"] = { 2, 7, -64, 134 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 237 },
			["Tycat|nightslayer"] = { 3, 0, 3, 250 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 100 },
			["Kamí|nightslayer"] = { 0, 1, -22, 216 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 38 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 34 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 58 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 60 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 33 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 27 },
			["Triylz|nightslayer"] = { 13, 4, 4, 26 },
			["Yodead|nightslayer"] = { 6, 9, -80, 117 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 36 },
			["Fanthom|nightslayer"] = { 5, 5, 83, 100 },
			["Redubbed|nightslayer"] = { 5, 5, 83, 100 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 129 },
			["Triyl|nightslayer"] = { 2, 7, -64, 134 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 237 },
			["Tycat|nightslayer"] = { 3, 0, 3, 250 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 100 },
			["Kamí|nightslayer"] = { 0, 1, -22, 216 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 38 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 34 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 58 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 60 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 33 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 27 },
			["Triylz|nightslayer"] = { 13, 4, 4, 26 },
			["Yodead|nightslayer"] = { 6, 9, -80, 117 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 36 },
			["Couchman|dreamscythe"] = { 5, 5, -45, 1276 },
			["Fanthom|nightslayer"] = { 5, 5, 83, 100 },
			["Redubbed|nightslayer"] = { 5, 5, 83, 100 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 129 },
			["Triyl|nightslayer"] = { 2, 7, -64, 134 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 237 },
			["Tycat|nightslayer"] = { 3, 0, 3, 250 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 100 },
			["Kamí|nightslayer"] = { 0, 1, -22, 216 },
		},
	},
}

