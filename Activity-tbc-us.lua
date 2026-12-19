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
	built = 1797663512,
	builtText = "2026-12-19 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 13, 10, 94, 40 },
			["Quirkydomes|dreamscythe"] = { 13, 10, 103, 40 },
			["Fanthom|nightslayer"] = { 5, 9, -20, 58 },
			["Redubbed|nightslayer"] = { 5, 9, -20, 58 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 40 },
			["Yodead|nightslayer"] = { 5, 0, 23, 24 },
			["Palapapa|nightslayer"] = { 2, 0, 5, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 13, 10, 94, 40 },
			["Quirkydomes|dreamscythe"] = { 13, 10, 103, 40 },
			["Fanthom|nightslayer"] = { 5, 9, -20, 58 },
			["Redubbed|nightslayer"] = { 5, 9, -20, 58 },
			["Doobmaxtwo|nightslayer"] = { 7, 3, -18, 147 },
			["Triylz|nightslayer"] = { 7, 3, -29, 146 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 40 },
			["Morepower|nightslayer"] = { 4, 4, -25, 158 },
			["Xpectdeath|nightslayer"] = { 4, 4, -43, 156 },
			["Cokeey|nightslayer"] = { 2, 5, -6, 153 },
			["Dmlol|nightslayer"] = { 2, 5, 6, 154 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 76 },
			["Yodead|nightslayer"] = { 5, 0, 23, 24 },
			["Palapapa|nightslayer"] = { 2, 0, 5, 40 },
			["Peacemanx|nightslayer"] = { 2, 0, 13, 178 },
			["Rmbrain|nightslayer"] = { 2, 0, 15, 180 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 158 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 58 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 58 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 154 },
			["Grazmelkan|dreamscythe"] = { 13, 10, 94, 40 },
			["Quirkydomes|dreamscythe"] = { 13, 10, 103, 40 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 178 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 180 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 153 },
			["Yodead|nightslayer"] = { 11, 9, -57, 24 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 147 },
			["Triylz|nightslayer"] = { 13, 4, 4, 146 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 156 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 249 },
			["Triyl|nightslayer"] = { 2, 7, -64, 254 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 40 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 76 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 220 },
			["Palapapa|nightslayer"] = { 2, 0, 5, 40 },
			["Fannypacker|nightslayer"] = { 1, 0, 1, 357 },
			["Kamí|nightslayer"] = { 0, 1, -22, 336 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 158 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 58 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 58 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 154 },
			["Grazmelkan|dreamscythe"] = { 13, 10, 94, 40 },
			["Quirkydomes|dreamscythe"] = { 13, 10, 103, 40 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 178 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 180 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 153 },
			["Yodead|nightslayer"] = { 11, 9, -57, 24 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 147 },
			["Triylz|nightslayer"] = { 13, 4, 4, 146 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 156 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 249 },
			["Triyl|nightslayer"] = { 2, 7, -64, 254 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 40 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 76 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 357 },
			["Tycat|nightslayer"] = { 3, 0, 3, 370 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 220 },
			["Palapapa|nightslayer"] = { 2, 0, 5, 40 },
			["Kamí|nightslayer"] = { 0, 1, -22, 336 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 158 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 58 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 58 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 154 },
			["Grazmelkan|dreamscythe"] = { 13, 10, 94, 40 },
			["Quirkydomes|dreamscythe"] = { 13, 10, 103, 40 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 178 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 180 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 153 },
			["Yodead|nightslayer"] = { 11, 9, -57, 24 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 147 },
			["Triylz|nightslayer"] = { 13, 4, 4, 146 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 156 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 249 },
			["Triyl|nightslayer"] = { 2, 7, -64, 254 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 40 },
			["Couchman|dreamscythe"] = { 2, 5, -62, 1396 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 76 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 357 },
			["Tycat|nightslayer"] = { 3, 0, 3, 370 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 220 },
			["Palapapa|nightslayer"] = { 2, 0, 5, 40 },
			["Kamí|nightslayer"] = { 0, 1, -22, 336 },
		},
	},
}

