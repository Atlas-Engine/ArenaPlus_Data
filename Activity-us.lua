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
	built = 1797649187,
	builtText = "2026-12-18 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 3, 0, 12, 50 },
			["Savvy|immerseus"] = { 3, 0, 15, 58 },
			["Innoofirgize|raden"] = { 2, 0, 6, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Livekirkly|raden"] = { 4, 3, 27, 74 },
			["Laddersavior|pagle"] = { 4, 2, -1, 88 },
			["Nebuboom|nazgrim"] = { 3, 0, 12, 50 },
			["Savvy|immerseus"] = { 3, 0, 15, 58 },
			["Boltboy|raden"] = { 2, 0, 9, 119 },
			["Innoofirgize|raden"] = { 2, 0, 6, 57 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Livekirkly|raden"] = { 4, 3, 27, 74 },
			["Laddersavior|pagle"] = { 4, 2, -1, 88 },
			["Blankisa|raden"] = { 1, 3, -14, 330 },
			["Nikotina|galakras"] = { 1, 3, -7, 338 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 301 },
			["Nebuboom|nazgrim"] = { 3, 0, 12, 50 },
			["Savvy|immerseus"] = { 3, 0, 15, 58 },
			["Zappytits|galakras"] = { 3, 0, 25, 311 },
			["Boltboy|raden"] = { 2, 0, 9, 119 },
			["Innoofirgize|raden"] = { 2, 0, 6, 57 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Livekirkly|raden"] = { 4, 3, 27, 74 },
			["Laddersavior|pagle"] = { 4, 2, -1, 88 },
			["Blankisa|raden"] = { 1, 3, -14, 330 },
			["Nikotina|galakras"] = { 1, 3, -7, 338 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 301 },
			["Nebuboom|nazgrim"] = { 3, 0, 12, 50 },
			["Savvy|immerseus"] = { 3, 0, 15, 58 },
			["Zappytits|galakras"] = { 3, 0, 25, 311 },
			["Boltboy|raden"] = { 2, 0, 9, 119 },
			["Innoofirgize|raden"] = { 2, 0, 6, 57 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stealurgirl|raden"] = { 36, 13, 44, 1165 },
			["Musician|raden"] = { 31, 11, 25, 1165 },
			["Bigf|arugal-au"] = { 11, 9, -24, 1140 },
			["Dominis|lei-shen"] = { 10, 9, 97, 1276 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 1246 },
			["Nebuboom|nazgrim"] = { 5, 12, -34, 50 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 985 },
			["Xandxr|raden"] = { 9, 6, 200, 1228 },
			["Atreyuz|galakras"] = { 6, 8, -9, 1419 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 1419 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 1125 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 1124 },
			["Ginnette|raden"] = { 6, 6, 56, 1278 },
			["Nilio|raden"] = { 5, 7, 14, 1228 },
			["Slumpbucks|raden"] = { 2, 10, -55, 1319 },
			["Headchef|raden"] = { 5, 6, -31, 1404 },
			["Nebubanana|raden"] = { 5, 6, -31, 1404 },
			["Daburghcuz|pagle"] = { 6, 3, -6, 301 },
			["Daddypompum|raden"] = { 7, 2, 133, 1311 },
			["Slumpfoo|raden"] = { 3, 6, -14, 980 },
			["Spongeboby|pagle"] = { 7, 2, 52, 1310 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 1358 },
			["Jujubeanz|raden"] = { 3, 5, -2, 1389 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 1357 },
			["Wongers|raden"] = { 5, 3, 38, 1226 },
			["Crapes|pagle"] = { 4, 3, 89, 1246 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 1287 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 1066 },
			["Livekirkly|raden"] = { 4, 3, 27, 74 },
			["Mondozen|raden"] = { 4, 3, 26, 1361 },
			["Nerdster|pagle"] = { 4, 3, 11, 1304 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 1216 },
			["Laddersavior|pagle"] = { 4, 2, -1, 88 },
			["Mekimeij|raden"] = { 3, 3, 0, 1194 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 1066 },
			["Statticw|arugal-au"] = { 3, 3, -26, 1037 },
			["Suxatheals|pagle"] = { 2, 4, -5, 1066 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 1183 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 1364 },
			["Whisper|raden"] = { 4, 2, 89, 1246 },
			["Blankisa|raden"] = { 1, 3, -14, 330 },
			["Compassiion|raden"] = { 3, 1, 28, 1388 },
			["Jumpercablez|raden"] = { 2, 2, 8, 1063 },
			["Kamikylol|pagle"] = { 0, 4, -31, 1225 },
			["Nikotina|galakras"] = { 1, 3, -7, 338 },
			["Chotter|pagle"] = { 0, 3, -3, 1372 },
			["Delvina|raden"] = { 0, 3, -28, 1279 },
			["Maddlexie|pagle"] = { 1, 2, -19, 1426 },
			["Savvy|immerseus"] = { 3, 0, 15, 58 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 1140 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 1288 },
			["Zappytits|galakras"] = { 3, 0, 25, 311 },
			["Bllackrat|raden"] = { 1, 1, 18, 1361 },
			["Boltboy|raden"] = { 2, 0, 9, 119 },
			["Codiplay|pagle"] = { 0, 2, -23, 1246 },
			["Fxd|arugal-au"] = { 0, 2, -17, 1121 },
			["Huntardspec|raden"] = { 1, 1, 10, 1262 },
			["Innoofirgize|raden"] = { 2, 0, 6, 57 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 886 },
			["Statt|arugal-au"] = { 0, 2, -31, 1108 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 1282 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 1066 },
			["Nazmirr|pagle"] = { 0, 1, -9, 1176 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 1013 },
		},
	},
}

