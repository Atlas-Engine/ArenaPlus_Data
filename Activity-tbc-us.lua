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
	built = 1798750713,
	builtText = "2026-12-31 03:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 15, 11, -37, 714 },
			["Lsj|nightslayer"] = { 12, 11, 66, 700 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 700 },
			["Gzlol|dreamscythe"] = { 7, 6, 10, 700 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 714 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 700 },
			["Morepower|nightslayer"] = { 35, 19, 95, 817 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 816 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 764 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 754 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 910 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 906 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 880 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 802 },
			["Triylz|nightslayer"] = { 15, 12, -17, 802 },
			["Lsj|nightslayer"] = { 12, 11, 66, 700 },
			["Zido|nightslayer"] = { 12, 11, -28, 768 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 909 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 1001 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 780 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 880 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 865 },
			["Reefey|nightslayer"] = { 8, 7, -97, 864 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 913 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 700 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 964 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 965 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 1003 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 938 },
			["Visernx|nightslayer"] = { 8, 3, 56, 954 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 1060 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 864 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 880 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 880 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 866 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 880 },
			["Badzor|nightslayer"] = { 7, 1, 41, 855 },
			["Pae|nightslayer"] = { 2, 6, -26, 875 },
			["Pz|nightslayer"] = { 2, 6, -28, 876 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 780 },
			["Albophd|nightslayer"] = { 1, 6, -60, 1240 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 1240 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 1060 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 880 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 880 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 1060 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 1060 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 1158 },
			["Grandview|nightslayer"] = { 0, 2, -36, 950 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 1060 },
			["Kamí|nightslayer"] = { 2, 0, 2, 1235 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 1060 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 880 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 876 },
			["Willinek|nightslayer"] = { 0, 2, -2, 1129 },
		},
	},
}

