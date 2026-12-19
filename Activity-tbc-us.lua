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
	built = 1797681512,
	builtText = "2026-12-19 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 7, -29, 160 },
			["Himora|nightslayer"] = { 4, 3, 6, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 303 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 302 },
			["Gzlol|dreamscythe"] = { 4, 12, -51, 160 },
			["Fanthom|nightslayer"] = { 5, 9, -20, 358 },
			["Redubbed|nightslayer"] = { 5, 9, -20, 358 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 243 },
			["Yodead|nightslayer"] = { 12, 0, 40, 244 },
			["Himora|nightslayer"] = { 4, 3, 6, 160 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 458 },
			["Yodead|nightslayer"] = { 18, 9, -40, 244 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 303 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 302 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 358 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 358 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 454 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 478 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 480 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 453 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 447 },
			["Triylz|nightslayer"] = { 13, 4, 4, 446 },
			["Gzlol|dreamscythe"] = { 4, 12, -51, 160 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 243 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 456 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 549 },
			["Triyl|nightslayer"] = { 2, 7, -64, 554 },
			["Himora|nightslayer"] = { 4, 3, 6, 160 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 376 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 286 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 657 },
			["Tycat|nightslayer"] = { 3, 0, 3, 670 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 520 },
			["Kamí|nightslayer"] = { 0, 1, -22, 636 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 458 },
			["Yodead|nightslayer"] = { 18, 9, -40, 244 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 303 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 302 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 358 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 358 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 454 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 478 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 480 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 453 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 447 },
			["Triylz|nightslayer"] = { 13, 4, 4, 446 },
			["Gzlol|dreamscythe"] = { 4, 12, -51, 160 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 243 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 456 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 549 },
			["Triyl|nightslayer"] = { 2, 7, -64, 554 },
			["Himora|nightslayer"] = { 4, 3, 6, 160 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 376 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 286 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 657 },
			["Tycat|nightslayer"] = { 3, 0, 3, 670 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 520 },
			["Kamí|nightslayer"] = { 0, 1, -22, 636 },
		},
	},
}

