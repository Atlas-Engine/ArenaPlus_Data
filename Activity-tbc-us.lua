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
	built = 1797933512,
	builtText = "2026-12-22 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cakæter|dreamscythe"] = { 7, 0, 39, 117 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 120 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 7, -59, 241 },
			["Druudix|nightslayer"] = { 9, 7, 23, 273 },
			["Warex|nightslayer"] = { 9, 7, 23, 275 },
			["Rjp|nightslayer"] = { 8, 6, -32, 242 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 263 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 239 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 270 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 270 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 239 },
			["Cakæter|dreamscythe"] = { 7, 0, 39, 117 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 120 },
			["Yodead|nightslayer"] = { 6, 1, 43, 193 },
			["Blitzzkìn|nightslayer"] = { 2, 3, -24, 356 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 285 },
			["Macestunloto|nightslayer"] = { 2, 3, -33, 355 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 284 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 220 },
			["Morepower|nightslayer"] = { 4, 0, 33, 193 },
			["Wzbx|dreamscythe"] = { 2, 2, -6, 220 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 203 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 201 },
			["Gzlol|dreamscythe"] = { 2, 0, 19, 220 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 1, 0, 4, 286 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 286 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 280 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 220 },
			["Druudix|nightslayer"] = { 13, 8, 46, 273 },
			["Warex|nightslayer"] = { 13, 8, 46, 275 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 375 },
			["Nlory|nightslayer"] = { 6, 11, 46, 376 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 241 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 362 },
			["Triylz|nightslayer"] = { 12, 4, 47, 361 },
			["Rjp|nightslayer"] = { 8, 6, -32, 242 },
			["Oppose|nightslayer"] = { 6, 6, -2, 400 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 117 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 356 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 263 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 400 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 355 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 239 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 400 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 379 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 270 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 523 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 270 },
			["Willinek|nightslayer"] = { 6, 4, 6, 473 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 239 },
			["Zofì|nightslayer"] = { 8, 2, 59, 400 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 360 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 220 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 459 },
			["Yodead|nightslayer"] = { 7, 1, 48, 193 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 120 },
			["Siusi|nightslayer"] = { 5, 2, 33, 400 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 285 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 284 },
			["Morepower|nightslayer"] = { 5, 0, 38, 193 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 220 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 203 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 201 },
			["Methie|nightslayer"] = { 1, 1, -14, 528 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 286 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 286 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 280 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 220 },
			["Druudix|nightslayer"] = { 13, 8, 46, 273 },
			["Warex|nightslayer"] = { 13, 8, 46, 275 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 375 },
			["Nlory|nightslayer"] = { 6, 11, 46, 376 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 241 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 362 },
			["Triylz|nightslayer"] = { 12, 4, 47, 361 },
			["Rjp|nightslayer"] = { 8, 6, -32, 242 },
			["Oppose|nightslayer"] = { 6, 6, -2, 400 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 117 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 356 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 263 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 400 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 355 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 239 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 400 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 379 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 270 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 523 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 270 },
			["Willinek|nightslayer"] = { 6, 4, 6, 473 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 239 },
			["Zofì|nightslayer"] = { 8, 2, 59, 400 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 360 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 220 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 459 },
			["Yodead|nightslayer"] = { 7, 1, 48, 193 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 120 },
			["Siusi|nightslayer"] = { 5, 2, 33, 400 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 285 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 284 },
			["Morepower|nightslayer"] = { 5, 0, 38, 193 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 220 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 203 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 201 },
			["Methie|nightslayer"] = { 1, 1, -14, 528 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 286 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 286 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 280 },
		},
	},
}

