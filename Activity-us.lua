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
	built = 1797620388,
	builtText = "2026-12-18 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebupeach|nazgrim"] = { 7, 7, -8, 505 },
			["Musician|raden"] = { 8, 1, 25, 685 },
			["Slumpfoo|raden"] = { 3, 6, -14, 500 },
			["Stealurgirl|raden"] = { 8, 1, 25, 685 },
			["Gigasimpx|pagle"] = { 2, 4, -7, 645 },
			["Juliuscaesar|pagle"] = { 4, 2, 23, 586 },
			["Questopresto|nazgrim"] = { 2, 4, -12, 644 },
			["Statticw|arugal-au"] = { 3, 3, -26, 557 },
			["Suxatheals|pagle"] = { 2, 4, -5, 586 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 703 },
			["Mekimeij|raden"] = { 2, 3, -10, 714 },
			["Shieldzx|lei-shen"] = { 2, 3, 37, 586 },
			["Jumpercablez|raden"] = { 2, 2, 8, 583 },
			["Bigf|arugal-au"] = { 3, 0, 20, 660 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 660 },
			["Fxd|arugal-au"] = { 0, 2, -17, 641 },
			["Nebuboom|nazgrim"] = { 0, 2, -10, 603 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 406 },
			["Statt|arugal-au"] = { 0, 2, -31, 628 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 586 },
			["Nazmirr|pagle"] = { 0, 1, -9, 696 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 533 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 36, 13, 44, 685 },
			["Stealurgirl|raden"] = { 36, 13, 44, 685 },
			["Nebuboom|nazgrim"] = { 4, 17, -64, 603 },
			["Bigf|arugal-au"] = { 11, 9, -24, 660 },
			["Dominis|lei-shen"] = { 10, 9, 97, 796 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 766 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 505 },
			["Xandxr|raden"] = { 9, 6, 200, 748 },
			["Atreyuz|galakras"] = { 6, 8, -9, 939 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 939 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 645 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 644 },
			["Ginnette|raden"] = { 6, 6, 56, 798 },
			["Nilio|raden"] = { 5, 7, 14, 748 },
			["Slumpbucks|raden"] = { 2, 10, -55, 839 },
			["Headchef|raden"] = { 5, 6, -31, 924 },
			["Nebubanana|raden"] = { 5, 6, -31, 924 },
			["Pzychoze|lei-shen"] = { 8, 3, 36, 1126 },
			["Daddypompum|raden"] = { 7, 2, 133, 831 },
			["Slumpfoo|raden"] = { 3, 6, -14, 500 },
			["Spongeboby|pagle"] = { 7, 2, 52, 830 },
			["Bullshööt|galakras"] = { 6, 2, 13, 1091 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 878 },
			["Jujubeanz|raden"] = { 3, 5, -2, 909 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 877 },
			["Wongers|raden"] = { 5, 3, 38, 746 },
			["Zuragoo|pagle"] = { 6, 2, 16, 1092 },
			["Boltboy|raden"] = { 3, 4, -12, 1035 },
			["Crapes|pagle"] = { 4, 3, 89, 766 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 807 },
			["Innoofirgize|raden"] = { 3, 4, -37, 1034 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 586 },
			["Laddersavior|pagle"] = { 2, 5, -39, 1033 },
			["Mikaylaa|raden"] = { 4, 3, 6, 1025 },
			["Mondozen|raden"] = { 4, 3, 26, 881 },
			["Nerdster|pagle"] = { 4, 3, 11, 824 },
			["Daburghcuz|pagle"] = { 3, 3, -20, 865 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 736 },
			["Delvina|raden"] = { 2, 4, -17, 799 },
			["Maddlexie|pagle"] = { 4, 2, -13, 946 },
			["Mekimeij|raden"] = { 3, 3, 0, 714 },
			["Musa|raden"] = { 5, 1, 115, 1025 },
			["Prettigood|raden"] = { 5, 1, 46, 1011 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 586 },
			["Statticw|arugal-au"] = { 3, 3, -26, 557 },
			["Suxatheals|pagle"] = { 2, 4, -5, 586 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 703 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 884 },
			["Whisper|raden"] = { 4, 2, 89, 766 },
			["Xatica|pagle"] = { 4, 1, 28, 1045 },
			["Xatyka|pagle"] = { 2, 3, -8, 987 },
			["Compassiion|raden"] = { 3, 1, 28, 908 },
			["Jumpercablez|raden"] = { 2, 2, 8, 583 },
			["Kamikylol|pagle"] = { 0, 4, -31, 745 },
			["Chotter|pagle"] = { 0, 3, -3, 892 },
			["Saintjuan|raden"] = { 1, 2, -12, 1044 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 660 },
			["Volcoom|pagle"] = { 0, 3, -6, 1163 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 808 },
			["Bllackrat|raden"] = { 1, 1, 18, 881 },
			["Codiplay|pagle"] = { 0, 2, -23, 766 },
			["Fxd|arugal-au"] = { 0, 2, -17, 641 },
			["Huntardspec|raden"] = { 1, 1, 10, 783 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 406 },
			["Statt|arugal-au"] = { 0, 2, -31, 628 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 802 },
			["Çøld|pagle"] = { 1, 0, 24, 1091 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 586 },
			["Magdalenia|pagle"] = { 0, 1, -8, 1126 },
			["Nattypriest|pagle"] = { 1, 0, 15, 1090 },
			["Nazmirr|pagle"] = { 0, 1, -9, 696 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 533 },
		},
	},
}

