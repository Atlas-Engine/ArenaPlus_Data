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
	built = 1798808311,
	builtText = "2027-01-01 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 2, -11, 220 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 351 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 28, -53, 220 },
			["Swiftys|dreamscythe"] = { 20, 18, 14, 400 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 367 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 366 },
			["Cream|nightslayer"] = { 15, 2, 30, 372 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 372 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 580 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 580 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 393 },
			["Morepower|nightslayer"] = { 8, 1, 57, 680 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 393 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 645 },
			["Yodead|nightslayer"] = { 8, 1, 36, 680 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 351 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 566 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 566 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 544 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 543 },
			["Pae|nightslayer"] = { 1, 0, 12, 446 },
			["Pz|nightslayer"] = { 1, 0, 12, 446 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 26, 30, -33, 220 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 400 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 367 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 366 },
			["Morepower|nightslayer"] = { 8, 11, -15, 680 },
			["Cream|nightslayer"] = { 15, 2, 30, 372 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 372 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 580 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 580 },
			["Yodead|nightslayer"] = { 8, 2, 23, 680 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 393 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 393 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 645 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 772 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 742 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 743 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 853 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 809 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 351 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 566 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 566 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 544 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 543 },
			["Pae|nightslayer"] = { 1, 0, 12, 446 },
			["Pz|nightslayer"] = { 1, 0, 12, 446 },
		},
	},
}

