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
	built = 1797958711,
	builtText = "2026-12-22 11:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Rmbrain|nightslayer"] = { 4, 0, 6, 99 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sparqr|nightslayer"] = { 6, 4, 3, 205 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 99 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 7, -59, 661 },
			["Druudix|nightslayer"] = { 9, 7, 23, 693 },
			["Warex|nightslayer"] = { 9, 7, 23, 694 },
			["Rjp|nightslayer"] = { 8, 6, -32, 662 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 683 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 659 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 690 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 205 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 690 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 659 },
			["Cakæter|dreamscythe"] = { 7, 0, 39, 537 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 540 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 705 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 704 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 640 },
			["Morepower|nightslayer"] = { 4, 0, 33, 613 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 99 },
			["Wzbx|dreamscythe"] = { 2, 2, -6, 640 },
			["Yodead|nightslayer"] = { 4, 0, 28, 613 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 623 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 621 },
			["Gzlol|dreamscythe"] = { 2, 0, 19, 640 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 1, 0, 4, 706 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 706 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 700 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 640 },
			["Druudix|nightslayer"] = { 13, 8, 46, 693 },
			["Warex|nightslayer"] = { 13, 8, 46, 694 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 795 },
			["Nlory|nightslayer"] = { 6, 11, 46, 795 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 661 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 782 },
			["Triylz|nightslayer"] = { 12, 4, 47, 781 },
			["Rjp|nightslayer"] = { 8, 6, -32, 662 },
			["Oppose|nightslayer"] = { 6, 6, -2, 820 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 537 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 776 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 683 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 820 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 775 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 659 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 820 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 799 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 690 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 205 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 943 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 690 },
			["Willinek|nightslayer"] = { 6, 4, 6, 893 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 659 },
			["Zofì|nightslayer"] = { 8, 2, 59, 820 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 780 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 640 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 879 },
			["Yodead|nightslayer"] = { 7, 1, 48, 613 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 540 },
			["Siusi|nightslayer"] = { 5, 2, 33, 820 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 705 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 704 },
			["Morepower|nightslayer"] = { 5, 0, 38, 613 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 640 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 99 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 623 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 621 },
			["Methie|nightslayer"] = { 1, 1, -14, 948 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 706 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 706 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 700 },
		},
	},
}

