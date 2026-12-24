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
	built = 1798073988,
	builtText = "2026-12-23 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Daburghcuz|pagle"] = { 0, 3, -22, 2 },
			["Killstrike|immerseus"] = { 0, 3, -15, 2 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Daburghcuz|pagle"] = { 0, 3, -22, 2 },
			["Killstrike|immerseus"] = { 0, 3, -15, 2 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Daburghcuz|pagle"] = { 0, 3, -22, 2 },
			["Killstrike|immerseus"] = { 0, 3, -15, 2 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Daburghcuz|pagle"] = { 0, 3, -22, 2 },
			["Killstrike|immerseus"] = { 0, 3, -15, 2 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 954 },
			["Virtuoso|raden"] = { 30, 32, -48, 952 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 943 },
			["Blankisa|raden"] = { 9, 12, 33, 943 },
			["Pisch|arugal-au"] = { 7, 10, -32, 1001 },
			["Reckology|raden"] = { 7, 10, -65, 917 },
			["Champmage|raden"] = { 10, 6, 43, 1123 },
			["Nattywarrior|raden"] = { 11, 3, 26, 1273 },
			["Squeezyx|raden"] = { 11, 3, 259, 1272 },
			["Statticw|arugal-au"] = { 7, 7, 55, 954 },
			["Kazakuz|raden"] = { 8, 5, 76, 1006 },
			["Reckington|raden"] = { 13, 0, 47, 1068 },
			["ßlakee|pagle"] = { 8, 5, 167, 1005 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 1068 },
			["Angrycubanx|raden"] = { 11, 1, 246, 968 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 839 },
			["Nuzzles|raden"] = { 6, 6, 15, 1090 },
			["Sadarade|raden"] = { 6, 6, 3, 1089 },
			["Atreyuz|galakras"] = { 8, 3, 72, 1158 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 1156 },
			["Apechamp|raden"] = { 5, 5, 1, 1220 },
			["Daburghcuz|pagle"] = { 3, 7, -26, 2 },
			["Fctry|raden"] = { 5, 5, -18, 1220 },
			["Saintjuan|raden"] = { 7, 3, 24, 1123 },
			["Washeduptko|raden"] = { 5, 5, 17, 1219 },
			["Mwgødx|raden"] = { 6, 3, -6, 1380 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 1055 },
			["Piratepete|raden"] = { 7, 2, 130, 763 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 1303 },
			["Suxatheals|pagle"] = { 5, 4, 22, 943 },
			["Damacus|raden"] = { 4, 4, 4, 1124 },
			["Doorsil|galakras"] = { 0, 8, -38, 1002 },
			["Enhanstow|galakras"] = { 3, 5, 46, 1240 },
			["Gúrú|pagle"] = { 3, 5, -17, 1225 },
			["Qrux|pagle"] = { 4, 4, 4, 1123 },
			["Trojanbubble|raden"] = { 3, 5, -24, 1226 },
			["Brètt|raden"] = { 0, 6, 0, 1336 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 1274 },
			["Naïlo|galakras"] = { 2, 4, 43, 1218 },
			["Fktry|raden"] = { 1, 4, -21, 1162 },
			["Slumpfoo|raden"] = { 1, 4, -25, 1161 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 1324 },
			["Fingrplay|raden"] = { 3, 1, 41, 1317 },
			["Blicko|pagle"] = { 1, 2, -32, 1372 },
			["Carnilumen|pagle"] = { 0, 3, -15, 1123 },
			["Hashie|pagle"] = { 1, 2, -22, 1372 },
			["Killstrike|immerseus"] = { 0, 3, -15, 2 },
			["Savvy|immerseus"] = { 0, 3, -5, 1241 },
			["Strikebike|pagle"] = { 0, 3, 0, 1325 },
			["Aisten|galakras"] = { 0, 2, -19, 1187 },
			["Blankis|raden"] = { 0, 2, -13, 1264 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 1186 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 943 },
			["Innoofirgize|raden"] = { 0, 2, -31, 1316 },
			["Isabellee|raden"] = { 0, 2, -12, 1123 },
			["Laranja|raden"] = { 0, 2, -23, 943 },
			["Magdalenia|pagle"] = { 0, 2, -12, 1263 },
			["Deathmoves|galakras"] = { 0, 1, 0, 1324 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 1333 },
			["Jaymayn|raden"] = { 0, 1, 0, 1406 },
			["Mekimeij|raden"] = { 1, 0, 8, 1189 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 1312 },
			["Møonxz|raden"] = { 1, 0, 17, 1123 },
			["Mtnbrews|raden"] = { 0, 1, -6, 974 },
			["Rastafrost|galakras"] = { 0, 1, -5, 1309 },
		},
	},
}

