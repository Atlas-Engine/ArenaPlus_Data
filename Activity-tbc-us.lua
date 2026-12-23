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
	built = 1797991112,
	builtText = "2026-12-22 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryybo|dreamscythe"] = { 2, 3, -11, 21 },
			["Oppose|nightslayer"] = { 2, 1, -5, 32 },
			["Ryanin|dreamscythe"] = { 0, 1, -6, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryybo|dreamscythe"] = { 2, 3, -11, 21 },
			["Oppose|nightslayer"] = { 2, 1, -5, 32 },
			["Ryanin|dreamscythe"] = { 0, 1, -6, 54 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryybo|dreamscythe"] = { 2, 3, -11, 21 },
			["Oppose|nightslayer"] = { 2, 1, -5, 32 },
			["Ryanin|dreamscythe"] = { 0, 1, -6, 54 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryybo|dreamscythe"] = { 2, 3, -11, 21 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 639 },
			["Oppose|nightslayer"] = { 2, 1, -5, 32 },
			["Ryanin|dreamscythe"] = { 0, 1, -6, 54 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 7, 63, 1180 },
			["Druudix|nightslayer"] = { 13, 8, 46, 1233 },
			["Warex|nightslayer"] = { 13, 8, 46, 1235 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 1335 },
			["Nlory|nightslayer"] = { 6, 11, 46, 1336 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 1201 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 1322 },
			["Triylz|nightslayer"] = { 12, 4, 47, 1321 },
			["Oppose|nightslayer"] = { 8, 7, -7, 32 },
			["Ryybo|dreamscythe"] = { 6, 9, -85, 21 },
			["Rjp|nightslayer"] = { 8, 6, -32, 1202 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 1077 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 1316 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 1223 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 1360 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 1315 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 1199 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 1360 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 1230 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 745 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 1230 },
			["Willinek|nightslayer"] = { 6, 4, 6, 1433 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 1199 },
			["Zofì|nightslayer"] = { 8, 2, 59, 1360 },
			["Ryanin|dreamscythe"] = { 5, 4, -21, 54 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 1320 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 1180 },
			["Yodead|nightslayer"] = { 7, 1, 48, 1153 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 1080 },
			["Siusi|nightslayer"] = { 5, 2, 33, 1360 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 1245 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 1244 },
			["Morepower|nightslayer"] = { 5, 0, 38, 1153 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 1180 },
			["Rmbrain|nightslayer"] = { 4, 0, 6, 639 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 1163 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 1161 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 1246 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 1246 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 1240 },
		},
	},
}

