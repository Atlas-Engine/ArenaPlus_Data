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
	built = 1797951510,
	builtText = "2026-12-22 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Sparqr|nightslayer"] = { 6, 4, 3, 85 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sparqr|nightslayer"] = { 6, 4, 3, 85 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 7, 63, 520 },
			["Druudix|nightslayer"] = { 13, 8, 46, 573 },
			["Warex|nightslayer"] = { 13, 8, 46, 574 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 675 },
			["Nlory|nightslayer"] = { 6, 11, 46, 675 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 541 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 662 },
			["Triylz|nightslayer"] = { 12, 4, 47, 661 },
			["Rjp|nightslayer"] = { 8, 6, -32, 542 },
			["Oppose|nightslayer"] = { 6, 6, -2, 700 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 656 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 563 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 700 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 655 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 539 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 700 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 679 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 570 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 85 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 570 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 539 },
			["Zofì|nightslayer"] = { 8, 2, 59, 700 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 660 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 520 },
			["Cakæter|dreamscythe"] = { 7, 1, 30, 417 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 420 },
			["Siusi|nightslayer"] = { 5, 2, 33, 700 },
			["Yodead|nightslayer"] = { 6, 1, 43, 493 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 585 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 584 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 520 },
			["Morepower|nightslayer"] = { 4, 0, 33, 493 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 503 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 501 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 586 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 586 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 580 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 520 },
			["Druudix|nightslayer"] = { 13, 8, 46, 573 },
			["Warex|nightslayer"] = { 13, 8, 46, 574 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 675 },
			["Nlory|nightslayer"] = { 6, 11, 46, 675 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 541 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 662 },
			["Triylz|nightslayer"] = { 12, 4, 47, 661 },
			["Rjp|nightslayer"] = { 8, 6, -32, 542 },
			["Oppose|nightslayer"] = { 6, 6, -2, 700 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 417 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 656 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 563 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 700 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 655 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 539 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 700 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 679 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 570 },
			["Sparqr|nightslayer"] = { 6, 4, 3, 85 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 823 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 570 },
			["Willinek|nightslayer"] = { 6, 4, 6, 773 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 539 },
			["Zofì|nightslayer"] = { 8, 2, 59, 700 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 660 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 520 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 759 },
			["Yodead|nightslayer"] = { 7, 1, 48, 493 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 420 },
			["Siusi|nightslayer"] = { 5, 2, 33, 700 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 585 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 584 },
			["Morepower|nightslayer"] = { 5, 0, 38, 493 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 520 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 503 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 501 },
			["Methie|nightslayer"] = { 1, 1, -14, 828 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 586 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 586 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 580 },
		},
	},
}

