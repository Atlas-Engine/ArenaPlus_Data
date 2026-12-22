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
	built = 1797919112,
	builtText = "2026-12-22 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Druudix|nightslayer"] = { 9, 7, 23, 33 },
			["Warex|nightslayer"] = { 9, 7, 23, 35 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 23 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 30 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 30 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 45 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 44 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 1, 0, 4, 46 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 46 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Druudix|nightslayer"] = { 13, 8, 46, 33 },
			["Gzlol|dreamscythe"] = { 14, 7, 44, 160 },
			["Warex|nightslayer"] = { 13, 8, 46, 35 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 135 },
			["Nlory|nightslayer"] = { 6, 11, 46, 136 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 122 },
			["Triylz|nightslayer"] = { 12, 4, 47, 121 },
			["Oppose|nightslayer"] = { 6, 6, -2, 160 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 116 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 23 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 160 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 115 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 160 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 139 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 30 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 30 },
			["Zofì|nightslayer"] = { 8, 2, 59, 160 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 120 },
			["Siusi|nightslayer"] = { 5, 2, 33, 160 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 45 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 44 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 160 },
			["Yodead|nightslayer"] = { 2, 1, 15, 99 },
			["Cakæter|dreamscythe"] = { 0, 1, -9, 160 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 46 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 46 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 19, 7, 64, 160 },
			["Druudix|nightslayer"] = { 13, 8, 46, 33 },
			["Warex|nightslayer"] = { 13, 8, 46, 35 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 135 },
			["Nlory|nightslayer"] = { 6, 11, 46, 136 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 122 },
			["Triylz|nightslayer"] = { 12, 4, 47, 121 },
			["Oppose|nightslayer"] = { 6, 6, -2, 160 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 116 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 23 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 160 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 115 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 160 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 139 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 30 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 283 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 30 },
			["Willinek|nightslayer"] = { 6, 4, 6, 233 },
			["Zofì|nightslayer"] = { 8, 2, 59, 160 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 120 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 219 },
			["Siusi|nightslayer"] = { 5, 2, 33, 160 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 45 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 44 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 160 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 160 },
			["Yodead|nightslayer"] = { 3, 1, 20, 99 },
			["Methie|nightslayer"] = { 1, 1, -14, 288 },
			["Morepower|nightslayer"] = { 1, 0, 5, 220 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 46 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 46 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 19, 7, 64, 160 },
			["Druudix|nightslayer"] = { 13, 8, 46, 33 },
			["Warex|nightslayer"] = { 13, 8, 46, 35 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 135 },
			["Nlory|nightslayer"] = { 6, 11, 46, 136 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 122 },
			["Triylz|nightslayer"] = { 12, 4, 47, 121 },
			["Oppose|nightslayer"] = { 6, 6, -2, 160 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 116 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 23 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 160 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 115 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 160 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 139 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 30 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 283 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 30 },
			["Willinek|nightslayer"] = { 6, 4, 6, 233 },
			["Zofì|nightslayer"] = { 8, 2, 59, 160 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 120 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 219 },
			["Siusi|nightslayer"] = { 5, 2, 33, 160 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 45 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 44 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 160 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 160 },
			["Yodead|nightslayer"] = { 3, 1, 20, 99 },
			["Methie|nightslayer"] = { 1, 1, -14, 288 },
			["Morepower|nightslayer"] = { 1, 0, 5, 220 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 46 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 46 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 13, 23, -106, 1326 },
			["Quirkydomes|dreamscythe"] = { 13, 23, -104, 1325 },
			["Gzlol|dreamscythe"] = { 19, 7, 64, 160 },
			["Druudix|nightslayer"] = { 13, 8, 46, 33 },
			["Warex|nightslayer"] = { 13, 8, 46, 35 },
			["Yodead|nightslayer"] = { 15, 3, 27, 99 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 135 },
			["Nlory|nightslayer"] = { 6, 11, 46, 136 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 122 },
			["Triylz|nightslayer"] = { 12, 4, 47, 121 },
			["Magechamp|nightslayer"] = { 11, 4, 71, 1401 },
			["Morepower|nightslayer"] = { 13, 2, 16, 220 },
			["Ryybo|dreamscythe"] = { 7, 8, -94, 139 },
			["Xandxr|nightslayer"] = { 11, 4, 114, 1401 },
			["Oppose|nightslayer"] = { 6, 6, -2, 160 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 116 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 23 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 160 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 115 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 160 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 30 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 283 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 30 },
			["Willinek|nightslayer"] = { 6, 4, 6, 233 },
			["Zofì|nightslayer"] = { 8, 2, 59, 160 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 120 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 219 },
			["Siusi|nightslayer"] = { 5, 2, 33, 160 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 45 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 44 },
			["Wzbx|dreamscythe"] = { 2, 3, -6, 160 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 160 },
			["Methie|nightslayer"] = { 1, 1, -14, 288 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 46 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 46 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 40 },
		},
	},
}

