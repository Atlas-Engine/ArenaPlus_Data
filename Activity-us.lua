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
	built = 1796421597,
	builtText = "2026-12-04 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Codiplay|pagle"] = { 1, 0, 8, 45 },
			["Nilio|raden"] = { 0, 1, -5, 45 },
			["Pablosanchez|raden"] = { 1, 0, 10, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bouddha|raden"] = { 0, 1, -8, 61 },
			["Codiplay|pagle"] = { 1, 0, 8, 45 },
			["Nilio|raden"] = { 0, 1, -5, 45 },
			["Pablosanchez|raden"] = { 1, 0, 10, 57 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bouddha|raden"] = { 0, 1, -8, 61 },
			["Codiplay|pagle"] = { 1, 0, 8, 45 },
			["Nilio|raden"] = { 0, 1, -5, 45 },
			["Pablosanchez|raden"] = { 1, 0, 10, 57 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Holidayhamii|pagle"] = { 9, 8, -10, 405 },
			["Sashastorm|pagle"] = { 2, 15, -14, 405 },
			["Nebuboom|nazgrim"] = { 9, 4, 23, 458 },
			["Thughero|raden"] = { 8, 1, 36, 405 },
			["Lunchmeat|nazgrim"] = { 5, 2, 27, 585 },
			["Bouddha|raden"] = { 0, 1, -8, 61 },
			["Codiplay|pagle"] = { 1, 0, 8, 45 },
			["Euspy|raden"] = { 1, 0, 18, 501 },
			["Nilio|raden"] = { 0, 1, -5, 45 },
			["Pablosanchez|raden"] = { 1, 0, 10, 57 },
			["Ynweaver|nazgrim"] = { 0, 1, 0, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 30, 29, -15, 726 },
			["Musician|raden"] = { 22, 16, -28, 765 },
			["Stealurgirl|raden"] = { 22, 16, -28, 765 },
			["Nebuboom|nazgrim"] = { 15, 21, -7, 458 },
			["Lunchmeat|nazgrim"] = { 14, 18, 104, 585 },
			["Holidayhamii|pagle"] = { 13, 14, 10, 405 },
			["Atreyuz|galakras"] = { 12, 12, -20, 939 },
			["Dankenbrew|lei-shen"] = { 12, 12, -20, 933 },
			["Tharealnerds|pagle"] = { 8, 16, -40, 1067 },
			["Atiko|galakras"] = { 13, 7, 84, 810 },
			["Drogon|immerseus"] = { 7, 11, -42, 1068 },
			["Damacus|raden"] = { 12, 5, 104, 963 },
			["Hoo|raden"] = { 7, 10, 13, 746 },
			["Qrux|pagle"] = { 12, 5, 107, 961 },
			["Sashastorm|pagle"] = { 2, 15, -14, 405 },
			["Guanyîn|raden"] = { 7, 9, -11, 806 },
			["Pablosanchez|raden"] = { 11, 5, 98, 57 },
			["Gelonad|raden"] = { 10, 5, 175, 952 },
			["Juicedaddy|pagle"] = { 8, 7, -14, 746 },
			["Efekz|immerseus"] = { 8, 6, 44, 1171 },
			["Suxatheals|pagle"] = { 8, 6, 32, 1125 },
			["Trapfiendx|raden"] = { 10, 4, 66, 1023 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 585 },
			["Jujubeanz|raden"] = { 6, 7, 49, 1032 },
			["Thughero|raden"] = { 9, 4, 25, 405 },
			["Smokinweedle|raden"] = { 3, 8, -52, 1231 },
			["Sponsor|raden"] = { 5, 6, -42, 1043 },
			["Stattic|arugal-au"] = { 5, 6, -19, 774 },
			["Youcutebb|raden"] = { 5, 6, -30, 1044 },
			["Fingerplay|galakras"] = { 3, 6, 12, 1174 },
			["Nilio|raden"] = { 2, 7, -2, 45 },
			["Pisch|arugal-au"] = { 6, 3, 36, 771 },
			["Scarykitty|raden"] = { 7, 2, 2, 782 },
			["Sifus|pagle"] = { 6, 3, 38, 765 },
			["Brutasaurus|galakras"] = { 2, 6, -53, 1068 },
			["Delvina|raden"] = { 4, 4, -24, 945 },
			["Firecano|raden"] = { 3, 5, -61, 1180 },
			["Gogo|raden"] = { 0, 8, -72, 818 },
			["Iloveyouxx|raden"] = { 2, 6, 14, 1125 },
			["Thebteam|pagle"] = { 7, 1, 152, 1031 },
			["Xatyka|pagle"] = { 4, 4, -22, 945 },
			["Yuriyumi|raden"] = { 7, 1, 39, 1037 },
			["Garnaby|pagle"] = { 2, 4, 20, 1065 },
			["Heriberto|pagle"] = { 1, 5, 13, 1070 },
			["Jáffáar|raden"] = { 4, 2, 50, 1234 },
			["Lapancha|pagle"] = { 1, 5, -31, 1279 },
			["Questopresto|nazgrim"] = { 5, 1, 40, 959 },
			["Someidiot|raden"] = { 4, 2, 17, 1233 },
			["Untaked|pagle"] = { 1, 5, -11, 1069 },
			["Jimcramer|raden"] = { 3, 2, -14, 945 },
			["Slumpfoo|raden"] = { 3, 2, 21, 830 },
			["Teatable|raden"] = { 5, 0, 12, 874 },
			["Zappytits|galakras"] = { 1, 4, -9, 1080 },
			["Forbes|pagle"] = { 3, 1, 56, 1210 },
			["Nvxl|pagle"] = { 4, 0, 40, 1163 },
			["Radendznuts|raden"] = { 2, 2, 11, 817 },
			["Sandbunny|pagle"] = { 2, 2, -6, 1125 },
			["Tháíladybøi|pagle"] = { 3, 1, 33, 1215 },
			["Whatafear|pagle"] = { 2, 2, 27, 1011 },
			["Absolutzero|nazgrim"] = { 0, 3, -30, 1150 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 17, 1243 },
			["Bigf|arugal-au"] = { 3, 0, 32, 745 },
			["Fctry|raden"] = { 0, 3, -29, 1006 },
			["Kushgodx|raden"] = { 2, 1, 13, 1090 },
			["Rëyy|raden"] = { 0, 3, -27, 945 },
			["Shanktits|galakras"] = { 1, 2, -3, 1068 },
			["Statticw|arugal-au"] = { 3, 0, 24, 857 },
			["Virtuoso|raden"] = { 3, 0, 17, 1243 },
			["Lôukî|pagle"] = { 0, 2, -9, 1125 },
			["Reflex|raden"] = { 0, 2, 0, 863 },
			["Artlight|nazgrim"] = { 0, 1, -16, 1125 },
			["Bouddha|raden"] = { 0, 1, -8, 61 },
			["Chotter|pagle"] = { 1, 0, 21, 1004 },
			["Codiplay|pagle"] = { 1, 0, 8, 45 },
			["Daddypompum|raden"] = { 1, 0, 23, 979 },
			["Euspy|raden"] = { 1, 0, 18, 501 },
			["Iceinurface|pagle"] = { 0, 1, -5, 1125 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 1273 },
			["Sanachikito|pagle"] = { 0, 1, -3, 1238 },
			["Spongeboby|pagle"] = { 1, 0, 14, 945 },
		},
	},
}

