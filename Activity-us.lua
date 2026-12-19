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
	built = 1797638391,
	builtText = "2026-12-18 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 150 },
			["Nikotina|galakras"] = { 1, 3, -7, 158 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 121 },
			["Zappytits|galakras"] = { 3, 0, 25, 131 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 150 },
			["Nikotina|galakras"] = { 1, 3, -7, 158 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 121 },
			["Zappytits|galakras"] = { 3, 0, 25, 131 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 150 },
			["Nikotina|galakras"] = { 1, 3, -7, 158 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 121 },
			["Zappytits|galakras"] = { 3, 0, 25, 131 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 36, 13, 44, 985 },
			["Stealurgirl|raden"] = { 36, 13, 44, 985 },
			["Nebuboom|nazgrim"] = { 4, 17, -64, 903 },
			["Bigf|arugal-au"] = { 11, 9, -24, 960 },
			["Dominis|lei-shen"] = { 10, 9, 97, 1096 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 1066 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 806 },
			["Xandxr|raden"] = { 9, 6, 200, 1048 },
			["Atreyuz|galakras"] = { 6, 8, -9, 1239 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 1239 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 945 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 944 },
			["Ginnette|raden"] = { 6, 6, 56, 1098 },
			["Nilio|raden"] = { 5, 7, 14, 1048 },
			["Slumpbucks|raden"] = { 2, 10, -55, 1139 },
			["Headchef|raden"] = { 5, 6, -31, 1225 },
			["Nebubanana|raden"] = { 5, 6, -31, 1224 },
			["Pzychoze|lei-shen"] = { 7, 3, 27, 1426 },
			["Daburghcuz|pagle"] = { 6, 3, -6, 121 },
			["Daddypompum|raden"] = { 7, 2, 133, 1131 },
			["Slumpfoo|raden"] = { 3, 6, -14, 800 },
			["Spongeboby|pagle"] = { 7, 2, 52, 1130 },
			["Bullshööt|galakras"] = { 6, 2, 13, 1391 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 1178 },
			["Jujubeanz|raden"] = { 3, 5, -2, 1209 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 1177 },
			["Wongers|raden"] = { 5, 3, 38, 1046 },
			["Zuragoo|pagle"] = { 6, 2, 16, 1392 },
			["Boltboy|raden"] = { 3, 4, -12, 1335 },
			["Crapes|pagle"] = { 4, 3, 89, 1066 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 1107 },
			["Innoofirgize|raden"] = { 3, 4, -37, 1334 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 886 },
			["Laddersavior|pagle"] = { 2, 5, -39, 1333 },
			["Mikaylaa|raden"] = { 4, 3, 6, 1325 },
			["Mondozen|raden"] = { 4, 3, 26, 1181 },
			["Nerdster|pagle"] = { 4, 3, 11, 1124 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 1036 },
			["Delvina|raden"] = { 2, 4, -17, 1099 },
			["Mekimeij|raden"] = { 3, 3, 0, 1014 },
			["Musa|raden"] = { 5, 1, 115, 1325 },
			["Prettigood|raden"] = { 5, 1, 46, 1311 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 886 },
			["Statticw|arugal-au"] = { 3, 3, -26, 857 },
			["Suxatheals|pagle"] = { 2, 4, -5, 886 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 1003 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 1184 },
			["Whisper|raden"] = { 4, 2, 89, 1066 },
			["Xatica|pagle"] = { 4, 1, 28, 1345 },
			["Xatyka|pagle"] = { 2, 3, -8, 1287 },
			["Blankisa|raden"] = { 1, 3, -14, 150 },
			["Compassiion|raden"] = { 3, 1, 28, 1208 },
			["Jumpercablez|raden"] = { 2, 2, 8, 883 },
			["Kamikylol|pagle"] = { 0, 4, -31, 1045 },
			["Nikotina|galakras"] = { 1, 3, -7, 158 },
			["Chotter|pagle"] = { 0, 3, -3, 1192 },
			["Maddlexie|pagle"] = { 1, 2, -19, 1246 },
			["Saintjuan|raden"] = { 1, 2, -12, 1344 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 960 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 1108 },
			["Zappytits|galakras"] = { 3, 0, 25, 131 },
			["Bllackrat|raden"] = { 1, 1, 18, 1181 },
			["Codiplay|pagle"] = { 0, 2, -23, 1066 },
			["Fxd|arugal-au"] = { 0, 2, -17, 941 },
			["Huntardspec|raden"] = { 1, 1, 10, 1083 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 706 },
			["Statt|arugal-au"] = { 0, 2, -31, 928 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 1102 },
			["Çøld|pagle"] = { 1, 0, 24, 1391 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 886 },
			["Magdalenia|pagle"] = { 0, 1, -8, 1426 },
			["Nattypriest|pagle"] = { 1, 0, 15, 1390 },
			["Nazmirr|pagle"] = { 0, 1, -9, 996 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 833 },
		},
	},
}

