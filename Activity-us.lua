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

ns.ACTIVITY_BY_REGION["us"] = {
	built = 1798045186,
	builtText = "2026-12-23 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nebupeach|nazgrim"] = { 0, 3, -39, 359 },
			["Piratepete|raden"] = { 3, 0, 63, 283 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 24, 20, -10, 474 },
			["Virtuoso|raden"] = { 17, 19, -73, 472 },
			["Nebuboom|nazgrim"] = { 9, 23, -26, 463 },
			["Pisch|arugal-au"] = { 7, 10, -32, 521 },
			["Reckology|raden"] = { 7, 10, -65, 437 },
			["Champmage|raden"] = { 10, 6, 43, 643 },
			["Statticw|arugal-au"] = { 7, 7, 55, 474 },
			["Kazakuz|raden"] = { 8, 5, 76, 525 },
			["Reckington|raden"] = { 13, 0, 47, 587 },
			["ßlakee|pagle"] = { 8, 5, 167, 524 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 588 },
			["Angrycubanx|raden"] = { 11, 1, 246, 488 },
			["Nuzzles|raden"] = { 6, 6, 15, 610 },
			["Sadarade|raden"] = { 6, 6, 3, 609 },
			["Atreyuz|galakras"] = { 8, 3, 72, 678 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 676 },
			["Blankisa|raden"] = { 1, 9, -28, 463 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 575 },
			["Piratepete|raden"] = { 7, 2, 130, 283 },
			["Suxatheals|pagle"] = { 5, 4, 22, 463 },
			["Damacus|raden"] = { 4, 4, 4, 644 },
			["Doorsil|galakras"] = { 0, 8, -38, 522 },
			["Qrux|pagle"] = { 4, 4, 4, 643 },
			["Saintjuan|raden"] = { 3, 3, -2, 643 },
			["Fktry|raden"] = { 1, 4, -21, 682 },
			["Slumpfoo|raden"] = { 1, 4, -25, 681 },
			["Carnilumen|pagle"] = { 0, 3, -15, 643 },
			["Nebupeach|nazgrim"] = { 0, 3, -39, 359 },
			["Aisten|galakras"] = { 0, 2, -19, 707 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 706 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 463 },
			["Isabellee|raden"] = { 0, 2, -12, 643 },
			["Laranja|raden"] = { 0, 2, -23, 463 },
			["Mekimeij|raden"] = { 1, 0, 8, 709 },
			["Møonxz|raden"] = { 1, 0, 17, 643 },
			["Mtnbrews|raden"] = { 0, 1, -6, 494 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 474 },
			["Virtuoso|raden"] = { 30, 32, -48, 472 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 463 },
			["Blankisa|raden"] = { 9, 12, 33, 463 },
			["Pisch|arugal-au"] = { 7, 10, -32, 521 },
			["Reckology|raden"] = { 7, 10, -65, 437 },
			["Champmage|raden"] = { 10, 6, 43, 643 },
			["Nattywarrior|raden"] = { 11, 3, 26, 793 },
			["Squeezyx|raden"] = { 11, 3, 259, 792 },
			["Statticw|arugal-au"] = { 7, 7, 55, 474 },
			["Kazakuz|raden"] = { 8, 5, 76, 525 },
			["Reckington|raden"] = { 13, 0, 47, 587 },
			["ßlakee|pagle"] = { 8, 5, 167, 524 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 588 },
			["Angrycubanx|raden"] = { 11, 1, 246, 488 },
			["Hifukface|raden"] = { 5, 7, -16, 740 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 359 },
			["Nuzzles|raden"] = { 6, 6, 15, 610 },
			["Sadarade|raden"] = { 6, 6, 3, 609 },
			["Atreyuz|galakras"] = { 8, 3, 72, 678 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 676 },
			["Apechamp|raden"] = { 5, 5, 1, 740 },
			["Fctry|raden"] = { 5, 5, -18, 740 },
			["Saintjuan|raden"] = { 7, 3, 24, 643 },
			["Washeduptko|raden"] = { 5, 5, 17, 739 },
			["Mwgødx|raden"] = { 6, 3, -6, 900 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 575 },
			["Piratepete|raden"] = { 7, 2, 130, 283 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 823 },
			["Suxatheals|pagle"] = { 5, 4, 22, 463 },
			["Damacus|raden"] = { 4, 4, 4, 644 },
			["Doorsil|galakras"] = { 0, 8, -38, 522 },
			["Enhanstow|galakras"] = { 3, 5, 46, 760 },
			["Gúrú|pagle"] = { 3, 5, -17, 745 },
			["Qrux|pagle"] = { 4, 4, 4, 643 },
			["Trojanbubble|raden"] = { 3, 5, -24, 746 },
			["Daburghcuz|pagle"] = { 3, 4, -4, 758 },
			["Brètt|raden"] = { 0, 6, 0, 856 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 794 },
			["Naïlo|galakras"] = { 2, 4, 43, 738 },
			["Fktry|raden"] = { 1, 4, -21, 682 },
			["Slumpfoo|raden"] = { 1, 4, -25, 681 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 844 },
			["Fingrplay|raden"] = { 3, 1, 41, 837 },
			["Blicko|pagle"] = { 1, 2, -32, 892 },
			["Carnilumen|pagle"] = { 0, 3, -15, 643 },
			["Hashie|pagle"] = { 1, 2, -22, 892 },
			["Savvy|immerseus"] = { 0, 3, -5, 761 },
			["Strikebike|pagle"] = { 0, 3, 0, 845 },
			["Aisten|galakras"] = { 0, 2, -19, 707 },
			["Blankis|raden"] = { 0, 2, -13, 784 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 706 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 463 },
			["Innoofirgize|raden"] = { 0, 2, -31, 836 },
			["Isabellee|raden"] = { 0, 2, -12, 643 },
			["Laranja|raden"] = { 0, 2, -23, 463 },
			["Magdalenia|pagle"] = { 0, 2, -12, 783 },
			["Deathmoves|galakras"] = { 0, 1, 0, 844 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 853 },
			["Jaymayn|raden"] = { 0, 1, 0, 926 },
			["Mekimeij|raden"] = { 1, 0, 8, 709 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 832 },
			["Møonxz|raden"] = { 1, 0, 17, 643 },
			["Mtnbrews|raden"] = { 0, 1, -6, 494 },
			["Rastafrost|galakras"] = { 0, 1, -5, 829 },
		},
	},
}

