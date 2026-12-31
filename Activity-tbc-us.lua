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
	built = 1798747111,
	builtText = "2026-12-31 02:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 15, 11, -37, 654 },
			["Lsj|nightslayer"] = { 12, 11, 66, 640 },
			["Zido|nightslayer"] = { 12, 11, -28, 708 },
			["Lunyxd|nightslayer"] = { 11, 5, 39, 704 },
			["Psilocybé|nightslayer"] = { 11, 5, 29, 694 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 640 },
			["Gzlol|dreamscythe"] = { 7, 6, 10, 640 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 720 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 654 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 640 },
			["Morepower|nightslayer"] = { 35, 19, 95, 757 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 756 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 704 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 694 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 850 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 846 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 820 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 742 },
			["Triylz|nightslayer"] = { 15, 12, -17, 742 },
			["Lsj|nightslayer"] = { 12, 11, 66, 640 },
			["Zido|nightslayer"] = { 12, 11, -28, 708 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 849 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 941 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 720 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 820 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 805 },
			["Reefey|nightslayer"] = { 8, 7, -97, 804 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 853 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 640 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 904 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 905 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 943 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 878 },
			["Visernx|nightslayer"] = { 8, 3, 56, 894 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 1000 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 804 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 820 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 820 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 806 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 820 },
			["Badzor|nightslayer"] = { 7, 1, 41, 795 },
			["Pae|nightslayer"] = { 2, 6, -26, 815 },
			["Pz|nightslayer"] = { 2, 6, -28, 816 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 720 },
			["Albophd|nightslayer"] = { 1, 6, -60, 1180 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 1180 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 1000 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 820 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 820 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 1000 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 1000 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 1098 },
			["Grandview|nightslayer"] = { 0, 2, -36, 890 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 1000 },
			["Kamí|nightslayer"] = { 2, 0, 2, 1175 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 1000 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 820 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 816 },
			["Willinek|nightslayer"] = { 0, 2, -2, 1069 },
		},
	},
}

