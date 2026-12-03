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
	built = 1796331588,
	builtText = "2026-12-03 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ynweaver|nazgrim"] = { 19, 3, 373, 525 },
			["Phugoid|pagle"] = { 4, 17, 84, 522 },
			["Sifus|pagle"] = { 9, 8, 22, 525 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 520 },
			["Zuragoo|pagle"] = { 3, 11, -68, 708 },
			["Pisch|arugal-au"] = { 9, 4, 51, 542 },
			["Statticw|arugal-au"] = { 9, 1, 33, 710 },
			["Bigf|arugal-au"] = { 8, 1, 117, 519 },
			["Codiplay|pagle"] = { 2, 4, -14, 600 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 594 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 705 },
			["Annikà|nazgrim"] = { 1, 1, 3, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Pisch|arugal-au"] = { 28, 24, 13, 542 },
			["Äñtòñçhígûrh|raden"] = { 24, 17, 116, 822 },
			["Virtuoso|raden"] = { 24, 17, 116, 822 },
			["Atreyuz|galakras"] = { 16, 21, -6, 824 },
			["Dankenbrew|lei-shen"] = { 16, 21, -7, 830 },
			["Sifus|pagle"] = { 19, 17, 34, 525 },
			["Phugoid|pagle"] = { 7, 24, 127, 522 },
			["Ecafkcufhi|raden"] = { 12, 17, -54, 833 },
			["Guanyîn|raden"] = { 14, 11, 82, 916 },
			["Ynweaver|nazgrim"] = { 19, 3, 373, 525 },
			["Bàng|galakras"] = { 14, 7, 8, 983 },
			["Bettyrage|nazgrim"] = { 8, 12, 44, 721 },
			["Roaches|raden"] = { 8, 12, 7, 962 },
			["Zuragoo|pagle"] = { 7, 12, -23, 708 },
			["Aceventuraa|pagle"] = { 10, 7, -4, 1056 },
			["Questopresto|nazgrim"] = { 9, 8, -34, 880 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 520 },
			["Tharealnerds|pagle"] = { 5, 10, -43, 1045 },
			["Juicedaddy|pagle"] = { 7, 6, 15, 917 },
			["Oneeightsèvn|pagle"] = { 11, 2, 140, 1017 },
			["Teatable|raden"] = { 13, 0, 71, 1002 },
			["Atiko|galakras"] = { 2, 10, -48, 753 },
			["Radendznuts|raden"] = { 7, 5, 62, 1040 },
			["Drzynphd|raden"] = { 11, 0, 68, 1024 },
			["Delvina|raden"] = { 6, 4, 6, 898 },
			["Persa|nazgrim"] = { 2, 8, -48, 1089 },
			["Statticw|arugal-au"] = { 9, 1, 33, 710 },
			["Xatyka|pagle"] = { 6, 4, 12, 897 },
			["Bigf|arugal-au"] = { 8, 1, 117, 519 },
			["Sniperfetzz|pagle"] = { 2, 7, -29, 1119 },
			["Theweave|raden"] = { 7, 2, 47, 944 },
			["Xander|raden"] = { 7, 2, 64, 944 },
			["Mwgødx|raden"] = { 4, 4, 6, 1104 },
			["Soyinfelíz|raden"] = { 4, 4, -19, 1065 },
			["Aronuti|lei-shen"] = { 0, 7, -27, 976 },
			["Larvá|raden"] = { 5, 2, -21, 1065 },
			["Nikotina|galakras"] = { 6, 1, 40, 1411 },
			["Shieldzx|lei-shen"] = { 6, 1, 39, 1376 },
			["ßxß|raden"] = { 5, 2, -26, 1177 },
			["Codiplay|pagle"] = { 2, 4, -14, 600 },
			["Judaahh|arugal-au"] = { 1, 5, -28, 1012 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 594 },
			["Absolutzero|nazgrim"] = { 4, 1, 18, 1131 },
			["Bamboi|pagle"] = { 3, 2, 36, 995 },
			["Çlix|pagle"] = { 2, 3, 15, 1045 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 1164 },
			["Horniaf|pagle"] = { 3, 2, 32, 1002 },
			["Jujubeanz|raden"] = { 2, 3, -5, 991 },
			["Mossrt|raden"] = { 1, 4, -14, 1103 },
			["Gkazz|lei-shen"] = { 0, 4, -22, 885 },
			["Heriberto|pagle"] = { 1, 3, 10, 1009 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 705 },
			["Technique|raden"] = { 2, 2, -6, 955 },
			["Apechamp|raden"] = { 0, 3, -25, 1081 },
			["Daddypompum|raden"] = { 3, 0, 69, 912 },
			["Destructorr|lei-shen"] = { 0, 3, -10, 1005 },
			["Mortalcrimes|nazgrim"] = { 0, 3, 0, 929 },
			["Nilio|raden"] = { 0, 3, -22, 821 },
			["Spongeboby|pagle"] = { 3, 0, 47, 910 },
			["Sponsor|raden"] = { 3, 0, 29, 882 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 1177 },
			["Ugoblindeez|nazgrim"] = { 0, 3, 0, 901 },
			["Youcutebb|raden"] = { 3, 0, 35, 878 },
			["Annikà|nazgrim"] = { 1, 1, 3, 705 },
			["Daburghcuz|pagle"] = { 2, 0, 2, 1342 },
			["Killstrike|immerseus"] = { 2, 0, 5, 1343 },
			["Mikaylaa|raden"] = { 0, 2, -25, 975 },
			["Mistortea|pagle"] = { 0, 2, -24, 1028 },
			["Putinga|pagle"] = { 1, 1, 13, 1009 },
			["Sponsorx|raden"] = { 0, 2, 0, 1079 },
			["Untaked|pagle"] = { 0, 2, -10, 1065 },
			["Xatica|pagle"] = { 0, 2, -22, 979 },
			["Cconsequence|raden"] = { 1, 0, 7, 1385 },
			["Fctry|raden"] = { 1, 0, 6, 804 },
			["Firephantom|immerseus"] = { 0, 1, -1, 1285 },
			["Rëyy|raden"] = { 1, 0, 6, 792 },
			["Sponsorz|raden"] = { 0, 1, -7, 1097 },
		},
		[2] = {
			["Ecafkcufhi|raden"] = { 0, 1, 0, 917 },
			["Rëyy|raden"] = { 1, 0, 20, 885 },
			["Tigrexwp|raden"] = { 1, 0, 23, 885 },
		},
	},
}

