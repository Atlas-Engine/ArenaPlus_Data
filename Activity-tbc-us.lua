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
	built = 1798851512,
	builtText = "2027-01-01 07:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Badraztas|nightslayer"] = { 3, 7, -19, 40 },
			["Tomtwocox|nightslayer"] = { 3, 7, 1, 40 },
			["Gzlol|dreamscythe"] = { 3, 5, -42, 40 },
			["Criptonx|nightslayer"] = { 7, 0, 21, 40 },
			["Wetdreamlol|nightslayer"] = { 7, 0, 15, 40 },
			["Ryybo|dreamscythe"] = { 2, 3, -36, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Badraztas|nightslayer"] = { 3, 7, -19, 40 },
			["Tomtwocox|nightslayer"] = { 3, 7, 1, 40 },
			["Gzlol|dreamscythe"] = { 3, 5, -42, 40 },
			["Criptonx|nightslayer"] = { 7, 0, 21, 40 },
			["Wetdreamlol|nightslayer"] = { 7, 0, 15, 40 },
			["Ryybo|dreamscythe"] = { 2, 3, -36, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Badraztas|nightslayer"] = { 3, 7, -19, 40 },
			["Tomtwocox|nightslayer"] = { 3, 7, 1, 40 },
			["Gzlol|dreamscythe"] = { 3, 5, -42, 40 },
			["Criptonx|nightslayer"] = { 7, 0, 21, 40 },
			["Wetdreamlol|nightslayer"] = { 7, 0, 15, 40 },
			["Ryybo|dreamscythe"] = { 2, 3, -36, 40 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 247 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 220 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 220 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 274 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Badraztas|nightslayer"] = { 3, 7, -19, 40 },
			["Tomtwocox|nightslayer"] = { 3, 7, 1, 40 },
			["Gzlol|dreamscythe"] = { 3, 5, -42, 40 },
			["Criptonx|nightslayer"] = { 7, 0, 21, 40 },
			["Wetdreamlol|nightslayer"] = { 7, 0, 15, 40 },
			["Ryybo|dreamscythe"] = { 2, 3, -36, 40 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 247 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 220 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 220 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 274 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 27, 33, -95, 40 },
			["Swiftys|dreamscythe"] = { 20, 18, 14, 1120 },
			["Shigekazu|nightslayer"] = { 13, 12, 44, 1087 },
			["Wílleh|nightslayer"] = { 13, 12, 44, 1086 },
			["Cream|nightslayer"] = { 15, 2, 30, 1092 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 1092 },
			["Badraztas|nightslayer"] = { 3, 7, -19, 40 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 1300 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 1300 },
			["Tomtwocox|nightslayer"] = { 3, 7, 1, 40 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 1113 },
			["Morepower|nightslayer"] = { 8, 1, 57, 1400 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 1113 },
			["Varedis|dreamscythe"] = { 3, 6, 0, 1365 },
			["Yodead|nightslayer"] = { 8, 1, 36, 1400 },
			["Criptonx|nightslayer"] = { 7, 0, 21, 40 },
			["Wetdreamlol|nightslayer"] = { 7, 0, 15, 40 },
			["Ryybo|dreamscythe"] = { 2, 3, -36, 40 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 1071 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 1286 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 1286 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 1264 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 1263 },
			["Pae|nightslayer"] = { 1, 0, 12, 1166 },
			["Pz|nightslayer"] = { 1, 0, 12, 1166 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 247 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 220 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 220 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 274 },
		},
	},
}

