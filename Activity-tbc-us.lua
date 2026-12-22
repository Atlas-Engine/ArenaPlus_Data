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
	built = 1797976714,
	builtText = "2026-12-22 04:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Sparqr|nightslayer"] = { 6, 4, 3, 505 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 399 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 940 },
			["Druudix|nightslayer"] = { 13, 8, 46, 993 },
			["Warex|nightslayer"] = { 13, 8, 46, 995 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 1095 },
			["Nlory|nightslayer"] = { 6, 11, 46, 1096 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 961 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 1082 },
			["Triylz|nightslayer"] = { 12, 4, 47, 1081 },
			["Rjp|nightslayer"] = { 8, 6, -32, 962 },
			["Oppose|nightslayer"] = { 6, 6, -2, 1120 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 837 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 1076 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 983 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 1120 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 1075 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 959 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 1120 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 1099 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 991 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 505 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 1243 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 990 },
			["Willinek|nightslayer"] = { 6, 4, 6, 1193 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 959 },
			["Zofì|nightslayer"] = { 8, 2, 59, 1120 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 1080 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 940 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 1179 },
			["Yodead|nightslayer"] = { 7, 1, 48, 913 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 840 },
			["Siusi|nightslayer"] = { 5, 2, 33, 1120 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 1005 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 1004 },
			["Morepower|nightslayer"] = { 5, 0, 38, 913 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 940 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 399 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 923 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 921 },
			["Methie|nightslayer"] = { 1, 1, -14, 1248 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 1006 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 1006 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 1000 },
		},
	},
}

