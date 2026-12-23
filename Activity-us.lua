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
	built = 1798052400,
	builtText = "2026-12-23 02:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 12, 10, -22, 594 },
			["Virtuoso|raden"] = { 12, 10, -22, 592 },
			["Nebuboom|nazgrim"] = { 5, 16, -46, 583 },
			["Reckology|raden"] = { 7, 10, -65, 557 },
			["Pisch|arugal-au"] = { 5, 9, -39, 642 },
			["Statticw|arugal-au"] = { 7, 7, 55, 594 },
			["Kazakuz|raden"] = { 8, 5, 76, 646 },
			["ßlakee|pagle"] = { 8, 5, 167, 645 },
			["Angrycubanx|raden"] = { 11, 1, 246, 608 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 696 },
			["Piratepete|raden"] = { 7, 2, 130, 403 },
			["Suxatheals|pagle"] = { 5, 4, 22, 583 },
			["Blankisa|raden"] = { 1, 7, -14, 583 },
			["Doorsil|galakras"] = { 0, 8, -38, 642 },
			["Reckington|raden"] = { 4, 0, 11, 708 },
			["Xntrixxz|arugal-au"] = { 4, 0, 14, 708 },
			["Nebupeach|nazgrim"] = { 0, 3, -39, 479 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 583 },
			["Laranja|raden"] = { 0, 2, -23, 583 },
			["Mtnbrews|raden"] = { 0, 1, -6, 614 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 594 },
			["Virtuoso|raden"] = { 30, 32, -48, 592 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 583 },
			["Blankisa|raden"] = { 9, 12, 33, 583 },
			["Pisch|arugal-au"] = { 7, 10, -32, 642 },
			["Reckology|raden"] = { 7, 10, -65, 557 },
			["Champmage|raden"] = { 10, 6, 43, 763 },
			["Nattywarrior|raden"] = { 11, 3, 26, 913 },
			["Squeezyx|raden"] = { 11, 3, 259, 912 },
			["Statticw|arugal-au"] = { 7, 7, 55, 594 },
			["Kazakuz|raden"] = { 8, 5, 76, 646 },
			["Reckington|raden"] = { 13, 0, 47, 708 },
			["ßlakee|pagle"] = { 8, 5, 167, 645 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 708 },
			["Angrycubanx|raden"] = { 11, 1, 246, 608 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 479 },
			["Nuzzles|raden"] = { 6, 6, 15, 730 },
			["Sadarade|raden"] = { 6, 6, 3, 730 },
			["Atreyuz|galakras"] = { 8, 3, 72, 798 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 796 },
			["Apechamp|raden"] = { 5, 5, 1, 861 },
			["Fctry|raden"] = { 5, 5, -18, 860 },
			["Saintjuan|raden"] = { 7, 3, 24, 763 },
			["Washeduptko|raden"] = { 5, 5, 17, 859 },
			["Mwgødx|raden"] = { 6, 3, -6, 1020 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 696 },
			["Piratepete|raden"] = { 7, 2, 130, 403 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 943 },
			["Suxatheals|pagle"] = { 5, 4, 22, 583 },
			["Damacus|raden"] = { 4, 4, 4, 764 },
			["Doorsil|galakras"] = { 0, 8, -38, 642 },
			["Enhanstow|galakras"] = { 3, 5, 46, 880 },
			["Gúrú|pagle"] = { 3, 5, -17, 865 },
			["Qrux|pagle"] = { 4, 4, 4, 763 },
			["Trojanbubble|raden"] = { 3, 5, -24, 866 },
			["Daburghcuz|pagle"] = { 3, 4, -4, 878 },
			["Brètt|raden"] = { 0, 6, 0, 976 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 914 },
			["Naïlo|galakras"] = { 2, 4, 43, 858 },
			["Fktry|raden"] = { 1, 4, -21, 803 },
			["Slumpfoo|raden"] = { 1, 4, -25, 801 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 964 },
			["Fingrplay|raden"] = { 3, 1, 41, 957 },
			["Blicko|pagle"] = { 1, 2, -32, 1012 },
			["Carnilumen|pagle"] = { 0, 3, -15, 763 },
			["Hashie|pagle"] = { 1, 2, -22, 1012 },
			["Savvy|immerseus"] = { 0, 3, -5, 881 },
			["Strikebike|pagle"] = { 0, 3, 0, 965 },
			["Aisten|galakras"] = { 0, 2, -19, 828 },
			["Blankis|raden"] = { 0, 2, -13, 905 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 826 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 583 },
			["Innoofirgize|raden"] = { 0, 2, -31, 956 },
			["Isabellee|raden"] = { 0, 2, -12, 763 },
			["Laranja|raden"] = { 0, 2, -23, 583 },
			["Magdalenia|pagle"] = { 0, 2, -12, 903 },
			["Deathmoves|galakras"] = { 0, 1, 0, 964 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 973 },
			["Jaymayn|raden"] = { 0, 1, 0, 1046 },
			["Mekimeij|raden"] = { 1, 0, 8, 829 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 952 },
			["Møonxz|raden"] = { 1, 0, 17, 763 },
			["Mtnbrews|raden"] = { 0, 1, -6, 614 },
			["Rastafrost|galakras"] = { 0, 1, -5, 949 },
		},
	},
}

