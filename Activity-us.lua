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
	built = 1797969598,
	builtText = "2026-12-22 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 17, 12, 40, 652 },
			["Nebuboom|nazgrim"] = { 17, 12, 75, 646 },
			["Virtuoso|raden"] = { 5, 10, -82, 687 },
			["Zuragoo|pagle"] = { 5, 10, -69, 665 },
			["Feeldarkness|pagle"] = { 4, 9, 82, 688 },
			["Butthuff|pagle"] = { 3, 7, -24, 690 },
			["Äñtòñçhígûrh|raden"] = { 0, 8, -100, 677 },
			["Totemzz|immerseus"] = { 0, 7, 0, 688 },
			["Juliuscaesar|pagle"] = { 4, 2, 32, 646 },
			["Angrycubanx|raden"] = { 5, 0, 114, 654 },
			["Atiko|galakras"] = { 2, 3, -8, 667 },
			["Bigf|arugal-au"] = { 4, 1, 27, 683 },
			["Djswaglordz|raden"] = { 5, 0, 112, 708 },
			["Soyinfelíz|raden"] = { 0, 3, -48, 646 },
			["Annikà|nazgrim"] = { 2, 0, 18, 687 },
			["Hazí|pagle"] = { 2, 0, 30, 688 },
			["Katárn|nazgrim"] = { 1, 1, 5, 689 },
			["Warlockens|pagle"] = { 1, 1, 3, 690 },
			["Holidayhamii|pagle"] = { 0, 1, -3, 648 },
			["Møonxz|raden"] = { 1, 0, 6, 646 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 41, 41, 52, 646 },
			["Champmage|raden"] = { 22, 12, 12, 777 },
			["Dat|raden"] = { 19, 14, 36, 652 },
			["Blankisa|raden"] = { 12, 19, -72, 995 },
			["Äñtòñçhígûrh|raden"] = { 14, 13, -87, 677 },
			["Virtuoso|raden"] = { 14, 13, -87, 687 },
			["Atreyuz|galakras"] = { 11, 15, -81, 736 },
			["Huntardspec|raden"] = { 11, 14, 2, 1030 },
			["Atiko|galakras"] = { 10, 11, -15, 667 },
			["Feeldarkness|pagle"] = { 10, 11, 181, 688 },
			["Piratepete|raden"] = { 11, 10, 219, 826 },
			["Dankenbrew|lei-shen"] = { 11, 9, -36, 732 },
			["Lavablob|pagle"] = { 7, 13, -29, 908 },
			["Nazmirr|pagle"] = { 10, 10, 118, 931 },
			["Tochinoshin|galakras"] = { 8, 10, 7, 923 },
			["Saintjuan|raden"] = { 8, 9, -58, 869 },
			["Kushgodx|raden"] = { 8, 8, -17, 924 },
			["Maddlexie|pagle"] = { 7, 9, -11, 868 },
			["Bigassz|raden"] = { 10, 5, 105, 790 },
			["Zuragoo|pagle"] = { 5, 10, -69, 665 },
			["Bichsluvsosa|pagle"] = { 8, 6, 61, 826 },
			["Lukew|pagle"] = { 8, 6, 47, 826 },
			["Holidayhamii|pagle"] = { 0, 13, -60, 648 },
			["Icarryhim|galakras"] = { 9, 4, 46, 894 },
			["Naïlo|galakras"] = { 9, 4, 214, 826 },
			["Slumpbucks|raden"] = { 6, 7, -14, 1064 },
			["Chickanuggs|pagle"] = { 5, 7, -25, 950 },
			["Chotter|pagle"] = { 0, 12, -33, 826 },
			["Fktry|raden"] = { 11, 1, 120, 974 },
			["Getfukdlol|grobbulus"] = { 5, 7, 9, 950 },
			["Iightz|raden"] = { 11, 1, 85, 974 },
			["Skantz|pagle"] = { 7, 4, 114, 918 },
			["Butthuff|pagle"] = { 3, 7, -24, 690 },
			["Juliuscaesar|pagle"] = { 4, 5, 15, 646 },
			["Statticw|arugal-au"] = { 4, 5, 13, 750 },
			["Washeduptko|raden"] = { 5, 4, -10, 1006 },
			["Carnilumen|pagle"] = { 4, 4, 22, 826 },
			["Dankenshroom|lei-shen"] = { 3, 5, -9, 924 },
			["Dèèdaniels|lei-shen"] = { 3, 5, 22, 939 },
			["Fingérplay|galakras"] = { 3, 5, 8, 895 },
			["Haileyy|raden"] = { 3, 5, 15, 951 },
			["Lunchmeat|nazgrim"] = { 3, 5, -9, 826 },
			["Fearntears|raden"] = { 4, 3, 6, 868 },
			["Pisch|arugal-au"] = { 4, 3, 15, 872 },
			["Totemzz|immerseus"] = { 0, 7, 0, 688 },
			["Møonxz|raden"] = { 6, 0, 65, 646 },
			["Mwgødx|raden"] = { 3, 3, -20, 804 },
			["Soyinfelíz|raden"] = { 3, 3, -33, 646 },
			["Angrycubanx|raden"] = { 5, 0, 114, 654 },
			["Bigf|arugal-au"] = { 4, 1, 27, 683 },
			["Djswaglordz|raden"] = { 5, 0, 112, 708 },
			["Fctry|raden"] = { 3, 2, 26, 920 },
			["Ihuntyourmum|arugal-au"] = { 3, 2, 21, 888 },
			["Juicedaddy|pagle"] = { 4, 1, 36, 733 },
			["Nurfmedk|raden"] = { 4, 1, 7, 1119 },
			["Plum|raden"] = { 3, 2, 5, 920 },
			["Reckology|raden"] = { 4, 1, 9, 1084 },
			["Bàng|galakras"] = { 0, 4, -52, 996 },
			["Cconsequence|raden"] = { 4, 0, 29, 1311 },
			["Methie|pagle"] = { 1, 3, 8, 1006 },
			["Brètt|raden"] = { 0, 3, 0, 1138 },
			["Chumpele|raden"] = { 1, 2, -6, 1002 },
			["Dominis|lei-shen"] = { 1, 2, -15, 802 },
			["Hustlehard|pagle"] = { 1, 2, 11, 994 },
			["Innoofirgize|raden"] = { 3, 0, 14, 1059 },
			["Isabellee|raden"] = { 0, 3, -35, 1006 },
			["Mikaylaa|raden"] = { 2, 1, 7, 870 },
			["Reflex|raden"] = { 2, 1, 24, 870 },
			["Annikà|nazgrim"] = { 2, 0, 18, 687 },
			["Bluntsntits|pagle"] = { 0, 2, -29, 803 },
			["Dorsil|galakras"] = { 0, 2, -23, 957 },
			["Fingerplay|raden"] = { 0, 2, -22, 957 },
			["Hazí|pagle"] = { 2, 0, 30, 688 },
			["Katárn|nazgrim"] = { 1, 1, 5, 689 },
			["Mtnbrews|raden"] = { 2, 0, 20, 726 },
			["Thaviks|raden"] = { 2, 0, 12, 1020 },
			["Warlockens|pagle"] = { 1, 1, 3, 690 },
			["Xandxr|raden"] = { 1, 1, 20, 1006 },
			["Boltboy|raden"] = { 1, 0, 4, 1091 },
			["Eixilddam|pagle"] = { 1, 0, 7, 1190 },
			["Ginnette|raden"] = { 1, 0, 6, 1186 },
			["Hewters|lei-shen"] = { 1, 0, 5, 826 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 1338 },
			["Ngmi|pagle"] = { 0, 1, -5, 1190 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 1366 },
			["Protmain|raden"] = { 0, 1, -7, 1189 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 646 },
		},
	},
}

