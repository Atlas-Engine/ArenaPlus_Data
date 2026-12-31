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
	built = 1798739910,
	builtText = "2026-12-31 12:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 34, 31, -2, 534 },
			["Gzlol|dreamscythe"] = { 26, 27, 104, 520 },
			["Lunyxd|nightslayer"] = { 23, 18, 30, 584 },
			["Psilocybé|nightslayer"] = { 23, 18, -10, 574 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 700 },
			["Lsj|nightslayer"] = { 12, 11, 66, 520 },
			["Zido|nightslayer"] = { 12, 11, -28, 588 },
			["Doobmaxtwo|nightslayer"] = { 10, 12, -45, 622 },
			["Triylz|nightslayer"] = { 10, 12, -45, 622 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 600 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 700 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 685 },
			["Reefey|nightslayer"] = { 8, 7, -97, 684 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 520 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 700 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 700 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 686 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 700 },
			["Badzor|nightslayer"] = { 7, 1, 41, 675 },
			["Pae|nightslayer"] = { 2, 6, -26, 695 },
			["Pz|nightslayer"] = { 2, 6, -28, 696 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 600 },
			["Morepower|nightslayer"] = { 4, 2, 46, 637 },
			["Xpectdeath|nightslayer"] = { 4, 2, 49, 636 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 700 },
			["Ariiana|dreamscythe"] = { 4, 0, 27, 684 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 700 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 700 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 696 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 534 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 520 },
			["Morepower|nightslayer"] = { 35, 19, 95, 637 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 636 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 584 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 574 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 730 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 726 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 700 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 622 },
			["Triylz|nightslayer"] = { 15, 12, -17, 622 },
			["Lsj|nightslayer"] = { 12, 11, 66, 520 },
			["Zido|nightslayer"] = { 12, 11, -28, 588 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 729 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 821 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 600 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 700 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 685 },
			["Reefey|nightslayer"] = { 8, 7, -97, 684 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 733 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 520 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 784 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 785 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 823 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 758 },
			["Visernx|nightslayer"] = { 8, 3, 56, 774 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 880 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 684 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 700 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 700 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 686 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 700 },
			["Badzor|nightslayer"] = { 7, 1, 41, 675 },
			["Pae|nightslayer"] = { 2, 6, -26, 695 },
			["Pz|nightslayer"] = { 2, 6, -28, 696 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 600 },
			["Albophd|nightslayer"] = { 1, 6, -60, 1060 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 1060 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 880 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 700 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 700 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 880 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 880 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 978 },
			["Grandview|nightslayer"] = { 0, 2, -36, 770 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 880 },
			["Kamí|nightslayer"] = { 2, 0, 2, 1055 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 880 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 700 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 696 },
			["Willinek|nightslayer"] = { 0, 2, -2, 949 },
		},
	},
}

