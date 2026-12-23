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
	built = 1797987597,
	builtText = "2026-12-22 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 41, 41, 52, 946 },
			["Champmage|raden"] = { 22, 12, 12, 1077 },
			["Dat|raden"] = { 19, 14, 36, 952 },
			["Blankisa|raden"] = { 12, 17, -64, 1295 },
			["Äñtòñçhígûrh|raden"] = { 14, 13, -87, 977 },
			["Virtuoso|raden"] = { 14, 13, -87, 987 },
			["Atreyuz|galakras"] = { 11, 15, -81, 1036 },
			["Huntardspec|raden"] = { 11, 14, 2, 1330 },
			["Atiko|galakras"] = { 10, 11, -15, 967 },
			["Feeldarkness|pagle"] = { 10, 11, 181, 988 },
			["Piratepete|raden"] = { 11, 10, 219, 1126 },
			["Dankenbrew|lei-shen"] = { 11, 9, -36, 1032 },
			["Lavablob|pagle"] = { 7, 13, -29, 1208 },
			["Nazmirr|pagle"] = { 10, 10, 118, 1231 },
			["Tochinoshin|galakras"] = { 8, 10, 7, 1223 },
			["Kushgodx|raden"] = { 8, 8, -17, 1224 },
			["Maddlexie|pagle"] = { 7, 9, -11, 1168 },
			["Saintjuan|raden"] = { 7, 9, -65, 1169 },
			["Bigassz|raden"] = { 10, 5, 105, 1090 },
			["Zuragoo|pagle"] = { 5, 10, -69, 965 },
			["Bichsluvsosa|pagle"] = { 8, 6, 61, 1126 },
			["Lukew|pagle"] = { 8, 6, 47, 1126 },
			["Icarryhim|galakras"] = { 9, 4, 46, 1194 },
			["Naïlo|galakras"] = { 9, 4, 214, 1126 },
			["Slumpbucks|raden"] = { 6, 7, -14, 1364 },
			["Chickanuggs|pagle"] = { 5, 7, -25, 1249 },
			["Chotter|pagle"] = { 0, 12, -33, 1126 },
			["Fktry|raden"] = { 11, 1, 120, 1274 },
			["Getfukdlol|grobbulus"] = { 5, 7, 9, 1250 },
			["Iightz|raden"] = { 11, 1, 85, 1274 },
			["Skantz|pagle"] = { 7, 4, 114, 1218 },
			["Butthuff|pagle"] = { 3, 7, -24, 990 },
			["Juliuscaesar|pagle"] = { 4, 5, 15, 946 },
			["Statticw|arugal-au"] = { 4, 5, 13, 1050 },
			["Washeduptko|raden"] = { 5, 4, -10, 1306 },
			["Carnilumen|pagle"] = { 4, 4, 22, 1126 },
			["Dankenshroom|lei-shen"] = { 3, 5, -9, 1224 },
			["Dèèdaniels|lei-shen"] = { 3, 5, 22, 1239 },
			["Fingérplay|galakras"] = { 3, 5, 8, 1195 },
			["Haileyy|raden"] = { 3, 5, 15, 1251 },
			["Lunchmeat|nazgrim"] = { 3, 5, -9, 1126 },
			["Fearntears|raden"] = { 4, 3, 6, 1168 },
			["Pisch|arugal-au"] = { 4, 3, 15, 1172 },
			["Totemzz|immerseus"] = { 0, 7, 0, 988 },
			["Mwgødx|raden"] = { 3, 3, -20, 1104 },
			["Soyinfelíz|raden"] = { 3, 3, -33, 946 },
			["Angrycubanx|raden"] = { 5, 0, 114, 954 },
			["Bigf|arugal-au"] = { 4, 1, 27, 983 },
			["Djswaglordz|raden"] = { 5, 0, 112, 1008 },
			["Fctry|raden"] = { 3, 2, 26, 1220 },
			["Ihuntyourmum|arugal-au"] = { 3, 2, 21, 1188 },
			["Juicedaddy|pagle"] = { 4, 1, 36, 1033 },
			["Nurfmedk|raden"] = { 4, 1, 7, 1419 },
			["Plum|raden"] = { 3, 2, 5, 1220 },
			["Reckology|raden"] = { 4, 1, 9, 1384 },
			["Bàng|galakras"] = { 0, 4, -52, 1296 },
			["Methie|pagle"] = { 1, 3, 8, 1306 },
			["Brètt|raden"] = { 0, 3, 0, 1438 },
			["Chumpele|raden"] = { 1, 2, -6, 1302 },
			["Hustlehard|pagle"] = { 1, 2, 11, 1294 },
			["Innoofirgize|raden"] = { 3, 0, 14, 1359 },
			["Isabellee|raden"] = { 0, 3, -35, 1306 },
			["Mikaylaa|raden"] = { 2, 1, 7, 1170 },
			["Reflex|raden"] = { 2, 1, 24, 1170 },
			["Annikà|nazgrim"] = { 2, 0, 18, 987 },
			["Bluntsntits|pagle"] = { 0, 2, -29, 1103 },
			["Dominis|lei-shen"] = { 0, 2, -19, 1102 },
			["Dorsil|galakras"] = { 0, 2, -23, 1257 },
			["Fingerplay|raden"] = { 0, 2, -22, 1257 },
			["Hazí|pagle"] = { 2, 0, 30, 988 },
			["Katárn|nazgrim"] = { 1, 1, 5, 989 },
			["Mtnbrews|raden"] = { 2, 0, 20, 1026 },
			["Thaviks|raden"] = { 2, 0, 12, 1320 },
			["Warlockens|pagle"] = { 1, 1, 3, 990 },
			["Xandxr|raden"] = { 1, 1, 20, 1306 },
			["Boltboy|raden"] = { 1, 0, 4, 1391 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1126 },
			["Møonxz|raden"] = { 1, 0, 6, 946 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 946 },
		},
	},
}

