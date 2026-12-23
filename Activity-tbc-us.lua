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
	built = 1797983911,
	builtText = "2026-12-22 06:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Sparqr|nightslayer"] = { 6, 4, 3, 625 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 519 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 1060 },
			["Druudix|nightslayer"] = { 13, 8, 46, 1113 },
			["Warex|nightslayer"] = { 13, 8, 46, 1114 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 1215 },
			["Nlory|nightslayer"] = { 6, 11, 46, 1215 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 1081 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 1202 },
			["Triylz|nightslayer"] = { 12, 4, 47, 1201 },
			["Rjp|nightslayer"] = { 8, 6, -32, 1082 },
			["Oppose|nightslayer"] = { 6, 6, -2, 1240 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 957 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 1196 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 1103 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 1240 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 1195 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 1079 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 1240 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 1219 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 1110 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 625 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 1363 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 1110 },
			["Willinek|nightslayer"] = { 6, 4, 6, 1313 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 1079 },
			["Zofì|nightslayer"] = { 8, 2, 59, 1240 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 1200 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 1060 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 1299 },
			["Yodead|nightslayer"] = { 7, 1, 48, 1033 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 960 },
			["Siusi|nightslayer"] = { 5, 2, 33, 1240 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 1125 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 1124 },
			["Morepower|nightslayer"] = { 5, 0, 38, 1033 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 1060 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 519 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 1043 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 1041 },
			["Methie|nightslayer"] = { 1, 1, -14, 1368 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 1126 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 1126 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 1120 },
		},
	},
}

