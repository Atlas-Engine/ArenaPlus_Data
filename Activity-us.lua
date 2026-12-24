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
	built = 1798070390,
	builtText = "2026-12-23 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Piratepete|raden"] = { 3, 0, 63, 703 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 894 },
			["Virtuoso|raden"] = { 30, 32, -48, 892 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 883 },
			["Blankisa|raden"] = { 9, 12, 33, 883 },
			["Pisch|arugal-au"] = { 7, 10, -32, 942 },
			["Reckology|raden"] = { 7, 10, -65, 857 },
			["Champmage|raden"] = { 10, 6, 43, 1063 },
			["Nattywarrior|raden"] = { 11, 3, 26, 1213 },
			["Squeezyx|raden"] = { 11, 3, 259, 1212 },
			["Statticw|arugal-au"] = { 7, 7, 55, 894 },
			["Kazakuz|raden"] = { 8, 5, 76, 946 },
			["Reckington|raden"] = { 13, 0, 47, 1008 },
			["ßlakee|pagle"] = { 8, 5, 167, 945 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 1008 },
			["Angrycubanx|raden"] = { 11, 1, 246, 908 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 779 },
			["Nuzzles|raden"] = { 6, 6, 15, 1030 },
			["Sadarade|raden"] = { 6, 6, 3, 1029 },
			["Atreyuz|galakras"] = { 8, 3, 72, 1098 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 1096 },
			["Apechamp|raden"] = { 5, 5, 1, 1161 },
			["Fctry|raden"] = { 5, 5, -18, 1160 },
			["Saintjuan|raden"] = { 7, 3, 24, 1063 },
			["Washeduptko|raden"] = { 5, 5, 17, 1159 },
			["Mwgødx|raden"] = { 6, 3, -6, 1320 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 995 },
			["Piratepete|raden"] = { 7, 2, 130, 703 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 1243 },
			["Suxatheals|pagle"] = { 5, 4, 22, 883 },
			["Damacus|raden"] = { 4, 4, 4, 1064 },
			["Doorsil|galakras"] = { 0, 8, -38, 942 },
			["Enhanstow|galakras"] = { 3, 5, 46, 1180 },
			["Gúrú|pagle"] = { 3, 5, -17, 1165 },
			["Qrux|pagle"] = { 4, 4, 4, 1063 },
			["Trojanbubble|raden"] = { 3, 5, -24, 1166 },
			["Daburghcuz|pagle"] = { 3, 4, -4, 1178 },
			["Brètt|raden"] = { 0, 6, 0, 1276 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 1214 },
			["Naïlo|galakras"] = { 2, 4, 43, 1158 },
			["Fktry|raden"] = { 1, 4, -21, 1102 },
			["Slumpfoo|raden"] = { 1, 4, -25, 1101 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 1264 },
			["Fingrplay|raden"] = { 3, 1, 41, 1257 },
			["Blicko|pagle"] = { 1, 2, -32, 1312 },
			["Carnilumen|pagle"] = { 0, 3, -15, 1063 },
			["Hashie|pagle"] = { 1, 2, -22, 1312 },
			["Savvy|immerseus"] = { 0, 3, -5, 1181 },
			["Strikebike|pagle"] = { 0, 3, 0, 1265 },
			["Aisten|galakras"] = { 0, 2, -19, 1127 },
			["Blankis|raden"] = { 0, 2, -13, 1204 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 1126 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 883 },
			["Innoofirgize|raden"] = { 0, 2, -31, 1256 },
			["Isabellee|raden"] = { 0, 2, -12, 1063 },
			["Laranja|raden"] = { 0, 2, -23, 883 },
			["Magdalenia|pagle"] = { 0, 2, -12, 1203 },
			["Deathmoves|galakras"] = { 0, 1, 0, 1264 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 1273 },
			["Jaymayn|raden"] = { 0, 1, 0, 1346 },
			["Mekimeij|raden"] = { 1, 0, 8, 1129 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 1252 },
			["Møonxz|raden"] = { 1, 0, 17, 1063 },
			["Mtnbrews|raden"] = { 0, 1, -6, 914 },
			["Rastafrost|galakras"] = { 0, 1, -5, 1249 },
		},
	},
}

