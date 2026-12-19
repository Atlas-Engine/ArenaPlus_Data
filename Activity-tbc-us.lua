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
	built = 1797667112,
	builtText = "2026-12-19 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 0, 18, 3 },
			["Yodead|nightslayer"] = { 7, 0, 17, 4 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 63 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 62 },
			["Fanthom|nightslayer"] = { 5, 9, -20, 118 },
			["Redubbed|nightslayer"] = { 5, 9, -20, 118 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 3 },
			["Yodead|nightslayer"] = { 12, 0, 40, 4 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 100 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 136 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 218 },
			["Yodead|nightslayer"] = { 18, 9, -40, 4 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 63 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 62 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 118 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 118 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 214 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 238 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 240 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 213 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 207 },
			["Triylz|nightslayer"] = { 13, 4, 4, 206 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 3 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 216 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 309 },
			["Triyl|nightslayer"] = { 2, 7, -64, 314 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 100 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 136 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 46 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 280 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 218 },
			["Yodead|nightslayer"] = { 18, 9, -40, 4 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 63 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 62 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 118 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 118 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 214 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 238 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 240 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 213 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 207 },
			["Triylz|nightslayer"] = { 13, 4, 4, 206 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 3 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 216 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 309 },
			["Triyl|nightslayer"] = { 2, 7, -64, 314 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 100 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 136 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 46 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 417 },
			["Tycat|nightslayer"] = { 3, 0, 3, 430 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 280 },
			["Kamí|nightslayer"] = { 0, 1, -22, 396 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 218 },
			["Yodead|nightslayer"] = { 18, 9, -40, 4 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 63 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 62 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 118 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 118 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 214 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 238 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 240 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 213 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 207 },
			["Triylz|nightslayer"] = { 13, 4, 4, 206 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 3 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 216 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 309 },
			["Triyl|nightslayer"] = { 2, 7, -64, 314 },
			["Gzlol|dreamscythe"] = { 3, 5, -22, 100 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 136 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 46 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 417 },
			["Tycat|nightslayer"] = { 3, 0, 3, 430 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 280 },
			["Kamí|nightslayer"] = { 0, 1, -22, 396 },
		},
	},
}

