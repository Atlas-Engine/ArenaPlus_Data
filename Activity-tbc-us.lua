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
	built = 1797947911,
	builtText = "2026-12-22 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cakæter|dreamscythe"] = { 7, 0, 39, 357 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 7, 63, 460 },
			["Druudix|nightslayer"] = { 13, 8, 46, 513 },
			["Warex|nightslayer"] = { 13, 8, 46, 514 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 615 },
			["Nlory|nightslayer"] = { 6, 11, 46, 615 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 481 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 602 },
			["Triylz|nightslayer"] = { 12, 4, 47, 601 },
			["Rjp|nightslayer"] = { 8, 6, -32, 482 },
			["Oppose|nightslayer"] = { 6, 6, -2, 640 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 357 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 596 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 503 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 640 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 595 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 479 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 640 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 619 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 510 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 510 },
			["Willinek|nightslayer"] = { 6, 4, 6, 713 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 479 },
			["Zofì|nightslayer"] = { 8, 2, 59, 640 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 600 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 460 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 699 },
			["Yodead|nightslayer"] = { 7, 1, 48, 433 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 360 },
			["Siusi|nightslayer"] = { 5, 2, 33, 640 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 525 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 524 },
			["Morepower|nightslayer"] = { 5, 0, 38, 433 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 460 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 443 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 441 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 526 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 526 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 520 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 21, 7, 83, 460 },
			["Druudix|nightslayer"] = { 13, 8, 46, 513 },
			["Warex|nightslayer"] = { 13, 8, 46, 514 },
			["Mosquieto|nightslayer"] = { 6, 11, -207, 615 },
			["Nlory|nightslayer"] = { 6, 11, 46, 615 },
			["Palapapa|nightslayer"] = { 10, 7, -59, 481 },
			["Doobmaxtwo|nightslayer"] = { 12, 4, 59, 602 },
			["Triylz|nightslayer"] = { 12, 4, 47, 601 },
			["Rjp|nightslayer"] = { 8, 6, -32, 482 },
			["Oppose|nightslayer"] = { 6, 6, -2, 640 },
			["Cakæter|dreamscythe"] = { 8, 3, 21, 357 },
			["Blitzzkìn|nightslayer"] = { 5, 5, -7, 596 },
			["Erestala|dreamscythe"] = { 6, 4, 1, 503 },
			["Lunyxd|nightslayer"] = { 7, 3, 77, 640 },
			["Macestunloto|nightslayer"] = { 5, 5, -29, 595 },
			["Magechamp|nightslayer"] = { 6, 4, 37, 479 },
			["Psilocybé|nightslayer"] = { 7, 3, -8, 640 },
			["Ryybo|dreamscythe"] = { 4, 6, -74, 619 },
			["Shigekazu|nightslayer"] = { 3, 7, -78, 510 },
			["Varedis|dreamscythe"] = { 8, 2, -1, 763 },
			["Wílleh|nightslayer"] = { 3, 7, -78, 510 },
			["Willinek|nightslayer"] = { 6, 4, 6, 713 },
			["Xandxr|nightslayer"] = { 6, 4, 55, 479 },
			["Zofì|nightslayer"] = { 8, 2, 59, 640 },
			["Swiftys|dreamscythe"] = { 7, 2, 40, 600 },
			["Wzbx|dreamscythe"] = { 4, 5, -12, 460 },
			["Ryanin|dreamscythe"] = { 5, 3, -15, 699 },
			["Yodead|nightslayer"] = { 7, 1, 48, 433 },
			["Couchman|dreamscythe"] = { 7, 0, 28, 360 },
			["Siusi|nightslayer"] = { 5, 2, 33, 640 },
			["Kúshlørdx|nightslayer"] = { 3, 2, -10, 525 },
			["Meowingtonz|nightslayer"] = { 3, 2, -11, 524 },
			["Morepower|nightslayer"] = { 5, 0, 38, 433 },
			["Prettysnéaky|dreamscythe"] = { 1, 4, -47, 460 },
			["Supralphadog|nightslayer"] = { 0, 3, -32, 443 },
			["Weedmane|nightslayer"] = { 0, 3, -30, 441 },
			["Methie|nightslayer"] = { 1, 1, -14, 768 },
		},
		[2] = {
			["Avcbrutality|dreamscythe"] = { 5, 0, 27, 526 },
		},
		[3] = {
			["Avcbrutality|dreamscythe"] = { 4, 0, 9, 526 },
			["Quirkydomes|dreamscythe"] = { 4, 0, 9, 520 },
		},
	},
}

