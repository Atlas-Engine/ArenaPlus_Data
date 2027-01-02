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
	built = 1798858710,
	builtText = "2027-01-01 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Badraztas|nightslayer"] = { 14, 12, -9, 35 },
			["Tomtwocox|nightslayer"] = { 14, 12, 47, 42 },
			["Ryybo|dreamscythe"] = { 3, 9, -8, 9 },
			["Arpx|nightslayer"] = { 5, 3, -40, 25 },
			["Palapapa|nightslayer"] = { 5, 3, -27, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Badraztas|nightslayer"] = { 17, 19, -28, 35 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 42 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 68 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 69 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 9 },
			["Arpx|nightslayer"] = { 5, 3, -40, 25 },
			["Gzlol|dreamscythe"] = { 3, 5, -42, 160 },
			["Palapapa|nightslayer"] = { 5, 3, -27, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Badraztas|nightslayer"] = { 17, 19, -28, 35 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 42 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 68 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 69 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 9 },
			["Arpx|nightslayer"] = { 5, 3, -40, 25 },
			["Gzlol|dreamscythe"] = { 3, 5, -42, 160 },
			["Palapapa|nightslayer"] = { 5, 3, -27, 18 },
		},
		[3] = {
			["Blueskies|dreamscythe"] = { 0, 11, -118, 340 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 340 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Badraztas|nightslayer"] = { 17, 19, -28, 35 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 42 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 68 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 69 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 9 },
			["Arpx|nightslayer"] = { 5, 3, -40, 25 },
			["Gzlol|dreamscythe"] = { 3, 5, -42, 160 },
			["Palapapa|nightslayer"] = { 5, 3, -27, 18 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 367 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 340 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 340 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 394 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 27, 33, -95, 160 },
			["Swiftys|dreamscythe"] = { 20, 18, 14, 1240 },
			["Badraztas|nightslayer"] = { 17, 19, -28, 35 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 42 },
			["Shigekazu|nightslayer"] = { 11, 11, 44, 1206 },
			["Wílleh|nightslayer"] = { 11, 11, 44, 1206 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 68 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 69 },
			["Cream|nightslayer"] = { 15, 2, 30, 1212 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 1212 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 9 },
			["Peacemanlol|nightslayer"] = { 9, 1, 39, 1420 },
			["Swackedlol|nightslayer"] = { 9, 1, 36, 1420 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 1233 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 1233 },
			["Arpx|nightslayer"] = { 5, 3, -40, 25 },
			["Palapapa|nightslayer"] = { 5, 3, -27, 18 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 1191 },
			["Suavemate|nightslayer"] = { 0, 3, -48, 1406 },
			["Wwmmwwmmwwmm|nightslayer"] = { 0, 3, 0, 1406 },
			["Grapesøda|nightslayer"] = { 1, 0, 6, 1384 },
			["Mägèbrø|nightslayer"] = { 1, 0, 3, 1383 },
			["Pae|nightslayer"] = { 1, 0, 12, 1286 },
			["Pz|nightslayer"] = { 1, 0, 12, 1286 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 367 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 340 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 340 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 394 },
		},
	},
}

