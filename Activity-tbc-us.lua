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
	built = 1797922711,
	builtText = "2026-12-22 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Magechamp|nightslayer"] = { 6, 4, 37, 59 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 59 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 40 },
			["Wzbx|dreamscythe"] = { 2, 2, -6, 40 },
			["Yodead|nightslayer"] = { 4, 0, 28, 13 },
			["Morepower|nightslayer"] = { 3, 0, 24, 28 },
			["Gzlol|dreamscythe"] = { 2, 0, 19, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 7, -59, 61 },
			["Druudix|nightslayer"] = { 9, 7, 23, 93 },
			["Warex|nightslayer"] = { 9, 7, 23, 94 },
			["Rjp|nightslayer"] = { 8, 6, -32, 62 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 83 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 59 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 90 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 90 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 59 },
			["Yodead|nightslayer"] = { 6, 1, 43, 13 },
			["Blitzzkìn|nightslayer"] = { 2, 3, -24, 176 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 105 },
			["Macestunloto|nightslayer"] = { 2, 3, -33, 175 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 104 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 40 },
			["Wzbx|dreamscythe"] = { 2, 2, -6, 40 },
			["Morepower|nightslayer"] = { 3, 0, 24, 28 },
			["Gzlol|dreamscythe"] = { 2, 0, 19, 40 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 1, 0, 4, 106 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 106 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 7, 63, 40 },
			["Druudix|nightslayer"] = { 13, 8, 46, 93 },
			["Warex|nightslayer"] = { 13, 8, 46, 94 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 195 },
			["Nlory|nightslayer"] = { 6, 11, 46, 195 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 61 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 182 },
			["Triylz|nightslayer"] = { 12, 4, 47, 181 },
			["Rjp|nightslayer"] = { 8, 6, -32, 62 },
			["Oppose|nightslayer"] = { 6, 6, -2, 220 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 176 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 83 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 220 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 175 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 59 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 220 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 199 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 90 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 90 },
			["Willinek|nightslayer"] = { 6, 4, 6, 293 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 59 },
			["Zofì|nightslayer"] = { 8, 2, 59, 220 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 180 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 40 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 279 },
			["Yodead|nightslayer"] = { 7, 1, 48, 13 },
			["Siusi|nightslayer"] = { 5, 2, 33, 220 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 105 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 104 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 40 },
			["Varedis|dreamscythe"] = { 3, 2, -11, 343 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 220 },
			["Morepower|nightslayer"] = { 4, 0, 29, 28 },
			["Methie|nightslayer"] = { 1, 1, -14, 348 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 106 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 106 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 100 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 40 },
			["Druudix|nightslayer"] = { 13, 8, 46, 93 },
			["Warex|nightslayer"] = { 13, 8, 46, 94 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 195 },
			["Nlory|nightslayer"] = { 6, 11, 46, 195 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 61 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 182 },
			["Triylz|nightslayer"] = { 12, 4, 47, 181 },
			["Rjp|nightslayer"] = { 8, 6, -32, 62 },
			["Oppose|nightslayer"] = { 6, 6, -2, 220 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 176 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 83 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 220 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 175 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 59 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 220 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 199 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 90 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 343 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 90 },
			["Willinek|nightslayer"] = { 6, 4, 6, 293 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 59 },
			["Zofì|nightslayer"] = { 8, 2, 59, 220 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 180 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 40 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 279 },
			["Yodead|nightslayer"] = { 7, 1, 48, 13 },
			["Siusi|nightslayer"] = { 5, 2, 33, 220 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 105 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 104 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 40 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 220 },
			["Morepower|nightslayer"] = { 4, 0, 29, 28 },
			["Methie|nightslayer"] = { 1, 1, -14, 348 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 106 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 106 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 100 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 40 },
			["Druudix|nightslayer"] = { 13, 8, 46, 93 },
			["Warex|nightslayer"] = { 13, 8, 46, 94 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 195 },
			["Nlory|nightslayer"] = { 6, 11, 46, 195 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 61 },
			["Yodead|nightslayer"] = { 16, 1, 78, 13 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 182 },
			["Triylz|nightslayer"] = { 12, 4, 47, 181 },
			["Rjp|nightslayer"] = { 8, 6, -32, 62 },
			["Morepower|nightslayer"] = { 13, 0, 61, 28 },
			["Oppose|nightslayer"] = { 6, 6, -2, 220 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 176 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 83 },
			["Grazmelkan|dreamscythe"] = { 2, 8, -30, 1386 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 220 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 175 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 59 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 220 },
			["Quirkydomes|dreamscythe"] = { 2, 8, -29, 1385 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 199 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 90 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 343 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 90 },
			["Willinek|nightslayer"] = { 6, 4, 6, 293 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 59 },
			["Zofì|nightslayer"] = { 8, 2, 59, 220 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 180 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 40 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 279 },
			["Siusi|nightslayer"] = { 5, 2, 33, 220 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 105 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 104 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 40 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 220 },
			["Methie|nightslayer"] = { 1, 1, -14, 348 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 106 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 106 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 100 },
		},
	},
}

