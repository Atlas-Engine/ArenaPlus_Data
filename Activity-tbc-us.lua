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
	built = 1798736312,
	builtText = "2026-12-31 11:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 34, 31, -2, 474 },
			["Gzlol|dreamscythe"] = { 26, 27, 104, 460 },
			["Lunyxd|nightslayer"] = { 23, 18, 30, 524 },
			["Psilocybé|nightslayer"] = { 23, 18, -10, 514 },
			["Peacemanx|nightslayer"] = { 22, 9, 67, 670 },
			["Rmbrain|nightslayer"] = { 22, 9, 74, 666 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 640 },
			["Morepower|nightslayer"] = { 14, 13, 15, 577 },
			["Xpectdeath|nightslayer"] = { 14, 13, 28, 576 },
			["Lsj|nightslayer"] = { 12, 11, 66, 460 },
			["Zido|nightslayer"] = { 12, 11, -28, 528 },
			["Doobmaxtwo|nightslayer"] = { 10, 12, -45, 562 },
			["Triylz|nightslayer"] = { 10, 12, -45, 562 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 669 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 540 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 640 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 625 },
			["Reefey|nightslayer"] = { 8, 7, -97, 624 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 673 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 460 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 698 },
			["Visernx|nightslayer"] = { 8, 3, 56, 714 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 640 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 640 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 626 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 640 },
			["Badzor|nightslayer"] = { 7, 1, 41, 615 },
			["Pae|nightslayer"] = { 2, 6, -26, 635 },
			["Pz|nightslayer"] = { 2, 6, -28, 636 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 540 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 640 },
			["Ariiana|dreamscythe"] = { 4, 0, 27, 624 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 640 },
			["Grandview|nightslayer"] = { 0, 2, -36, 710 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 640 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 636 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 474 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 460 },
			["Morepower|nightslayer"] = { 35, 19, 95, 577 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 576 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 524 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 514 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 670 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 666 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 640 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 562 },
			["Triylz|nightslayer"] = { 15, 12, -17, 562 },
			["Lsj|nightslayer"] = { 12, 11, 66, 460 },
			["Zido|nightslayer"] = { 12, 11, -28, 528 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 669 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 761 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 540 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 640 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 625 },
			["Reefey|nightslayer"] = { 8, 7, -97, 624 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 673 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 460 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 724 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 725 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 763 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 698 },
			["Visernx|nightslayer"] = { 8, 3, 56, 714 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 820 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 624 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 640 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 640 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 626 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 640 },
			["Badzor|nightslayer"] = { 7, 1, 41, 615 },
			["Pae|nightslayer"] = { 2, 6, -26, 635 },
			["Pz|nightslayer"] = { 2, 6, -28, 636 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 540 },
			["Albophd|nightslayer"] = { 1, 6, -60, 1000 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 1000 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 820 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 640 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 640 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 820 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 820 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 918 },
			["Grandview|nightslayer"] = { 0, 2, -36, 710 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 820 },
			["Kamí|nightslayer"] = { 2, 0, 2, 995 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 820 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 640 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 636 },
			["Willinek|nightslayer"] = { 0, 2, -2, 889 },
		},
	},
}

