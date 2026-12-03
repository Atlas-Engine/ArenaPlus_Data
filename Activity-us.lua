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
	built = 1796338787,
	builtText = "2026-12-03 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Phugoid|pagle"] = { 2, 16, 43, 642 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 640 },
			["Pisch|arugal-au"] = { 9, 4, 51, 662 },
			["Sifus|pagle"] = { 9, 4, 54, 645 },
			["Bigf|arugal-au"] = { 8, 1, 117, 639 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 714 },
			["Ynweaver|nazgrim"] = { 5, 1, 94, 645 },
			["Codiplay|pagle"] = { 2, 3, -4, 720 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Pisch|arugal-au"] = { 28, 24, 13, 662 },
			["Äñtòñçhígûrh|raden"] = { 24, 17, 116, 942 },
			["Virtuoso|raden"] = { 24, 17, 116, 942 },
			["Atreyuz|galakras"] = { 16, 21, -6, 944 },
			["Dankenbrew|lei-shen"] = { 16, 21, -7, 950 },
			["Sifus|pagle"] = { 19, 17, 34, 645 },
			["Phugoid|pagle"] = { 7, 24, 127, 642 },
			["Ecafkcufhi|raden"] = { 11, 17, -57, 953 },
			["Guanyîn|raden"] = { 14, 11, 82, 1036 },
			["Ynweaver|nazgrim"] = { 19, 3, 373, 645 },
			["Bàng|galakras"] = { 14, 7, 8, 1103 },
			["Bettyrage|nazgrim"] = { 8, 12, 44, 841 },
			["Roaches|raden"] = { 8, 12, 7, 1082 },
			["Zuragoo|pagle"] = { 7, 12, -23, 828 },
			["Aceventuraa|pagle"] = { 10, 7, -4, 1176 },
			["Questopresto|nazgrim"] = { 9, 8, -34, 1000 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 640 },
			["Tharealnerds|pagle"] = { 5, 10, -43, 1165 },
			["Juicedaddy|pagle"] = { 7, 6, 15, 1037 },
			["Oneeightsèvn|pagle"] = { 11, 2, 140, 1137 },
			["Teatable|raden"] = { 13, 0, 71, 1122 },
			["Atiko|galakras"] = { 2, 10, -48, 873 },
			["Radendznuts|raden"] = { 7, 5, 62, 1160 },
			["Drzynphd|raden"] = { 11, 0, 68, 1144 },
			["Delvina|raden"] = { 6, 4, 6, 1018 },
			["Persa|nazgrim"] = { 2, 8, -48, 1209 },
			["Statticw|arugal-au"] = { 9, 1, 33, 830 },
			["Xatyka|pagle"] = { 6, 4, 12, 1017 },
			["Bigf|arugal-au"] = { 8, 1, 117, 639 },
			["Sniperfetzz|pagle"] = { 2, 7, -29, 1239 },
			["Theweave|raden"] = { 7, 2, 47, 1064 },
			["Xander|raden"] = { 7, 2, 64, 1064 },
			["Mwgødx|raden"] = { 4, 4, 6, 1224 },
			["Soyinfelíz|raden"] = { 4, 4, -19, 1185 },
			["Aronuti|lei-shen"] = { 0, 7, -27, 1096 },
			["Larvá|raden"] = { 5, 2, -21, 1185 },
			["ßxß|raden"] = { 5, 2, -26, 1297 },
			["Codiplay|pagle"] = { 2, 4, -14, 720 },
			["Judaahh|arugal-au"] = { 1, 5, -28, 1132 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 714 },
			["Absolutzero|nazgrim"] = { 4, 1, 18, 1251 },
			["Bamboi|pagle"] = { 3, 2, 36, 1115 },
			["Çlix|pagle"] = { 2, 3, 15, 1165 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 1284 },
			["Horniaf|pagle"] = { 3, 2, 32, 1122 },
			["Jujubeanz|raden"] = { 2, 3, -5, 1111 },
			["Mossrt|raden"] = { 1, 4, -14, 1223 },
			["Gkazz|lei-shen"] = { 0, 4, -22, 1005 },
			["Heriberto|pagle"] = { 1, 3, 10, 1129 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 825 },
			["Technique|raden"] = { 2, 2, -6, 1075 },
			["Apechamp|raden"] = { 0, 3, -25, 1201 },
			["Daddypompum|raden"] = { 3, 0, 69, 1032 },
			["Destructorr|lei-shen"] = { 0, 3, -10, 1125 },
			["Mortalcrimes|nazgrim"] = { 0, 3, 0, 1049 },
			["Nilio|raden"] = { 0, 3, -22, 941 },
			["Spongeboby|pagle"] = { 3, 0, 47, 1030 },
			["Sponsor|raden"] = { 3, 0, 29, 1002 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 1297 },
			["Ugoblindeez|nazgrim"] = { 0, 3, 0, 1021 },
			["Youcutebb|raden"] = { 3, 0, 35, 998 },
			["Annikà|nazgrim"] = { 1, 1, 3, 825 },
			["Mikaylaa|raden"] = { 0, 2, -25, 1095 },
			["Mistortea|pagle"] = { 0, 2, -24, 1148 },
			["Putinga|pagle"] = { 1, 1, 13, 1129 },
			["Sponsorx|raden"] = { 0, 2, 0, 1199 },
			["Untaked|pagle"] = { 0, 2, -10, 1185 },
			["Xatica|pagle"] = { 0, 2, -22, 1099 },
			["Fctry|raden"] = { 1, 0, 6, 924 },
			["Firephantom|immerseus"] = { 0, 1, -1, 1405 },
			["Rëyy|raden"] = { 1, 0, 6, 912 },
			["Sponsorz|raden"] = { 0, 1, -7, 1217 },
		},
		[2] = {
			["Ecafkcufhi|raden"] = { 0, 1, 0, 1037 },
			["Rëyy|raden"] = { 1, 0, 20, 1005 },
			["Tigrexwp|raden"] = { 1, 0, 23, 1005 },
		},
	},
}

