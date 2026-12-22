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
	built = 1797955112,
	builtText = "2026-12-22 10:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Rmbrain|nightslayer"] = { 4, 0, 6, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Sparqr|nightslayer"] = { 6, 4, 3, 145 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sparqr|nightslayer"] = { 6, 4, 3, 145 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 39 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 7, -59, 601 },
			["Druudix|nightslayer"] = { 9, 7, 23, 633 },
			["Warex|nightslayer"] = { 9, 7, 23, 635 },
			["Rjp|nightslayer"] = { 8, 6, -32, 602 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 623 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 599 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 630 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 145 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 630 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 599 },
			["Cakæter|dreamscythe"] = { 7, 0, 39, 477 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 480 },
			["Yodead|nightslayer"] = { 6, 1, 43, 553 },
			["Blitzzkìn|nightslayer"] = { 2, 3, -24, 716 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 645 },
			["Macestunloto|nightslayer"] = { 2, 3, -33, 715 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 644 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 580 },
			["Morepower|nightslayer"] = { 4, 0, 33, 553 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 39 },
			["Wzbx|dreamscythe"] = { 2, 2, -6, 580 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 563 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 561 },
			["Gzlol|dreamscythe"] = { 2, 0, 19, 580 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 1, 0, 4, 646 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 646 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 640 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 580 },
			["Druudix|nightslayer"] = { 13, 8, 46, 633 },
			["Warex|nightslayer"] = { 13, 8, 46, 635 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 735 },
			["Nlory|nightslayer"] = { 6, 11, 46, 736 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 601 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 722 },
			["Triylz|nightslayer"] = { 12, 4, 47, 721 },
			["Rjp|nightslayer"] = { 8, 6, -32, 602 },
			["Oppose|nightslayer"] = { 6, 6, -2, 760 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 477 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 716 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 623 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 760 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 715 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 599 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 760 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 739 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 630 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 145 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 883 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 630 },
			["Willinek|nightslayer"] = { 6, 4, 6, 833 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 599 },
			["Zofì|nightslayer"] = { 8, 2, 59, 760 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 720 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 580 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 819 },
			["Yodead|nightslayer"] = { 7, 1, 48, 553 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 480 },
			["Siusi|nightslayer"] = { 5, 2, 33, 760 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 645 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 644 },
			["Morepower|nightslayer"] = { 5, 0, 38, 553 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 580 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 39 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 563 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 561 },
			["Methie|nightslayer"] = { 1, 1, -14, 888 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 646 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 646 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 640 },
		},
	},
}

