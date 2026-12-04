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
	built = 1796342390,
	builtText = "2026-12-03 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Phugoid|pagle"] = { 2, 16, 43, 702 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 700 },
			["Sifus|pagle"] = { 9, 4, 54, 705 },
			["Bigf|arugal-au"] = { 8, 1, 117, 699 },
			["Ynweaver|nazgrim"] = { 5, 1, 94, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Pisch|arugal-au"] = { 28, 24, 13, 722 },
			["Äñtòñçhígûrh|raden"] = { 24, 17, 116, 1002 },
			["Virtuoso|raden"] = { 24, 17, 116, 1002 },
			["Atreyuz|galakras"] = { 16, 21, -6, 1004 },
			["Dankenbrew|lei-shen"] = { 16, 21, -7, 1011 },
			["Sifus|pagle"] = { 19, 17, 34, 705 },
			["Phugoid|pagle"] = { 7, 24, 127, 702 },
			["Ecafkcufhi|raden"] = { 11, 17, -57, 1013 },
			["Guanyîn|raden"] = { 14, 11, 82, 1096 },
			["Ynweaver|nazgrim"] = { 19, 3, 373, 705 },
			["Bàng|galakras"] = { 14, 7, 8, 1163 },
			["Bettyrage|nazgrim"] = { 8, 12, 44, 901 },
			["Roaches|raden"] = { 8, 12, 7, 1142 },
			["Zuragoo|pagle"] = { 7, 12, -23, 888 },
			["Aceventuraa|pagle"] = { 10, 7, -4, 1236 },
			["Questopresto|nazgrim"] = { 9, 8, -34, 1060 },
			["Mòónfirebeam|raden"] = { 10, 5, 10, 700 },
			["Tharealnerds|pagle"] = { 5, 10, -43, 1225 },
			["Juicedaddy|pagle"] = { 7, 6, 15, 1097 },
			["Oneeightsèvn|pagle"] = { 11, 2, 140, 1197 },
			["Teatable|raden"] = { 13, 0, 71, 1182 },
			["Atiko|galakras"] = { 2, 10, -48, 933 },
			["Radendznuts|raden"] = { 7, 5, 62, 1220 },
			["Drzynphd|raden"] = { 11, 0, 68, 1204 },
			["Delvina|raden"] = { 6, 4, 6, 1078 },
			["Persa|nazgrim"] = { 2, 8, -48, 1269 },
			["Statticw|arugal-au"] = { 9, 1, 33, 890 },
			["Xatyka|pagle"] = { 6, 4, 12, 1077 },
			["Bigf|arugal-au"] = { 8, 1, 117, 699 },
			["Sniperfetzz|pagle"] = { 2, 7, -29, 1299 },
			["Theweave|raden"] = { 7, 2, 47, 1124 },
			["Xander|raden"] = { 7, 2, 64, 1124 },
			["Mwgødx|raden"] = { 4, 4, 6, 1284 },
			["Soyinfelíz|raden"] = { 4, 4, -19, 1245 },
			["Aronuti|lei-shen"] = { 0, 7, -27, 1157 },
			["Larvá|raden"] = { 5, 2, -21, 1245 },
			["ßxß|raden"] = { 5, 2, -26, 1357 },
			["Codiplay|pagle"] = { 2, 4, -14, 780 },
			["Judaahh|arugal-au"] = { 1, 5, -28, 1192 },
			["Nebupeach|nazgrim"] = { 5, 1, 14, 774 },
			["Absolutzero|nazgrim"] = { 4, 1, 18, 1311 },
			["Bamboi|pagle"] = { 3, 2, 36, 1175 },
			["Çlix|pagle"] = { 2, 3, 15, 1225 },
			["Holidayhamii|pagle"] = { 4, 1, 33, 1344 },
			["Horniaf|pagle"] = { 3, 2, 32, 1182 },
			["Jujubeanz|raden"] = { 2, 3, -5, 1171 },
			["Mossrt|raden"] = { 1, 4, -14, 1283 },
			["Gkazz|lei-shen"] = { 0, 4, -22, 1065 },
			["Heriberto|pagle"] = { 1, 3, 10, 1189 },
			["Ibuildwalls|pagle"] = { 2, 2, 37, 885 },
			["Technique|raden"] = { 2, 2, -6, 1135 },
			["Apechamp|raden"] = { 0, 3, -25, 1261 },
			["Daddypompum|raden"] = { 3, 0, 69, 1092 },
			["Destructorr|lei-shen"] = { 0, 3, -10, 1185 },
			["Mortalcrimes|nazgrim"] = { 0, 3, 0, 1109 },
			["Nilio|raden"] = { 0, 3, -22, 1001 },
			["Spongeboby|pagle"] = { 3, 0, 47, 1090 },
			["Sponsor|raden"] = { 3, 0, 29, 1062 },
			["Tochinoshin|galakras"] = { 0, 3, -32, 1357 },
			["Ugoblindeez|nazgrim"] = { 0, 3, 0, 1081 },
			["Youcutebb|raden"] = { 3, 0, 35, 1058 },
			["Annikà|nazgrim"] = { 1, 1, 3, 885 },
			["Mikaylaa|raden"] = { 0, 2, -25, 1155 },
			["Mistortea|pagle"] = { 0, 2, -24, 1208 },
			["Putinga|pagle"] = { 1, 1, 13, 1189 },
			["Sponsorx|raden"] = { 0, 2, 0, 1259 },
			["Untaked|pagle"] = { 0, 2, -10, 1245 },
			["Xatica|pagle"] = { 0, 2, -22, 1159 },
			["Fctry|raden"] = { 1, 0, 6, 984 },
			["Rëyy|raden"] = { 1, 0, 6, 972 },
			["Sponsorz|raden"] = { 0, 1, -7, 1277 },
		},
		[2] = {
			["Ecafkcufhi|raden"] = { 0, 1, 0, 1097 },
			["Rëyy|raden"] = { 1, 0, 20, 1065 },
			["Tigrexwp|raden"] = { 1, 0, 23, 1065 },
		},
	},
}

