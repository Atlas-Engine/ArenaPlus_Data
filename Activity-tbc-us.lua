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
	built = 1798761512,
	builtText = "2026-12-31 06:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 29 },
			["Xpectdeath|nightslayer"] = { 0, 6, -24, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Criptonx|nightslayer"] = { 6, 0, 32, 73 },
			["Morepower|nightslayer"] = { 0, 6, -24, 71 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 29 },
			["Xpectdeath|nightslayer"] = { 0, 6, -24, 15 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Criptonx|nightslayer"] = { 6, 0, 32, 73 },
			["Morepower|nightslayer"] = { 0, 6, -24, 71 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 29 },
			["Xpectdeath|nightslayer"] = { 0, 6, -24, 15 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Criptonx|nightslayer"] = { 6, 0, 32, 73 },
			["Morepower|nightslayer"] = { 0, 6, -24, 71 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 29 },
			["Xpectdeath|nightslayer"] = { 0, 6, -24, 15 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 894 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 880 },
			["Morepower|nightslayer"] = { 35, 25, 71, 71 },
			["Xpectdeath|nightslayer"] = { 27, 25, 52, 15 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 944 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 934 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 1090 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 1086 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 1060 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 982 },
			["Triylz|nightslayer"] = { 15, 12, -17, 982 },
			["Lsj|nightslayer"] = { 12, 11, 66, 880 },
			["Zido|nightslayer"] = { 12, 11, -28, 948 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 1089 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 1181 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 960 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 1060 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 1045 },
			["Reefey|nightslayer"] = { 8, 7, -97, 1044 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 1093 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 880 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 1144 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 1145 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 1183 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 1118 },
			["Visernx|nightslayer"] = { 8, 3, 56, 1134 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 1240 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 1044 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 1060 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 1060 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 1046 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 1060 },
			["Badzor|nightslayer"] = { 7, 1, 41, 1035 },
			["Pae|nightslayer"] = { 2, 6, -26, 1055 },
			["Pz|nightslayer"] = { 2, 6, -28, 1056 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 960 },
			["Albophd|nightslayer"] = { 1, 6, -60, 1420 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 1420 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 73 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 29 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 1240 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 1060 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 1060 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 1240 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 1240 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 1338 },
			["Grandview|nightslayer"] = { 0, 2, -36, 1130 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 1240 },
			["Kamí|nightslayer"] = { 2, 0, 2, 1415 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 1240 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 1060 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 1056 },
			["Willinek|nightslayer"] = { 0, 2, -2, 1309 },
		},
	},
}

