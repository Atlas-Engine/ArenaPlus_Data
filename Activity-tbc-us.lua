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
	built = 1797670711,
	builtText = "2026-12-19 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 123 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 122 },
			["Fanthom|nightslayer"] = { 5, 9, -20, 178 },
			["Redubbed|nightslayer"] = { 5, 9, -20, 178 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 63 },
			["Yodead|nightslayer"] = { 12, 0, 40, 64 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 160 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 278 },
			["Yodead|nightslayer"] = { 18, 9, -40, 64 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 123 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 122 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 178 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 178 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 274 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 298 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 300 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 273 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 267 },
			["Triylz|nightslayer"] = { 13, 4, 4, 266 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 63 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 276 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 160 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 196 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 106 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 278 },
			["Yodead|nightslayer"] = { 18, 9, -40, 64 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 123 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 122 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 178 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 178 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 274 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 298 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 300 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 273 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 267 },
			["Triylz|nightslayer"] = { 13, 4, 4, 266 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 63 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 276 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 369 },
			["Triyl|nightslayer"] = { 2, 7, -64, 374 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 160 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 196 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 106 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 477 },
			["Tycat|nightslayer"] = { 3, 0, 3, 490 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 340 },
			["Kamí|nightslayer"] = { 0, 1, -22, 456 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 278 },
			["Yodead|nightslayer"] = { 18, 9, -40, 64 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 123 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 122 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 178 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 178 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 274 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 298 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 300 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 273 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 267 },
			["Triylz|nightslayer"] = { 13, 4, 4, 266 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 63 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 276 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 369 },
			["Triyl|nightslayer"] = { 2, 7, -64, 374 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 160 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 196 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 106 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 477 },
			["Tycat|nightslayer"] = { 3, 0, 3, 490 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 340 },
			["Kamí|nightslayer"] = { 0, 1, -22, 456 },
		},
	},
}

