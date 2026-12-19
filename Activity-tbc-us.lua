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
	built = 1797688714,
	builtText = "2026-12-19 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 7, -29, 280 },
			["Himora|nightslayer"] = { 4, 3, 6, 280 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 578 },
			["Yodead|nightslayer"] = { 18, 9, -40, 364 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 423 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 422 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 478 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 478 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 574 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 598 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 600 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 573 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 567 },
			["Triylz|nightslayer"] = { 13, 4, 4, 566 },
			["Gzlol|dreamscythe"] = { 4, 12, -51, 280 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 363 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 576 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 669 },
			["Triyl|nightslayer"] = { 2, 7, -64, 674 },
			["Himora|nightslayer"] = { 4, 3, 6, 280 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 496 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 406 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 640 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 17, -148, 578 },
			["Yodead|nightslayer"] = { 18, 9, -40, 364 },
			["Grazmelkan|dreamscythe"] = { 14, 11, 99, 423 },
			["Quirkydomes|dreamscythe"] = { 14, 11, 108, 422 },
			["Fanthom|nightslayer"] = { 10, 14, 63, 478 },
			["Redubbed|nightslayer"] = { 10, 14, 63, 478 },
			["Dmlol|nightslayer"] = { 12, 11, 83, 574 },
			["Peacemanx|nightslayer"] = { 18, 4, 21, 598 },
			["Rmbrain|nightslayer"] = { 18, 4, 68, 600 },
			["Cokeey|nightslayer"] = { 11, 10, 8, 573 },
			["Doobmaxtwo|nightslayer"] = { 13, 4, 39, 567 },
			["Triylz|nightslayer"] = { 13, 4, 4, 566 },
			["Gzlol|dreamscythe"] = { 4, 12, -51, 280 },
			["Palapapa|nightslayer"] = { 12, 0, 23, 363 },
			["Xpectdeath|nightslayer"] = { 5, 7, -84, 576 },
			["Kohhan|nightslayer"] = { 2, 7, -64, 669 },
			["Triyl|nightslayer"] = { 2, 7, -64, 674 },
			["Himora|nightslayer"] = { 4, 3, 6, 280 },
			["Cakæter|dreamscythe"] = { 2, 3, 8, 496 },
			["Couchman|dreamscythe"] = { 1, 2, 2, 406 },
			["Fannypacker|nightslayer"] = { 3, 0, 3, 777 },
			["Tycat|nightslayer"] = { 3, 0, 3, 790 },
			["Icedancee|nightslayer"] = { 1, 1, 15, 640 },
			["Kamí|nightslayer"] = { 0, 1, -22, 756 },
		},
	},
}

