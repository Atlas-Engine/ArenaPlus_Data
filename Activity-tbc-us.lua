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
	built = 1798790310,
	builtText = "2027-01-01 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 1, 2, -4, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shigekazu|nightslayer"] = { 11, 11, 44, 66 },
			["Wílleh|nightslayer"] = { 11, 11, 44, 66 },
			["Gzlol|dreamscythe"] = { 9, 11, -22, 100 },
			["Swiftys|dreamscythe"] = { 9, 11, -10, 100 },
			["Cream|nightslayer"] = { 15, 2, 30, 72 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 72 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 93 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 93 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 51 },
			["Pae|nightslayer"] = { 1, 0, 12, 146 },
			["Pz|nightslayer"] = { 1, 0, 12, 146 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 23, 26, -42, 100 },
			["Swiftys|dreamscythe"] = { 20, 18, 14, 100 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 66 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 66 },
			["Cream|nightslayer"] = { 15, 2, 30, 72 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 72 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 280 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 280 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 93 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 93 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 345 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 51 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 266 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 266 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 244 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 243 },
			["Pae|nightslayer"] = { 1, 0, 12, 146 },
			["Pz|nightslayer"] = { 1, 0, 12, 146 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 25, 28, -22, 100 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 100 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 66 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 66 },
			["Morepower|nightslayer"] = { 8, 11, -15, 380 },
			["Cream|nightslayer"] = { 15, 2, 30, 72 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 72 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 280 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 280 },
			["Yodead|nightslayer"] = { 8, 2, 23, 380 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 93 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 93 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 345 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 472 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 442 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 443 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 553 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 509 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 51 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 266 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 266 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 244 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 243 },
			["Pae|nightslayer"] = { 1, 0, 12, 146 },
			["Pz|nightslayer"] = { 1, 0, 12, 146 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 32, 34, -12, 100 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 100 },
			["Couchman|dreamscythe"] = { 15, 11, -37, 1374 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 66 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 66 },
			["Lsj|nightslayer"] = { 12, 11, 66, 1360 },
			["Zido|nightslayer"] = { 12, 11, -28, 1428 },
			["Morepower|nightslayer"] = { 8, 11, -15, 380 },
			["Cream|nightslayer"] = { 15, 2, 30, 72 },
			["Möxie|dreamscythe"] = { 9, 8, 7, 51 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 72 },
			["Lunyxd|nightslayer"] = { 11, 5, 39, 1424 },
			["Psilocybé|nightslayer"] = { 11, 5, 29, 1414 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 280 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 280 },
			["Yodead|nightslayer"] = { 8, 2, 23, 380 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 93 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 93 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 345 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 472 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 442 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 443 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 1440 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 553 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 509 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 266 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 266 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 244 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 243 },
			["Pae|nightslayer"] = { 1, 0, 12, 146 },
			["Pz|nightslayer"] = { 1, 0, 12, 146 },
		},
	},
}

