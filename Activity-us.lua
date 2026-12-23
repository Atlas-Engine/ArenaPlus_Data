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
	built = 1798066787,
	builtText = "2026-12-23 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebupeach|nazgrim"] = { 0, 3, -39, 719 },
			["Piratepete|raden"] = { 3, 0, 63, 643 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 834 },
			["Virtuoso|raden"] = { 30, 32, -48, 832 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 823 },
			["Blankisa|raden"] = { 9, 12, 33, 823 },
			["Pisch|arugal-au"] = { 7, 10, -32, 881 },
			["Reckology|raden"] = { 7, 10, -65, 797 },
			["Champmage|raden"] = { 10, 6, 43, 1003 },
			["Nattywarrior|raden"] = { 11, 3, 26, 1153 },
			["Squeezyx|raden"] = { 11, 3, 259, 1152 },
			["Statticw|arugal-au"] = { 7, 7, 55, 834 },
			["Kazakuz|raden"] = { 8, 5, 76, 885 },
			["Reckington|raden"] = { 13, 0, 47, 947 },
			["ßlakee|pagle"] = { 8, 5, 167, 884 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 948 },
			["Angrycubanx|raden"] = { 11, 1, 246, 848 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 719 },
			["Nuzzles|raden"] = { 6, 6, 15, 970 },
			["Sadarade|raden"] = { 6, 6, 3, 969 },
			["Atreyuz|galakras"] = { 8, 3, 72, 1038 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 1036 },
			["Apechamp|raden"] = { 5, 5, 1, 1100 },
			["Fctry|raden"] = { 5, 5, -18, 1100 },
			["Saintjuan|raden"] = { 7, 3, 24, 1003 },
			["Washeduptko|raden"] = { 5, 5, 17, 1099 },
			["Mwgødx|raden"] = { 6, 3, -6, 1260 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 935 },
			["Piratepete|raden"] = { 7, 2, 130, 643 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 1183 },
			["Suxatheals|pagle"] = { 5, 4, 22, 823 },
			["Damacus|raden"] = { 4, 4, 4, 1004 },
			["Doorsil|galakras"] = { 0, 8, -38, 882 },
			["Enhanstow|galakras"] = { 3, 5, 46, 1120 },
			["Gúrú|pagle"] = { 3, 5, -17, 1105 },
			["Qrux|pagle"] = { 4, 4, 4, 1003 },
			["Trojanbubble|raden"] = { 3, 5, -24, 1106 },
			["Daburghcuz|pagle"] = { 3, 4, -4, 1118 },
			["Brètt|raden"] = { 0, 6, 0, 1216 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 1154 },
			["Naïlo|galakras"] = { 2, 4, 43, 1098 },
			["Fktry|raden"] = { 1, 4, -21, 1042 },
			["Slumpfoo|raden"] = { 1, 4, -25, 1041 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 1204 },
			["Fingrplay|raden"] = { 3, 1, 41, 1197 },
			["Blicko|pagle"] = { 1, 2, -32, 1252 },
			["Carnilumen|pagle"] = { 0, 3, -15, 1003 },
			["Hashie|pagle"] = { 1, 2, -22, 1252 },
			["Savvy|immerseus"] = { 0, 3, -5, 1121 },
			["Strikebike|pagle"] = { 0, 3, 0, 1205 },
			["Aisten|galakras"] = { 0, 2, -19, 1067 },
			["Blankis|raden"] = { 0, 2, -13, 1144 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 1066 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 823 },
			["Innoofirgize|raden"] = { 0, 2, -31, 1196 },
			["Isabellee|raden"] = { 0, 2, -12, 1003 },
			["Laranja|raden"] = { 0, 2, -23, 823 },
			["Magdalenia|pagle"] = { 0, 2, -12, 1143 },
			["Deathmoves|galakras"] = { 0, 1, 0, 1204 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 1213 },
			["Jaymayn|raden"] = { 0, 1, 0, 1286 },
			["Mekimeij|raden"] = { 1, 0, 8, 1069 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 1192 },
			["Møonxz|raden"] = { 1, 0, 17, 1003 },
			["Mtnbrews|raden"] = { 0, 1, -6, 854 },
			["Rastafrost|galakras"] = { 0, 1, -5, 1189 },
		},
	},
}

