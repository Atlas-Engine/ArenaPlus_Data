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
	built = 1796410790,
	builtText = "2026-12-04 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Sashastorm|pagle"] = { 2, 15, -14, 225 },
			["Holidayhamii|pagle"] = { 9, 4, 20, 225 },
			["Nebuboom|nazgrim"] = { 8, 1, 32, 278 },
			["Thughero|raden"] = { 8, 1, 36, 225 },
			["Euspy|raden"] = { 1, 0, 18, 321 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 15, 21, -7, 278 },
			["Holidayhamii|pagle"] = { 11, 11, -2, 225 },
			["Zuragoo|pagle"] = { 11, 11, -23, 545 },
			["Musician|raden"] = { 11, 8, 0, 585 },
			["Stealurgirl|raden"] = { 11, 8, 0, 585 },
			["Hoo|raden"] = { 7, 10, 13, 566 },
			["Sashastorm|pagle"] = { 2, 15, -14, 225 },
			["Guanyîn|raden"] = { 6, 9, -25, 626 },
			["Lunchmeat|nazgrim"] = { 6, 9, 2, 405 },
			["Juicedaddy|pagle"] = { 7, 7, -28, 565 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 405 },
			["Stattic|arugal-au"] = { 5, 6, -19, 594 },
			["Pisch|arugal-au"] = { 6, 3, 36, 591 },
			["Scarykitty|raden"] = { 7, 2, 2, 602 },
			["Sifus|pagle"] = { 6, 3, 38, 585 },
			["Thughero|raden"] = { 8, 1, 36, 225 },
			["Gogo|raden"] = { 0, 8, -72, 638 },
			["Atiko|galakras"] = { 4, 2, 25, 630 },
			["Nilio|raden"] = { 2, 4, 22, 715 },
			["Slumpfoo|raden"] = { 3, 2, 21, 650 },
			["Teatable|raden"] = { 5, 0, 12, 693 },
			["Radendznuts|raden"] = { 2, 2, 11, 636 },
			["Bigf|arugal-au"] = { 3, 0, 32, 565 },
			["Statticw|arugal-au"] = { 3, 0, 24, 676 },
			["Reflex|raden"] = { 0, 2, 0, 682 },
			["Euspy|raden"] = { 1, 0, 18, 321 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 30, 29, -15, 545 },
			["Musician|raden"] = { 22, 16, -28, 585 },
			["Stealurgirl|raden"] = { 22, 16, -28, 585 },
			["Nebuboom|nazgrim"] = { 15, 21, -7, 278 },
			["Lunchmeat|nazgrim"] = { 14, 18, 104, 405 },
			["Holidayhamii|pagle"] = { 13, 14, 10, 225 },
			["Atreyuz|galakras"] = { 12, 12, -20, 759 },
			["Dankenbrew|lei-shen"] = { 12, 12, -20, 753 },
			["Tharealnerds|pagle"] = { 8, 16, -40, 887 },
			["Atiko|galakras"] = { 13, 7, 84, 630 },
			["Drogon|immerseus"] = { 7, 11, -42, 888 },
			["Damacus|raden"] = { 12, 5, 104, 783 },
			["Hoo|raden"] = { 7, 10, 13, 566 },
			["Qrux|pagle"] = { 12, 5, 107, 781 },
			["Sashastorm|pagle"] = { 2, 15, -14, 225 },
			["Guanyîn|raden"] = { 7, 9, -11, 626 },
			["Gelonad|raden"] = { 10, 5, 175, 772 },
			["Juicedaddy|pagle"] = { 8, 7, -14, 565 },
			["Pablosanchez|raden"] = { 10, 5, 88, 770 },
			["Efekz|immerseus"] = { 8, 6, 44, 990 },
			["Suxatheals|pagle"] = { 8, 6, 32, 945 },
			["Trapfiendx|raden"] = { 10, 4, 66, 843 },
			["Ynweaver|nazgrim"] = { 8, 6, 135, 405 },
			["Jujubeanz|raden"] = { 6, 7, 49, 852 },
			["Thughero|raden"] = { 9, 4, 25, 225 },
			["Smokinweedle|raden"] = { 3, 8, -52, 1050 },
			["Sponsor|raden"] = { 5, 6, -42, 863 },
			["Stattic|arugal-au"] = { 5, 6, -19, 594 },
			["Youcutebb|raden"] = { 5, 6, -30, 864 },
			["Fingerplay|galakras"] = { 3, 6, 12, 994 },
			["Pisch|arugal-au"] = { 6, 3, 36, 591 },
			["Scarykitty|raden"] = { 7, 2, 2, 602 },
			["Sifus|pagle"] = { 6, 3, 38, 585 },
			["Brutasaurus|galakras"] = { 2, 6, -53, 888 },
			["Delvina|raden"] = { 4, 4, -24, 765 },
			["Firecano|raden"] = { 3, 5, -61, 999 },
			["Gogo|raden"] = { 0, 8, -72, 638 },
			["Iloveyouxx|raden"] = { 2, 6, 14, 945 },
			["Nilio|raden"] = { 2, 6, 3, 715 },
			["Thebteam|pagle"] = { 7, 1, 152, 851 },
			["Xatyka|pagle"] = { 4, 4, -22, 765 },
			["Yuriyumi|raden"] = { 7, 1, 39, 857 },
			["Garnaby|pagle"] = { 2, 4, 20, 885 },
			["Heriberto|pagle"] = { 1, 5, 13, 890 },
			["Jáffáar|raden"] = { 4, 2, 50, 1054 },
			["Lapancha|pagle"] = { 1, 5, -31, 1098 },
			["Questopresto|nazgrim"] = { 5, 1, 40, 779 },
			["Someidiot|raden"] = { 4, 2, 17, 1053 },
			["Untaked|pagle"] = { 1, 5, -11, 889 },
			["Jimcramer|raden"] = { 3, 2, -14, 765 },
			["Slumpfoo|raden"] = { 3, 2, 21, 650 },
			["Teatable|raden"] = { 5, 0, 12, 693 },
			["Zappytits|galakras"] = { 1, 4, -9, 900 },
			["Forbes|pagle"] = { 3, 1, 56, 1030 },
			["Nvxl|pagle"] = { 4, 0, 40, 983 },
			["Radendznuts|raden"] = { 2, 2, 11, 636 },
			["Sandbunny|pagle"] = { 2, 2, -6, 945 },
			["Tháíladybøi|pagle"] = { 3, 1, 33, 1035 },
			["Whatafear|pagle"] = { 2, 2, 27, 831 },
			["Absolutzero|nazgrim"] = { 0, 3, -30, 970 },
			["Äñtòñçhígûrh|raden"] = { 3, 0, 17, 1063 },
			["Bigf|arugal-au"] = { 3, 0, 32, 565 },
			["Fctry|raden"] = { 0, 3, -29, 826 },
			["Kushgodx|raden"] = { 2, 1, 13, 910 },
			["Rëyy|raden"] = { 0, 3, -27, 765 },
			["Shanktits|galakras"] = { 1, 2, -3, 888 },
			["Statticw|arugal-au"] = { 3, 0, 24, 676 },
			["Virtuoso|raden"] = { 3, 0, 17, 1063 },
			["Lôukî|pagle"] = { 0, 2, -9, 945 },
			["Reflex|raden"] = { 0, 2, 0, 682 },
			["Artlight|nazgrim"] = { 0, 1, -16, 945 },
			["Chotter|pagle"] = { 1, 0, 21, 824 },
			["Daddypompum|raden"] = { 1, 0, 23, 799 },
			["Euspy|raden"] = { 1, 0, 18, 321 },
			["Iceinurface|pagle"] = { 0, 1, -5, 945 },
			["Longkidneygg|pagle"] = { 1, 0, 22, 1093 },
			["Sanachikito|pagle"] = { 0, 1, -3, 1058 },
			["Spongeboby|pagle"] = { 1, 0, 14, 765 },
		},
	},
}

