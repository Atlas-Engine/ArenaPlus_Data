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
	built = 1798048791,
	builtText = "2026-12-23 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Piratepete|raden"] = { 3, 0, 63, 343 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 24, 20, -10, 534 },
			["Virtuoso|raden"] = { 17, 19, -73, 532 },
			["Nebuboom|nazgrim"] = { 9, 23, -26, 523 },
			["Pisch|arugal-au"] = { 7, 10, -32, 582 },
			["Reckology|raden"] = { 7, 10, -65, 497 },
			["Statticw|arugal-au"] = { 7, 7, 55, 534 },
			["Kazakuz|raden"] = { 8, 5, 76, 586 },
			["Reckington|raden"] = { 13, 0, 47, 648 },
			["ßlakee|pagle"] = { 8, 5, 167, 585 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 648 },
			["Angrycubanx|raden"] = { 11, 1, 246, 548 },
			["Nuzzles|raden"] = { 6, 6, 15, 670 },
			["Sadarade|raden"] = { 6, 6, 3, 669 },
			["Blankisa|raden"] = { 1, 9, -28, 523 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 635 },
			["Piratepete|raden"] = { 7, 2, 130, 343 },
			["Suxatheals|pagle"] = { 5, 4, 22, 523 },
			["Damacus|raden"] = { 4, 4, 4, 704 },
			["Doorsil|galakras"] = { 0, 8, -38, 582 },
			["Qrux|pagle"] = { 4, 4, 4, 703 },
			["Saintjuan|raden"] = { 3, 3, -2, 703 },
			["Carnilumen|pagle"] = { 0, 3, -15, 703 },
			["Nebupeach|nazgrim"] = { 0, 3, -39, 419 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 523 },
			["Isabellee|raden"] = { 0, 2, -12, 703 },
			["Laranja|raden"] = { 0, 2, -23, 523 },
			["Champmage|raden"] = { 0, 1, -7, 703 },
			["Møonxz|raden"] = { 1, 0, 17, 703 },
			["Mtnbrews|raden"] = { 0, 1, -6, 554 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 534 },
			["Virtuoso|raden"] = { 30, 32, -48, 532 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 523 },
			["Blankisa|raden"] = { 9, 12, 33, 523 },
			["Pisch|arugal-au"] = { 7, 10, -32, 582 },
			["Reckology|raden"] = { 7, 10, -65, 497 },
			["Champmage|raden"] = { 10, 6, 43, 703 },
			["Nattywarrior|raden"] = { 11, 3, 26, 853 },
			["Squeezyx|raden"] = { 11, 3, 259, 852 },
			["Statticw|arugal-au"] = { 7, 7, 55, 534 },
			["Kazakuz|raden"] = { 8, 5, 76, 586 },
			["Reckington|raden"] = { 13, 0, 47, 648 },
			["ßlakee|pagle"] = { 8, 5, 167, 585 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 648 },
			["Angrycubanx|raden"] = { 11, 1, 246, 548 },
			["Hifukface|raden"] = { 5, 7, -16, 800 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 419 },
			["Nuzzles|raden"] = { 6, 6, 15, 670 },
			["Sadarade|raden"] = { 6, 6, 3, 669 },
			["Atreyuz|galakras"] = { 8, 3, 72, 738 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 736 },
			["Apechamp|raden"] = { 5, 5, 1, 801 },
			["Fctry|raden"] = { 5, 5, -18, 800 },
			["Saintjuan|raden"] = { 7, 3, 24, 703 },
			["Washeduptko|raden"] = { 5, 5, 17, 799 },
			["Mwgødx|raden"] = { 6, 3, -6, 960 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 635 },
			["Piratepete|raden"] = { 7, 2, 130, 343 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 883 },
			["Suxatheals|pagle"] = { 5, 4, 22, 523 },
			["Damacus|raden"] = { 4, 4, 4, 704 },
			["Doorsil|galakras"] = { 0, 8, -38, 582 },
			["Enhanstow|galakras"] = { 3, 5, 46, 820 },
			["Gúrú|pagle"] = { 3, 5, -17, 805 },
			["Qrux|pagle"] = { 4, 4, 4, 703 },
			["Trojanbubble|raden"] = { 3, 5, -24, 806 },
			["Daburghcuz|pagle"] = { 3, 4, -4, 818 },
			["Brètt|raden"] = { 0, 6, 0, 916 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 854 },
			["Naïlo|galakras"] = { 2, 4, 43, 798 },
			["Fktry|raden"] = { 1, 4, -21, 742 },
			["Slumpfoo|raden"] = { 1, 4, -25, 741 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 904 },
			["Fingrplay|raden"] = { 3, 1, 41, 897 },
			["Blicko|pagle"] = { 1, 2, -32, 952 },
			["Carnilumen|pagle"] = { 0, 3, -15, 703 },
			["Hashie|pagle"] = { 1, 2, -22, 952 },
			["Savvy|immerseus"] = { 0, 3, -5, 821 },
			["Strikebike|pagle"] = { 0, 3, 0, 905 },
			["Aisten|galakras"] = { 0, 2, -19, 767 },
			["Blankis|raden"] = { 0, 2, -13, 844 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 766 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 523 },
			["Innoofirgize|raden"] = { 0, 2, -31, 896 },
			["Isabellee|raden"] = { 0, 2, -12, 703 },
			["Laranja|raden"] = { 0, 2, -23, 523 },
			["Magdalenia|pagle"] = { 0, 2, -12, 843 },
			["Deathmoves|galakras"] = { 0, 1, 0, 904 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 913 },
			["Jaymayn|raden"] = { 0, 1, 0, 986 },
			["Mekimeij|raden"] = { 1, 0, 8, 769 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 892 },
			["Møonxz|raden"] = { 1, 0, 17, 703 },
			["Mtnbrews|raden"] = { 0, 1, -6, 554 },
			["Rastafrost|galakras"] = { 0, 1, -5, 889 },
		},
	},
}

