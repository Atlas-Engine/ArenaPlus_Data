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
	built = 1797674312,
	builtText = "2026-12-19 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 7, -29, 40 },
			["Himora|nightslayer"] = { 4, 3, 6, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 0, 18, 123 },
			["Gzlol|dreamscythe"] = { 1, 7, -29, 40 },
			["Himora|nightslayer"] = { 4, 3, 6, 40 },
			["Yodead|nightslayer"] = { 7, 0, 17, 124 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 183 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 182 },
			["Gzlol|dreamscythe"] = { 4, 12, -51, 40 },
			["Fanthom|nightslayer"] = { 5, 9, -20, 238 },
			["Redubbed|nightslayer"] = { 5, 9, -20, 238 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 123 },
			["Yodead|nightslayer"] = { 12, 0, 40, 124 },
			["Doobmaxtwo|nightslayer"] = { 7, 3, -18, 327 },
			["Triylz|nightslayer"] = { 7, 3, -29, 326 },
			["Morepower|nightslayer"] = { 4, 4, -25, 338 },
			["Xpectdeath|nightslayer"] = { 4, 4, -43, 336 },
			["Cokeey|nightslayer"] = { 2, 5, -6, 333 },
			["Dmlol|nightslayer"] = { 2, 5, 6, 334 },
			["Himora|nightslayer"] = { 4, 3, 6, 40 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 256 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 166 },
			["Peacemanx|nightslayer"] = { 2, 0, 13, 358 },
			["Rmbrain|nightslayer"] = { 2, 0, 15, 360 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 338 },
			["Yodead|nightslayer"] = { 18, 9, -40, 124 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 183 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 182 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 238 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 238 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 334 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 358 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 360 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 333 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 327 },
			["Triylz|nightslayer"] = { 13, 4, 4, 326 },
			["Gzlol|dreamscythe"] = { 4, 12, -51, 40 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 123 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 336 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 429 },
			["Triyl|nightslayer"] = { 2, 7, -64, 434 },
			["Himora|nightslayer"] = { 4, 3, 6, 40 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 256 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 166 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 537 },
			["Tycat|nightslayer"] = { 3, 0, 3, 550 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 400 },
			["Kamí|nightslayer"] = { 0, 1, -22, 516 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 338 },
			["Yodead|nightslayer"] = { 18, 9, -40, 124 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 183 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 182 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 238 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 238 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 334 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 358 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 360 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 333 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 327 },
			["Triylz|nightslayer"] = { 13, 4, 4, 326 },
			["Gzlol|dreamscythe"] = { 4, 12, -51, 40 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 123 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 336 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 429 },
			["Triyl|nightslayer"] = { 2, 7, -64, 434 },
			["Himora|nightslayer"] = { 4, 3, 6, 40 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 256 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 166 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 537 },
			["Tycat|nightslayer"] = { 3, 0, 3, 550 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 400 },
			["Kamí|nightslayer"] = { 0, 1, -22, 516 },
		},
	},
}

