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
	built = 1798768711,
	builtText = "2026-12-31 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 1, 57, 20 },
			["Yodead|nightslayer"] = { 8, 1, 36, 20 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 5, 9, 20 },
			["Yodead|nightslayer"] = { 8, 2, 23, 20 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 112 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 82 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 83 },
			["Swiftys|dreamscythe"] = { 2, 4, 16, 75 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 149 },
			["Gzlol|dreamscythe"] = { 2, 2, 20, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 11, -15, 20 },
			["Yodead|nightslayer"] = { 8, 2, 23, 20 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 112 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 82 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 83 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 193 },
			["Swiftys|dreamscythe"] = { 2, 4, 16, 75 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 149 },
			["Gzlol|dreamscythe"] = { 2, 2, 20, 100 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 11, -15, 20 },
			["Yodead|nightslayer"] = { 8, 2, 23, 20 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 112 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 82 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 83 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 193 },
			["Swiftys|dreamscythe"] = { 2, 4, 16, 75 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 149 },
			["Gzlol|dreamscythe"] = { 2, 2, 20, 100 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 1014 },
			["Gzlol|dreamscythe"] = { 36, 32, 211, 100 },
			["Morepower|nightslayer"] = { 36, 30, 39, 20 },
			["Xpectdeath|nightslayer"] = { 27, 28, 14, 112 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 1064 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 1054 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 1210 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 1206 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 1180 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 1102 },
			["Triylz|nightslayer"] = { 13, 12, -23, 1102 },
			["Lsj|nightslayer"] = { 12, 11, 66, 1000 },
			["Zido|nightslayer"] = { 12, 11, -28, 1068 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 1209 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 1301 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 1080 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 1180 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 1165 },
			["Reefey|nightslayer"] = { 8, 7, -97, 1164 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 1213 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 1000 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 1264 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 1265 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 1303 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 1238 },
			["Visernx|nightslayer"] = { 8, 3, 56, 1254 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 1360 },
			["Onfarm|nightslayer"] = { 6, 4, 37, 83 },
			["Yodead|nightslayer"] = { 8, 2, 23, 20 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 1164 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 1180 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 1180 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 1166 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 1180 },
			["Badzor|nightslayer"] = { 7, 1, 41, 1155 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 82 },
			["Pae|nightslayer"] = { 2, 6, -26, 1175 },
			["Pz|nightslayer"] = { 2, 6, -28, 1176 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 1080 },
			["Swiftys|dreamscythe"] = { 2, 6, 1, 75 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 193 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 149 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 1360 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 1180 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 1180 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 1360 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 1360 },
			["Grandview|nightslayer"] = { 0, 2, -36, 1250 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 1360 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 1180 },
			["Willinek|nightslayer"] = { 0, 2, -2, 1429 },
		},
	},
}

