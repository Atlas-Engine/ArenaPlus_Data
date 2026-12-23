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
	built = 1797983985,
	builtText = "2026-12-22 06:59 PM",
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
			["Nebuboom|nazgrim"] = { 41, 41, 52, 886 },
			["Champmage|raden"] = { 22, 12, 12, 1016 },
			["Dat|raden"] = { 19, 14, 36, 892 },
			["Blankisa|raden"] = { 12, 19, -72, 1235 },
			["Äñtòñçhígûrh|raden"] = { 14, 13, -87, 917 },
			["Virtuoso|raden"] = { 14, 13, -87, 927 },
			["Atreyuz|galakras"] = { 11, 15, -81, 976 },
			["Huntardspec|raden"] = { 11, 14, 2, 1270 },
			["Atiko|galakras"] = { 10, 11, -15, 906 },
			["Feeldarkness|pagle"] = { 10, 11, 181, 927 },
			["Piratepete|raden"] = { 11, 10, 219, 1066 },
			["Dankenbrew|lei-shen"] = { 11, 9, -36, 972 },
			["Lavablob|pagle"] = { 7, 13, -29, 1148 },
			["Nazmirr|pagle"] = { 10, 10, 118, 1171 },
			["Tochinoshin|galakras"] = { 8, 10, 7, 1163 },
			["Saintjuan|raden"] = { 8, 9, -58, 1109 },
			["Kushgodx|raden"] = { 8, 8, -17, 1164 },
			["Maddlexie|pagle"] = { 7, 9, -11, 1108 },
			["Bigassz|raden"] = { 10, 5, 105, 1029 },
			["Zuragoo|pagle"] = { 5, 10, -69, 905 },
			["Bichsluvsosa|pagle"] = { 8, 6, 61, 1066 },
			["Lukew|pagle"] = { 8, 6, 47, 1066 },
			["Icarryhim|galakras"] = { 9, 4, 46, 1134 },
			["Naïlo|galakras"] = { 9, 4, 214, 1066 },
			["Slumpbucks|raden"] = { 6, 7, -14, 1303 },
			["Chickanuggs|pagle"] = { 5, 7, -25, 1189 },
			["Chotter|pagle"] = { 0, 12, -33, 1066 },
			["Fktry|raden"] = { 11, 1, 120, 1214 },
			["Getfukdlol|grobbulus"] = { 5, 7, 9, 1190 },
			["Iightz|raden"] = { 11, 1, 85, 1214 },
			["Skantz|pagle"] = { 7, 4, 114, 1158 },
			["Butthuff|pagle"] = { 3, 7, -24, 930 },
			["Juliuscaesar|pagle"] = { 4, 5, 15, 886 },
			["Statticw|arugal-au"] = { 4, 5, 13, 990 },
			["Washeduptko|raden"] = { 5, 4, -10, 1246 },
			["Carnilumen|pagle"] = { 4, 4, 22, 1066 },
			["Dankenshroom|lei-shen"] = { 3, 5, -9, 1164 },
			["Dèèdaniels|lei-shen"] = { 3, 5, 22, 1179 },
			["Fingérplay|galakras"] = { 3, 5, 8, 1135 },
			["Haileyy|raden"] = { 3, 5, 15, 1191 },
			["Lunchmeat|nazgrim"] = { 3, 5, -9, 1066 },
			["Fearntears|raden"] = { 4, 3, 6, 1108 },
			["Pisch|arugal-au"] = { 4, 3, 15, 1112 },
			["Totemzz|immerseus"] = { 0, 7, 0, 927 },
			["Mwgødx|raden"] = { 3, 3, -20, 1044 },
			["Soyinfelíz|raden"] = { 3, 3, -33, 886 },
			["Angrycubanx|raden"] = { 5, 0, 114, 894 },
			["Bigf|arugal-au"] = { 4, 1, 27, 923 },
			["Djswaglordz|raden"] = { 5, 0, 112, 948 },
			["Fctry|raden"] = { 3, 2, 26, 1160 },
			["Ihuntyourmum|arugal-au"] = { 3, 2, 21, 1128 },
			["Juicedaddy|pagle"] = { 4, 1, 36, 972 },
			["Møonxz|raden"] = { 5, 0, 51, 886 },
			["Nurfmedk|raden"] = { 4, 1, 7, 1358 },
			["Plum|raden"] = { 3, 2, 5, 1159 },
			["Reckology|raden"] = { 4, 1, 9, 1324 },
			["Bàng|galakras"] = { 0, 4, -52, 1236 },
			["Methie|pagle"] = { 1, 3, 8, 1246 },
			["Brètt|raden"] = { 0, 3, 0, 1377 },
			["Chumpele|raden"] = { 1, 2, -6, 1241 },
			["Dominis|lei-shen"] = { 1, 2, -15, 1042 },
			["Hustlehard|pagle"] = { 1, 2, 11, 1233 },
			["Innoofirgize|raden"] = { 3, 0, 14, 1298 },
			["Isabellee|raden"] = { 0, 3, -35, 1246 },
			["Mikaylaa|raden"] = { 2, 1, 7, 1110 },
			["Reflex|raden"] = { 2, 1, 24, 1110 },
			["Annikà|nazgrim"] = { 2, 0, 18, 927 },
			["Bluntsntits|pagle"] = { 0, 2, -29, 1043 },
			["Dorsil|galakras"] = { 0, 2, -23, 1197 },
			["Fingerplay|raden"] = { 0, 2, -22, 1197 },
			["Hazí|pagle"] = { 2, 0, 30, 927 },
			["Katárn|nazgrim"] = { 1, 1, 5, 929 },
			["Mtnbrews|raden"] = { 2, 0, 20, 966 },
			["Thaviks|raden"] = { 2, 0, 12, 1259 },
			["Warlockens|pagle"] = { 1, 1, 3, 930 },
			["Xandxr|raden"] = { 1, 1, 20, 1246 },
			["Boltboy|raden"] = { 1, 0, 4, 1331 },
			["Eixilddam|pagle"] = { 1, 0, 7, 1429 },
			["Ginnette|raden"] = { 1, 0, 6, 1426 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1066 },
			["Ngmi|pagle"] = { 0, 1, -5, 1430 },
			["Protmain|raden"] = { 0, 1, -7, 1429 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 886 },
		},
	},
}

