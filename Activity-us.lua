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
	built = 1797627588,
	builtText = "2026-12-18 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Slumpfoo|raden"] = { 3, 6, -14, 620 },
			["Nebupeach|nazgrim"] = { 3, 5, -25, 625 },
			["Juliuscaesar|pagle"] = { 4, 2, 23, 706 },
			["Statticw|arugal-au"] = { 3, 3, -26, 677 },
			["Suxatheals|pagle"] = { 2, 4, -5, 706 },
			["Shieldzx|lei-shen"] = { 2, 3, 37, 706 },
			["Jumpercablez|raden"] = { 2, 2, 8, 703 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 526 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 706 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 653 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 36, 13, 44, 805 },
			["Stealurgirl|raden"] = { 36, 13, 44, 805 },
			["Nebuboom|nazgrim"] = { 4, 17, -64, 723 },
			["Bigf|arugal-au"] = { 11, 9, -24, 780 },
			["Dominis|lei-shen"] = { 10, 9, 97, 916 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 886 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 625 },
			["Xandxr|raden"] = { 9, 6, 200, 868 },
			["Atreyuz|galakras"] = { 6, 8, -9, 1059 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 1059 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 765 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 764 },
			["Ginnette|raden"] = { 6, 6, 56, 918 },
			["Nilio|raden"] = { 5, 7, 14, 868 },
			["Slumpbucks|raden"] = { 2, 10, -55, 959 },
			["Headchef|raden"] = { 5, 6, -31, 1044 },
			["Nebubanana|raden"] = { 5, 6, -31, 1044 },
			["Pzychoze|lei-shen"] = { 8, 3, 36, 1246 },
			["Daddypompum|raden"] = { 7, 2, 133, 951 },
			["Slumpfoo|raden"] = { 3, 6, -14, 620 },
			["Spongeboby|pagle"] = { 7, 2, 52, 950 },
			["Bullshööt|galakras"] = { 6, 2, 13, 1211 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 998 },
			["Jujubeanz|raden"] = { 3, 5, -2, 1029 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 997 },
			["Wongers|raden"] = { 5, 3, 38, 866 },
			["Zuragoo|pagle"] = { 6, 2, 16, 1212 },
			["Boltboy|raden"] = { 3, 4, -12, 1155 },
			["Crapes|pagle"] = { 4, 3, 89, 886 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 927 },
			["Innoofirgize|raden"] = { 3, 4, -37, 1154 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 706 },
			["Laddersavior|pagle"] = { 2, 5, -39, 1153 },
			["Mikaylaa|raden"] = { 4, 3, 6, 1145 },
			["Mondozen|raden"] = { 4, 3, 26, 1001 },
			["Nerdster|pagle"] = { 4, 3, 11, 944 },
			["Daburghcuz|pagle"] = { 3, 3, -20, 985 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 856 },
			["Delvina|raden"] = { 2, 4, -17, 919 },
			["Maddlexie|pagle"] = { 4, 2, -13, 1066 },
			["Mekimeij|raden"] = { 3, 3, 0, 834 },
			["Musa|raden"] = { 5, 1, 115, 1145 },
			["Prettigood|raden"] = { 5, 1, 46, 1131 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 706 },
			["Statticw|arugal-au"] = { 3, 3, -26, 677 },
			["Suxatheals|pagle"] = { 2, 4, -5, 706 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 823 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 1004 },
			["Whisper|raden"] = { 4, 2, 89, 886 },
			["Xatica|pagle"] = { 4, 1, 28, 1165 },
			["Xatyka|pagle"] = { 2, 3, -8, 1107 },
			["Compassiion|raden"] = { 3, 1, 28, 1028 },
			["Jumpercablez|raden"] = { 2, 2, 8, 703 },
			["Kamikylol|pagle"] = { 0, 4, -31, 865 },
			["Chotter|pagle"] = { 0, 3, -3, 1012 },
			["Saintjuan|raden"] = { 1, 2, -12, 1164 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 780 },
			["Volcoom|pagle"] = { 0, 3, -6, 1283 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 928 },
			["Bllackrat|raden"] = { 1, 1, 18, 1001 },
			["Codiplay|pagle"] = { 0, 2, -23, 886 },
			["Fxd|arugal-au"] = { 0, 2, -17, 761 },
			["Huntardspec|raden"] = { 1, 1, 10, 903 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 526 },
			["Statt|arugal-au"] = { 0, 2, -31, 748 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 922 },
			["Çøld|pagle"] = { 1, 0, 24, 1211 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 706 },
			["Magdalenia|pagle"] = { 0, 1, -8, 1246 },
			["Nattypriest|pagle"] = { 1, 0, 15, 1210 },
			["Nazmirr|pagle"] = { 0, 1, -9, 816 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 653 },
		},
	},
}

