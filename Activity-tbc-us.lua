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
	built = 1798865914,
	builtText = "2027-01-01 11:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Swiftys|dreamscythe"] = { 7, 7, -6, 4 },
			["Cultxo|nightslayer"] = { 4, 9, -79, 31 },
			["Snoozin|nightslayer"] = { 4, 9, -79, 34 },
			["Dógface|nightslayer"] = { 8, 1, 148, 35 },
			["Druudix|nightslayer"] = { 8, 1, 113, 33 },
			["Fáylaxp|nightslayer"] = { 4, 3, -12, 6 },
			["Umådbrø|nightslayer"] = { 4, 3, 37, 5 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 30 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 73 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 76 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 4 },
			["Badraztas|nightslayer"] = { 14, 12, -9, 155 },
			["Tomtwocox|nightslayer"] = { 14, 12, 47, 162 },
			["Gzlol|dreamscythe"] = { 6, 12, 4, 100 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 31 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 34 },
			["Dógface|nightslayer"] = { 11, 3, 202, 35 },
			["Druudix|nightslayer"] = { 11, 3, 127, 33 },
			["Ryybo|dreamscythe"] = { 3, 9, -8, 129 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 100 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 6 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 78 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 77 },
			["Umådbrø|nightslayer"] = { 4, 6, 19, 5 },
			["Arpx|nightslayer"] = { 5, 3, -40, 145 },
			["Palapapa|nightslayer"] = { 5, 3, -27, 138 },
			["Shigekazu|nightslayer"] = { 3, 4, -14, 100 },
			["Wílleh|nightslayer"] = { 3, 4, -14, 100 },
			["Lunytoon|nightslayer"] = { 1, 4, -48, 100 },
			["Psilocybé|nightslayer"] = { 1, 4, -40, 100 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 30 },
			["Morepower|nightslayer"] = { 2, 1, 15, 100 },
			["Yodead|nightslayer"] = { 2, 1, 9, 100 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Badraztas|nightslayer"] = { 17, 19, -28, 155 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 162 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 73 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 76 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 4 },
			["Gzlol|dreamscythe"] = { 9, 17, -38, 100 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 188 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 189 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 129 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 31 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 34 },
			["Dógface|nightslayer"] = { 11, 3, 202, 35 },
			["Druudix|nightslayer"] = { 11, 3, 127, 33 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 100 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 6 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 78 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 77 },
			["Umådbrø|nightslayer"] = { 4, 6, 19, 5 },
			["Arpx|nightslayer"] = { 5, 3, -40, 145 },
			["Palapapa|nightslayer"] = { 5, 3, -27, 138 },
			["Shigekazu|nightslayer"] = { 3, 4, -14, 100 },
			["Wílleh|nightslayer"] = { 3, 4, -14, 100 },
			["Lunytoon|nightslayer"] = { 1, 4, -48, 100 },
			["Psilocybé|nightslayer"] = { 1, 4, -40, 100 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 30 },
			["Morepower|nightslayer"] = { 2, 1, 15, 100 },
			["Yodead|nightslayer"] = { 2, 1, 9, 100 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Badraztas|nightslayer"] = { 17, 19, -28, 155 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 162 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 73 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 76 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 4 },
			["Gzlol|dreamscythe"] = { 9, 17, -38, 100 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 188 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 189 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 129 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 31 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 34 },
			["Dógface|nightslayer"] = { 11, 3, 202, 35 },
			["Druudix|nightslayer"] = { 11, 3, 127, 33 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 100 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 6 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 78 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 77 },
			["Umådbrø|nightslayer"] = { 4, 6, 19, 5 },
			["Arpx|nightslayer"] = { 5, 3, -40, 145 },
			["Palapapa|nightslayer"] = { 5, 3, -27, 138 },
			["Shigekazu|nightslayer"] = { 3, 4, -14, 100 },
			["Wílleh|nightslayer"] = { 3, 4, -14, 100 },
			["Lunytoon|nightslayer"] = { 1, 4, -48, 100 },
			["Psilocybé|nightslayer"] = { 1, 4, -40, 100 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 30 },
			["Morepower|nightslayer"] = { 2, 1, 15, 100 },
			["Yodead|nightslayer"] = { 2, 1, 9, 100 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 488 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 460 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 460 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 514 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 19, 30, -71, 100 },
			["Swiftys|dreamscythe"] = { 21, 26, -20, 4 },
			["Badraztas|nightslayer"] = { 17, 19, -28, 155 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 162 },
			["Shigekazu|nightslayer"] = { 14, 15, 30, 100 },
			["Wílleh|nightslayer"] = { 14, 15, 30, 100 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 73 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 76 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 188 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 189 },
			["Cream|nightslayer"] = { 15, 2, 30, 1332 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 1332 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 129 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 31 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 34 },
			["Dógface|nightslayer"] = { 11, 3, 202, 35 },
			["Druudix|nightslayer"] = { 11, 3, 127, 33 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 100 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 6 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 78 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 77 },
			["Umådbrø|nightslayer"] = { 4, 6, 19, 5 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 1353 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 1353 },
			["Arpx|nightslayer"] = { 5, 3, -40, 145 },
			["Palapapa|nightslayer"] = { 5, 3, -27, 138 },
			["Lunytoon|nightslayer"] = { 1, 4, -48, 100 },
			["Psilocybé|nightslayer"] = { 1, 4, -40, 100 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 30 },
			["Morepower|nightslayer"] = { 2, 1, 15, 100 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 1311 },
			["Yodead|nightslayer"] = { 2, 1, 9, 100 },
			["Pae|nightslayer"] = { 1, 0, 12, 1406 },
			["Pz|nightslayer"] = { 1, 0, 12, 1406 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 488 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 460 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 460 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 514 },
		},
	},
}

