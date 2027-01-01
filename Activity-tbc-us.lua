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
	built = 1798833511,
	builtText = "2027-01-01 02:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 1, 2, -11, 640 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 26, 30, -33, 640 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 820 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 787 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 786 },
			["Morepower|nightslayer"] = { 8, 11, -15, 1100 },
			["Cream|nightslayer"] = { 15, 2, 30, 792 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 792 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 1000 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 1000 },
			["Yodead|nightslayer"] = { 8, 2, 23, 1100 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 813 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 813 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 1065 },
			["Xpectdeath|nightslayer"] = { 0, 9, -62, 1192 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 1162 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 1163 },
			["Criptonx|nightslayer"] = { 6, 0, 32, 1273 },
			["Wetdreamlol|nightslayer"] = { 6, 0, 27, 1229 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 771 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 986 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 986 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 964 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 963 },
			["Pae|nightslayer"] = { 1, 0, 12, 866 },
			["Pz|nightslayer"] = { 1, 0, 12, 866 },
		},
	},
}

