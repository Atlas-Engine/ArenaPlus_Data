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
	built = 1796428795,
	builtText = "2026-12-04 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Tochinoshin|galakras"] = { 5, 1, 10, 16 },
			["Bouddha|raden"] = { 0, 1, -9, 2 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Tochinoshin|galakras"] = { 5, 1, 10, 16 },
			["Bouddha|raden"] = { 0, 1, -9, 2 },
			["Codiplay|pagle"] = { 1, 0, 8, 165 },
			["Nilio|raden"] = { 0, 1, -5, 165 },
			["Pablosanchez|raden"] = { 1, 0, 10, 177 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Tochinoshin|galakras"] = { 5, 1, 10, 16 },
			["Bouddha|raden"] = { 0, 2, -17, 2 },
			["Codiplay|pagle"] = { 1, 0, 8, 165 },
			["Nilio|raden"] = { 0, 1, -5, 165 },
			["Pablosanchez|raden"] = { 1, 0, 10, 177 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Sashastorm|pagle"] = { 2, 15, -14, 525 },
			["Holidayhamii|pagle"] = { 9, 4, 20, 525 },
			["Nebuboom|nazgrim"] = { 8, 1, 32, 578 },
			["Thughero|raden"] = { 8, 1, 36, 525 },
			["Lunchmeat|nazgrim"] = { 5, 2, 27, 705 },
			["Tochinoshin|galakras"] = { 5, 1, 10, 16 },
			["Bouddha|raden"] = { 0, 2, -17, 2 },
			["Codiplay|pagle"] = { 1, 0, 8, 165 },
			["Euspy|raden"] = { 1, 0, 18, 621 },
			["Nilio|raden"] = { 0, 1, -5, 165 },
			["Pablosanchez|raden"] = { 1, 0, 10, 177 },
			["Ynweaver|nazgrim"] = { 0, 1, 0, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 30, 29, -15, 846 },
			["Musician|raden"] = { 22, 16, -28, 885 },
			["Stealurgirl|raden"] = { 22, 16, -28, 885 },
			["Nebuboom|nazgrim"] = { 15, 21, -7, 578 },
			["Lunchmeat|nazgrim"] = { 14, 18, 104, 705 },
			["Holidayhamii|pagle"] = { 13, 14, 10, 525 },
			["Atreyuz|galakras"] = { 12, 12, -20, 1059 },
			["Dankenbrew|lei-shen"] = { 12, 12, -20, 1053 },
			["Tharealnerds|pagle"] = { 8, 16, -40, 1187 },
			["Atiko|galakras"] = { 13, 7, 84, 930 },
			["Drogon|immerseus"] = { 7, 11, -42, 1188 },
			["Damacus|raden"] = { 12, 5, 104, 1083 },
			["Hoo|raden"] = { 7, 10, 13, 866 },
			["Qrux|pagle"] = { 12, 5, 107, 1081 },
			["Sashastorm|pagle"] = { 2, 15, -14, 525 },
			["Guanyîn|raden"] = { 7, 9, -11, 926 },
			["Pablosanchez|raden"] = { 11, 5, 98, 177 },
			["Gelonad|raden"] = { 10, 5, 175, 1072 },
			["Juicedaddy|pagle"] = { 8, 7, -14, 866 },
			["Efekz|immerseus"] = { 8, 6, 44, 1290 },
			["Suxatheals|pagle"] = { 8, 6, 32, 1245 },
			["Trapfiendx|raden"] = { 10, 4, 66, 1143 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 705 },
			["Jujubeanz|raden"] = { 6, 7, 49, 1152 },
			["Thughero|raden"] = { 9, 4, 25, 525 },
			["Smokinweedle|raden"] = { 3, 8, -52, 1351 },
			["Sponsor|raden"] = { 5, 6, -42, 1163 },
			["Stattic|arugal-au"] = { 5, 6, -19, 894 },
			["Youcutebb|raden"] = { 5, 6, -30, 1164 },
			["Fingerplay|galakras"] = { 3, 6, 12, 1294 },
			["Nilio|raden"] = { 2, 7, -2, 165 },
			["Pisch|arugal-au"] = { 6, 3, 36, 891 },
			["Scarykitty|raden"] = { 7, 2, 2, 902 },
			["Sifus|pagle"] = { 6, 3, 38, 885 },
			["Brutasaurus|galakras"] = { 2, 6, -53, 1188 },
			["Delvina|raden"] = { 4, 4, -24, 1065 },
			["Firecano|raden"] = { 3, 5, -61, 1300 },
			["Gogo|raden"] = { 0, 8, -72, 938 },
			["Iloveyouxx|raden"] = { 2, 6, 14, 1245 },
			["Thebteam|pagle"] = { 7, 1, 152, 1151 },
			["Xatyka|pagle"] = { 4, 4, -22, 1065 },
			["Yuriyumi|raden"] = { 7, 1, 39, 1157 },
			["Garnaby|pagle"] = { 2, 4, 20, 1185 },
			["Heriberto|pagle"] = { 1, 5, 13, 1190 },
			["Jáffáar|raden"] = { 4, 2, 50, 1354 },
			["Lapancha|pagle"] = { 1, 5, -31, 1399 },
			["Questopresto|nazgrim"] = { 5, 1, 40, 1079 },
			["Someidiot|raden"] = { 4, 2, 17, 1353 },
			["Tochinoshin|galakras"] = { 5, 1, 10, 16 },
			["Untaked|pagle"] = { 1, 5, -11, 1189 },
			["Jimcramer|raden"] = { 3, 2, -14, 1065 },
			["Slumpfoo|raden"] = { 3, 2, 21, 950 },
			["Teatable|raden"] = { 5, 0, 12, 994 },
			["Zappytits|galakras"] = { 1, 4, -9, 1200 },
			["Forbes|pagle"] = { 3, 1, 56, 1330 },
			["Nvxl|pagle"] = { 4, 0, 40, 1283 },
			["Radendznuts|raden"] = { 2, 2, 11, 936 },
			["Sandbunny|pagle"] = { 2, 2, -6, 1245 },
			["Tháíladybøi|pagle"] = { 3, 1, 33, 1335 },
			["Whatafear|pagle"] = { 2, 2, 27, 1131 },
			["Absolutzero|nazgrim"] = { 0, 3, -30, 1270 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 17, 1363 },
			["Bigf|arugal-au"] = { 3, 0, 32, 865 },
			["Fctry|raden"] = { 0, 3, -29, 1126 },
			["Kushgodx|raden"] = { 2, 1, 13, 1210 },
			["Rëyy|raden"] = { 0, 3, -27, 1065 },
			["Shanktits|galakras"] = { 1, 2, -3, 1188 },
			["Statticw|arugal-au"] = { 3, 0, 24, 977 },
			["Virtuoso|raden"] = { 3, 0, 17, 1363 },
			["Bouddha|raden"] = { 0, 2, -17, 2 },
			["Lôukî|pagle"] = { 0, 2, -9, 1245 },
			["Reflex|raden"] = { 0, 2, 0, 983 },
			["Artlight|nazgrim"] = { 0, 1, -16, 1245 },
			["Chotter|pagle"] = { 1, 0, 21, 1124 },
			["Codiplay|pagle"] = { 1, 0, 8, 165 },
			["Daddypompum|raden"] = { 1, 0, 23, 1099 },
			["Euspy|raden"] = { 1, 0, 18, 621 },
			["Iceinurface|pagle"] = { 0, 1, -5, 1245 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 1393 },
			["Sanachikito|pagle"] = { 0, 1, -3, 1358 },
			["Spongeboby|pagle"] = { 1, 0, 14, 1065 },
		},
	},
}

