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
	built = 1798063187,
	builtText = "2026-12-23 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebupeach|nazgrim"] = { 0, 3, -39, 659 },
			["Piratepete|raden"] = { 3, 0, 63, 583 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 774 },
			["Virtuoso|raden"] = { 30, 32, -48, 772 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 763 },
			["Blankisa|raden"] = { 9, 12, 33, 763 },
			["Pisch|arugal-au"] = { 7, 10, -32, 821 },
			["Reckology|raden"] = { 7, 10, -65, 737 },
			["Champmage|raden"] = { 10, 6, 43, 943 },
			["Nattywarrior|raden"] = { 11, 3, 26, 1093 },
			["Squeezyx|raden"] = { 11, 3, 259, 1092 },
			["Statticw|arugal-au"] = { 7, 7, 55, 774 },
			["Kazakuz|raden"] = { 8, 5, 76, 825 },
			["Reckington|raden"] = { 13, 0, 47, 887 },
			["ßlakee|pagle"] = { 8, 5, 167, 824 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 888 },
			["Angrycubanx|raden"] = { 11, 1, 246, 788 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 659 },
			["Nuzzles|raden"] = { 6, 6, 15, 910 },
			["Sadarade|raden"] = { 6, 6, 3, 909 },
			["Atreyuz|galakras"] = { 8, 3, 72, 978 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 976 },
			["Apechamp|raden"] = { 5, 5, 1, 1040 },
			["Fctry|raden"] = { 5, 5, -18, 1040 },
			["Saintjuan|raden"] = { 7, 3, 24, 943 },
			["Washeduptko|raden"] = { 5, 5, 17, 1039 },
			["Mwgødx|raden"] = { 6, 3, -6, 1200 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 875 },
			["Piratepete|raden"] = { 7, 2, 130, 583 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 1123 },
			["Suxatheals|pagle"] = { 5, 4, 22, 763 },
			["Damacus|raden"] = { 4, 4, 4, 944 },
			["Doorsil|galakras"] = { 0, 8, -38, 822 },
			["Enhanstow|galakras"] = { 3, 5, 46, 1060 },
			["Gúrú|pagle"] = { 3, 5, -17, 1045 },
			["Qrux|pagle"] = { 4, 4, 4, 943 },
			["Trojanbubble|raden"] = { 3, 5, -24, 1046 },
			["Daburghcuz|pagle"] = { 3, 4, -4, 1058 },
			["Brètt|raden"] = { 0, 6, 0, 1156 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 1094 },
			["Naïlo|galakras"] = { 2, 4, 43, 1038 },
			["Fktry|raden"] = { 1, 4, -21, 982 },
			["Slumpfoo|raden"] = { 1, 4, -25, 981 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 1144 },
			["Fingrplay|raden"] = { 3, 1, 41, 1137 },
			["Blicko|pagle"] = { 1, 2, -32, 1192 },
			["Carnilumen|pagle"] = { 0, 3, -15, 943 },
			["Hashie|pagle"] = { 1, 2, -22, 1192 },
			["Savvy|immerseus"] = { 0, 3, -5, 1061 },
			["Strikebike|pagle"] = { 0, 3, 0, 1145 },
			["Aisten|galakras"] = { 0, 2, -19, 1007 },
			["Blankis|raden"] = { 0, 2, -13, 1084 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 1006 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 763 },
			["Innoofirgize|raden"] = { 0, 2, -31, 1136 },
			["Isabellee|raden"] = { 0, 2, -12, 943 },
			["Laranja|raden"] = { 0, 2, -23, 763 },
			["Magdalenia|pagle"] = { 0, 2, -12, 1083 },
			["Deathmoves|galakras"] = { 0, 1, 0, 1144 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 1153 },
			["Jaymayn|raden"] = { 0, 1, 0, 1226 },
			["Mekimeij|raden"] = { 1, 0, 8, 1009 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 1132 },
			["Møonxz|raden"] = { 1, 0, 17, 943 },
			["Mtnbrews|raden"] = { 0, 1, -6, 794 },
			["Rastafrost|galakras"] = { 0, 1, -5, 1129 },
		},
	},
}

