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
	built = 1798059589,
	builtText = "2026-12-23 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 12, 10, -22, 714 },
			["Virtuoso|raden"] = { 12, 10, -22, 712 },
			["Nebuboom|nazgrim"] = { 5, 16, -46, 703 },
			["Reckology|raden"] = { 7, 10, -65, 677 },
			["Statticw|arugal-au"] = { 7, 7, 55, 714 },
			["Piratepete|raden"] = { 7, 2, 130, 523 },
			["Suxatheals|pagle"] = { 5, 4, 22, 703 },
			["Blankisa|raden"] = { 1, 7, -14, 703 },
			["Nebupeach|nazgrim"] = { 0, 3, -39, 599 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 703 },
			["Laranja|raden"] = { 0, 2, -23, 703 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 714 },
			["Virtuoso|raden"] = { 30, 32, -48, 712 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 703 },
			["Blankisa|raden"] = { 9, 12, 33, 703 },
			["Pisch|arugal-au"] = { 7, 10, -32, 762 },
			["Reckology|raden"] = { 7, 10, -65, 677 },
			["Champmage|raden"] = { 10, 6, 43, 883 },
			["Nattywarrior|raden"] = { 11, 3, 26, 1033 },
			["Squeezyx|raden"] = { 11, 3, 259, 1032 },
			["Statticw|arugal-au"] = { 7, 7, 55, 714 },
			["Kazakuz|raden"] = { 8, 5, 76, 766 },
			["Reckington|raden"] = { 13, 0, 47, 828 },
			["ßlakee|pagle"] = { 8, 5, 167, 765 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 828 },
			["Angrycubanx|raden"] = { 11, 1, 246, 728 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 599 },
			["Nuzzles|raden"] = { 6, 6, 15, 850 },
			["Sadarade|raden"] = { 6, 6, 3, 849 },
			["Atreyuz|galakras"] = { 8, 3, 72, 918 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 916 },
			["Apechamp|raden"] = { 5, 5, 1, 980 },
			["Fctry|raden"] = { 5, 5, -18, 980 },
			["Saintjuan|raden"] = { 7, 3, 24, 883 },
			["Washeduptko|raden"] = { 5, 5, 17, 979 },
			["Mwgødx|raden"] = { 6, 3, -6, 1140 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 815 },
			["Piratepete|raden"] = { 7, 2, 130, 523 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 1063 },
			["Suxatheals|pagle"] = { 5, 4, 22, 703 },
			["Damacus|raden"] = { 4, 4, 4, 884 },
			["Doorsil|galakras"] = { 0, 8, -38, 762 },
			["Enhanstow|galakras"] = { 3, 5, 46, 1000 },
			["Gúrú|pagle"] = { 3, 5, -17, 985 },
			["Qrux|pagle"] = { 4, 4, 4, 883 },
			["Trojanbubble|raden"] = { 3, 5, -24, 986 },
			["Daburghcuz|pagle"] = { 3, 4, -4, 998 },
			["Brètt|raden"] = { 0, 6, 0, 1096 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 1034 },
			["Naïlo|galakras"] = { 2, 4, 43, 978 },
			["Fktry|raden"] = { 1, 4, -21, 922 },
			["Slumpfoo|raden"] = { 1, 4, -25, 921 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 1084 },
			["Fingrplay|raden"] = { 3, 1, 41, 1077 },
			["Blicko|pagle"] = { 1, 2, -32, 1132 },
			["Carnilumen|pagle"] = { 0, 3, -15, 883 },
			["Hashie|pagle"] = { 1, 2, -22, 1132 },
			["Savvy|immerseus"] = { 0, 3, -5, 1001 },
			["Strikebike|pagle"] = { 0, 3, 0, 1085 },
			["Aisten|galakras"] = { 0, 2, -19, 947 },
			["Blankis|raden"] = { 0, 2, -13, 1024 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 946 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 703 },
			["Innoofirgize|raden"] = { 0, 2, -31, 1076 },
			["Isabellee|raden"] = { 0, 2, -12, 883 },
			["Laranja|raden"] = { 0, 2, -23, 703 },
			["Magdalenia|pagle"] = { 0, 2, -12, 1023 },
			["Deathmoves|galakras"] = { 0, 1, 0, 1084 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 1093 },
			["Jaymayn|raden"] = { 0, 1, 0, 1166 },
			["Mekimeij|raden"] = { 1, 0, 8, 949 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 1072 },
			["Møonxz|raden"] = { 1, 0, 17, 883 },
			["Mtnbrews|raden"] = { 0, 1, -6, 734 },
			["Rastafrost|galakras"] = { 0, 1, -5, 1069 },
		},
	},
}

