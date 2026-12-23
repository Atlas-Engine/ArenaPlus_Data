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
	built = 1798055988,
	builtText = "2026-12-23 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 12, 10, -22, 654 },
			["Virtuoso|raden"] = { 12, 10, -22, 652 },
			["Nebuboom|nazgrim"] = { 5, 16, -46, 643 },
			["Reckology|raden"] = { 7, 10, -65, 617 },
			["Pisch|arugal-au"] = { 5, 9, -39, 701 },
			["Statticw|arugal-au"] = { 7, 7, 55, 654 },
			["Kazakuz|raden"] = { 8, 5, 76, 706 },
			["ßlakee|pagle"] = { 8, 5, 167, 705 },
			["Angrycubanx|raden"] = { 11, 1, 246, 668 },
			["Piratepete|raden"] = { 7, 2, 130, 463 },
			["Suxatheals|pagle"] = { 5, 4, 22, 643 },
			["Blankisa|raden"] = { 1, 7, -14, 643 },
			["Doorsil|galakras"] = { 0, 8, -38, 702 },
			["Nebupeach|nazgrim"] = { 0, 3, -39, 539 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 643 },
			["Laranja|raden"] = { 0, 2, -23, 643 },
			["Mtnbrews|raden"] = { 0, 1, -6, 674 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 654 },
			["Virtuoso|raden"] = { 30, 32, -48, 652 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 643 },
			["Blankisa|raden"] = { 9, 12, 33, 643 },
			["Pisch|arugal-au"] = { 7, 10, -32, 701 },
			["Reckology|raden"] = { 7, 10, -65, 617 },
			["Champmage|raden"] = { 10, 6, 43, 823 },
			["Nattywarrior|raden"] = { 11, 3, 26, 973 },
			["Squeezyx|raden"] = { 11, 3, 259, 972 },
			["Statticw|arugal-au"] = { 7, 7, 55, 654 },
			["Kazakuz|raden"] = { 8, 5, 76, 706 },
			["Reckington|raden"] = { 13, 0, 47, 768 },
			["ßlakee|pagle"] = { 8, 5, 167, 705 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 768 },
			["Angrycubanx|raden"] = { 11, 1, 246, 668 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 539 },
			["Nuzzles|raden"] = { 6, 6, 15, 790 },
			["Sadarade|raden"] = { 6, 6, 3, 789 },
			["Atreyuz|galakras"] = { 8, 3, 72, 858 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 856 },
			["Apechamp|raden"] = { 5, 5, 1, 920 },
			["Fctry|raden"] = { 5, 5, -18, 920 },
			["Saintjuan|raden"] = { 7, 3, 24, 823 },
			["Washeduptko|raden"] = { 5, 5, 17, 919 },
			["Mwgødx|raden"] = { 6, 3, -6, 1080 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 755 },
			["Piratepete|raden"] = { 7, 2, 130, 463 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 1003 },
			["Suxatheals|pagle"] = { 5, 4, 22, 643 },
			["Damacus|raden"] = { 4, 4, 4, 824 },
			["Doorsil|galakras"] = { 0, 8, -38, 702 },
			["Enhanstow|galakras"] = { 3, 5, 46, 940 },
			["Gúrú|pagle"] = { 3, 5, -17, 925 },
			["Qrux|pagle"] = { 4, 4, 4, 823 },
			["Trojanbubble|raden"] = { 3, 5, -24, 926 },
			["Daburghcuz|pagle"] = { 3, 4, -4, 938 },
			["Brètt|raden"] = { 0, 6, 0, 1036 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 974 },
			["Naïlo|galakras"] = { 2, 4, 43, 918 },
			["Fktry|raden"] = { 1, 4, -21, 862 },
			["Slumpfoo|raden"] = { 1, 4, -25, 861 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 1024 },
			["Fingrplay|raden"] = { 3, 1, 41, 1017 },
			["Blicko|pagle"] = { 1, 2, -32, 1072 },
			["Carnilumen|pagle"] = { 0, 3, -15, 823 },
			["Hashie|pagle"] = { 1, 2, -22, 1072 },
			["Savvy|immerseus"] = { 0, 3, -5, 941 },
			["Strikebike|pagle"] = { 0, 3, 0, 1025 },
			["Aisten|galakras"] = { 0, 2, -19, 887 },
			["Blankis|raden"] = { 0, 2, -13, 964 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 886 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 643 },
			["Innoofirgize|raden"] = { 0, 2, -31, 1016 },
			["Isabellee|raden"] = { 0, 2, -12, 823 },
			["Laranja|raden"] = { 0, 2, -23, 643 },
			["Magdalenia|pagle"] = { 0, 2, -12, 963 },
			["Deathmoves|galakras"] = { 0, 1, 0, 1024 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 1033 },
			["Jaymayn|raden"] = { 0, 1, 0, 1106 },
			["Mekimeij|raden"] = { 1, 0, 8, 889 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 1012 },
			["Møonxz|raden"] = { 1, 0, 17, 823 },
			["Mtnbrews|raden"] = { 0, 1, -6, 674 },
			["Rastafrost|galakras"] = { 0, 1, -5, 1009 },
		},
	},
}

