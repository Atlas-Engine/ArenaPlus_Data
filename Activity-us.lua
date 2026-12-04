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
	built = 1796414389,
	builtText = "2026-12-04 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sashastorm|pagle"] = { 2, 15, -14, 285 },
			["Holidayhamii|pagle"] = { 9, 4, 20, 285 },
			["Nebuboom|nazgrim"] = { 8, 1, 32, 338 },
			["Thughero|raden"] = { 8, 1, 36, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 15, 21, -7, 338 },
			["Holidayhamii|pagle"] = { 11, 11, -2, 285 },
			["Musician|raden"] = { 11, 8, 0, 645 },
			["Stealurgirl|raden"] = { 11, 8, 0, 645 },
			["Zuragoo|pagle"] = { 11, 8, 6, 605 },
			["Hoo|raden"] = { 7, 10, 13, 626 },
			["Sashastorm|pagle"] = { 2, 15, -14, 285 },
			["Guanyîn|raden"] = { 6, 9, -25, 686 },
			["Lunchmeat|nazgrim"] = { 6, 9, 2, 465 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 465 },
			["Stattic|arugal-au"] = { 5, 6, -19, 653 },
			["Pisch|arugal-au"] = { 6, 3, 36, 651 },
			["Scarykitty|raden"] = { 7, 2, 2, 662 },
			["Sifus|pagle"] = { 6, 3, 38, 645 },
			["Thughero|raden"] = { 8, 1, 36, 285 },
			["Gogo|raden"] = { 0, 8, -72, 698 },
			["Atiko|galakras"] = { 4, 2, 25, 690 },
			["Slumpfoo|raden"] = { 3, 2, 21, 710 },
			["Juicedaddy|pagle"] = { 3, 1, 3, 625 },
			["Radendznuts|raden"] = { 2, 2, 11, 696 },
			["Bigf|arugal-au"] = { 3, 0, 32, 625 },
			["Euspy|raden"] = { 1, 0, 18, 381 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 30, 29, -15, 605 },
			["Musician|raden"] = { 22, 16, -28, 645 },
			["Stealurgirl|raden"] = { 22, 16, -28, 645 },
			["Nebuboom|nazgrim"] = { 15, 21, -7, 338 },
			["Lunchmeat|nazgrim"] = { 14, 18, 104, 465 },
			["Holidayhamii|pagle"] = { 13, 14, 10, 285 },
			["Atreyuz|galakras"] = { 12, 12, -20, 819 },
			["Dankenbrew|lei-shen"] = { 12, 12, -20, 813 },
			["Tharealnerds|pagle"] = { 8, 16, -40, 947 },
			["Atiko|galakras"] = { 13, 7, 84, 690 },
			["Drogon|immerseus"] = { 7, 11, -42, 948 },
			["Damacus|raden"] = { 12, 5, 104, 843 },
			["Hoo|raden"] = { 7, 10, 13, 626 },
			["Qrux|pagle"] = { 12, 5, 107, 841 },
			["Sashastorm|pagle"] = { 2, 15, -14, 285 },
			["Guanyîn|raden"] = { 7, 9, -11, 686 },
			["Gelonad|raden"] = { 10, 5, 175, 832 },
			["Juicedaddy|pagle"] = { 8, 7, -14, 625 },
			["Pablosanchez|raden"] = { 10, 5, 88, 830 },
			["Efekz|immerseus"] = { 8, 6, 44, 1050 },
			["Suxatheals|pagle"] = { 8, 6, 32, 1005 },
			["Trapfiendx|raden"] = { 10, 4, 66, 903 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 465 },
			["Jujubeanz|raden"] = { 6, 7, 49, 912 },
			["Thughero|raden"] = { 9, 4, 25, 285 },
			["Smokinweedle|raden"] = { 3, 8, -52, 1110 },
			["Sponsor|raden"] = { 5, 6, -42, 923 },
			["Stattic|arugal-au"] = { 5, 6, -19, 653 },
			["Youcutebb|raden"] = { 5, 6, -30, 924 },
			["Fingerplay|galakras"] = { 3, 6, 12, 1054 },
			["Pisch|arugal-au"] = { 6, 3, 36, 651 },
			["Scarykitty|raden"] = { 7, 2, 2, 662 },
			["Sifus|pagle"] = { 6, 3, 38, 645 },
			["Brutasaurus|galakras"] = { 2, 6, -53, 948 },
			["Delvina|raden"] = { 4, 4, -24, 825 },
			["Firecano|raden"] = { 3, 5, -61, 1059 },
			["Gogo|raden"] = { 0, 8, -72, 698 },
			["Iloveyouxx|raden"] = { 2, 6, 14, 1005 },
			["Nilio|raden"] = { 2, 6, 3, 775 },
			["Thebteam|pagle"] = { 7, 1, 152, 911 },
			["Xatyka|pagle"] = { 4, 4, -22, 825 },
			["Yuriyumi|raden"] = { 7, 1, 39, 917 },
			["Garnaby|pagle"] = { 2, 4, 20, 945 },
			["Heriberto|pagle"] = { 1, 5, 13, 950 },
			["Jáffáar|raden"] = { 4, 2, 50, 1114 },
			["Lapancha|pagle"] = { 1, 5, -31, 1158 },
			["Questopresto|nazgrim"] = { 5, 1, 40, 839 },
			["Someidiot|raden"] = { 4, 2, 17, 1113 },
			["Untaked|pagle"] = { 1, 5, -11, 949 },
			["Jimcramer|raden"] = { 3, 2, -14, 825 },
			["Slumpfoo|raden"] = { 3, 2, 21, 710 },
			["Teatable|raden"] = { 5, 0, 12, 753 },
			["Zappytits|galakras"] = { 1, 4, -9, 960 },
			["Forbes|pagle"] = { 3, 1, 56, 1090 },
			["Nvxl|pagle"] = { 4, 0, 40, 1043 },
			["Radendznuts|raden"] = { 2, 2, 11, 696 },
			["Sandbunny|pagle"] = { 2, 2, -6, 1005 },
			["Tháíladybøi|pagle"] = { 3, 1, 33, 1095 },
			["Whatafear|pagle"] = { 2, 2, 27, 891 },
			["Absolutzero|nazgrim"] = { 0, 3, -30, 1030 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 17, 1123 },
			["Bigf|arugal-au"] = { 3, 0, 32, 625 },
			["Fctry|raden"] = { 0, 3, -29, 886 },
			["Kushgodx|raden"] = { 2, 1, 13, 970 },
			["Rëyy|raden"] = { 0, 3, -27, 825 },
			["Shanktits|galakras"] = { 1, 2, -3, 948 },
			["Statticw|arugal-au"] = { 3, 0, 24, 736 },
			["Virtuoso|raden"] = { 3, 0, 17, 1123 },
			["Lôukî|pagle"] = { 0, 2, -9, 1005 },
			["Reflex|raden"] = { 0, 2, 0, 742 },
			["Artlight|nazgrim"] = { 0, 1, -16, 1005 },
			["Chotter|pagle"] = { 1, 0, 21, 884 },
			["Daddypompum|raden"] = { 1, 0, 23, 859 },
			["Euspy|raden"] = { 1, 0, 18, 381 },
			["Iceinurface|pagle"] = { 0, 1, -5, 1005 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 1153 },
			["Sanachikito|pagle"] = { 0, 1, -3, 1118 },
			["Spongeboby|pagle"] = { 1, 0, 14, 825 },
		},
	},
}

