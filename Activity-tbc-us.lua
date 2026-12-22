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
	built = 1797973114,
	builtText = "2026-12-22 03:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Rmbrain|nightslayer"] = { 4, 0, 6, 339 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Sparqr|nightslayer"] = { 6, 4, 3, 445 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 339 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 880 },
			["Druudix|nightslayer"] = { 13, 8, 46, 933 },
			["Warex|nightslayer"] = { 13, 8, 46, 935 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 1035 },
			["Nlory|nightslayer"] = { 6, 11, 46, 1036 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 901 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 1022 },
			["Triylz|nightslayer"] = { 12, 4, 47, 1021 },
			["Rjp|nightslayer"] = { 8, 6, -32, 902 },
			["Oppose|nightslayer"] = { 6, 6, -2, 1060 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 777 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 1016 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 923 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 1060 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 1015 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 899 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 1060 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 1039 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 931 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 445 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 1183 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 930 },
			["Willinek|nightslayer"] = { 6, 4, 6, 1133 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 899 },
			["Zofì|nightslayer"] = { 8, 2, 59, 1060 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 1020 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 880 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 1119 },
			["Yodead|nightslayer"] = { 7, 1, 48, 853 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 780 },
			["Siusi|nightslayer"] = { 5, 2, 33, 1060 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 945 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 944 },
			["Morepower|nightslayer"] = { 5, 0, 38, 853 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 880 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 339 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 863 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 861 },
			["Methie|nightslayer"] = { 1, 1, -14, 1188 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 946 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 946 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 940 },
		},
	},
}

