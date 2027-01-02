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
	built = 1798869515,
	builtText = "2027-01-02 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Wílleh|nightslayer"] = { 17, 16, -29, 10 },
			["Arpx|nightslayer"] = { 9, 3, 46, 47 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 17 },
			["Palapapa|nightslayer"] = { 9, 3, 35, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Wílleh|nightslayer"] = { 20, 20, -43, 10 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 133 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 136 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 64 },
			["Gzlol|dreamscythe"] = { 6, 12, 4, 160 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 91 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 94 },
			["Dógface|nightslayer"] = { 11, 3, 202, 95 },
			["Druudix|nightslayer"] = { 11, 3, 127, 93 },
			["Arpx|nightslayer"] = { 9, 3, 46, 47 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 17 },
			["Palapapa|nightslayer"] = { 9, 3, 35, 41 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 160 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 66 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 138 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 137 },
			["Umådbrø|nightslayer"] = { 4, 6, 19, 65 },
			["Shigekazu|nightslayer"] = { 3, 4, -14, 160 },
			["Lunytoon|nightslayer"] = { 1, 4, -48, 160 },
			["Psilocybé|nightslayer"] = { 1, 4, -40, 160 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 90 },
			["Morepower|nightslayer"] = { 2, 1, 15, 160 },
			["Yodead|nightslayer"] = { 2, 1, 9, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Wílleh|nightslayer"] = { 20, 20, -43, 10 },
			["Badraztas|nightslayer"] = { 17, 19, -28, 215 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 222 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 133 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 136 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 64 },
			["Gzlol|dreamscythe"] = { 9, 17, -38, 160 },
			["Arpx|nightslayer"] = { 14, 6, 6, 47 },
			["Palapapa|nightslayer"] = { 14, 6, 8, 41 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 248 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 249 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 189 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 91 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 94 },
			["Dógface|nightslayer"] = { 11, 3, 202, 95 },
			["Druudix|nightslayer"] = { 11, 3, 127, 93 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 17 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 160 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 66 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 138 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 137 },
			["Umådbrø|nightslayer"] = { 4, 6, 19, 65 },
			["Shigekazu|nightslayer"] = { 3, 4, -14, 160 },
			["Lunytoon|nightslayer"] = { 1, 4, -48, 160 },
			["Psilocybé|nightslayer"] = { 1, 4, -40, 160 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 90 },
			["Morepower|nightslayer"] = { 2, 1, 15, 160 },
			["Yodead|nightslayer"] = { 2, 1, 9, 160 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Wílleh|nightslayer"] = { 20, 20, -43, 10 },
			["Badraztas|nightslayer"] = { 17, 19, -28, 215 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 222 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 133 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 136 },
			["Swiftys|dreamscythe"] = { 12, 15, -10, 64 },
			["Gzlol|dreamscythe"] = { 9, 17, -38, 160 },
			["Arpx|nightslayer"] = { 14, 6, 6, 47 },
			["Palapapa|nightslayer"] = { 14, 6, 8, 41 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 248 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 249 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 189 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 91 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 94 },
			["Dógface|nightslayer"] = { 11, 3, 202, 95 },
			["Druudix|nightslayer"] = { 11, 3, 127, 93 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 17 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 160 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 66 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 138 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 137 },
			["Umådbrø|nightslayer"] = { 4, 6, 19, 65 },
			["Shigekazu|nightslayer"] = { 3, 4, -14, 160 },
			["Lunytoon|nightslayer"] = { 1, 4, -48, 160 },
			["Psilocybé|nightslayer"] = { 1, 4, -40, 160 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 90 },
			["Morepower|nightslayer"] = { 2, 1, 15, 160 },
			["Yodead|nightslayer"] = { 2, 1, 9, 160 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 548 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 520 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 520 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 574 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Wílleh|nightslayer"] = { 31, 31, 1, 10 },
			["Gzlol|dreamscythe"] = { 19, 30, -71, 160 },
			["Badraztas|nightslayer"] = { 17, 19, -28, 215 },
			["Swiftys|dreamscythe"] = { 14, 22, -51, 64 },
			["Tomtwocox|nightslayer"] = { 17, 19, 48, 222 },
			["Shigekazu|nightslayer"] = { 14, 15, 30, 160 },
			["Earpugsqt|nightslayer"] = { 13, 14, -31, 133 },
			["Playtolose|nightslayer"] = { 13, 14, 122, 136 },
			["Arpx|nightslayer"] = { 14, 6, 6, 47 },
			["Palapapa|nightslayer"] = { 14, 6, 8, 41 },
			["Criptonx|nightslayer"] = { 16, 3, -39, 248 },
			["Wetdreamlol|nightslayer"] = { 16, 3, -47, 249 },
			["Cream|nightslayer"] = { 15, 2, 30, 1392 },
			["Roguedude|nightslayer"] = { 15, 2, 6, 1392 },
			["Ryybo|dreamscythe"] = { 5, 12, -44, 189 },
			["Cultxo|nightslayer"] = { 7, 9, -55, 91 },
			["Snoozin|nightslayer"] = { 7, 9, -55, 94 },
			["Dógface|nightslayer"] = { 11, 3, 202, 95 },
			["Druudix|nightslayer"] = { 11, 3, 127, 93 },
			["Hairforkids|nightslayer"] = { 9, 3, 11, 17 },
			["Spicyarmpits|dreamscythe"] = { 3, 9, -15, 160 },
			["Fáylaxp|nightslayer"] = { 4, 6, -52, 66 },
			["Smallpipi|nightslayer"] = { 9, 1, 78, 138 },
			["Terpenstein|nightslayer"] = { 9, 1, 175, 137 },
			["Umådbrø|nightslayer"] = { 4, 6, 19, 65 },
			["Dugrem|nightslayer"] = { 3, 6, 52, 1413 },
			["Ujjz|nightslayer"] = { 3, 6, 57, 1413 },
			["Lunytoon|nightslayer"] = { 1, 4, -48, 160 },
			["Psilocybé|nightslayer"] = { 1, 4, -40, 160 },
			["Ariiana|nightslayer"] = { 2, 2, -6, 90 },
			["Morepower|nightslayer"] = { 2, 1, 15, 160 },
			["Möxie|dreamscythe"] = { 1, 2, -4, 1371 },
			["Yodead|nightslayer"] = { 2, 1, 9, 160 },
		},
		[3] = {
			["Blokezz|nightslayer"] = { 10, 1, 65, 548 },
			["Blueskies|dreamscythe"] = { 0, 11, -118, 520 },
			["Fishoilpill|nightslayer"] = { 11, 0, 50, 520 },
			["Mastèrmind|nightslayer"] = { 11, 0, 50, 574 },
		},
	},
}

