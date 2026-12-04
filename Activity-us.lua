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
	built = 1796425193,
	builtText = "2026-12-04 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bouddha|raden"] = { 0, 1, -8, 121 },
			["Codiplay|pagle"] = { 1, 0, 8, 105 },
			["Nilio|raden"] = { 0, 1, -5, 105 },
			["Pablosanchez|raden"] = { 1, 0, 10, 117 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bouddha|raden"] = { 0, 1, -8, 121 },
			["Codiplay|pagle"] = { 1, 0, 8, 105 },
			["Nilio|raden"] = { 0, 1, -5, 105 },
			["Pablosanchez|raden"] = { 1, 0, 10, 117 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Holidayhamii|pagle"] = { 9, 8, -10, 465 },
			["Sashastorm|pagle"] = { 2, 15, -14, 465 },
			["Nebuboom|nazgrim"] = { 8, 1, 32, 518 },
			["Thughero|raden"] = { 8, 1, 36, 465 },
			["Lunchmeat|nazgrim"] = { 5, 2, 27, 645 },
			["Bouddha|raden"] = { 0, 1, -8, 121 },
			["Codiplay|pagle"] = { 1, 0, 8, 105 },
			["Euspy|raden"] = { 1, 0, 18, 561 },
			["Nilio|raden"] = { 0, 1, -5, 105 },
			["Pablosanchez|raden"] = { 1, 0, 10, 117 },
			["Ynweaver|nazgrim"] = { 0, 1, 0, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 30, 29, -15, 786 },
			["Musician|raden"] = { 22, 16, -28, 825 },
			["Stealurgirl|raden"] = { 22, 16, -28, 825 },
			["Nebuboom|nazgrim"] = { 15, 21, -7, 518 },
			["Lunchmeat|nazgrim"] = { 14, 18, 104, 645 },
			["Holidayhamii|pagle"] = { 13, 14, 10, 465 },
			["Atreyuz|galakras"] = { 12, 12, -20, 999 },
			["Dankenbrew|lei-shen"] = { 12, 12, -20, 993 },
			["Tharealnerds|pagle"] = { 8, 16, -40, 1127 },
			["Atiko|galakras"] = { 13, 7, 84, 870 },
			["Drogon|immerseus"] = { 7, 11, -42, 1128 },
			["Damacus|raden"] = { 12, 5, 104, 1023 },
			["Hoo|raden"] = { 7, 10, 13, 806 },
			["Qrux|pagle"] = { 12, 5, 107, 1021 },
			["Sashastorm|pagle"] = { 2, 15, -14, 465 },
			["Guanyîn|raden"] = { 7, 9, -11, 866 },
			["Pablosanchez|raden"] = { 11, 5, 98, 117 },
			["Gelonad|raden"] = { 10, 5, 175, 1012 },
			["Juicedaddy|pagle"] = { 8, 7, -14, 806 },
			["Efekz|immerseus"] = { 8, 6, 44, 1230 },
			["Suxatheals|pagle"] = { 8, 6, 32, 1185 },
			["Trapfiendx|raden"] = { 10, 4, 66, 1083 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 645 },
			["Jujubeanz|raden"] = { 6, 7, 49, 1092 },
			["Thughero|raden"] = { 9, 4, 25, 465 },
			["Smokinweedle|raden"] = { 3, 8, -52, 1291 },
			["Sponsor|raden"] = { 5, 6, -42, 1103 },
			["Stattic|arugal-au"] = { 5, 6, -19, 834 },
			["Youcutebb|raden"] = { 5, 6, -30, 1104 },
			["Fingerplay|galakras"] = { 3, 6, 12, 1234 },
			["Nilio|raden"] = { 2, 7, -2, 105 },
			["Pisch|arugal-au"] = { 6, 3, 36, 831 },
			["Scarykitty|raden"] = { 7, 2, 2, 842 },
			["Sifus|pagle"] = { 6, 3, 38, 825 },
			["Brutasaurus|galakras"] = { 2, 6, -53, 1128 },
			["Delvina|raden"] = { 4, 4, -24, 1005 },
			["Firecano|raden"] = { 3, 5, -61, 1239 },
			["Gogo|raden"] = { 0, 8, -72, 878 },
			["Iloveyouxx|raden"] = { 2, 6, 14, 1185 },
			["Thebteam|pagle"] = { 7, 1, 152, 1091 },
			["Xatyka|pagle"] = { 4, 4, -22, 1005 },
			["Yuriyumi|raden"] = { 7, 1, 39, 1097 },
			["Garnaby|pagle"] = { 2, 4, 20, 1125 },
			["Heriberto|pagle"] = { 1, 5, 13, 1130 },
			["Jáffáar|raden"] = { 4, 2, 50, 1294 },
			["Lapancha|pagle"] = { 1, 5, -31, 1339 },
			["Questopresto|nazgrim"] = { 5, 1, 40, 1019 },
			["Someidiot|raden"] = { 4, 2, 17, 1293 },
			["Untaked|pagle"] = { 1, 5, -11, 1129 },
			["Jimcramer|raden"] = { 3, 2, -14, 1005 },
			["Slumpfoo|raden"] = { 3, 2, 21, 890 },
			["Teatable|raden"] = { 5, 0, 12, 934 },
			["Zappytits|galakras"] = { 1, 4, -9, 1140 },
			["Forbes|pagle"] = { 3, 1, 56, 1270 },
			["Nvxl|pagle"] = { 4, 0, 40, 1223 },
			["Radendznuts|raden"] = { 2, 2, 11, 876 },
			["Sandbunny|pagle"] = { 2, 2, -6, 1185 },
			["Tháíladybøi|pagle"] = { 3, 1, 33, 1275 },
			["Whatafear|pagle"] = { 2, 2, 27, 1071 },
			["Absolutzero|nazgrim"] = { 0, 3, -30, 1210 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 17, 1303 },
			["Bigf|arugal-au"] = { 3, 0, 32, 805 },
			["Fctry|raden"] = { 0, 3, -29, 1066 },
			["Kushgodx|raden"] = { 2, 1, 13, 1150 },
			["Rëyy|raden"] = { 0, 3, -27, 1005 },
			["Shanktits|galakras"] = { 1, 2, -3, 1128 },
			["Statticw|arugal-au"] = { 3, 0, 24, 917 },
			["Virtuoso|raden"] = { 3, 0, 17, 1303 },
			["Lôukî|pagle"] = { 0, 2, -9, 1185 },
			["Reflex|raden"] = { 0, 2, 0, 923 },
			["Artlight|nazgrim"] = { 0, 1, -16, 1185 },
			["Bouddha|raden"] = { 0, 1, -8, 121 },
			["Chotter|pagle"] = { 1, 0, 21, 1064 },
			["Codiplay|pagle"] = { 1, 0, 8, 105 },
			["Daddypompum|raden"] = { 1, 0, 23, 1039 },
			["Euspy|raden"] = { 1, 0, 18, 561 },
			["Iceinurface|pagle"] = { 0, 1, -5, 1185 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 1333 },
			["Sanachikito|pagle"] = { 0, 1, -3, 1298 },
			["Spongeboby|pagle"] = { 1, 0, 14, 1005 },
		},
	},
}

