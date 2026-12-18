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
	built = 1797631193,
	builtText = "2026-12-18 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 30 },
			["Nikotina|galakras"] = { 1, 3, -7, 38 },
			["Zappytits|galakras"] = { 3, 0, 25, 11 },
			["Daburghcuz|pagle"] = { 2, 0, 10, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 30 },
			["Nikotina|galakras"] = { 1, 3, -7, 38 },
			["Zappytits|galakras"] = { 3, 0, 25, 11 },
			["Daburghcuz|pagle"] = { 2, 0, 10, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 30 },
			["Nikotina|galakras"] = { 1, 3, -7, 38 },
			["Zappytits|galakras"] = { 3, 0, 25, 11 },
			["Daburghcuz|pagle"] = { 2, 0, 10, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Nebupeach|nazgrim"] = { 2, 5, -35, 686 },
			["Slumpfoo|raden"] = { 2, 4, -5, 680 },
			["Blankisa|raden"] = { 1, 3, -14, 30 },
			["Nikotina|galakras"] = { 1, 3, -7, 38 },
			["Zappytits|galakras"] = { 3, 0, 25, 11 },
			["Daburghcuz|pagle"] = { 2, 0, 10, 46 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 586 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 713 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 36, 13, 44, 865 },
			["Stealurgirl|raden"] = { 36, 13, 44, 865 },
			["Nebuboom|nazgrim"] = { 4, 17, -64, 783 },
			["Bigf|arugal-au"] = { 11, 9, -24, 840 },
			["Dominis|lei-shen"] = { 10, 9, 97, 976 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 946 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 686 },
			["Xandxr|raden"] = { 9, 6, 200, 928 },
			["Atreyuz|galakras"] = { 6, 8, -9, 1119 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 1119 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 825 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 824 },
			["Ginnette|raden"] = { 6, 6, 56, 978 },
			["Nilio|raden"] = { 5, 7, 14, 929 },
			["Slumpbucks|raden"] = { 2, 10, -55, 1019 },
			["Headchef|raden"] = { 5, 6, -31, 1105 },
			["Nebubanana|raden"] = { 5, 6, -31, 1104 },
			["Pzychoze|lei-shen"] = { 7, 3, 27, 1306 },
			["Daddypompum|raden"] = { 7, 2, 133, 1011 },
			["Slumpfoo|raden"] = { 3, 6, -14, 680 },
			["Spongeboby|pagle"] = { 7, 2, 52, 1010 },
			["Bullshööt|galakras"] = { 6, 2, 13, 1271 },
			["Daburghcuz|pagle"] = { 5, 3, -10, 46 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 1058 },
			["Jujubeanz|raden"] = { 3, 5, -2, 1089 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 1057 },
			["Wongers|raden"] = { 5, 3, 38, 926 },
			["Zuragoo|pagle"] = { 6, 2, 16, 1272 },
			["Boltboy|raden"] = { 3, 4, -12, 1215 },
			["Crapes|pagle"] = { 4, 3, 89, 946 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 987 },
			["Innoofirgize|raden"] = { 3, 4, -37, 1214 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 766 },
			["Laddersavior|pagle"] = { 2, 5, -39, 1213 },
			["Mikaylaa|raden"] = { 4, 3, 6, 1205 },
			["Mondozen|raden"] = { 4, 3, 26, 1061 },
			["Nerdster|pagle"] = { 4, 3, 11, 1004 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 916 },
			["Delvina|raden"] = { 2, 4, -17, 979 },
			["Maddlexie|pagle"] = { 4, 2, -13, 1126 },
			["Mekimeij|raden"] = { 3, 3, 0, 894 },
			["Musa|raden"] = { 5, 1, 115, 1205 },
			["Prettigood|raden"] = { 5, 1, 46, 1191 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 766 },
			["Statticw|arugal-au"] = { 3, 3, -26, 737 },
			["Suxatheals|pagle"] = { 2, 4, -5, 766 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 883 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 1064 },
			["Whisper|raden"] = { 4, 2, 89, 946 },
			["Xatica|pagle"] = { 4, 1, 28, 1225 },
			["Xatyka|pagle"] = { 2, 3, -8, 1167 },
			["Blankisa|raden"] = { 1, 3, -14, 30 },
			["Compassiion|raden"] = { 3, 1, 28, 1088 },
			["Jumpercablez|raden"] = { 2, 2, 8, 763 },
			["Kamikylol|pagle"] = { 0, 4, -31, 925 },
			["Nikotina|galakras"] = { 1, 3, -7, 38 },
			["Chotter|pagle"] = { 0, 3, -3, 1072 },
			["Saintjuan|raden"] = { 1, 2, -12, 1224 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 840 },
			["Volcoom|pagle"] = { 0, 3, -6, 1343 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 988 },
			["Zappytits|galakras"] = { 3, 0, 25, 11 },
			["Bllackrat|raden"] = { 1, 1, 18, 1062 },
			["Codiplay|pagle"] = { 0, 2, -23, 946 },
			["Fxd|arugal-au"] = { 0, 2, -17, 821 },
			["Huntardspec|raden"] = { 1, 1, 10, 963 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 586 },
			["Statt|arugal-au"] = { 0, 2, -31, 808 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 982 },
			["Çøld|pagle"] = { 1, 0, 24, 1271 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 766 },
			["Magdalenia|pagle"] = { 0, 1, -8, 1306 },
			["Nattypriest|pagle"] = { 1, 0, 15, 1270 },
			["Nazmirr|pagle"] = { 0, 1, -9, 876 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 713 },
		},
	},
}

