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
	built = 1798765112,
	builtText = "2026-12-31 07:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Indoorcow|nightslayer"] = { 6, 2, -11, 22 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 23 },
			["Swiftys|dreamscythe"] = { 2, 4, 16, 15 },
			["Gzlol|dreamscythe"] = { 2, 2, 20, 40 },
			["Morepower|nightslayer"] = { 0, 4, -48, 40 },
			["Xpectdeath|nightslayer"] = { 0, 3, -38, 52 },
			["Yodead|nightslayer"] = { 0, 1, -13, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 0, 10, -72, 40 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 52 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 22 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 23 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 133 },
			["Swiftys|dreamscythe"] = { 2, 4, 16, 15 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 89 },
			["Gzlol|dreamscythe"] = { 2, 2, 20, 40 },
			["Yodead|nightslayer"] = { 0, 1, -13, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 0, 10, -72, 40 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 52 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 22 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 23 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 133 },
			["Swiftys|dreamscythe"] = { 2, 4, 16, 15 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 89 },
			["Gzlol|dreamscythe"] = { 2, 2, 20, 40 },
			["Yodead|nightslayer"] = { 0, 1, -13, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 0, 10, -72, 40 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 52 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 22 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 23 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 133 },
			["Swiftys|dreamscythe"] = { 2, 4, 16, 15 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 89 },
			["Gzlol|dreamscythe"] = { 2, 2, 20, 40 },
			["Yodead|nightslayer"] = { 0, 1, -13, 40 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 954 },
			["Gzlol|dreamscythe"] = { 36, 32, 211, 40 },
			["Morepower|nightslayer"] = { 28, 29, -18, 40 },
			["Xpectdeath|nightslayer"] = { 27, 28, 14, 52 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 1004 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 994 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 1150 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 1146 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 1120 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 1042 },
			["Triylz|nightslayer"] = { 15, 12, -17, 1042 },
			["Lsj|nightslayer"] = { 12, 11, 66, 940 },
			["Zido|nightslayer"] = { 12, 11, -28, 1008 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 1149 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 1241 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 1020 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 1120 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 1105 },
			["Reefey|nightslayer"] = { 8, 7, -97, 1104 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 1153 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 940 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 1204 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 1205 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 1243 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 1178 },
			["Visernx|nightslayer"] = { 8, 3, 56, 1194 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 1300 },
			["Onfarm|nightslayer"] = { 6, 4, 37, 23 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 1104 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 1120 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 1120 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 1106 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 1120 },
			["Badzor|nightslayer"] = { 7, 1, 41, 1095 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 22 },
			["Pae|nightslayer"] = { 2, 6, -26, 1115 },
			["Pz|nightslayer"] = { 2, 6, -28, 1116 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 1020 },
			["Swiftys|dreamscythe"] = { 2, 6, 1, 15 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 133 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 89 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 1300 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 1120 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 1120 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 1300 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 1300 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 1398 },
			["Grandview|nightslayer"] = { 0, 2, -36, 1190 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 1300 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 1120 },
			["Willinek|nightslayer"] = { 0, 2, -2, 1369 },
			["Yodead|nightslayer"] = { 0, 1, -13, 40 },
		},
	},
}

