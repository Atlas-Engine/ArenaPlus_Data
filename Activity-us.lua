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
	built = 1797980387,
	builtText = "2026-12-22 05:59 PM",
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
			["Nebuboom|nazgrim"] = { 41, 41, 52, 826 },
			["Champmage|raden"] = { 22, 12, 12, 956 },
			["Dat|raden"] = { 19, 14, 36, 832 },
			["Blankisa|raden"] = { 12, 19, -72, 1175 },
			["Äñtòñçhígûrh|raden"] = { 14, 13, -87, 857 },
			["Virtuoso|raden"] = { 14, 13, -87, 867 },
			["Atreyuz|galakras"] = { 11, 15, -81, 916 },
			["Huntardspec|raden"] = { 11, 14, 2, 1210 },
			["Atiko|galakras"] = { 10, 11, -15, 846 },
			["Feeldarkness|pagle"] = { 10, 11, 181, 867 },
			["Piratepete|raden"] = { 11, 10, 219, 1006 },
			["Dankenbrew|lei-shen"] = { 11, 9, -36, 912 },
			["Lavablob|pagle"] = { 7, 13, -29, 1088 },
			["Nazmirr|pagle"] = { 10, 10, 118, 1111 },
			["Tochinoshin|galakras"] = { 8, 10, 7, 1103 },
			["Saintjuan|raden"] = { 8, 9, -58, 1049 },
			["Kushgodx|raden"] = { 8, 8, -17, 1104 },
			["Maddlexie|pagle"] = { 7, 9, -11, 1048 },
			["Bigassz|raden"] = { 10, 5, 105, 969 },
			["Zuragoo|pagle"] = { 5, 10, -69, 845 },
			["Bichsluvsosa|pagle"] = { 8, 6, 61, 1006 },
			["Lukew|pagle"] = { 8, 6, 47, 1006 },
			["Icarryhim|galakras"] = { 9, 4, 46, 1074 },
			["Naïlo|galakras"] = { 9, 4, 214, 1006 },
			["Slumpbucks|raden"] = { 6, 7, -14, 1243 },
			["Chickanuggs|pagle"] = { 5, 7, -25, 1129 },
			["Chotter|pagle"] = { 0, 12, -33, 1006 },
			["Fktry|raden"] = { 11, 1, 120, 1154 },
			["Getfukdlol|grobbulus"] = { 5, 7, 9, 1130 },
			["Iightz|raden"] = { 11, 1, 85, 1154 },
			["Skantz|pagle"] = { 7, 4, 114, 1098 },
			["Butthuff|pagle"] = { 3, 7, -24, 870 },
			["Juliuscaesar|pagle"] = { 4, 5, 15, 826 },
			["Statticw|arugal-au"] = { 4, 5, 13, 930 },
			["Washeduptko|raden"] = { 5, 4, -10, 1186 },
			["Carnilumen|pagle"] = { 4, 4, 22, 1006 },
			["Dankenshroom|lei-shen"] = { 3, 5, -9, 1104 },
			["Dèèdaniels|lei-shen"] = { 3, 5, 22, 1119 },
			["Fingérplay|galakras"] = { 3, 5, 8, 1075 },
			["Haileyy|raden"] = { 3, 5, 15, 1131 },
			["Lunchmeat|nazgrim"] = { 3, 5, -9, 1006 },
			["Fearntears|raden"] = { 4, 3, 6, 1048 },
			["Pisch|arugal-au"] = { 4, 3, 15, 1052 },
			["Totemzz|immerseus"] = { 0, 7, 0, 867 },
			["Mwgødx|raden"] = { 3, 3, -20, 984 },
			["Soyinfelíz|raden"] = { 3, 3, -33, 826 },
			["Angrycubanx|raden"] = { 5, 0, 114, 834 },
			["Bigf|arugal-au"] = { 4, 1, 27, 863 },
			["Djswaglordz|raden"] = { 5, 0, 112, 888 },
			["Fctry|raden"] = { 3, 2, 26, 1100 },
			["Ihuntyourmum|arugal-au"] = { 3, 2, 21, 1068 },
			["Juicedaddy|pagle"] = { 4, 1, 36, 912 },
			["Møonxz|raden"] = { 5, 0, 51, 826 },
			["Nurfmedk|raden"] = { 4, 1, 7, 1298 },
			["Plum|raden"] = { 3, 2, 5, 1099 },
			["Reckology|raden"] = { 4, 1, 9, 1264 },
			["Bàng|galakras"] = { 0, 4, -52, 1176 },
			["Methie|pagle"] = { 1, 3, 8, 1186 },
			["Brètt|raden"] = { 0, 3, 0, 1317 },
			["Chumpele|raden"] = { 1, 2, -6, 1181 },
			["Dominis|lei-shen"] = { 1, 2, -15, 982 },
			["Hustlehard|pagle"] = { 1, 2, 11, 1173 },
			["Innoofirgize|raden"] = { 3, 0, 14, 1239 },
			["Isabellee|raden"] = { 0, 3, -35, 1186 },
			["Mikaylaa|raden"] = { 2, 1, 7, 1050 },
			["Reflex|raden"] = { 2, 1, 24, 1050 },
			["Annikà|nazgrim"] = { 2, 0, 18, 867 },
			["Bluntsntits|pagle"] = { 0, 2, -29, 983 },
			["Dorsil|galakras"] = { 0, 2, -23, 1137 },
			["Fingerplay|raden"] = { 0, 2, -22, 1137 },
			["Hazí|pagle"] = { 2, 0, 30, 867 },
			["Katárn|nazgrim"] = { 1, 1, 5, 869 },
			["Mtnbrews|raden"] = { 2, 0, 20, 906 },
			["Thaviks|raden"] = { 2, 0, 12, 1199 },
			["Warlockens|pagle"] = { 1, 1, 3, 870 },
			["Xandxr|raden"] = { 1, 1, 20, 1186 },
			["Boltboy|raden"] = { 1, 0, 4, 1271 },
			["Eixilddam|pagle"] = { 1, 0, 7, 1369 },
			["Ginnette|raden"] = { 1, 0, 6, 1366 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1006 },
			["Ngmi|pagle"] = { 0, 1, -5, 1370 },
			["Protmain|raden"] = { 0, 1, -7, 1369 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 826 },
		},
	},
}

