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
	built = 1797634791,
	builtText = "2026-12-18 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 90 },
			["Nikotina|galakras"] = { 1, 3, -7, 98 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 61 },
			["Zappytits|galakras"] = { 3, 0, 25, 71 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 90 },
			["Nikotina|galakras"] = { 1, 3, -7, 98 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 61 },
			["Zappytits|galakras"] = { 3, 0, 25, 71 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 90 },
			["Nikotina|galakras"] = { 1, 3, -7, 98 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 61 },
			["Zappytits|galakras"] = { 3, 0, 25, 71 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 36, 13, 44, 925 },
			["Stealurgirl|raden"] = { 36, 13, 44, 925 },
			["Nebuboom|nazgrim"] = { 4, 17, -64, 843 },
			["Bigf|arugal-au"] = { 11, 9, -24, 900 },
			["Dominis|lei-shen"] = { 10, 9, 97, 1036 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 1006 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 746 },
			["Xandxr|raden"] = { 9, 6, 200, 988 },
			["Atreyuz|galakras"] = { 6, 8, -9, 1179 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 1179 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 885 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 884 },
			["Ginnette|raden"] = { 6, 6, 56, 1038 },
			["Nilio|raden"] = { 5, 7, 14, 988 },
			["Slumpbucks|raden"] = { 2, 10, -55, 1079 },
			["Headchef|raden"] = { 5, 6, -31, 1165 },
			["Nebubanana|raden"] = { 5, 6, -31, 1164 },
			["Pzychoze|lei-shen"] = { 7, 3, 27, 1366 },
			["Daburghcuz|pagle"] = { 6, 3, -6, 61 },
			["Daddypompum|raden"] = { 7, 2, 133, 1071 },
			["Slumpfoo|raden"] = { 3, 6, -14, 740 },
			["Spongeboby|pagle"] = { 7, 2, 52, 1070 },
			["Bullshööt|galakras"] = { 6, 2, 13, 1331 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 1118 },
			["Jujubeanz|raden"] = { 3, 5, -2, 1149 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 1117 },
			["Wongers|raden"] = { 5, 3, 38, 986 },
			["Zuragoo|pagle"] = { 6, 2, 16, 1332 },
			["Boltboy|raden"] = { 3, 4, -12, 1275 },
			["Crapes|pagle"] = { 4, 3, 89, 1006 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 1047 },
			["Innoofirgize|raden"] = { 3, 4, -37, 1274 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 826 },
			["Laddersavior|pagle"] = { 2, 5, -39, 1273 },
			["Mikaylaa|raden"] = { 4, 3, 6, 1265 },
			["Mondozen|raden"] = { 4, 3, 26, 1121 },
			["Nerdster|pagle"] = { 4, 3, 11, 1064 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 976 },
			["Delvina|raden"] = { 2, 4, -17, 1039 },
			["Maddlexie|pagle"] = { 4, 2, -13, 1186 },
			["Mekimeij|raden"] = { 3, 3, 0, 954 },
			["Musa|raden"] = { 5, 1, 115, 1265 },
			["Prettigood|raden"] = { 5, 1, 46, 1251 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 826 },
			["Statticw|arugal-au"] = { 3, 3, -26, 797 },
			["Suxatheals|pagle"] = { 2, 4, -5, 826 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 943 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 1124 },
			["Whisper|raden"] = { 4, 2, 89, 1006 },
			["Xatica|pagle"] = { 4, 1, 28, 1285 },
			["Xatyka|pagle"] = { 2, 3, -8, 1227 },
			["Blankisa|raden"] = { 1, 3, -14, 90 },
			["Compassiion|raden"] = { 3, 1, 28, 1148 },
			["Jumpercablez|raden"] = { 2, 2, 8, 823 },
			["Kamikylol|pagle"] = { 0, 4, -31, 985 },
			["Nikotina|galakras"] = { 1, 3, -7, 98 },
			["Chotter|pagle"] = { 0, 3, -3, 1132 },
			["Saintjuan|raden"] = { 1, 2, -12, 1284 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 900 },
			["Volcoom|pagle"] = { 0, 3, -6, 1403 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 1048 },
			["Zappytits|galakras"] = { 3, 0, 25, 71 },
			["Bllackrat|raden"] = { 1, 1, 18, 1121 },
			["Codiplay|pagle"] = { 0, 2, -23, 1006 },
			["Fxd|arugal-au"] = { 0, 2, -17, 881 },
			["Huntardspec|raden"] = { 1, 1, 10, 1023 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 646 },
			["Statt|arugal-au"] = { 0, 2, -31, 868 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 1042 },
			["Çøld|pagle"] = { 1, 0, 24, 1331 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 826 },
			["Magdalenia|pagle"] = { 0, 1, -8, 1366 },
			["Nattypriest|pagle"] = { 1, 0, 15, 1330 },
			["Nazmirr|pagle"] = { 0, 1, -9, 936 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 773 },
		},
	},
}

