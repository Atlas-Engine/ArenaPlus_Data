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
	built = 1798815511,
	builtText = "2027-01-01 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 2, -11, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 28, -53, 340 },
			["Swiftys|dreamscythe"] = { 20, 18, 14, 520 },
			["Shigekazu|nightslayer"] = { 11, 11, 44, 487 },
			["Wílleh|nightslayer"] = { 11, 11, 44, 486 },
			["Cream|nightslayer"] = { 15, 2, 30, 492 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 492 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 700 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 700 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 513 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 513 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 471 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 686 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 686 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 664 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 663 },
			["Pae|nightslayer"] = { 1, 0, 12, 566 },
			["Pz|nightslayer"] = { 1, 0, 12, 566 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 26, 30, -33, 340 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 520 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 487 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 486 },
			["Morepower|nightslayer"] = { 8, 11, -15, 800 },
			["Cream|nightslayer"] = { 15, 2, 30, 492 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 492 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 700 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 700 },
			["Yodead|nightslayer"] = { 8, 2, 23, 800 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 513 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 513 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 765 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 892 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 862 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 863 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 973 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 929 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 471 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 686 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 686 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 664 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 663 },
			["Pae|nightslayer"] = { 1, 0, 12, 566 },
			["Pz|nightslayer"] = { 1, 0, 12, 566 },
		},
	},
}

