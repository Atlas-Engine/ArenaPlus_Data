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
	built = 1797944313,
	builtText = "2026-12-22 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cakæter|dreamscythe"] = { 7, 0, 39, 297 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 300 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 7, 63, 400 },
			["Druudix|nightslayer"] = { 13, 8, 46, 453 },
			["Warex|nightslayer"] = { 13, 8, 46, 455 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 555 },
			["Nlory|nightslayer"] = { 6, 11, 46, 556 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 421 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 542 },
			["Triylz|nightslayer"] = { 12, 4, 47, 541 },
			["Rjp|nightslayer"] = { 8, 6, -32, 422 },
			["Oppose|nightslayer"] = { 6, 6, -2, 580 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 297 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 536 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 443 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 580 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 535 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 419 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 580 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 559 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 451 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 450 },
			["Willinek|nightslayer"] = { 6, 4, 6, 653 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 419 },
			["Zofì|nightslayer"] = { 8, 2, 59, 580 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 540 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 400 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 639 },
			["Yodead|nightslayer"] = { 7, 1, 48, 373 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 300 },
			["Siusi|nightslayer"] = { 5, 2, 33, 580 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 465 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 464 },
			["Morepower|nightslayer"] = { 5, 0, 38, 373 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 400 },
			["Varedis|dreamscythe"] = { 3, 2, -11, 703 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 383 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 381 },
			["Methie|nightslayer"] = { 1, 1, -14, 708 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 466 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 466 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 460 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 400 },
			["Druudix|nightslayer"] = { 13, 8, 46, 453 },
			["Warex|nightslayer"] = { 13, 8, 46, 455 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 555 },
			["Nlory|nightslayer"] = { 6, 11, 46, 556 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 421 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 542 },
			["Triylz|nightslayer"] = { 12, 4, 47, 541 },
			["Rjp|nightslayer"] = { 8, 6, -32, 422 },
			["Oppose|nightslayer"] = { 6, 6, -2, 580 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 297 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 536 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 443 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 580 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 535 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 419 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 580 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 559 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 451 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 703 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 450 },
			["Willinek|nightslayer"] = { 6, 4, 6, 653 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 419 },
			["Zofì|nightslayer"] = { 8, 2, 59, 580 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 540 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 400 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 639 },
			["Yodead|nightslayer"] = { 7, 1, 48, 373 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 300 },
			["Siusi|nightslayer"] = { 5, 2, 33, 580 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 465 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 464 },
			["Morepower|nightslayer"] = { 5, 0, 38, 373 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 400 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 383 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 381 },
			["Methie|nightslayer"] = { 1, 1, -14, 708 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 466 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 466 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 460 },
		},
	},
}

