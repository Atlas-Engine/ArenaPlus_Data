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
	built = 1798077603,
	builtText = "2026-12-23 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Drogon|immerseus"] = { 0, 1, -4, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Daburghcuz|pagle"] = { 0, 3, -22, 63 },
			["Killstrike|immerseus"] = { 0, 3, -15, 63 },
			["Drogon|immerseus"] = { 0, 1, -4, 49 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Daburghcuz|pagle"] = { 0, 3, -22, 63 },
			["Killstrike|immerseus"] = { 0, 3, -15, 63 },
			["Drogon|immerseus"] = { 0, 1, -4, 49 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Daburghcuz|pagle"] = { 0, 3, -22, 63 },
			["Killstrike|immerseus"] = { 0, 3, -15, 63 },
			["Drogon|immerseus"] = { 0, 1, -4, 49 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 30, 32, -48, 1014 },
			["Virtuoso|raden"] = { 30, 32, -48, 1012 },
			["Nebuboom|nazgrim"] = { 17, 26, 12, 1003 },
			["Blankisa|raden"] = { 9, 12, 33, 1003 },
			["Pisch|arugal-au"] = { 7, 10, -32, 1062 },
			["Reckology|raden"] = { 7, 10, -65, 977 },
			["Champmage|raden"] = { 10, 6, 43, 1183 },
			["Nattywarrior|raden"] = { 11, 3, 26, 1333 },
			["Squeezyx|raden"] = { 11, 3, 259, 1332 },
			["Statticw|arugal-au"] = { 7, 7, 55, 1014 },
			["Kazakuz|raden"] = { 8, 5, 76, 1066 },
			["Reckington|raden"] = { 13, 0, 47, 1128 },
			["ßlakee|pagle"] = { 8, 5, 167, 1065 },
			["Xntrixxz|arugal-au"] = { 13, 0, 52, 1129 },
			["Angrycubanx|raden"] = { 11, 1, 246, 1028 },
			["Nebupeach|nazgrim"] = { 6, 6, -28, 899 },
			["Nuzzles|raden"] = { 6, 6, 15, 1150 },
			["Sadarade|raden"] = { 6, 6, 3, 1150 },
			["Atreyuz|galakras"] = { 8, 3, 72, 1218 },
			["Dankenbrew|lei-shen"] = { 8, 3, 60, 1216 },
			["Apechamp|raden"] = { 5, 5, 1, 1281 },
			["Daburghcuz|pagle"] = { 3, 7, -26, 63 },
			["Fctry|raden"] = { 5, 5, -18, 1280 },
			["Saintjuan|raden"] = { 7, 3, 24, 1183 },
			["Washeduptko|raden"] = { 5, 5, 17, 1279 },
			["Mwgødx|raden"] = { 6, 3, -6, 1440 },
			["Oddenuff|immerseus"] = { 5, 4, 47, 1116 },
			["Piratepete|raden"] = { 7, 2, 130, 823 },
			["Soyinfelíz|raden"] = { 6, 3, -23, 1363 },
			["Suxatheals|pagle"] = { 5, 4, 22, 1003 },
			["Damacus|raden"] = { 4, 4, 4, 1184 },
			["Doorsil|galakras"] = { 0, 8, -38, 1062 },
			["Enhanstow|galakras"] = { 3, 5, 46, 1300 },
			["Gúrú|pagle"] = { 3, 5, -17, 1285 },
			["Qrux|pagle"] = { 4, 4, 4, 1183 },
			["Trojanbubble|raden"] = { 3, 5, -24, 1286 },
			["Brètt|raden"] = { 0, 6, 0, 1396 },
			["Dankenshroom|lei-shen"] = { 2, 4, -3, 1334 },
			["Naïlo|galakras"] = { 2, 4, 43, 1278 },
			["Fktry|raden"] = { 1, 4, -21, 1223 },
			["Slumpfoo|raden"] = { 1, 4, -25, 1221 },
			["Dankendwarf|pagle"] = { 3, 1, 33, 1384 },
			["Fingrplay|raden"] = { 3, 1, 41, 1378 },
			["Blicko|pagle"] = { 1, 2, -32, 1432 },
			["Carnilumen|pagle"] = { 0, 3, -15, 1183 },
			["Hashie|pagle"] = { 1, 2, -22, 1432 },
			["Killstrike|immerseus"] = { 0, 3, -15, 63 },
			["Savvy|immerseus"] = { 0, 3, -5, 1301 },
			["Strikebike|pagle"] = { 0, 3, 0, 1385 },
			["Aisten|galakras"] = { 0, 2, -19, 1248 },
			["Blankis|raden"] = { 0, 2, -13, 1325 },
			["Dankenstein|lei-shen"] = { 0, 2, -15, 1246 },
			["Fatmanscoop|raden"] = { 0, 2, -22, 1003 },
			["Innoofirgize|raden"] = { 0, 2, -31, 1376 },
			["Isabellee|raden"] = { 0, 2, -12, 1183 },
			["Laranja|raden"] = { 0, 2, -23, 1003 },
			["Magdalenia|pagle"] = { 0, 2, -12, 1323 },
			["Deathmoves|galakras"] = { 0, 1, 0, 1385 },
			["Dotdotgoose|immerseus"] = { 0, 1, 0, 1394 },
			["Drogon|immerseus"] = { 0, 1, -4, 49 },
			["Mekimeij|raden"] = { 1, 0, 8, 1249 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 1372 },
			["Møonxz|raden"] = { 1, 0, 17, 1183 },
			["Mtnbrews|raden"] = { 0, 1, -6, 1035 },
			["Rastafrost|galakras"] = { 0, 1, -5, 1370 },
		},
	},
}

