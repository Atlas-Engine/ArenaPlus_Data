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
	built = 1798847913,
	builtText = "2027-01-01 06:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[3] = {
			["Blueskies|dreamscythe"] = { 0, 11, -118, 160 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 188 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 160 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 160 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 214 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 188 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 160 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 160 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 214 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 26, 30, -33, 880 },
			["Swiftys|dreamscythe"] = { 22, 22, 30, 1060 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 1027 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 1026 },
			["Cream|nightslayer"] = { 15, 2, 30, 1032 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 1032 },
			["Morepower|nightslayer"] = { 8, 5, 9, 1340 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 1240 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 1240 },
			["Yodead|nightslayer"] = { 8, 2, 23, 1340 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 1053 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 1053 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 1305 },
			["Indoorcow|nightslayer"] = { 6, 2, -11, 1402 },
			["Onfarm|nightslayer"] = { 6, 2, 56, 1403 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 1011 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 1226 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 1226 },
			["Xpectdeath|nightslayer"] = { 0, 3, -38, 1432 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 1204 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 1203 },
			["Pae|nightslayer"] = { 1, 0, 12, 1106 },
			["Pz|nightslayer"] = { 1, 0, 12, 1106 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 188 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 160 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 160 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 214 },
		},
	},
}

