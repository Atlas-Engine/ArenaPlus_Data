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
	built = 1798783111,
	builtText = "2027-01-01 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Swiftys|dreamscythe"] = { 7, 4, 31, 47 },
			["Pae|nightslayer"] = { 1, 0, 12, 26 },
			["Pz|nightslayer"] = { 1, 0, 12, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 14, 15, -20, 160 },
			["Swiftys|dreamscythe"] = { 18, 11, 55, 47 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 160 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 160 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 146 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 146 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 124 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 123 },
			["Pae|nightslayer"] = { 1, 0, 12, 26 },
			["Pz|nightslayer"] = { 1, 0, 12, 26 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Swiftys|dreamscythe"] = { 20, 15, 71, 47 },
			["Gzlol|dreamscythe"] = { 16, 17, 0, 160 },
			["Morepower|nightslayer"] = { 8, 5, 9, 260 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 160 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 160 },
			["Yodead|nightslayer"] = { 8, 2, 23, 260 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 225 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 322 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 323 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 197 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 146 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 198 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 146 },
			["Xpectdeath|nightslayer"] = { 0, 3, -38, 352 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 124 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 123 },
			["Pae|nightslayer"] = { 1, 0, 12, 26 },
			["Pz|nightslayer"] = { 1, 0, 12, 26 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Swiftys|dreamscythe"] = { 20, 15, 71, 47 },
			["Gzlol|dreamscythe"] = { 16, 17, 0, 160 },
			["Morepower|nightslayer"] = { 8, 11, -15, 260 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 160 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 160 },
			["Yodead|nightslayer"] = { 8, 2, 23, 260 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 225 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 352 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 322 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 323 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 433 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 389 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 197 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 146 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 198 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 146 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 124 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 123 },
			["Pae|nightslayer"] = { 1, 0, 12, 26 },
			["Pz|nightslayer"] = { 1, 0, 12, 26 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 42, 44, 104, 160 },
			["Couchman|dreamscythe"] = { 34, 31, -2, 1254 },
			["Lunyxd|nightslayer"] = { 23, 18, 30, 1304 },
			["Psilocybé|nightslayer"] = { 23, 18, -10, 1294 },
			["Swiftys|dreamscythe"] = { 20, 17, 56, 47 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 1420 },
			["Morepower|nightslayer"] = { 12, 13, 31, 260 },
			["Lsj|nightslayer"] = { 12, 11, 66, 1240 },
			["Zido|nightslayer"] = { 12, 11, -28, 1308 },
			["Doobmaxtwo|nightslayer"] = { 10, 12, -45, 1342 },
			["Triylz|nightslayer"] = { 10, 12, -45, 1342 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 1320 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 1420 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 1405 },
			["Reefey|nightslayer"] = { 8, 7, -97, 1404 },
			["Xpectdeath|nightslayer"] = { 4, 11, -13, 352 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 1240 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 160 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 160 },
			["Yodead|nightslayer"] = { 8, 2, 23, 260 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 1420 },
			["Pae|nightslayer"] = { 3, 6, -14, 26 },
			["Pz|nightslayer"] = { 3, 6, -16, 26 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 1420 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 1406 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 225 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 1420 },
			["Badzor|nightslayer"] = { 7, 1, 41, 1395 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 322 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 323 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 1320 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 433 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 389 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 1420 },
			["Ariiana|dreamscythe"] = { 4, 0, 27, 1404 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 1420 },
			["Shigekazu|nightslayer"] = { 2, 1, 0, 197 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 146 },
			["Wílleh|nightslayer"] = { 2, 1, 0, 198 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 146 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 1420 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 124 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 123 },
		},
	},
}

