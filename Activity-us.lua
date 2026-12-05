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
	built = 1796432393,
	builtText = "2026-12-04 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 9, 2, 51, 45 },
			["Codiplay|pagle"] = { 6, 2, 32, 21 },
			["Bullshööt|galakras"] = { 4, 1, 28, 45 },
			["Drogon|immerseus"] = { 1, 3, -14, 52 },
			["Tharealnerds|pagle"] = { 1, 3, -11, 45 },
			["Holidayhamii|pagle"] = { 1, 2, -3, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 9, 2, 51, 45 },
			["Codiplay|pagle"] = { 6, 2, 32, 21 },
			["Tochinoshin|galakras"] = { 5, 1, 10, 76 },
			["Bullshööt|galakras"] = { 4, 1, 28, 45 },
			["Drogon|immerseus"] = { 1, 3, -14, 52 },
			["Tharealnerds|pagle"] = { 1, 3, -11, 45 },
			["Holidayhamii|pagle"] = { 1, 2, -3, 45 },
			["Bouddha|raden"] = { 0, 1, -9, 62 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 9, 2, 51, 45 },
			["Codiplay|pagle"] = { 7, 2, 40, 21 },
			["Tochinoshin|galakras"] = { 5, 1, 10, 76 },
			["Bullshööt|galakras"] = { 4, 1, 28, 45 },
			["Drogon|immerseus"] = { 1, 3, -14, 52 },
			["Tharealnerds|pagle"] = { 1, 3, -11, 45 },
			["Holidayhamii|pagle"] = { 1, 2, -3, 45 },
			["Bouddha|raden"] = { 0, 2, -17, 62 },
			["Nilio|raden"] = { 0, 1, -5, 225 },
			["Pablosanchez|raden"] = { 1, 0, 10, 237 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Sashastorm|pagle"] = { 2, 15, -14, 585 },
			["Holidayhamii|pagle"] = { 10, 6, 17, 45 },
			["Zuragoo|pagle"] = { 9, 2, 51, 45 },
			["Codiplay|pagle"] = { 7, 2, 40, 21 },
			["Nebuboom|nazgrim"] = { 8, 1, 32, 638 },
			["Thughero|raden"] = { 8, 1, 36, 585 },
			["Tochinoshin|galakras"] = { 5, 1, 10, 76 },
			["Bullshööt|galakras"] = { 4, 1, 28, 45 },
			["Drogon|immerseus"] = { 1, 3, -14, 52 },
			["Tharealnerds|pagle"] = { 1, 3, -11, 45 },
			["Bouddha|raden"] = { 0, 2, -17, 62 },
			["Euspy|raden"] = { 1, 0, 18, 681 },
			["Nilio|raden"] = { 0, 1, -5, 225 },
			["Pablosanchez|raden"] = { 1, 0, 10, 237 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 39, 31, 36, 45 },
			["Musician|raden"] = { 20, 16, -37, 945 },
			["Nebuboom|nazgrim"] = { 15, 21, -7, 638 },
			["Stealurgirl|raden"] = { 20, 16, -37, 945 },
			["Lunchmeat|nazgrim"] = { 14, 18, 104, 765 },
			["Holidayhamii|pagle"] = { 13, 16, -5, 45 },
			["Tharealnerds|pagle"] = { 9, 16, -41, 45 },
			["Atreyuz|galakras"] = { 12, 12, -20, 1119 },
			["Dankenbrew|lei-shen"] = { 12, 12, -20, 1113 },
			["Drogon|immerseus"] = { 8, 14, -56, 52 },
			["Atiko|galakras"] = { 13, 7, 84, 990 },
			["Damacus|raden"] = { 12, 5, 104, 1143 },
			["Hoo|raden"] = { 7, 10, 13, 926 },
			["Qrux|pagle"] = { 12, 5, 107, 1141 },
			["Sashastorm|pagle"] = { 2, 15, -14, 585 },
			["Guanyîn|raden"] = { 7, 9, -11, 986 },
			["Pablosanchez|raden"] = { 11, 5, 98, 237 },
			["Gelonad|raden"] = { 10, 5, 175, 1132 },
			["Juicedaddy|pagle"] = { 8, 7, -14, 926 },
			["Efekz|immerseus"] = { 8, 6, 44, 1350 },
			["Suxatheals|pagle"] = { 8, 6, 32, 1305 },
			["Trapfiendx|raden"] = { 10, 4, 66, 1203 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 765 },
			["Jujubeanz|raden"] = { 6, 7, 49, 1212 },
			["Thughero|raden"] = { 9, 4, 25, 585 },
			["Sponsor|raden"] = { 5, 6, -42, 1223 },
			["Stattic|arugal-au"] = { 5, 6, -19, 954 },
			["Youcutebb|raden"] = { 5, 6, -30, 1224 },
			["Codiplay|pagle"] = { 7, 2, 40, 21 },
			["Fingerplay|galakras"] = { 3, 6, 12, 1354 },
			["Nilio|raden"] = { 2, 7, -2, 225 },
			["Pisch|arugal-au"] = { 6, 3, 36, 951 },
			["Scarykitty|raden"] = { 7, 2, 2, 962 },
			["Sifus|pagle"] = { 6, 3, 38, 945 },
			["Brutasaurus|galakras"] = { 2, 6, -53, 1248 },
			["Delvina|raden"] = { 4, 4, -24, 1125 },
			["Firecano|raden"] = { 3, 5, -61, 1359 },
			["Gogo|raden"] = { 0, 8, -72, 998 },
			["Iloveyouxx|raden"] = { 2, 6, 14, 1305 },
			["Thebteam|pagle"] = { 7, 1, 152, 1211 },
			["Xatyka|pagle"] = { 4, 4, -22, 1125 },
			["Yuriyumi|raden"] = { 7, 1, 39, 1217 },
			["Garnaby|pagle"] = { 2, 4, 20, 1245 },
			["Heriberto|pagle"] = { 1, 5, 13, 1250 },
			["Jáffáar|raden"] = { 4, 2, 50, 1414 },
			["Questopresto|nazgrim"] = { 5, 1, 40, 1139 },
			["Smokinweedle|raden"] = { 1, 5, -41, 1411 },
			["Someidiot|raden"] = { 4, 2, 17, 1413 },
			["Tochinoshin|galakras"] = { 5, 1, 10, 76 },
			["Untaked|pagle"] = { 1, 5, -11, 1249 },
			["Bullshööt|galakras"] = { 4, 1, 28, 45 },
			["Jimcramer|raden"] = { 3, 2, -14, 1125 },
			["Slumpfoo|raden"] = { 3, 2, 21, 1010 },
			["Teatable|raden"] = { 5, 0, 12, 1054 },
			["Zappytits|galakras"] = { 1, 4, -9, 1260 },
			["Forbes|pagle"] = { 3, 1, 56, 1390 },
			["Nvxl|pagle"] = { 4, 0, 40, 1343 },
			["Radendznuts|raden"] = { 2, 2, 11, 996 },
			["Sandbunny|pagle"] = { 2, 2, -6, 1305 },
			["Tháíladybøi|pagle"] = { 3, 1, 33, 1395 },
			["Whatafear|pagle"] = { 2, 2, 27, 1191 },
			["Absolutzero|nazgrim"] = { 0, 3, -30, 1330 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 17, 1423 },
			["Bigf|arugal-au"] = { 3, 0, 32, 925 },
			["Fctry|raden"] = { 0, 3, -29, 1186 },
			["Kushgodx|raden"] = { 2, 1, 13, 1270 },
			["Rëyy|raden"] = { 0, 3, -27, 1125 },
			["Shanktits|galakras"] = { 1, 2, -3, 1248 },
			["Statticw|arugal-au"] = { 3, 0, 24, 1037 },
			["Virtuoso|raden"] = { 3, 0, 17, 1423 },
			["Bouddha|raden"] = { 0, 2, -17, 62 },
			["Lôukî|pagle"] = { 0, 2, -9, 1305 },
			["Reflex|raden"] = { 0, 2, 0, 1043 },
			["Artlight|nazgrim"] = { 0, 1, -16, 1305 },
			["Chotter|pagle"] = { 1, 0, 21, 1184 },
			["Daddypompum|raden"] = { 1, 0, 23, 1159 },
			["Euspy|raden"] = { 1, 0, 18, 681 },
			["Iceinurface|pagle"] = { 0, 1, -5, 1305 },
			["Sanachikito|pagle"] = { 0, 1, -3, 1418 },
			["Spongeboby|pagle"] = { 1, 0, 14, 1125 },
		},
	},
}

