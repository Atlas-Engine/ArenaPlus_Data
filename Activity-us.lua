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
	built = 1797994803,
	builtText = "2026-12-22 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Blankisa|raden"] = { 8, 3, 61, 39 },
			["Nebuboom|nazgrim"] = { 8, 3, 38, 34 },
			["Mwgødx|raden"] = { 6, 3, -6, 60 },
			["Brètt|raden"] = { 0, 6, 0, 16 },
			["Blicko|pagle"] = { 1, 2, -32, 52 },
			["Hashie|pagle"] = { 1, 2, -22, 52 },
			["Strikebike|pagle"] = { 0, 3, 0, 5 },
			["Enhanstow|galakras"] = { 0, 1, -10, 8 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Blankisa|raden"] = { 8, 3, 61, 39 },
			["Nebuboom|nazgrim"] = { 8, 3, 38, 34 },
			["Mwgødx|raden"] = { 6, 3, -6, 60 },
			["Brètt|raden"] = { 0, 6, 0, 16 },
			["Blicko|pagle"] = { 1, 2, -32, 52 },
			["Hashie|pagle"] = { 1, 2, -22, 52 },
			["Strikebike|pagle"] = { 0, 3, 0, 5 },
			["Enhanstow|galakras"] = { 0, 1, -10, 8 },
			["Jaymayn|raden"] = { 0, 1, 0, 87 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Blankisa|raden"] = { 8, 3, 61, 39 },
			["Nebuboom|nazgrim"] = { 8, 3, 38, 34 },
			["Mwgødx|raden"] = { 6, 3, -6, 60 },
			["Brètt|raden"] = { 0, 6, 0, 16 },
			["Blicko|pagle"] = { 1, 2, -32, 52 },
			["Hashie|pagle"] = { 1, 2, -22, 52 },
			["Strikebike|pagle"] = { 0, 3, 0, 5 },
			["Enhanstow|galakras"] = { 0, 1, -10, 8 },
			["Jaymayn|raden"] = { 0, 1, 0, 87 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Blankisa|raden"] = { 8, 3, 61, 39 },
			["Nebuboom|nazgrim"] = { 8, 3, 38, 34 },
			["Mwgødx|raden"] = { 6, 3, -6, 60 },
			["Brètt|raden"] = { 0, 6, 0, 16 },
			["Blicko|pagle"] = { 1, 2, -32, 52 },
			["Hashie|pagle"] = { 1, 2, -22, 52 },
			["Strikebike|pagle"] = { 0, 3, 0, 5 },
			["Enhanstow|galakras"] = { 0, 1, -10, 8 },
			["Jaymayn|raden"] = { 0, 1, 0, 87 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 49, 44, 90, 34 },
			["Champmage|raden"] = { 22, 12, 12, 1197 },
			["Dat|raden"] = { 19, 14, 36, 1073 },
			["Äñtòñçhígûrh|raden"] = { 14, 13, -87, 1097 },
			["Virtuoso|raden"] = { 14, 13, -87, 1107 },
			["Atreyuz|galakras"] = { 11, 15, -81, 1156 },
			["Atiko|galakras"] = { 10, 11, -15, 1087 },
			["Feeldarkness|pagle"] = { 10, 11, 181, 1108 },
			["Piratepete|raden"] = { 11, 10, 219, 1246 },
			["Dankenbrew|lei-shen"] = { 11, 9, -36, 1153 },
			["Lavablob|pagle"] = { 7, 13, -29, 1328 },
			["Nazmirr|pagle"] = { 10, 10, 118, 1351 },
			["Tochinoshin|galakras"] = { 8, 10, 7, 1343 },
			["Blankisa|raden"] = { 9, 8, 18, 39 },
			["Kushgodx|raden"] = { 8, 8, -17, 1345 },
			["Saintjuan|raden"] = { 7, 9, -65, 1289 },
			["Bigassz|raden"] = { 10, 5, 105, 1210 },
			["Mwgødx|raden"] = { 9, 6, -26, 60 },
			["Zuragoo|pagle"] = { 5, 10, -69, 1085 },
			["Bichsluvsosa|pagle"] = { 8, 6, 61, 1246 },
			["Lukew|pagle"] = { 8, 6, 47, 1246 },
			["Icarryhim|galakras"] = { 9, 4, 46, 1314 },
			["Naïlo|galakras"] = { 9, 4, 214, 1246 },
			["Chickanuggs|pagle"] = { 5, 7, -25, 1370 },
			["Chotter|pagle"] = { 0, 12, -33, 1246 },
			["Fktry|raden"] = { 11, 1, 120, 1394 },
			["Getfukdlol|grobbulus"] = { 5, 7, 9, 1370 },
			["Iightz|raden"] = { 11, 1, 85, 1394 },
			["Butthuff|pagle"] = { 3, 7, -24, 1111 },
			["Juliuscaesar|pagle"] = { 4, 5, 15, 1066 },
			["Statticw|arugal-au"] = { 4, 5, 13, 1171 },
			["Washeduptko|raden"] = { 5, 4, -10, 1426 },
			["Carnilumen|pagle"] = { 4, 4, 22, 1246 },
			["Dankenshroom|lei-shen"] = { 3, 5, -9, 1344 },
			["Dèèdaniels|lei-shen"] = { 3, 5, 22, 1359 },
			["Fingérplay|galakras"] = { 3, 5, 8, 1315 },
			["Haileyy|raden"] = { 3, 5, 15, 1371 },
			["Lunchmeat|nazgrim"] = { 3, 5, -9, 1246 },
			["Maddlexie|pagle"] = { 2, 6, -21, 1288 },
			["Skantz|pagle"] = { 4, 4, 67, 1338 },
			["Fearntears|raden"] = { 4, 3, 6, 1288 },
			["Pisch|arugal-au"] = { 4, 3, 15, 1292 },
			["Totemzz|immerseus"] = { 0, 7, 0, 1108 },
			["Brètt|raden"] = { 0, 6, 0, 16 },
			["Soyinfelíz|raden"] = { 3, 3, -33, 1066 },
			["Angrycubanx|raden"] = { 5, 0, 114, 1074 },
			["Bigf|arugal-au"] = { 4, 1, 27, 1103 },
			["Djswaglordz|raden"] = { 5, 0, 112, 1128 },
			["Fctry|raden"] = { 3, 2, 26, 1340 },
			["Ihuntyourmum|arugal-au"] = { 3, 2, 21, 1308 },
			["Juicedaddy|pagle"] = { 4, 1, 36, 1153 },
			["Plum|raden"] = { 3, 2, 5, 1340 },
			["Bàng|galakras"] = { 0, 4, -52, 1416 },
			["Methie|pagle"] = { 1, 3, 8, 1426 },
			["Blicko|pagle"] = { 1, 2, -32, 52 },
			["Chumpele|raden"] = { 1, 2, -6, 1422 },
			["Hashie|pagle"] = { 1, 2, -22, 52 },
			["Hustlehard|pagle"] = { 1, 2, 11, 1414 },
			["Isabellee|raden"] = { 0, 3, -35, 1426 },
			["Mikaylaa|raden"] = { 2, 1, 7, 1290 },
			["Reflex|raden"] = { 2, 1, 24, 1291 },
			["Strikebike|pagle"] = { 0, 3, 0, 5 },
			["Annikà|nazgrim"] = { 2, 0, 18, 1108 },
			["Bluntsntits|pagle"] = { 0, 2, -29, 1223 },
			["Dominis|lei-shen"] = { 0, 2, -19, 1222 },
			["Dorsil|galakras"] = { 0, 2, -23, 1377 },
			["Fingerplay|raden"] = { 0, 2, -22, 1377 },
			["Hazí|pagle"] = { 2, 0, 30, 1108 },
			["Katárn|nazgrim"] = { 1, 1, 5, 1109 },
			["Mtnbrews|raden"] = { 2, 0, 20, 1146 },
			["Thaviks|raden"] = { 2, 0, 12, 1440 },
			["Warlockens|pagle"] = { 1, 1, 3, 1110 },
			["Xandxr|raden"] = { 1, 1, 20, 1426 },
			["Enhanstow|galakras"] = { 0, 1, -10, 8 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1246 },
			["Jaymayn|raden"] = { 0, 1, 0, 87 },
			["Møonxz|raden"] = { 1, 0, 6, 1066 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 1066 },
		},
	},
}

