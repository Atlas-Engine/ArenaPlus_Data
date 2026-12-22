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
	built = 1797976788,
	builtText = "2026-12-22 04:59 PM",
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
			["Nebuboom|nazgrim"] = { 41, 41, 52, 766 },
			["Champmage|raden"] = { 22, 12, 12, 896 },
			["Dat|raden"] = { 19, 14, 36, 772 },
			["Blankisa|raden"] = { 12, 19, -72, 1115 },
			["Äñtòñçhígûrh|raden"] = { 14, 13, -87, 797 },
			["Virtuoso|raden"] = { 14, 13, -87, 807 },
			["Atreyuz|galakras"] = { 11, 15, -81, 856 },
			["Huntardspec|raden"] = { 11, 14, 2, 1150 },
			["Atiko|galakras"] = { 10, 11, -15, 786 },
			["Feeldarkness|pagle"] = { 10, 11, 181, 807 },
			["Piratepete|raden"] = { 11, 10, 219, 946 },
			["Dankenbrew|lei-shen"] = { 11, 9, -36, 852 },
			["Lavablob|pagle"] = { 7, 13, -29, 1028 },
			["Nazmirr|pagle"] = { 10, 10, 118, 1051 },
			["Tochinoshin|galakras"] = { 8, 10, 7, 1043 },
			["Saintjuan|raden"] = { 8, 9, -58, 989 },
			["Kushgodx|raden"] = { 8, 8, -17, 1044 },
			["Maddlexie|pagle"] = { 7, 9, -11, 988 },
			["Bigassz|raden"] = { 10, 5, 105, 909 },
			["Zuragoo|pagle"] = { 5, 10, -69, 785 },
			["Bichsluvsosa|pagle"] = { 8, 6, 61, 946 },
			["Lukew|pagle"] = { 8, 6, 47, 946 },
			["Icarryhim|galakras"] = { 9, 4, 46, 1014 },
			["Naïlo|galakras"] = { 9, 4, 214, 946 },
			["Slumpbucks|raden"] = { 6, 7, -14, 1183 },
			["Chickanuggs|pagle"] = { 5, 7, -25, 1069 },
			["Chotter|pagle"] = { 0, 12, -33, 946 },
			["Fktry|raden"] = { 11, 1, 120, 1094 },
			["Getfukdlol|grobbulus"] = { 5, 7, 9, 1070 },
			["Iightz|raden"] = { 11, 1, 85, 1094 },
			["Skantz|pagle"] = { 7, 4, 114, 1038 },
			["Butthuff|pagle"] = { 3, 7, -24, 810 },
			["Juliuscaesar|pagle"] = { 4, 5, 15, 766 },
			["Statticw|arugal-au"] = { 4, 5, 13, 870 },
			["Washeduptko|raden"] = { 5, 4, -10, 1126 },
			["Carnilumen|pagle"] = { 4, 4, 22, 946 },
			["Dankenshroom|lei-shen"] = { 3, 5, -9, 1044 },
			["Dèèdaniels|lei-shen"] = { 3, 5, 22, 1059 },
			["Fingérplay|galakras"] = { 3, 5, 8, 1015 },
			["Haileyy|raden"] = { 3, 5, 15, 1071 },
			["Lunchmeat|nazgrim"] = { 3, 5, -9, 946 },
			["Fearntears|raden"] = { 4, 3, 6, 988 },
			["Pisch|arugal-au"] = { 4, 3, 15, 992 },
			["Totemzz|immerseus"] = { 0, 7, 0, 807 },
			["Mwgødx|raden"] = { 3, 3, -20, 924 },
			["Soyinfelíz|raden"] = { 3, 3, -33, 766 },
			["Angrycubanx|raden"] = { 5, 0, 114, 774 },
			["Bigf|arugal-au"] = { 4, 1, 27, 803 },
			["Djswaglordz|raden"] = { 5, 0, 112, 828 },
			["Fctry|raden"] = { 3, 2, 26, 1040 },
			["Ihuntyourmum|arugal-au"] = { 3, 2, 21, 1008 },
			["Juicedaddy|pagle"] = { 4, 1, 36, 852 },
			["Møonxz|raden"] = { 5, 0, 51, 766 },
			["Nurfmedk|raden"] = { 4, 1, 7, 1238 },
			["Plum|raden"] = { 3, 2, 5, 1039 },
			["Reckology|raden"] = { 4, 1, 9, 1204 },
			["Bàng|galakras"] = { 0, 4, -52, 1116 },
			["Cconsequence|raden"] = { 4, 0, 29, 1431 },
			["Methie|pagle"] = { 1, 3, 8, 1126 },
			["Brètt|raden"] = { 0, 3, 0, 1257 },
			["Chumpele|raden"] = { 1, 2, -6, 1121 },
			["Dominis|lei-shen"] = { 1, 2, -15, 922 },
			["Hustlehard|pagle"] = { 1, 2, 11, 1113 },
			["Innoofirgize|raden"] = { 3, 0, 14, 1179 },
			["Isabellee|raden"] = { 0, 3, -35, 1126 },
			["Mikaylaa|raden"] = { 2, 1, 7, 990 },
			["Reflex|raden"] = { 2, 1, 24, 990 },
			["Annikà|nazgrim"] = { 2, 0, 18, 807 },
			["Bluntsntits|pagle"] = { 0, 2, -29, 923 },
			["Dorsil|galakras"] = { 0, 2, -23, 1077 },
			["Fingerplay|raden"] = { 0, 2, -22, 1077 },
			["Hazí|pagle"] = { 2, 0, 30, 807 },
			["Katárn|nazgrim"] = { 1, 1, 5, 809 },
			["Mtnbrews|raden"] = { 2, 0, 20, 846 },
			["Thaviks|raden"] = { 2, 0, 12, 1139 },
			["Warlockens|pagle"] = { 1, 1, 3, 810 },
			["Xandxr|raden"] = { 1, 1, 20, 1126 },
			["Boltboy|raden"] = { 1, 0, 4, 1211 },
			["Eixilddam|pagle"] = { 1, 0, 7, 1309 },
			["Ginnette|raden"] = { 1, 0, 6, 1306 },
			["Hewters|lei-shen"] = { 1, 0, 5, 946 },
			["Ngmi|pagle"] = { 0, 1, -5, 1310 },
			["Protmain|raden"] = { 0, 1, -7, 1309 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 766 },
		},
	},
}

