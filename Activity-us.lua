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
	built = 1797613191,
	builtText = "2026-12-18 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nurfthemonk|raden"] = { 1, 1, -4, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Musician|raden"] = { 20, 8, -8, 565 },
			["Stealurgirl|raden"] = { 20, 8, -8, 565 },
			["Bigf|arugal-au"] = { 11, 9, -24, 540 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 646 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 386 },
			["Xandxr|raden"] = { 9, 6, 200, 628 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 525 },
			["Nebuboom|nazgrim"] = { 2, 12, -46, 483 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 524 },
			["Dominis|lei-shen"] = { 8, 4, 103, 676 },
			["Nilio|raden"] = { 5, 7, 14, 628 },
			["Slumpbucks|raden"] = { 2, 10, -55, 719 },
			["Daddypompum|raden"] = { 7, 2, 133, 711 },
			["Slumpfoo|raden"] = { 3, 6, -14, 380 },
			["Spongeboby|pagle"] = { 7, 1, 63, 710 },
			["Wongers|raden"] = { 5, 3, 38, 626 },
			["Crapes|pagle"] = { 4, 3, 89, 646 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 687 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 466 },
			["Nerdster|pagle"] = { 4, 3, 11, 704 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 616 },
			["Ginnette|raden"] = { 4, 2, 51, 678 },
			["Mekimeij|raden"] = { 3, 3, 0, 594 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 466 },
			["Statticw|arugal-au"] = { 3, 3, -26, 437 },
			["Suxatheals|pagle"] = { 2, 4, -5, 466 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 583 },
			["Whisper|raden"] = { 4, 2, 89, 646 },
			["Jumpercablez|raden"] = { 2, 2, 8, 463 },
			["Kamikylol|pagle"] = { 0, 4, -31, 625 },
			["Delvina|raden"] = { 0, 3, -28, 679 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 540 },
			["Codiplay|pagle"] = { 0, 2, -23, 646 },
			["Fxd|arugal-au"] = { 0, 2, -17, 521 },
			["Huntardspec|raden"] = { 1, 1, 10, 663 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 286 },
			["Statt|arugal-au"] = { 0, 2, -31, 508 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 682 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 466 },
			["Nazmirr|pagle"] = { 0, 1, -9, 576 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 413 },
			["Weknwdatruth|pagle"] = { 1, 0, 12, 688 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 36, 13, 44, 565 },
			["Stealurgirl|raden"] = { 36, 13, 44, 565 },
			["Nebuboom|nazgrim"] = { 4, 17, -64, 483 },
			["Bigf|arugal-au"] = { 11, 9, -24, 540 },
			["Dominis|lei-shen"] = { 10, 9, 97, 676 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 646 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 386 },
			["Xandxr|raden"] = { 9, 6, 200, 628 },
			["Atreyuz|galakras"] = { 6, 8, -9, 819 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 819 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 525 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 524 },
			["Ginnette|raden"] = { 6, 6, 56, 678 },
			["Nilio|raden"] = { 5, 7, 14, 628 },
			["Slumpbucks|raden"] = { 2, 10, -55, 719 },
			["Headchef|raden"] = { 5, 6, -31, 805 },
			["Nebubanana|raden"] = { 5, 6, -31, 804 },
			["Pzychoze|lei-shen"] = { 8, 3, 36, 1006 },
			["Daddypompum|raden"] = { 7, 2, 133, 711 },
			["Slumpfoo|raden"] = { 3, 6, -14, 380 },
			["Spongeboby|pagle"] = { 7, 2, 52, 710 },
			["Bullshööt|galakras"] = { 6, 2, 13, 971 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 758 },
			["Jujubeanz|raden"] = { 3, 5, -2, 789 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 757 },
			["Wongers|raden"] = { 5, 3, 38, 626 },
			["Zuragoo|pagle"] = { 6, 2, 16, 972 },
			["Boltboy|raden"] = { 3, 4, -12, 915 },
			["Crapes|pagle"] = { 4, 3, 89, 646 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 687 },
			["Innoofirgize|raden"] = { 3, 4, -37, 914 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 466 },
			["Laddersavior|pagle"] = { 2, 5, -39, 913 },
			["Mikaylaa|raden"] = { 4, 3, 6, 905 },
			["Mondozen|raden"] = { 4, 3, 26, 761 },
			["Nerdster|pagle"] = { 4, 3, 11, 704 },
			["Daburghcuz|pagle"] = { 3, 3, -20, 745 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 616 },
			["Delvina|raden"] = { 2, 4, -17, 679 },
			["Maddlexie|pagle"] = { 4, 2, -13, 826 },
			["Mekimeij|raden"] = { 3, 3, 0, 594 },
			["Musa|raden"] = { 5, 1, 115, 905 },
			["Prettigood|raden"] = { 5, 1, 46, 891 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 466 },
			["Statticw|arugal-au"] = { 3, 3, -26, 437 },
			["Suxatheals|pagle"] = { 2, 4, -5, 466 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 583 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 764 },
			["Whisper|raden"] = { 4, 2, 89, 646 },
			["Xatica|pagle"] = { 4, 1, 28, 925 },
			["Xatyka|pagle"] = { 2, 3, -8, 867 },
			["Compassiion|raden"] = { 3, 1, 28, 788 },
			["Jumpercablez|raden"] = { 2, 2, 8, 463 },
			["Kamikylol|pagle"] = { 0, 4, -31, 625 },
			["Chotter|pagle"] = { 0, 3, -3, 772 },
			["Saintjuan|raden"] = { 1, 2, -12, 924 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 540 },
			["Volcoom|pagle"] = { 0, 3, -6, 1043 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 688 },
			["Bllackrat|raden"] = { 1, 1, 18, 761 },
			["Codiplay|pagle"] = { 0, 2, -23, 646 },
			["Fxd|arugal-au"] = { 0, 2, -17, 521 },
			["Huntardspec|raden"] = { 1, 1, 10, 663 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 286 },
			["Statt|arugal-au"] = { 0, 2, -31, 508 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 682 },
			["Çøld|pagle"] = { 1, 0, 24, 971 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 466 },
			["Magdalenia|pagle"] = { 0, 1, -8, 1006 },
			["Nattypriest|pagle"] = { 1, 0, 15, 970 },
			["Nazmirr|pagle"] = { 0, 1, -9, 576 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 413 },
		},
	},
}

