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
	built = 1798811913,
	builtText = "2027-01-01 08:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 2, -11, 280 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 24, 28, -53, 280 },
			["Swiftys|dreamscythe"] = { 20, 18, 14, 460 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 427 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 426 },
			["Cream|nightslayer"] = { 15, 2, 30, 432 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 432 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 640 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 640 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 453 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 453 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 705 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 411 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 626 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 626 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 604 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 603 },
			["Pae|nightslayer"] = { 1, 0, 12, 506 },
			["Pz|nightslayer"] = { 1, 0, 12, 506 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 26, 30, -33, 280 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 460 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 427 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 426 },
			["Morepower|nightslayer"] = { 8, 11, -15, 740 },
			["Cream|nightslayer"] = { 15, 2, 30, 432 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 432 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 640 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 640 },
			["Yodead|nightslayer"] = { 8, 2, 23, 740 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 453 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 453 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 705 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 832 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 802 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 803 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 913 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 869 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 411 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 626 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 626 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 604 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 603 },
			["Pae|nightslayer"] = { 1, 0, 12, 506 },
			["Pz|nightslayer"] = { 1, 0, 12, 506 },
		},
	},
}

