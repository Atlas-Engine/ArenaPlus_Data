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
	built = 1796417993,
	builtText = "2026-12-04 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sashastorm|pagle"] = { 2, 15, -14, 345 },
			["Holidayhamii|pagle"] = { 9, 4, 20, 345 },
			["Thughero|raden"] = { 8, 1, 36, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 15, 21, -7, 398 },
			["Holidayhamii|pagle"] = { 11, 11, -2, 345 },
			["Musician|raden"] = { 11, 8, 0, 705 },
			["Stealurgirl|raden"] = { 11, 8, 0, 705 },
			["Zuragoo|pagle"] = { 11, 8, 6, 666 },
			["Hoo|raden"] = { 7, 10, 13, 686 },
			["Sashastorm|pagle"] = { 2, 15, -14, 345 },
			["Lunchmeat|nazgrim"] = { 6, 9, 2, 525 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 525 },
			["Stattic|arugal-au"] = { 5, 6, -19, 714 },
			["Pisch|arugal-au"] = { 6, 3, 36, 711 },
			["Sifus|pagle"] = { 6, 3, 38, 705 },
			["Thughero|raden"] = { 8, 1, 36, 345 },
			["Bigf|arugal-au"] = { 3, 0, 32, 685 },
			["Juicedaddy|pagle"] = { 3, 0, 9, 686 },
			["Euspy|raden"] = { 1, 0, 18, 441 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 30, 29, -15, 666 },
			["Musician|raden"] = { 22, 16, -28, 705 },
			["Stealurgirl|raden"] = { 22, 16, -28, 705 },
			["Nebuboom|nazgrim"] = { 15, 21, -7, 398 },
			["Lunchmeat|nazgrim"] = { 14, 18, 104, 525 },
			["Holidayhamii|pagle"] = { 13, 14, 10, 345 },
			["Atreyuz|galakras"] = { 12, 12, -20, 879 },
			["Dankenbrew|lei-shen"] = { 12, 12, -20, 873 },
			["Tharealnerds|pagle"] = { 8, 16, -40, 1007 },
			["Atiko|galakras"] = { 13, 7, 84, 750 },
			["Drogon|immerseus"] = { 7, 11, -42, 1008 },
			["Damacus|raden"] = { 12, 5, 104, 903 },
			["Hoo|raden"] = { 7, 10, 13, 686 },
			["Qrux|pagle"] = { 12, 5, 107, 901 },
			["Sashastorm|pagle"] = { 2, 15, -14, 345 },
			["Guanyîn|raden"] = { 7, 9, -11, 746 },
			["Gelonad|raden"] = { 10, 5, 175, 892 },
			["Juicedaddy|pagle"] = { 8, 7, -14, 686 },
			["Pablosanchez|raden"] = { 10, 5, 88, 890 },
			["Efekz|immerseus"] = { 8, 6, 44, 1110 },
			["Suxatheals|pagle"] = { 8, 6, 32, 1065 },
			["Trapfiendx|raden"] = { 10, 4, 66, 963 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 525 },
			["Jujubeanz|raden"] = { 6, 7, 49, 972 },
			["Thughero|raden"] = { 9, 4, 25, 345 },
			["Smokinweedle|raden"] = { 3, 8, -52, 1171 },
			["Sponsor|raden"] = { 5, 6, -42, 983 },
			["Stattic|arugal-au"] = { 5, 6, -19, 714 },
			["Youcutebb|raden"] = { 5, 6, -30, 984 },
			["Fingerplay|galakras"] = { 3, 6, 12, 1114 },
			["Pisch|arugal-au"] = { 6, 3, 36, 711 },
			["Scarykitty|raden"] = { 7, 2, 2, 722 },
			["Sifus|pagle"] = { 6, 3, 38, 705 },
			["Brutasaurus|galakras"] = { 2, 6, -53, 1008 },
			["Delvina|raden"] = { 4, 4, -24, 885 },
			["Firecano|raden"] = { 3, 5, -61, 1119 },
			["Gogo|raden"] = { 0, 8, -72, 758 },
			["Iloveyouxx|raden"] = { 2, 6, 14, 1065 },
			["Nilio|raden"] = { 2, 6, 3, 835 },
			["Thebteam|pagle"] = { 7, 1, 152, 971 },
			["Xatyka|pagle"] = { 4, 4, -22, 885 },
			["Yuriyumi|raden"] = { 7, 1, 39, 977 },
			["Garnaby|pagle"] = { 2, 4, 20, 1005 },
			["Heriberto|pagle"] = { 1, 5, 13, 1010 },
			["Jáffáar|raden"] = { 4, 2, 50, 1174 },
			["Lapancha|pagle"] = { 1, 5, -31, 1219 },
			["Questopresto|nazgrim"] = { 5, 1, 40, 899 },
			["Someidiot|raden"] = { 4, 2, 17, 1173 },
			["Untaked|pagle"] = { 1, 5, -11, 1009 },
			["Jimcramer|raden"] = { 3, 2, -14, 885 },
			["Slumpfoo|raden"] = { 3, 2, 21, 770 },
			["Teatable|raden"] = { 5, 0, 12, 814 },
			["Zappytits|galakras"] = { 1, 4, -9, 1020 },
			["Forbes|pagle"] = { 3, 1, 56, 1150 },
			["Nvxl|pagle"] = { 4, 0, 40, 1103 },
			["Radendznuts|raden"] = { 2, 2, 11, 756 },
			["Sandbunny|pagle"] = { 2, 2, -6, 1065 },
			["Tháíladybøi|pagle"] = { 3, 1, 33, 1155 },
			["Whatafear|pagle"] = { 2, 2, 27, 951 },
			["Absolutzero|nazgrim"] = { 0, 3, -30, 1090 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 17, 1183 },
			["Bigf|arugal-au"] = { 3, 0, 32, 685 },
			["Fctry|raden"] = { 0, 3, -29, 946 },
			["Kushgodx|raden"] = { 2, 1, 13, 1030 },
			["Rëyy|raden"] = { 0, 3, -27, 885 },
			["Shanktits|galakras"] = { 1, 2, -3, 1008 },
			["Statticw|arugal-au"] = { 3, 0, 24, 797 },
			["Virtuoso|raden"] = { 3, 0, 17, 1183 },
			["Lôukî|pagle"] = { 0, 2, -9, 1065 },
			["Reflex|raden"] = { 0, 2, 0, 803 },
			["Artlight|nazgrim"] = { 0, 1, -16, 1065 },
			["Chotter|pagle"] = { 1, 0, 21, 944 },
			["Daddypompum|raden"] = { 1, 0, 23, 919 },
			["Euspy|raden"] = { 1, 0, 18, 441 },
			["Iceinurface|pagle"] = { 0, 1, -5, 1065 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 1213 },
			["Sanachikito|pagle"] = { 0, 1, -3, 1178 },
			["Spongeboby|pagle"] = { 1, 0, 14, 885 },
		},
	},
}

