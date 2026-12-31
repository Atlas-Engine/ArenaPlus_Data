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
	built = 1798732712,
	builtText = "2026-12-31 10:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 34, 31, -2, 414 },
			["Gzlol|dreamscythe"] = { 26, 27, 104, 400 },
			["Lunyxd|nightslayer"] = { 23, 18, 30, 464 },
			["Psilocybé|nightslayer"] = { 23, 18, -10, 454 },
			["Peacemanx|nightslayer"] = { 22, 9, 67, 610 },
			["Rmbrain|nightslayer"] = { 22, 9, 74, 606 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 580 },
			["Morepower|nightslayer"] = { 14, 13, 15, 517 },
			["Xpectdeath|nightslayer"] = { 14, 13, 28, 516 },
			["Lsj|nightslayer"] = { 12, 11, 66, 400 },
			["Zido|nightslayer"] = { 12, 11, -28, 468 },
			["Doobmaxtwo|nightslayer"] = { 10, 12, -45, 502 },
			["Triylz|nightslayer"] = { 10, 12, -45, 502 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 609 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 480 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 580 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 565 },
			["Reefey|nightslayer"] = { 8, 7, -97, 564 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 613 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 400 },
			["Hillarybankz|nightslayer"] = { 5, 6, 25, 701 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 638 },
			["Visernx|nightslayer"] = { 8, 3, 56, 654 },
			["Woodbugz|nightslayer"] = { 5, 6, 22, 703 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 564 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 580 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 580 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 566 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 580 },
			["Badzor|nightslayer"] = { 7, 1, 41, 555 },
			["Pae|nightslayer"] = { 2, 6, -26, 575 },
			["Pz|nightslayer"] = { 2, 6, -28, 576 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 480 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 580 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 580 },
			["Grandview|nightslayer"] = { 0, 2, -36, 650 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 580 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 576 },
			["Shigekazu|nightslayer"] = { 0, 1, -8, 664 },
			["Wílleh|nightslayer"] = { 0, 1, -8, 665 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 414 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 400 },
			["Morepower|nightslayer"] = { 35, 19, 95, 517 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 516 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 464 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 454 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 610 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 606 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 580 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 502 },
			["Triylz|nightslayer"] = { 15, 12, -17, 502 },
			["Lsj|nightslayer"] = { 12, 11, 66, 400 },
			["Zido|nightslayer"] = { 12, 11, -28, 468 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 609 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 701 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 480 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 580 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 565 },
			["Reefey|nightslayer"] = { 8, 7, -97, 564 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 613 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 400 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 664 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 665 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 703 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 638 },
			["Visernx|nightslayer"] = { 8, 3, 56, 654 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 760 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 564 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 580 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 580 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 566 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 580 },
			["Badzor|nightslayer"] = { 7, 1, 41, 555 },
			["Pae|nightslayer"] = { 2, 6, -26, 575 },
			["Pz|nightslayer"] = { 2, 6, -28, 576 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 480 },
			["Albophd|nightslayer"] = { 1, 6, -60, 940 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 940 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 760 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 580 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 580 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 760 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 760 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 858 },
			["Grandview|nightslayer"] = { 0, 2, -36, 650 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 760 },
			["Kamí|nightslayer"] = { 2, 0, 2, 935 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 760 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 580 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 576 },
			["Willinek|nightslayer"] = { 0, 2, -2, 829 },
		},
	},
}

