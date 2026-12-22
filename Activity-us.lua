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
	built = 1797973191,
	builtText = "2026-12-22 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 17, 12, 40, 712 },
			["Nebuboom|nazgrim"] = { 17, 12, 75, 706 },
			["Juliuscaesar|pagle"] = { 4, 2, 32, 706 },
			["Angrycubanx|raden"] = { 5, 0, 114, 714 },
			["Soyinfelíz|raden"] = { 0, 3, -48, 706 },
			["Holidayhamii|pagle"] = { 0, 1, -3, 708 },
			["Møonxz|raden"] = { 1, 0, 6, 706 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 41, 41, 52, 706 },
			["Champmage|raden"] = { 22, 12, 12, 836 },
			["Dat|raden"] = { 19, 14, 36, 712 },
			["Blankisa|raden"] = { 12, 19, -72, 1055 },
			["Äñtòñçhígûrh|raden"] = { 14, 13, -87, 737 },
			["Virtuoso|raden"] = { 14, 13, -87, 747 },
			["Atreyuz|galakras"] = { 11, 15, -81, 796 },
			["Huntardspec|raden"] = { 11, 14, 2, 1090 },
			["Atiko|galakras"] = { 10, 11, -15, 726 },
			["Feeldarkness|pagle"] = { 10, 11, 181, 747 },
			["Piratepete|raden"] = { 11, 10, 219, 886 },
			["Dankenbrew|lei-shen"] = { 11, 9, -36, 792 },
			["Lavablob|pagle"] = { 7, 13, -29, 968 },
			["Nazmirr|pagle"] = { 10, 10, 118, 991 },
			["Tochinoshin|galakras"] = { 8, 10, 7, 983 },
			["Saintjuan|raden"] = { 8, 9, -58, 929 },
			["Kushgodx|raden"] = { 8, 8, -17, 984 },
			["Maddlexie|pagle"] = { 7, 9, -11, 928 },
			["Bigassz|raden"] = { 10, 5, 105, 849 },
			["Zuragoo|pagle"] = { 5, 10, -69, 725 },
			["Bichsluvsosa|pagle"] = { 8, 6, 61, 886 },
			["Lukew|pagle"] = { 8, 6, 47, 886 },
			["Holidayhamii|pagle"] = { 0, 13, -60, 708 },
			["Icarryhim|galakras"] = { 9, 4, 46, 954 },
			["Naïlo|galakras"] = { 9, 4, 214, 886 },
			["Slumpbucks|raden"] = { 6, 7, -14, 1123 },
			["Chickanuggs|pagle"] = { 5, 7, -25, 1009 },
			["Chotter|pagle"] = { 0, 12, -33, 886 },
			["Fktry|raden"] = { 11, 1, 120, 1034 },
			["Getfukdlol|grobbulus"] = { 5, 7, 9, 1010 },
			["Iightz|raden"] = { 11, 1, 85, 1034 },
			["Skantz|pagle"] = { 7, 4, 114, 978 },
			["Butthuff|pagle"] = { 3, 7, -24, 750 },
			["Juliuscaesar|pagle"] = { 4, 5, 15, 706 },
			["Statticw|arugal-au"] = { 4, 5, 13, 810 },
			["Washeduptko|raden"] = { 5, 4, -10, 1066 },
			["Carnilumen|pagle"] = { 4, 4, 22, 886 },
			["Dankenshroom|lei-shen"] = { 3, 5, -9, 984 },
			["Dèèdaniels|lei-shen"] = { 3, 5, 22, 999 },
			["Fingérplay|galakras"] = { 3, 5, 8, 955 },
			["Haileyy|raden"] = { 3, 5, 15, 1011 },
			["Lunchmeat|nazgrim"] = { 3, 5, -9, 886 },
			["Fearntears|raden"] = { 4, 3, 6, 928 },
			["Pisch|arugal-au"] = { 4, 3, 15, 932 },
			["Totemzz|immerseus"] = { 0, 7, 0, 747 },
			["Møonxz|raden"] = { 6, 0, 65, 706 },
			["Mwgødx|raden"] = { 3, 3, -20, 864 },
			["Soyinfelíz|raden"] = { 3, 3, -33, 706 },
			["Angrycubanx|raden"] = { 5, 0, 114, 714 },
			["Bigf|arugal-au"] = { 4, 1, 27, 743 },
			["Djswaglordz|raden"] = { 5, 0, 112, 768 },
			["Fctry|raden"] = { 3, 2, 26, 980 },
			["Ihuntyourmum|arugal-au"] = { 3, 2, 21, 948 },
			["Juicedaddy|pagle"] = { 4, 1, 36, 792 },
			["Nurfmedk|raden"] = { 4, 1, 7, 1179 },
			["Plum|raden"] = { 3, 2, 5, 980 },
			["Reckology|raden"] = { 4, 1, 9, 1144 },
			["Bàng|galakras"] = { 0, 4, -52, 1056 },
			["Cconsequence|raden"] = { 4, 0, 29, 1371 },
			["Methie|pagle"] = { 1, 3, 8, 1066 },
			["Brètt|raden"] = { 0, 3, 0, 1197 },
			["Chumpele|raden"] = { 1, 2, -6, 1061 },
			["Dominis|lei-shen"] = { 1, 2, -15, 862 },
			["Hustlehard|pagle"] = { 1, 2, 11, 1054 },
			["Innoofirgize|raden"] = { 3, 0, 14, 1119 },
			["Isabellee|raden"] = { 0, 3, -35, 1066 },
			["Mikaylaa|raden"] = { 2, 1, 7, 930 },
			["Reflex|raden"] = { 2, 1, 24, 930 },
			["Annikà|nazgrim"] = { 2, 0, 18, 747 },
			["Bluntsntits|pagle"] = { 0, 2, -29, 863 },
			["Dorsil|galakras"] = { 0, 2, -23, 1017 },
			["Fingerplay|raden"] = { 0, 2, -22, 1017 },
			["Hazí|pagle"] = { 2, 0, 30, 747 },
			["Katárn|nazgrim"] = { 1, 1, 5, 749 },
			["Mtnbrews|raden"] = { 2, 0, 20, 786 },
			["Thaviks|raden"] = { 2, 0, 12, 1080 },
			["Warlockens|pagle"] = { 1, 1, 3, 750 },
			["Xandxr|raden"] = { 1, 1, 20, 1066 },
			["Boltboy|raden"] = { 1, 0, 4, 1151 },
			["Eixilddam|pagle"] = { 1, 0, 7, 1250 },
			["Ginnette|raden"] = { 1, 0, 6, 1246 },
			["Hewters|lei-shen"] = { 1, 0, 5, 886 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 1398 },
			["Ngmi|pagle"] = { 0, 1, -5, 1250 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 1426 },
			["Protmain|raden"] = { 0, 1, -7, 1249 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 706 },
		},
	},
}

