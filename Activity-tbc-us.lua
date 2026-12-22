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
	built = 1797940712,
	builtText = "2026-12-22 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Magechamp|nightslayer"] = { 6, 4, 37, 359 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 359 },
			["Cakæter|dreamscythe"] = { 7, 0, 39, 237 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 240 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 340 },
			["Morepower|nightslayer"] = { 4, 0, 33, 313 },
			["Wzbx|dreamscythe"] = { 2, 2, -6, 340 },
			["Yodead|nightslayer"] = { 4, 0, 28, 313 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 323 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 321 },
			["Gzlol|dreamscythe"] = { 2, 0, 19, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 340 },
			["Druudix|nightslayer"] = { 13, 8, 46, 393 },
			["Warex|nightslayer"] = { 13, 8, 46, 395 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 495 },
			["Nlory|nightslayer"] = { 6, 11, 46, 496 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 361 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 482 },
			["Triylz|nightslayer"] = { 12, 4, 47, 481 },
			["Rjp|nightslayer"] = { 8, 6, -32, 362 },
			["Oppose|nightslayer"] = { 6, 6, -2, 520 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 237 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 476 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 383 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 520 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 475 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 359 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 520 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 499 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 390 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 643 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 390 },
			["Willinek|nightslayer"] = { 6, 4, 6, 593 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 359 },
			["Zofì|nightslayer"] = { 8, 2, 59, 520 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 480 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 340 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 579 },
			["Yodead|nightslayer"] = { 7, 1, 48, 313 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 240 },
			["Siusi|nightslayer"] = { 5, 2, 33, 520 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 405 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 404 },
			["Morepower|nightslayer"] = { 5, 0, 38, 313 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 340 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 323 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 321 },
			["Methie|nightslayer"] = { 1, 1, -14, 648 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 406 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 406 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 400 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 340 },
			["Druudix|nightslayer"] = { 13, 8, 46, 393 },
			["Warex|nightslayer"] = { 13, 8, 46, 395 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 495 },
			["Nlory|nightslayer"] = { 6, 11, 46, 496 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 361 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 482 },
			["Triylz|nightslayer"] = { 12, 4, 47, 481 },
			["Rjp|nightslayer"] = { 8, 6, -32, 362 },
			["Oppose|nightslayer"] = { 6, 6, -2, 520 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 237 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 476 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 383 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 520 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 475 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 359 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 520 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 499 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 390 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 643 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 390 },
			["Willinek|nightslayer"] = { 6, 4, 6, 593 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 359 },
			["Zofì|nightslayer"] = { 8, 2, 59, 520 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 480 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 340 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 579 },
			["Yodead|nightslayer"] = { 7, 1, 48, 313 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 240 },
			["Siusi|nightslayer"] = { 5, 2, 33, 520 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 405 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 404 },
			["Morepower|nightslayer"] = { 5, 0, 38, 313 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 340 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 323 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 321 },
			["Methie|nightslayer"] = { 1, 1, -14, 648 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 406 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 406 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 400 },
		},
	},
}

