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
	built = 1797641992,
	builtText = "2026-12-18 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 210 },
			["Nikotina|galakras"] = { 1, 3, -7, 218 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 181 },
			["Zappytits|galakras"] = { 3, 0, 25, 191 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Blankisa|raden"] = { 1, 3, -14, 210 },
			["Nikotina|galakras"] = { 1, 3, -7, 218 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 181 },
			["Zappytits|galakras"] = { 3, 0, 25, 191 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 36, 13, 44, 1045 },
			["Stealurgirl|raden"] = { 36, 13, 44, 1045 },
			["Nebuboom|nazgrim"] = { 4, 17, -64, 963 },
			["Bigf|arugal-au"] = { 11, 9, -24, 1020 },
			["Dominis|lei-shen"] = { 10, 9, 97, 1156 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 1126 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 866 },
			["Xandxr|raden"] = { 9, 6, 200, 1108 },
			["Atreyuz|galakras"] = { 6, 8, -9, 1299 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 1299 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 1005 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 1004 },
			["Ginnette|raden"] = { 6, 6, 56, 1158 },
			["Nilio|raden"] = { 5, 7, 14, 1109 },
			["Slumpbucks|raden"] = { 2, 10, -55, 1199 },
			["Headchef|raden"] = { 5, 6, -31, 1285 },
			["Nebubanana|raden"] = { 5, 6, -31, 1284 },
			["Daburghcuz|pagle"] = { 6, 3, -6, 181 },
			["Daddypompum|raden"] = { 7, 2, 133, 1191 },
			["Slumpfoo|raden"] = { 3, 6, -14, 860 },
			["Spongeboby|pagle"] = { 7, 2, 52, 1190 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 1238 },
			["Jujubeanz|raden"] = { 3, 5, -2, 1269 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 1237 },
			["Wongers|raden"] = { 5, 3, 38, 1106 },
			["Boltboy|raden"] = { 3, 4, -12, 1395 },
			["Crapes|pagle"] = { 4, 3, 89, 1126 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 1167 },
			["Innoofirgize|raden"] = { 3, 4, -37, 1394 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 946 },
			["Laddersavior|pagle"] = { 2, 5, -39, 1393 },
			["Mikaylaa|raden"] = { 4, 3, 6, 1385 },
			["Mondozen|raden"] = { 4, 3, 26, 1241 },
			["Nerdster|pagle"] = { 4, 3, 11, 1184 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 1096 },
			["Delvina|raden"] = { 2, 4, -17, 1159 },
			["Mekimeij|raden"] = { 3, 3, 0, 1074 },
			["Musa|raden"] = { 5, 1, 115, 1385 },
			["Prettigood|raden"] = { 5, 1, 46, 1371 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 946 },
			["Statticw|arugal-au"] = { 3, 3, -26, 917 },
			["Suxatheals|pagle"] = { 2, 4, -5, 946 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 1063 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 1244 },
			["Whisper|raden"] = { 4, 2, 89, 1126 },
			["Xatica|pagle"] = { 4, 1, 28, 1405 },
			["Xatyka|pagle"] = { 2, 3, -8, 1347 },
			["Blankisa|raden"] = { 1, 3, -14, 210 },
			["Compassiion|raden"] = { 3, 1, 28, 1268 },
			["Jumpercablez|raden"] = { 2, 2, 8, 943 },
			["Kamikylol|pagle"] = { 0, 4, -31, 1105 },
			["Nikotina|galakras"] = { 1, 3, -7, 218 },
			["Chotter|pagle"] = { 0, 3, -3, 1252 },
			["Maddlexie|pagle"] = { 1, 2, -19, 1306 },
			["Saintjuan|raden"] = { 1, 2, -12, 1404 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 1020 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 1168 },
			["Zappytits|galakras"] = { 3, 0, 25, 191 },
			["Bllackrat|raden"] = { 1, 1, 18, 1241 },
			["Codiplay|pagle"] = { 0, 2, -23, 1126 },
			["Fxd|arugal-au"] = { 0, 2, -17, 1001 },
			["Huntardspec|raden"] = { 1, 1, 10, 1143 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 766 },
			["Statt|arugal-au"] = { 0, 2, -31, 988 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 1162 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 946 },
			["Nazmirr|pagle"] = { 0, 1, -9, 1056 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 893 },
		},
	},
}

