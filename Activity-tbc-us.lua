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
	built = 1797926313,
	builtText = "2026-12-22 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 7, -59, 121 },
			["Druudix|nightslayer"] = { 9, 7, 23, 153 },
			["Warex|nightslayer"] = { 9, 7, 23, 155 },
			["Rjp|nightslayer"] = { 8, 6, -32, 122 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 143 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 119 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 151 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 150 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 119 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 165 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 164 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 100 },
			["Morepower|nightslayer"] = { 4, 0, 33, 73 },
			["Wzbx|dreamscythe"] = { 2, 2, -6, 100 },
			["Yodead|nightslayer"] = { 4, 0, 28, 73 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 83 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 81 },
			["Gzlol|dreamscythe"] = { 2, 0, 19, 100 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 1, 0, 4, 166 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 166 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 7, 63, 100 },
			["Druudix|nightslayer"] = { 13, 8, 46, 153 },
			["Warex|nightslayer"] = { 13, 8, 46, 155 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 255 },
			["Nlory|nightslayer"] = { 6, 11, 46, 256 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 121 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 242 },
			["Triylz|nightslayer"] = { 12, 4, 47, 241 },
			["Rjp|nightslayer"] = { 8, 6, -32, 122 },
			["Oppose|nightslayer"] = { 6, 6, -2, 280 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 236 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 143 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 280 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 235 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 119 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 280 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 259 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 151 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 150 },
			["Willinek|nightslayer"] = { 6, 4, 6, 353 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 119 },
			["Zofì|nightslayer"] = { 8, 2, 59, 280 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 240 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 100 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 339 },
			["Yodead|nightslayer"] = { 7, 1, 48, 73 },
			["Siusi|nightslayer"] = { 5, 2, 33, 280 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 165 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 164 },
			["Morepower|nightslayer"] = { 5, 0, 38, 73 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 100 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 280 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 83 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 81 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 166 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 166 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 160 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 100 },
			["Druudix|nightslayer"] = { 13, 8, 46, 153 },
			["Warex|nightslayer"] = { 13, 8, 46, 155 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 255 },
			["Nlory|nightslayer"] = { 6, 11, 46, 256 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 121 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 242 },
			["Triylz|nightslayer"] = { 12, 4, 47, 241 },
			["Rjp|nightslayer"] = { 8, 6, -32, 122 },
			["Oppose|nightslayer"] = { 6, 6, -2, 280 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 236 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 143 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 280 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 235 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 119 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 280 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 259 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 151 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 403 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 150 },
			["Willinek|nightslayer"] = { 6, 4, 6, 353 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 119 },
			["Zofì|nightslayer"] = { 8, 2, 59, 280 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 240 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 100 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 339 },
			["Yodead|nightslayer"] = { 7, 1, 48, 73 },
			["Siusi|nightslayer"] = { 5, 2, 33, 280 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 165 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 164 },
			["Morepower|nightslayer"] = { 5, 0, 38, 73 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 100 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 280 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 83 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 81 },
			["Methie|nightslayer"] = { 1, 1, -14, 408 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 166 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 166 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 160 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 100 },
			["Druudix|nightslayer"] = { 13, 8, 46, 153 },
			["Warex|nightslayer"] = { 13, 8, 46, 155 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 255 },
			["Nlory|nightslayer"] = { 6, 11, 46, 256 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 121 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 242 },
			["Triylz|nightslayer"] = { 12, 4, 47, 241 },
			["Rjp|nightslayer"] = { 8, 6, -32, 122 },
			["Oppose|nightslayer"] = { 6, 6, -2, 280 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 236 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 143 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 280 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 235 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 119 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 280 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 259 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 151 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 403 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 150 },
			["Willinek|nightslayer"] = { 6, 4, 6, 353 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 119 },
			["Zofì|nightslayer"] = { 8, 2, 59, 280 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 240 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 100 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 339 },
			["Yodead|nightslayer"] = { 7, 1, 48, 73 },
			["Siusi|nightslayer"] = { 5, 2, 33, 280 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 165 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 164 },
			["Morepower|nightslayer"] = { 5, 0, 38, 73 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 100 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 280 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 83 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 81 },
			["Methie|nightslayer"] = { 1, 1, -14, 408 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 166 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 166 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 160 },
		},
	},
}

