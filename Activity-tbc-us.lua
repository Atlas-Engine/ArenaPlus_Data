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
	built = 1798779512,
	builtText = "2026-12-31 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 15, -20, 100 },
			["Swiftys|dreamscythe"] = { 11, 7, 24, 100 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 100 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 100 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 165 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 137 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 86 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 138 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 63 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 17, 0, 100 },
			["Swiftys|dreamscythe"] = { 13, 11, 40, 100 },
			["Morepower|nightslayer"] = { 8, 5, 9, 200 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 100 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 100 },
			["Yodead|nightslayer"] = { 8, 2, 23, 200 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 165 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 292 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 262 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 263 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 329 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 137 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 86 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 138 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 63 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 16, 17, 0, 100 },
			["Swiftys|dreamscythe"] = { 13, 11, 40, 100 },
			["Morepower|nightslayer"] = { 8, 11, -15, 200 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 100 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 100 },
			["Yodead|nightslayer"] = { 8, 2, 23, 200 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 165 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 292 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 262 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 263 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 373 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 329 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 137 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 86 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 138 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 63 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 42, 44, 104, 100 },
			["Couchman|dreamscythe"] = { 34, 31, -2, 1194 },
			["Morepower|nightslayer"] = { 22, 24, 0, 200 },
			["Lunyxd|nightslayer"] = { 23, 18, 30, 1244 },
			["Psilocybé|nightslayer"] = { 23, 18, -10, 1234 },
			["Xpectdeath|nightslayer"] = { 14, 22, -34, 292 },
			["Peacemanx|nightslayer"] = { 22, 9, 67, 1390 },
			["Rmbrain|nightslayer"] = { 22, 9, 74, 1386 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 1360 },
			["Swiftys|dreamscythe"] = { 13, 13, 25, 100 },
			["Swackedlol|nightslayer"] = { 18, 7, 47, 100 },
			["Lsj|nightslayer"] = { 12, 11, 66, 1180 },
			["Zido|nightslayer"] = { 12, 11, -28, 1248 },
			["Doobmaxtwo|nightslayer"] = { 10, 12, -45, 1282 },
			["Triylz|nightslayer"] = { 10, 12, -45, 1282 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 1389 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 1260 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 1360 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 1345 },
			["Reefey|nightslayer"] = { 8, 7, -97, 1344 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 1180 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 1418 },
			["Visernx|nightslayer"] = { 8, 3, 56, 1434 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 100 },
			["Yodead|nightslayer"] = { 8, 2, 23, 200 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 1360 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 1360 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 1346 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 165 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 1360 },
			["Badzor|nightslayer"] = { 7, 1, 41, 1335 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 262 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 263 },
			["Pae|nightslayer"] = { 2, 6, -26, 1355 },
			["Pz|nightslayer"] = { 2, 6, -28, 1356 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 1260 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 373 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 329 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 1360 },
			["Ariiana|dreamscythe"] = { 4, 0, 27, 1344 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 1360 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 137 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 86 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 138 },
			["Grandview|nightslayer"] = { 0, 2, -36, 1430 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 1360 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 63 },
		},
	},
}

