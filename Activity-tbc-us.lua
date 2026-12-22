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
	built = 1797929912,
	builtText = "2026-12-22 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Magechamp|nightslayer"] = { 6, 4, 37, 179 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 179 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 60 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 160 },
			["Morepower|nightslayer"] = { 4, 0, 33, 133 },
			["Wzbx|dreamscythe"] = { 2, 2, -6, 160 },
			["Yodead|nightslayer"] = { 4, 0, 28, 133 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 143 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 141 },
			["Gzlol|dreamscythe"] = { 2, 0, 19, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 7, 63, 160 },
			["Druudix|nightslayer"] = { 13, 8, 46, 213 },
			["Warex|nightslayer"] = { 13, 8, 46, 215 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 315 },
			["Nlory|nightslayer"] = { 6, 11, 46, 316 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 181 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 302 },
			["Triylz|nightslayer"] = { 12, 4, 47, 301 },
			["Rjp|nightslayer"] = { 8, 6, -32, 182 },
			["Oppose|nightslayer"] = { 6, 6, -2, 340 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 296 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 203 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 340 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 295 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 179 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 340 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 319 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 210 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 210 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 179 },
			["Zofì|nightslayer"] = { 8, 2, 59, 340 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 300 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 160 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 60 },
			["Siusi|nightslayer"] = { 5, 2, 33, 340 },
			["Yodead|nightslayer"] = { 6, 1, 43, 133 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 225 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 224 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 160 },
			["Morepower|nightslayer"] = { 4, 0, 33, 133 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 143 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 141 },
			["Cakæter|dreamscythe"] = { 0, 1, -9, 340 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 226 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 226 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 220 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 160 },
			["Druudix|nightslayer"] = { 13, 8, 46, 213 },
			["Warex|nightslayer"] = { 13, 8, 46, 215 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 315 },
			["Nlory|nightslayer"] = { 6, 11, 46, 316 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 181 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 302 },
			["Triylz|nightslayer"] = { 12, 4, 47, 301 },
			["Rjp|nightslayer"] = { 8, 6, -32, 182 },
			["Oppose|nightslayer"] = { 6, 6, -2, 340 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 296 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 203 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 340 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 295 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 179 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 340 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 319 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 210 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 463 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 210 },
			["Willinek|nightslayer"] = { 6, 4, 6, 413 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 179 },
			["Zofì|nightslayer"] = { 8, 2, 59, 340 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 300 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 160 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 399 },
			["Yodead|nightslayer"] = { 7, 1, 48, 133 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 60 },
			["Siusi|nightslayer"] = { 5, 2, 33, 340 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 225 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 224 },
			["Morepower|nightslayer"] = { 5, 0, 38, 133 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 160 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 340 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 143 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 141 },
			["Methie|nightslayer"] = { 1, 1, -14, 468 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 226 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 226 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 220 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 160 },
			["Druudix|nightslayer"] = { 13, 8, 46, 213 },
			["Warex|nightslayer"] = { 13, 8, 46, 215 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 315 },
			["Nlory|nightslayer"] = { 6, 11, 46, 316 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 181 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 302 },
			["Triylz|nightslayer"] = { 12, 4, 47, 301 },
			["Rjp|nightslayer"] = { 8, 6, -32, 182 },
			["Oppose|nightslayer"] = { 6, 6, -2, 340 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 296 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 203 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 340 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 295 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 179 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 340 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 319 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 210 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 463 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 210 },
			["Willinek|nightslayer"] = { 6, 4, 6, 413 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 179 },
			["Zofì|nightslayer"] = { 8, 2, 59, 340 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 300 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 160 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 399 },
			["Yodead|nightslayer"] = { 7, 1, 48, 133 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 60 },
			["Siusi|nightslayer"] = { 5, 2, 33, 340 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 225 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 224 },
			["Morepower|nightslayer"] = { 5, 0, 38, 133 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 160 },
			["Cakæter|dreamscythe"] = { 1, 3, -18, 340 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 143 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 141 },
			["Methie|nightslayer"] = { 1, 1, -14, 468 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 226 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 226 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 220 },
		},
	},
}

