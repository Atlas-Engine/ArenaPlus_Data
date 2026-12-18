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
	built = 1797616792,
	builtText = "2026-12-18 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nurfthemonk|raden"] = { 1, 1, -4, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Musician|raden"] = { 20, 8, -8, 625 },
			["Stealurgirl|raden"] = { 20, 8, -8, 625 },
			["Bigf|arugal-au"] = { 11, 9, -24, 600 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 706 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 446 },
			["Xandxr|raden"] = { 9, 6, 200, 688 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 585 },
			["Nilio|raden"] = { 5, 7, 14, 689 },
			["Slumpfoo|raden"] = { 3, 6, -14, 440 },
			["Crapes|pagle"] = { 4, 3, 89, 706 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 526 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 676 },
			["Mekimeij|raden"] = { 3, 3, 0, 654 },
			["Questopresto|nazgrim"] = { 2, 4, -12, 584 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 526 },
			["Statticw|arugal-au"] = { 3, 3, -26, 497 },
			["Suxatheals|pagle"] = { 2, 4, -5, 526 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 643 },
			["Whisper|raden"] = { 4, 2, 89, 706 },
			["Wongers|raden"] = { 2, 3, -5, 686 },
			["Jumpercablez|raden"] = { 2, 2, 8, 523 },
			["Kamikylol|pagle"] = { 0, 4, -31, 685 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 600 },
			["Codiplay|pagle"] = { 0, 2, -23, 706 },
			["Fxd|arugal-au"] = { 0, 2, -17, 581 },
			["Nebuboom|nazgrim"] = { 0, 2, -10, 543 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 346 },
			["Statt|arugal-au"] = { 0, 2, -31, 568 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 526 },
			["Nazmirr|pagle"] = { 0, 1, -9, 636 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 473 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 36, 13, 44, 625 },
			["Stealurgirl|raden"] = { 36, 13, 44, 625 },
			["Nebuboom|nazgrim"] = { 4, 17, -64, 543 },
			["Bigf|arugal-au"] = { 11, 9, -24, 600 },
			["Dominis|lei-shen"] = { 10, 9, 97, 736 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 706 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 446 },
			["Xandxr|raden"] = { 9, 6, 200, 688 },
			["Atreyuz|galakras"] = { 6, 8, -9, 879 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 879 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 585 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 584 },
			["Ginnette|raden"] = { 6, 6, 56, 738 },
			["Nilio|raden"] = { 5, 7, 14, 689 },
			["Slumpbucks|raden"] = { 2, 10, -55, 779 },
			["Headchef|raden"] = { 5, 6, -31, 865 },
			["Nebubanana|raden"] = { 5, 6, -31, 864 },
			["Pzychoze|lei-shen"] = { 8, 3, 36, 1066 },
			["Daddypompum|raden"] = { 7, 2, 133, 771 },
			["Slumpfoo|raden"] = { 3, 6, -14, 440 },
			["Spongeboby|pagle"] = { 7, 2, 52, 770 },
			["Bullshööt|galakras"] = { 6, 2, 13, 1031 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 818 },
			["Jujubeanz|raden"] = { 3, 5, -2, 849 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 817 },
			["Wongers|raden"] = { 5, 3, 38, 686 },
			["Zuragoo|pagle"] = { 6, 2, 16, 1032 },
			["Boltboy|raden"] = { 3, 4, -12, 975 },
			["Crapes|pagle"] = { 4, 3, 89, 706 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 747 },
			["Innoofirgize|raden"] = { 3, 4, -37, 974 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 526 },
			["Laddersavior|pagle"] = { 2, 5, -39, 973 },
			["Mikaylaa|raden"] = { 4, 3, 6, 965 },
			["Mondozen|raden"] = { 4, 3, 26, 821 },
			["Nerdster|pagle"] = { 4, 3, 11, 764 },
			["Daburghcuz|pagle"] = { 3, 3, -20, 805 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 676 },
			["Delvina|raden"] = { 2, 4, -17, 739 },
			["Maddlexie|pagle"] = { 4, 2, -13, 886 },
			["Mekimeij|raden"] = { 3, 3, 0, 654 },
			["Musa|raden"] = { 5, 1, 115, 965 },
			["Prettigood|raden"] = { 5, 1, 46, 951 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 526 },
			["Statticw|arugal-au"] = { 3, 3, -26, 497 },
			["Suxatheals|pagle"] = { 2, 4, -5, 526 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 643 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 824 },
			["Whisper|raden"] = { 4, 2, 89, 706 },
			["Xatica|pagle"] = { 4, 1, 28, 985 },
			["Xatyka|pagle"] = { 2, 3, -8, 927 },
			["Compassiion|raden"] = { 3, 1, 28, 848 },
			["Jumpercablez|raden"] = { 2, 2, 8, 523 },
			["Kamikylol|pagle"] = { 0, 4, -31, 685 },
			["Chotter|pagle"] = { 0, 3, -3, 832 },
			["Saintjuan|raden"] = { 1, 2, -12, 984 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 600 },
			["Volcoom|pagle"] = { 0, 3, -6, 1103 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 748 },
			["Bllackrat|raden"] = { 1, 1, 18, 821 },
			["Codiplay|pagle"] = { 0, 2, -23, 706 },
			["Fxd|arugal-au"] = { 0, 2, -17, 581 },
			["Huntardspec|raden"] = { 1, 1, 10, 723 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 346 },
			["Statt|arugal-au"] = { 0, 2, -31, 568 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 742 },
			["Çøld|pagle"] = { 1, 0, 24, 1031 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 526 },
			["Magdalenia|pagle"] = { 0, 1, -8, 1066 },
			["Nattypriest|pagle"] = { 1, 0, 15, 1030 },
			["Nazmirr|pagle"] = { 0, 1, -9, 636 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 473 },
		},
	},
}

