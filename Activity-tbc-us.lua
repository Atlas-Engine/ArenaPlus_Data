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
	built = 1797937113,
	builtText = "2026-12-22 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cakæter|dreamscythe"] = { 7, 0, 39, 177 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Palapapa|nightslayer"] = { 10, 7, -59, 301 },
			["Druudix|nightslayer"] = { 9, 7, 23, 333 },
			["Warex|nightslayer"] = { 9, 7, 23, 335 },
			["Rjp|nightslayer"] = { 8, 6, -32, 302 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 323 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 299 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 331 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 330 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 299 },
			["Cakæter|dreamscythe"] = { 7, 0, 39, 177 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 180 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 345 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 344 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 280 },
			["Morepower|nightslayer"] = { 4, 0, 33, 253 },
			["Wzbx|dreamscythe"] = { 2, 2, -6, 280 },
			["Yodead|nightslayer"] = { 4, 0, 28, 253 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 263 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 261 },
			["Gzlol|dreamscythe"] = { 2, 0, 19, 280 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 1, 0, 4, 346 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 346 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 280 },
			["Druudix|nightslayer"] = { 13, 8, 46, 333 },
			["Warex|nightslayer"] = { 13, 8, 46, 335 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 435 },
			["Nlory|nightslayer"] = { 6, 11, 46, 436 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 301 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 422 },
			["Triylz|nightslayer"] = { 12, 4, 47, 421 },
			["Rjp|nightslayer"] = { 8, 6, -32, 302 },
			["Oppose|nightslayer"] = { 6, 6, -2, 460 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 177 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 416 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 323 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 460 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 415 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 299 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 460 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 439 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 331 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 583 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 330 },
			["Willinek|nightslayer"] = { 6, 4, 6, 533 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 299 },
			["Zofì|nightslayer"] = { 8, 2, 59, 460 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 420 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 280 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 519 },
			["Yodead|nightslayer"] = { 7, 1, 48, 253 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 180 },
			["Siusi|nightslayer"] = { 5, 2, 33, 460 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 345 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 344 },
			["Morepower|nightslayer"] = { 5, 0, 38, 253 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 280 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 263 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 261 },
			["Methie|nightslayer"] = { 1, 1, -14, 588 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 346 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 346 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 340 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 280 },
			["Druudix|nightslayer"] = { 13, 8, 46, 333 },
			["Warex|nightslayer"] = { 13, 8, 46, 335 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 435 },
			["Nlory|nightslayer"] = { 6, 11, 46, 436 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 301 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 422 },
			["Triylz|nightslayer"] = { 12, 4, 47, 421 },
			["Rjp|nightslayer"] = { 8, 6, -32, 302 },
			["Oppose|nightslayer"] = { 6, 6, -2, 460 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 177 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 416 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 323 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 460 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 415 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 299 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 460 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 439 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 331 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 583 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 330 },
			["Willinek|nightslayer"] = { 6, 4, 6, 533 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 299 },
			["Zofì|nightslayer"] = { 8, 2, 59, 460 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 420 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 280 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 519 },
			["Yodead|nightslayer"] = { 7, 1, 48, 253 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 180 },
			["Siusi|nightslayer"] = { 5, 2, 33, 460 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 345 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 344 },
			["Morepower|nightslayer"] = { 5, 0, 38, 253 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 280 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 263 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 261 },
			["Methie|nightslayer"] = { 1, 1, -14, 588 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 346 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 346 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 340 },
		},
	},
}

