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
	built = 1798775911,
	builtText = "2026-12-31 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 15, -20, 40 },
			["Swiftys|dreamscythe"] = { 11, 7, 24, 40 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 40 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 40 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 15, -20, 40 },
			["Swiftys|dreamscythe"] = { 11, 7, 24, 40 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 40 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 40 },
			["Morepower|nightslayer"] = { 8, 1, 57, 140 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 105 },
			["Yodead|nightslayer"] = { 8, 1, 36, 140 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 77 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 26 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 78 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 17, 0, 40 },
			["Swiftys|dreamscythe"] = { 13, 11, 40, 40 },
			["Morepower|nightslayer"] = { 8, 11, -15, 140 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 40 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 40 },
			["Yodead|nightslayer"] = { 8, 2, 23, 140 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 105 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 232 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 202 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 203 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 313 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 269 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 77 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 26 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 78 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 17, 0, 40 },
			["Swiftys|dreamscythe"] = { 13, 11, 40, 40 },
			["Morepower|nightslayer"] = { 8, 11, -15, 140 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 40 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 40 },
			["Yodead|nightslayer"] = { 8, 2, 23, 140 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 105 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 232 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 202 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 203 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 313 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 269 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 77 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 26 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 78 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 42, 44, 104, 40 },
			["Couchman|dreamscythe"] = { 34, 31, -2, 1134 },
			["Morepower|nightslayer"] = { 22, 24, 0, 140 },
			["Lunyxd|nightslayer"] = { 23, 18, 30, 1184 },
			["Psilocybé|nightslayer"] = { 23, 18, -10, 1174 },
			["Xpectdeath|nightslayer"] = { 14, 22, -34, 232 },
			["Peacemanx|nightslayer"] = { 22, 9, 67, 1330 },
			["Rmbrain|nightslayer"] = { 22, 9, 74, 1326 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 1300 },
			["Swiftys|dreamscythe"] = { 13, 13, 25, 40 },
			["Swackedlol|nightslayer"] = { 18, 7, 47, 40 },
			["Lsj|nightslayer"] = { 12, 11, 66, 1120 },
			["Zido|nightslayer"] = { 12, 11, -28, 1188 },
			["Doobmaxtwo|nightslayer"] = { 10, 12, -45, 1222 },
			["Triylz|nightslayer"] = { 10, 12, -45, 1222 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 1329 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 1200 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 1300 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 1285 },
			["Reefey|nightslayer"] = { 8, 7, -97, 1284 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 1120 },
			["Hillarybankz|nightslayer"] = { 5, 6, 25, 1421 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 1358 },
			["Visernx|nightslayer"] = { 8, 3, 56, 1374 },
			["Woodbugz|nightslayer"] = { 5, 6, 22, 1423 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 40 },
			["Yodead|nightslayer"] = { 8, 2, 23, 140 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 1284 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 1300 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 1300 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 1286 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 105 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 1300 },
			["Badzor|nightslayer"] = { 7, 1, 41, 1275 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 202 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 203 },
			["Pae|nightslayer"] = { 2, 6, -26, 1295 },
			["Pz|nightslayer"] = { 2, 6, -28, 1296 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 1200 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 313 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 269 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 1300 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 1300 },
			["Shigekazu|nightslayer"] = { 2, 2, -8, 77 },
			["Wílleh|nightslayer"] = { 2, 2, -8, 78 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 26 },
			["Grandview|nightslayer"] = { 0, 2, -36, 1370 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 1300 },
		},
	},
}

