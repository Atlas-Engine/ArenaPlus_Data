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
	built = 1797965987,
	builtText = "2026-12-22 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 17, 12, 40, 592 },
			["Nebuboom|nazgrim"] = { 17, 12, 75, 586 },
			["Virtuoso|raden"] = { 5, 10, -82, 627 },
			["Zuragoo|pagle"] = { 5, 10, -69, 605 },
			["Feeldarkness|pagle"] = { 4, 9, 82, 627 },
			["Atreyuz|galakras"] = { 5, 6, -28, 676 },
			["Dankenbrew|lei-shen"] = { 5, 6, -47, 672 },
			["Butthuff|pagle"] = { 3, 7, -24, 630 },
			["Äñtòñçhígûrh|raden"] = { 0, 8, -100, 617 },
			["Champmage|raden"] = { 4, 4, 1, 716 },
			["Totemzz|immerseus"] = { 0, 7, 0, 627 },
			["Juliuscaesar|pagle"] = { 4, 2, 32, 586 },
			["Statticw|arugal-au"] = { 4, 2, 30, 690 },
			["Angrycubanx|raden"] = { 5, 0, 114, 594 },
			["Atiko|galakras"] = { 2, 3, -8, 606 },
			["Bigf|arugal-au"] = { 4, 1, 27, 623 },
			["Djswaglordz|raden"] = { 5, 0, 112, 648 },
			["Juicedaddy|pagle"] = { 4, 1, 36, 672 },
			["Soyinfelíz|raden"] = { 0, 3, -48, 586 },
			["Annikà|nazgrim"] = { 2, 0, 18, 627 },
			["Hazí|pagle"] = { 2, 0, 30, 627 },
			["Katárn|nazgrim"] = { 1, 1, 5, 629 },
			["Mtnbrews|raden"] = { 2, 0, 20, 666 },
			["Warlockens|pagle"] = { 1, 1, 3, 630 },
			["Holidayhamii|pagle"] = { 0, 1, -3, 588 },
			["Møonxz|raden"] = { 1, 0, 6, 586 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 41, 41, 52, 586 },
			["Champmage|raden"] = { 22, 12, 12, 716 },
			["Dat|raden"] = { 19, 14, 36, 592 },
			["Blankisa|raden"] = { 12, 19, -72, 935 },
			["Äñtòñçhígûrh|raden"] = { 14, 13, -87, 617 },
			["Virtuoso|raden"] = { 14, 13, -87, 627 },
			["Atreyuz|galakras"] = { 11, 15, -81, 676 },
			["Huntardspec|raden"] = { 11, 14, 2, 970 },
			["Atiko|galakras"] = { 10, 11, -15, 606 },
			["Feeldarkness|pagle"] = { 10, 11, 181, 627 },
			["Piratepete|raden"] = { 11, 10, 219, 766 },
			["Dankenbrew|lei-shen"] = { 11, 9, -36, 672 },
			["Lavablob|pagle"] = { 7, 13, -29, 848 },
			["Nazmirr|pagle"] = { 10, 10, 118, 871 },
			["Tochinoshin|galakras"] = { 8, 10, 7, 863 },
			["Saintjuan|raden"] = { 8, 9, -58, 809 },
			["Kushgodx|raden"] = { 8, 8, -17, 864 },
			["Maddlexie|pagle"] = { 7, 9, -11, 808 },
			["Bigassz|raden"] = { 10, 5, 105, 729 },
			["Zuragoo|pagle"] = { 5, 10, -69, 605 },
			["Bichsluvsosa|pagle"] = { 8, 6, 61, 766 },
			["Lukew|pagle"] = { 8, 6, 47, 766 },
			["Holidayhamii|pagle"] = { 0, 13, -60, 588 },
			["Icarryhim|galakras"] = { 9, 4, 46, 834 },
			["Naïlo|galakras"] = { 9, 4, 214, 766 },
			["Slumpbucks|raden"] = { 6, 7, -14, 1003 },
			["Chickanuggs|pagle"] = { 5, 7, -25, 889 },
			["Chotter|pagle"] = { 0, 12, -33, 766 },
			["Fktry|raden"] = { 11, 1, 120, 914 },
			["Getfukdlol|grobbulus"] = { 5, 7, 9, 890 },
			["Iightz|raden"] = { 11, 1, 85, 914 },
			["Skantz|pagle"] = { 7, 4, 114, 858 },
			["Butthuff|pagle"] = { 3, 7, -24, 630 },
			["Juliuscaesar|pagle"] = { 4, 5, 15, 586 },
			["Statticw|arugal-au"] = { 4, 5, 13, 690 },
			["Washeduptko|raden"] = { 5, 4, -10, 946 },
			["Carnilumen|pagle"] = { 4, 4, 22, 766 },
			["Dankenshroom|lei-shen"] = { 3, 5, -9, 864 },
			["Dèèdaniels|lei-shen"] = { 3, 5, 22, 879 },
			["Fingérplay|galakras"] = { 3, 5, 8, 835 },
			["Haileyy|raden"] = { 3, 5, 15, 891 },
			["Lunchmeat|nazgrim"] = { 3, 5, -9, 766 },
			["Fearntears|raden"] = { 4, 3, 6, 808 },
			["Pisch|arugal-au"] = { 4, 3, 15, 812 },
			["Totemzz|immerseus"] = { 0, 7, 0, 627 },
			["Møonxz|raden"] = { 6, 0, 65, 586 },
			["Mwgødx|raden"] = { 3, 3, -20, 744 },
			["Soyinfelíz|raden"] = { 3, 3, -33, 586 },
			["Angrycubanx|raden"] = { 5, 0, 114, 594 },
			["Bigf|arugal-au"] = { 4, 1, 27, 623 },
			["Djswaglordz|raden"] = { 5, 0, 112, 648 },
			["Fctry|raden"] = { 3, 2, 26, 860 },
			["Ihuntyourmum|arugal-au"] = { 3, 2, 21, 828 },
			["Juicedaddy|pagle"] = { 4, 1, 36, 672 },
			["Nurfmedk|raden"] = { 4, 1, 7, 1058 },
			["Plum|raden"] = { 3, 2, 5, 859 },
			["Reckology|raden"] = { 4, 1, 9, 1024 },
			["Bàng|galakras"] = { 0, 4, -52, 936 },
			["Cconsequence|raden"] = { 4, 0, 29, 1251 },
			["Methie|pagle"] = { 1, 3, 8, 946 },
			["Brètt|raden"] = { 0, 3, 0, 1077 },
			["Chumpele|raden"] = { 1, 2, -6, 941 },
			["Dominis|lei-shen"] = { 1, 2, -15, 742 },
			["Hustlehard|pagle"] = { 1, 2, 11, 933 },
			["Innoofirgize|raden"] = { 3, 0, 14, 999 },
			["Isabellee|raden"] = { 0, 3, -35, 946 },
			["Mikaylaa|raden"] = { 2, 1, 7, 810 },
			["Reflex|raden"] = { 2, 1, 24, 810 },
			["Annikà|nazgrim"] = { 2, 0, 18, 627 },
			["Bluntsntits|pagle"] = { 0, 2, -29, 743 },
			["Dorsil|galakras"] = { 0, 2, -23, 897 },
			["Fingerplay|raden"] = { 0, 2, -22, 897 },
			["Hazí|pagle"] = { 2, 0, 30, 627 },
			["Katárn|nazgrim"] = { 1, 1, 5, 629 },
			["Mtnbrews|raden"] = { 2, 0, 20, 666 },
			["Thaviks|raden"] = { 2, 0, 12, 959 },
			["Warlockens|pagle"] = { 1, 1, 3, 630 },
			["Xandxr|raden"] = { 1, 1, 20, 946 },
			["Boltboy|raden"] = { 1, 0, 4, 1031 },
			["Eixilddam|pagle"] = { 1, 0, 7, 1129 },
			["Ginnette|raden"] = { 1, 0, 6, 1126 },
			["Hewters|lei-shen"] = { 1, 0, 5, 766 },
			["Imgnomingit|pagle"] = { 0, 1, 0, 1278 },
			["Ngmi|pagle"] = { 0, 1, -5, 1130 },
			["Poizøønzx|galakras"] = { 1, 0, 7, 1306 },
			["Protmain|raden"] = { 0, 1, -7, 1129 },
			["Pzychoze|lei-shen"] = { 1, 0, 8, 586 },
		},
	},
}

