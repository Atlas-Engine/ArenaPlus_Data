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
	built = 1798855111,
	builtText = "2027-01-01 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Criptonx|nightslayer"] = { 9, 3, -60, 8 },
			["Wetdreamlol|nightslayer"] = { 9, 3, -62, 9 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Criptonx|nightslayer"] = { 16, 3, -39, 8 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 9 },
			["Badraztas|nightslayer"] = { 3, 7, -19, 100 },
			["Tomtwocox|nightslayer"] = { 3, 7, 1, 100 },
			["Gzlol|dreamscythe"] = { 3, 5, -42, 100 },
			["Ryybo|dreamscythe"] = { 2, 3, -36, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Criptonx|nightslayer"] = { 16, 3, -39, 8 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 9 },
			["Badraztas|nightslayer"] = { 3, 7, -19, 100 },
			["Tomtwocox|nightslayer"] = { 3, 7, 1, 100 },
			["Gzlol|dreamscythe"] = { 3, 5, -42, 100 },
			["Ryybo|dreamscythe"] = { 2, 3, -36, 100 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 307 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 280 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 280 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 334 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Criptonx|nightslayer"] = { 16, 3, -39, 8 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 9 },
			["Badraztas|nightslayer"] = { 3, 7, -19, 100 },
			["Tomtwocox|nightslayer"] = { 3, 7, 1, 100 },
			["Gzlol|dreamscythe"] = { 3, 5, -42, 100 },
			["Ryybo|dreamscythe"] = { 2, 3, -36, 100 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 307 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 280 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 280 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 334 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 27, 33, -95, 100 },
			["Swiftys|dreamscythe"] = { 20, 18, 14, 1180 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 1147 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 1146 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 8 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 9 },
			["Cream|nightslayer"] = { 15, 2, 30, 1152 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 1152 },
			["Badraztas|nightslayer"] = { 3, 7, -19, 100 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 1360 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 1360 },
			["Tomtwocox|nightslayer"] = { 3, 7, 1, 100 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 1173 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 1173 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 1425 },
			["Ryybo|dreamscythe"] = { 2, 3, -36, 100 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 1131 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 1346 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 1346 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 1324 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 1323 },
			["Pae|nightslayer"] = { 1, 0, 12, 1226 },
			["Pz|nightslayer"] = { 1, 0, 12, 1226 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 307 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 280 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 280 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 334 },
		},
	},
}

