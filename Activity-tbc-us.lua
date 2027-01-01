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
	built = 1798786711,
	builtText = "2027-01-01 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shigekazu|nightslayer"] = { 11, 11, 44, 7 },
			["Wílleh|nightslayer"] = { 11, 11, 44, 6 },
			["Gzlol|dreamscythe"] = { 9, 11, -22, 40 },
			["Cream|nightslayer"] = { 15, 2, 30, 12 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 12 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 33 },
			["Swiftys|dreamscythe"] = { 2, 7, -41, 40 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 33 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shigekazu|nightslayer"] = { 11, 11, 44, 7 },
			["Wílleh|nightslayer"] = { 11, 11, 44, 6 },
			["Gzlol|dreamscythe"] = { 9, 11, -22, 40 },
			["Swiftys|dreamscythe"] = { 9, 11, -10, 40 },
			["Cream|nightslayer"] = { 15, 2, 30, 12 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 12 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 33 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 33 },
			["Pae|nightslayer"] = { 1, 0, 12, 86 },
			["Pz|nightslayer"] = { 1, 0, 12, 86 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 23, 26, -42, 40 },
			["Swiftys|dreamscythe"] = { 20, 18, 14, 40 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 7 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 6 },
			["Cream|nightslayer"] = { 15, 2, 30, 12 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 12 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 220 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 220 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 33 },
			["Morepower|nightslayer"] = { 8, 1, 57, 320 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 33 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 285 },
			["Yodead|nightslayer"] = { 8, 1, 36, 320 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 206 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 206 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 184 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 183 },
			["Pae|nightslayer"] = { 1, 0, 12, 86 },
			["Pz|nightslayer"] = { 1, 0, 12, 86 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 25, 28, -22, 40 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 40 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 7 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 6 },
			["Morepower|nightslayer"] = { 8, 11, -15, 320 },
			["Cream|nightslayer"] = { 15, 2, 30, 12 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 12 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 220 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 220 },
			["Yodead|nightslayer"] = { 8, 2, 23, 320 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 33 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 33 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 285 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 412 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 382 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 383 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 493 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 449 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 206 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 206 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 184 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 183 },
			["Pae|nightslayer"] = { 1, 0, 12, 86 },
			["Pz|nightslayer"] = { 1, 0, 12, 86 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 32, 34, -12, 40 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 40 },
			["Couchman|dreamscythe"] = { 15, 11, -37, 1314 },
			["Morepower|nightslayer"] = { 12, 13, 31, 320 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 7 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 6 },
			["Lsj|nightslayer"] = { 12, 11, 66, 1300 },
			["Zido|nightslayer"] = { 12, 11, -28, 1368 },
			["Cream|nightslayer"] = { 15, 2, 30, 12 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 12 },
			["Lunyxd|nightslayer"] = { 11, 5, 39, 1364 },
			["Psilocybé|nightslayer"] = { 11, 5, 29, 1354 },
			["Xpectdeath|nightslayer"] = { 4, 11, -13, 412 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 1300 },
			["Palapapa|nightslayer"] = { 7, 4, -4, 1380 },
			["Doobmaxtwo|nightslayer"] = { 6, 4, 10, 1402 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 220 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 220 },
			["Triylz|nightslayer"] = { 6, 4, 10, 1402 },
			["Yodead|nightslayer"] = { 8, 2, 23, 320 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 33 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 33 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 285 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 382 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 383 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 1380 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 493 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 449 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 206 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 206 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 184 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 183 },
			["Pae|nightslayer"] = { 1, 0, 12, 86 },
			["Pz|nightslayer"] = { 1, 0, 12, 86 },
		},
	},
}

