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
	built = 1798743512,
	builtText = "2026-12-31 01:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 15, 11, -37, 594 },
			["Lsj|nightslayer"] = { 12, 11, 66, 580 },
			["Zido|nightslayer"] = { 12, 11, -28, 648 },
			["Lunyxd|nightslayer"] = { 11, 5, 39, 644 },
			["Psilocybé|nightslayer"] = { 11, 5, 29, 634 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 580 },
			["Gzlol|dreamscythe"] = { 7, 6, 10, 580 },
			["Palapapa|nightslayer"] = { 7, 4, -4, 660 },
			["Doobmaxtwo|nightslayer"] = { 6, 4, 10, 682 },
			["Triylz|nightslayer"] = { 6, 4, 10, 682 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 660 },
			["Morepower|nightslayer"] = { 4, 2, 46, 697 },
			["Xpectdeath|nightslayer"] = { 4, 2, 49, 696 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 594 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 580 },
			["Morepower|nightslayer"] = { 35, 19, 95, 697 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 696 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 644 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 634 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 790 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 786 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 760 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 682 },
			["Triylz|nightslayer"] = { 15, 12, -17, 682 },
			["Lsj|nightslayer"] = { 12, 11, 66, 580 },
			["Zido|nightslayer"] = { 12, 11, -28, 648 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 789 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 881 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 660 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 760 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 745 },
			["Reefey|nightslayer"] = { 8, 7, -97, 744 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 793 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 580 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 844 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 845 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 883 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 818 },
			["Visernx|nightslayer"] = { 8, 3, 56, 834 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 940 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 744 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 760 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 760 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 746 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 760 },
			["Badzor|nightslayer"] = { 7, 1, 41, 735 },
			["Pae|nightslayer"] = { 2, 6, -26, 755 },
			["Pz|nightslayer"] = { 2, 6, -28, 756 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 660 },
			["Albophd|nightslayer"] = { 1, 6, -60, 1120 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 1120 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 940 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 760 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 760 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 940 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 940 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 1038 },
			["Grandview|nightslayer"] = { 0, 2, -36, 830 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 940 },
			["Kamí|nightslayer"] = { 2, 0, 2, 1115 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 940 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 760 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 756 },
			["Willinek|nightslayer"] = { 0, 2, -2, 1009 },
		},
	},
}

