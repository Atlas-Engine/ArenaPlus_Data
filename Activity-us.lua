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
	built = 1796407199,
	builtText = "2026-12-04 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Sashastorm|pagle"] = { 2, 15, -14, 165 },
			["Holidayhamii|pagle"] = { 9, 4, 20, 165 },
			["Thughero|raden"] = { 8, 1, 36, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sashastorm|pagle"] = { 2, 15, -14, 165 },
			["Holidayhamii|pagle"] = { 9, 4, 20, 165 },
			["Nebuboom|nazgrim"] = { 8, 1, 32, 218 },
			["Thughero|raden"] = { 8, 1, 36, 165 },
			["Lunchmeat|nazgrim"] = { 5, 2, 27, 345 },
			["Euspy|raden"] = { 1, 0, 18, 261 },
			["Ynweaver|nazgrim"] = { 0, 1, 0, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 21, 24, -52, 486 },
			["Nebuboom|nazgrim"] = { 15, 21, -7, 218 },
			["Lunchmeat|nazgrim"] = { 14, 18, 104, 345 },
			["Holidayhamii|pagle"] = { 12, 13, 5, 165 },
			["Musician|raden"] = { 14, 11, -17, 525 },
			["Stealurgirl|raden"] = { 14, 11, -17, 525 },
			["Atreyuz|galakras"] = { 12, 12, -20, 699 },
			["Dankenbrew|lei-shen"] = { 12, 12, -20, 693 },
			["Hoo|raden"] = { 7, 10, 13, 506 },
			["Sashastorm|pagle"] = { 2, 15, -14, 165 },
			["Guanyîn|raden"] = { 7, 9, -11, 566 },
			["Gelonad|raden"] = { 10, 5, 175, 712 },
			["Juicedaddy|pagle"] = { 8, 7, -14, 506 },
			["Pablosanchez|raden"] = { 10, 5, 88, 711 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 345 },
			["Thughero|raden"] = { 9, 4, 25, 165 },
			["Stattic|arugal-au"] = { 5, 6, -19, 534 },
			["Pisch|arugal-au"] = { 6, 3, 36, 531 },
			["Scarykitty|raden"] = { 7, 2, 2, 542 },
			["Sifus|pagle"] = { 6, 3, 38, 525 },
			["Delvina|raden"] = { 4, 4, -24, 705 },
			["Gogo|raden"] = { 0, 8, -72, 578 },
			["Xatyka|pagle"] = { 4, 4, -22, 705 },
			["Atiko|galakras"] = { 4, 2, 25, 570 },
			["Nilio|raden"] = { 2, 4, 22, 655 },
			["Questopresto|nazgrim"] = { 5, 1, 40, 719 },
			["Slumpfoo|raden"] = { 3, 2, 21, 590 },
			["Teatable|raden"] = { 5, 0, 12, 634 },
			["Radendznuts|raden"] = { 2, 2, 11, 577 },
			["Bigf|arugal-au"] = { 3, 0, 32, 505 },
			["Rëyy|raden"] = { 0, 3, -27, 705 },
			["Statticw|arugal-au"] = { 3, 0, 24, 617 },
			["Jimcramer|raden"] = { 0, 2, -37, 705 },
			["Reflex|raden"] = { 0, 2, 0, 623 },
			["Euspy|raden"] = { 1, 0, 18, 261 },
			["Spongeboby|pagle"] = { 1, 0, 14, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 30, 29, -15, 486 },
			["Musician|raden"] = { 22, 16, -28, 525 },
			["Stealurgirl|raden"] = { 22, 16, -28, 525 },
			["Nebuboom|nazgrim"] = { 15, 21, -7, 218 },
			["Lunchmeat|nazgrim"] = { 14, 18, 104, 345 },
			["Holidayhamii|pagle"] = { 13, 14, 10, 165 },
			["Atreyuz|galakras"] = { 12, 12, -20, 699 },
			["Dankenbrew|lei-shen"] = { 12, 12, -20, 693 },
			["Tharealnerds|pagle"] = { 8, 16, -40, 827 },
			["Atiko|galakras"] = { 13, 7, 84, 570 },
			["Drogon|immerseus"] = { 7, 11, -42, 828 },
			["Damacus|raden"] = { 12, 5, 104, 723 },
			["Hoo|raden"] = { 7, 10, 13, 506 },
			["Qrux|pagle"] = { 12, 5, 107, 721 },
			["Sashastorm|pagle"] = { 2, 15, -14, 165 },
			["Guanyîn|raden"] = { 7, 9, -11, 566 },
			["Gelonad|raden"] = { 10, 5, 175, 712 },
			["Juicedaddy|pagle"] = { 8, 7, -14, 506 },
			["Pablosanchez|raden"] = { 10, 5, 88, 711 },
			["Efekz|immerseus"] = { 8, 6, 44, 931 },
			["Suxatheals|pagle"] = { 8, 6, 32, 885 },
			["Trapfiendx|raden"] = { 10, 4, 66, 783 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 345 },
			["Jujubeanz|raden"] = { 6, 7, 49, 792 },
			["Thughero|raden"] = { 9, 4, 25, 165 },
			["Smokinweedle|raden"] = { 3, 8, -52, 991 },
			["Sponsor|raden"] = { 5, 6, -42, 803 },
			["Stattic|arugal-au"] = { 5, 6, -19, 534 },
			["Youcutebb|raden"] = { 5, 6, -30, 804 },
			["Fingerplay|galakras"] = { 3, 6, 12, 934 },
			["Pisch|arugal-au"] = { 6, 3, 36, 531 },
			["Scarykitty|raden"] = { 7, 2, 2, 542 },
			["Sifus|pagle"] = { 6, 3, 38, 525 },
			["Brutasaurus|galakras"] = { 2, 6, -53, 828 },
			["Delvina|raden"] = { 4, 4, -24, 705 },
			["Firecano|raden"] = { 3, 5, -61, 940 },
			["Gogo|raden"] = { 0, 8, -72, 578 },
			["Iloveyouxx|raden"] = { 2, 6, 14, 885 },
			["Nilio|raden"] = { 2, 6, 3, 655 },
			["Thebteam|pagle"] = { 7, 1, 152, 791 },
			["Xatyka|pagle"] = { 4, 4, -22, 705 },
			["Yuriyumi|raden"] = { 7, 1, 39, 797 },
			["Garnaby|pagle"] = { 2, 4, 20, 825 },
			["Heriberto|pagle"] = { 1, 5, 13, 830 },
			["Jáffáar|raden"] = { 4, 2, 50, 994 },
			["Lapancha|pagle"] = { 1, 5, -31, 1039 },
			["Questopresto|nazgrim"] = { 5, 1, 40, 719 },
			["Someidiot|raden"] = { 4, 2, 17, 993 },
			["Untaked|pagle"] = { 1, 5, -11, 829 },
			["Jimcramer|raden"] = { 3, 2, -14, 705 },
			["Slumpfoo|raden"] = { 3, 2, 21, 590 },
			["Teatable|raden"] = { 5, 0, 12, 634 },
			["Zappytits|galakras"] = { 1, 4, -9, 840 },
			["Forbes|pagle"] = { 3, 1, 56, 970 },
			["Nvxl|pagle"] = { 4, 0, 40, 923 },
			["Radendznuts|raden"] = { 2, 2, 11, 577 },
			["Sandbunny|pagle"] = { 2, 2, -6, 885 },
			["Tháíladybøi|pagle"] = { 3, 1, 33, 975 },
			["Whatafear|pagle"] = { 2, 2, 27, 771 },
			["Absolutzero|nazgrim"] = { 0, 3, -30, 910 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 17, 1003 },
			["Bigf|arugal-au"] = { 3, 0, 32, 505 },
			["Fctry|raden"] = { 0, 3, -29, 766 },
			["Kushgodx|raden"] = { 2, 1, 13, 850 },
			["Rëyy|raden"] = { 0, 3, -27, 705 },
			["Shanktits|galakras"] = { 1, 2, -3, 828 },
			["Statticw|arugal-au"] = { 3, 0, 24, 617 },
			["Virtuoso|raden"] = { 3, 0, 17, 1003 },
			["Lôukî|pagle"] = { 0, 2, -9, 885 },
			["Reflex|raden"] = { 0, 2, 0, 623 },
			["Artlight|nazgrim"] = { 0, 1, -16, 885 },
			["Chotter|pagle"] = { 1, 0, 21, 764 },
			["Daddypompum|raden"] = { 1, 0, 23, 739 },
			["Euspy|raden"] = { 1, 0, 18, 261 },
			["Iceinurface|pagle"] = { 0, 1, -5, 885 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 1033 },
			["Sanachikito|pagle"] = { 0, 1, -3, 998 },
			["Spongeboby|pagle"] = { 1, 0, 14, 705 },
		},
	},
}

