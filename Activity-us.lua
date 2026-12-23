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
	built = 1797991198,
	builtText = "2026-12-22 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Jaymayn|raden"] = { 0, 1, 0, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jaymayn|raden"] = { 0, 1, 0, 26 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jaymayn|raden"] = { 0, 1, 0, 26 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jaymayn|raden"] = { 0, 1, 0, 26 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 41, 41, 52, 1006 },
			["Champmage|raden"] = { 22, 12, 12, 1137 },
			["Dat|raden"] = { 19, 14, 36, 1012 },
			["Blankisa|raden"] = { 12, 17, -64, 1355 },
			["Äñtòñçhígûrh|raden"] = { 14, 13, -87, 1037 },
			["Virtuoso|raden"] = { 14, 13, -87, 1047 },
			["Atreyuz|galakras"] = { 11, 15, -81, 1096 },
			["Huntardspec|raden"] = { 11, 14, 2, 1390 },
			["Atiko|galakras"] = { 10, 11, -15, 1027 },
			["Feeldarkness|pagle"] = { 10, 11, 181, 1048 },
			["Piratepete|raden"] = { 11, 10, 219, 1186 },
			["Dankenbrew|lei-shen"] = { 11, 9, -36, 1092 },
			["Lavablob|pagle"] = { 7, 13, -29, 1268 },
			["Nazmirr|pagle"] = { 10, 10, 118, 1291 },
			["Tochinoshin|galakras"] = { 8, 10, 7, 1283 },
			["Kushgodx|raden"] = { 8, 8, -17, 1284 },
			["Saintjuan|raden"] = { 7, 9, -65, 1229 },
			["Bigassz|raden"] = { 10, 5, 105, 1150 },
			["Zuragoo|pagle"] = { 5, 10, -69, 1025 },
			["Bichsluvsosa|pagle"] = { 8, 6, 61, 1186 },
			["Lukew|pagle"] = { 8, 6, 47, 1186 },
			["Icarryhim|galakras"] = { 9, 4, 46, 1254 },
			["Naïlo|galakras"] = { 9, 4, 214, 1186 },
			["Slumpbucks|raden"] = { 6, 7, -14, 1424 },
			["Chickanuggs|pagle"] = { 5, 7, -25, 1310 },
			["Chotter|pagle"] = { 0, 12, -33, 1186 },
			["Fktry|raden"] = { 11, 1, 120, 1334 },
			["Getfukdlol|grobbulus"] = { 5, 7, 9, 1310 },
			["Iightz|raden"] = { 11, 1, 85, 1334 },
			["Skantz|pagle"] = { 7, 4, 114, 1278 },
			["Butthuff|pagle"] = { 3, 7, -24, 1050 },
			["Juliuscaesar|pagle"] = { 4, 5, 15, 1006 },
			["Statticw|arugal-au"] = { 4, 5, 13, 1110 },
			["Washeduptko|raden"] = { 5, 4, -10, 1366 },
			["Carnilumen|pagle"] = { 4, 4, 22, 1186 },
			["Dankenshroom|lei-shen"] = { 3, 5, -9, 1284 },
			["Dèèdaniels|lei-shen"] = { 3, 5, 22, 1299 },
			["Fingérplay|galakras"] = { 3, 5, 8, 1255 },
			["Haileyy|raden"] = { 3, 5, 15, 1311 },
			["Lunchmeat|nazgrim"] = { 3, 5, -9, 1186 },
			["Maddlexie|pagle"] = { 2, 6, -21, 1228 },
			["Fearntears|raden"] = { 4, 3, 6, 1228 },
			["Pisch|arugal-au"] = { 4, 3, 15, 1232 },
			["Totemzz|immerseus"] = { 0, 7, 0, 1048 },
			["Mwgødx|raden"] = { 3, 3, -20, 1164 },
			["Soyinfelíz|raden"] = { 3, 3, -33, 1006 },
			["Angrycubanx|raden"] = { 5, 0, 114, 1014 },
			["Bigf|arugal-au"] = { 4, 1, 27, 1043 },
			["Djswaglordz|raden"] = { 5, 0, 112, 1068 },
			["Fctry|raden"] = { 3, 2, 26, 1280 },
			["Ihuntyourmum|arugal-au"] = { 3, 2, 21, 1248 },
			["Juicedaddy|pagle"] = { 4, 1, 36, 1093 },
			["Plum|raden"] = { 3, 2, 5, 1280 },
			["Bàng|galakras"] = { 0, 4, -52, 1356 },
			["Methie|pagle"] = { 1, 3, 8, 1366 },
			["Chumpele|raden"] = { 1, 2, -6, 1362 },
			["Hustlehard|pagle"] = { 1, 2, 11, 1354 },
			["Innoofirgize|raden"] = { 3, 0, 14, 1419 },
			["Isabellee|raden"] = { 0, 3, -35, 1366 },
			["Mikaylaa|raden"] = { 2, 1, 7, 1230 },
			["Reflex|raden"] = { 2, 1, 24, 1230 },
			["Annikà|nazgrim"] = { 2, 0, 18, 1047 },
			["Bluntsntits|pagle"] = { 0, 2, -29, 1163 },
			["Dominis|lei-shen"] = { 0, 2, -19, 1162 },
			["Dorsil|galakras"] = { 0, 2, -23, 1317 },
			["Fingerplay|raden"] = { 0, 2, -22, 1317 },
			["Hazí|pagle"] = { 2, 0, 30, 1048 },
			["Katárn|nazgrim"] = { 1, 1, 5, 1049 },
			["Mtnbrews|raden"] = { 2, 0, 20, 1086 },
			["Thaviks|raden"] = { 2, 0, 12, 1380 },
			["Warlockens|pagle"] = { 1, 1, 3, 1050 },
			["Xandxr|raden"] = { 1, 1, 20, 1366 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1186 },
			["Jaymayn|raden"] = { 0, 1, 0, 26 },
			["Møonxz|raden"] = { 1, 0, 6, 1006 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 1006 },
		},
	},
}

