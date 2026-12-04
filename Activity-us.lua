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
	built = 1796345986,
	builtText = "2026-12-03 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lapancha|pagle"] = { 1, 5, -31, 18 },
			["Smokinweedle|raden"] = { 2, 3, -11, 45 },
			["Tharealnerds|pagle"] = { 0, 3, -10, 45 },
			["Musician|raden"] = { 2, 0, 9, 22 },
			["Stealurgirl|raden"] = { 2, 0, 9, 21 },
			["Holidayhamii|pagle"] = { 1, 0, 12, 45 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 13 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lapancha|pagle"] = { 1, 5, -31, 18 },
			["Smokinweedle|raden"] = { 2, 3, -11, 45 },
			["Tharealnerds|pagle"] = { 0, 3, -10, 45 },
			["Musician|raden"] = { 2, 0, 9, 22 },
			["Stealurgirl|raden"] = { 2, 0, 9, 21 },
			["Holidayhamii|pagle"] = { 1, 0, 12, 45 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 13 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lapancha|pagle"] = { 1, 5, -31, 18 },
			["Smokinweedle|raden"] = { 2, 3, -11, 45 },
			["Tharealnerds|pagle"] = { 0, 3, -10, 45 },
			["Musician|raden"] = { 2, 0, 9, 22 },
			["Stealurgirl|raden"] = { 2, 0, 9, 21 },
			["Holidayhamii|pagle"] = { 1, 0, 12, 45 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 13 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lapancha|pagle"] = { 1, 5, -31, 18 },
			["Smokinweedle|raden"] = { 2, 3, -11, 45 },
			["Tharealnerds|pagle"] = { 0, 3, -10, 45 },
			["Musician|raden"] = { 2, 0, 9, 22 },
			["Stealurgirl|raden"] = { 2, 0, 9, 21 },
			["Holidayhamii|pagle"] = { 1, 0, 12, 45 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 13 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Pisch|arugal-au"] = { 28, 24, 13, 782 },
			["Äñtòñçhígûrh|raden"] = { 24, 17, 116, 1062 },
			["Virtuoso|raden"] = { 24, 17, 116, 1062 },
			["Atreyuz|galakras"] = { 16, 21, -6, 1064 },
			["Dankenbrew|lei-shen"] = { 16, 21, -7, 1070 },
			["Sifus|pagle"] = { 19, 17, 34, 765 },
			["Phugoid|pagle"] = { 7, 24, 127, 762 },
			["Ecafkcufhi|raden"] = { 11, 17, -57, 1073 },
			["Ynweaver|nazgrim"] = { 19, 3, 373, 765 },
			["Bàng|galakras"] = { 14, 7, 8, 1223 },
			["Guanyîn|raden"] = { 14, 7, 97, 1156 },
			["Bettyrage|nazgrim"] = { 8, 12, 44, 961 },
			["Roaches|raden"] = { 8, 12, 7, 1202 },
			["Zuragoo|pagle"] = { 7, 12, -23, 948 },
			["Tharealnerds|pagle"] = { 5, 13, -53, 45 },
			["Aceventuraa|pagle"] = { 10, 7, -4, 1296 },
			["Questopresto|nazgrim"] = { 9, 8, -34, 1120 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 760 },
			["Juicedaddy|pagle"] = { 7, 6, 15, 1157 },
			["Oneeightsèvn|pagle"] = { 11, 2, 140, 1257 },
			["Teatable|raden"] = { 13, 0, 71, 1242 },
			["Atiko|galakras"] = { 2, 10, -48, 993 },
			["Drzynphd|raden"] = { 11, 0, 68, 1264 },
			["Delvina|raden"] = { 6, 4, 6, 1138 },
			["Persa|nazgrim"] = { 2, 8, -48, 1329 },
			["Statticw|arugal-au"] = { 9, 1, 33, 950 },
			["Xatyka|pagle"] = { 6, 4, 12, 1137 },
			["Bigf|arugal-au"] = { 8, 1, 117, 759 },
			["Sniperfetzz|pagle"] = { 2, 7, -29, 1359 },
			["Theweave|raden"] = { 7, 2, 47, 1184 },
			["Xander|raden"] = { 7, 2, 64, 1184 },
			["Mwgødx|raden"] = { 4, 4, 6, 1344 },
			["Radendznuts|raden"] = { 7, 1, 76, 1280 },
			["Soyinfelíz|raden"] = { 4, 4, -19, 1305 },
			["Aronuti|lei-shen"] = { 0, 7, -27, 1216 },
			["Larvá|raden"] = { 5, 2, -21, 1305 },
			["ßxß|raden"] = { 5, 2, -26, 1417 },
			["Codiplay|pagle"] = { 2, 4, -14, 840 },
			["Holidayhamii|pagle"] = { 5, 1, 45, 45 },
			["Judaahh|arugal-au"] = { 1, 5, -28, 1251 },
			["Lapancha|pagle"] = { 1, 5, -31, 18 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 834 },
			["Absolutzero|nazgrim"] = { 4, 1, 18, 1371 },
			["Bamboi|pagle"] = { 3, 2, 36, 1235 },
			["Çlix|pagle"] = { 2, 3, 15, 1285 },
			["Horniaf|pagle"] = { 3, 2, 32, 1242 },
			["Jujubeanz|raden"] = { 2, 3, -5, 1231 },
			["Mossrt|raden"] = { 1, 4, -14, 1343 },
			["Smokinweedle|raden"] = { 2, 3, -11, 45 },
			["Gkazz|lei-shen"] = { 0, 4, -22, 1125 },
			["Heriberto|pagle"] = { 1, 3, 10, 1249 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 944 },
			["Technique|raden"] = { 2, 2, -6, 1195 },
			["Apechamp|raden"] = { 0, 3, -25, 1321 },
			["Daddypompum|raden"] = { 3, 0, 69, 1152 },
			["Destructorr|lei-shen"] = { 0, 3, -10, 1245 },
			["Mortalcrimes|nazgrim"] = { 0, 3, 0, 1169 },
			["Nilio|raden"] = { 0, 3, -22, 1061 },
			["Spongeboby|pagle"] = { 3, 0, 47, 1150 },
			["Sponsor|raden"] = { 3, 0, 29, 1122 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 1417 },
			["Ugoblindeez|nazgrim"] = { 0, 3, 0, 1141 },
			["Youcutebb|raden"] = { 3, 0, 35, 1118 },
			["Annikà|nazgrim"] = { 1, 1, 3, 945 },
			["Mikaylaa|raden"] = { 0, 2, -25, 1215 },
			["Mistortea|pagle"] = { 0, 2, -24, 1268 },
			["Musician|raden"] = { 2, 0, 9, 22 },
			["Putinga|pagle"] = { 1, 1, 13, 1249 },
			["Sponsorx|raden"] = { 0, 2, 0, 1319 },
			["Stealurgirl|raden"] = { 2, 0, 9, 21 },
			["Untaked|pagle"] = { 0, 2, -10, 1305 },
			["Xatica|pagle"] = { 0, 2, -22, 1219 },
			["Fctry|raden"] = { 1, 0, 6, 1044 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 13 },
			["Rëyy|raden"] = { 1, 0, 6, 1032 },
			["Sponsorz|raden"] = { 0, 1, -7, 1337 },
		},
		[2] = {
			["Ecafkcufhi|raden"] = { 0, 1, 0, 1157 },
			["Rëyy|raden"] = { 1, 0, 20, 1125 },
			["Tigrexwp|raden"] = { 1, 0, 23, 1125 },
		},
	},
}

