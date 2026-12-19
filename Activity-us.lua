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
	built = 1797645589,
	builtText = "2026-12-18 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Livekirkly|raden"] = { 4, 3, 27, 14 },
			["Laddersavior|pagle"] = { 4, 2, -1, 28 },
			["Boltboy|raden"] = { 2, 0, 9, 59 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Livekirkly|raden"] = { 4, 3, 27, 14 },
			["Laddersavior|pagle"] = { 4, 2, -1, 28 },
			["Boltboy|raden"] = { 2, 0, 9, 59 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Livekirkly|raden"] = { 4, 3, 27, 14 },
			["Laddersavior|pagle"] = { 4, 2, -1, 28 },
			["Blankisa|raden"] = { 1, 3, -14, 270 },
			["Nikotina|galakras"] = { 1, 3, -7, 278 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 241 },
			["Zappytits|galakras"] = { 3, 0, 25, 251 },
			["Boltboy|raden"] = { 2, 0, 9, 59 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Livekirkly|raden"] = { 4, 3, 27, 14 },
			["Laddersavior|pagle"] = { 4, 2, -1, 28 },
			["Blankisa|raden"] = { 1, 3, -14, 270 },
			["Nikotina|galakras"] = { 1, 3, -7, 278 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 241 },
			["Zappytits|galakras"] = { 3, 0, 25, 251 },
			["Boltboy|raden"] = { 2, 0, 9, 59 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stealurgirl|raden"] = { 36, 13, 44, 1105 },
			["Musician|raden"] = { 31, 11, 25, 1105 },
			["Bigf|arugal-au"] = { 11, 9, -24, 1080 },
			["Dominis|lei-shen"] = { 10, 9, 97, 1216 },
			["Juicedaddy|pagle"] = { 8, 9, -21, 1186 },
			["Nebupeach|nazgrim"] = { 7, 8, -16, 925 },
			["Xandxr|raden"] = { 9, 6, 200, 1168 },
			["Atreyuz|galakras"] = { 6, 8, -9, 1359 },
			["Dankenbrew|lei-shen"] = { 6, 8, -9, 1359 },
			["Gigasimpx|pagle"] = { 6, 8, 17, 1065 },
			["Nebuboom|nazgrim"] = { 2, 12, -46, 1023 },
			["Questopresto|nazgrim"] = { 6, 8, 5, 1064 },
			["Ginnette|raden"] = { 6, 6, 56, 1218 },
			["Nilio|raden"] = { 5, 7, 14, 1168 },
			["Slumpbucks|raden"] = { 2, 10, -55, 1259 },
			["Headchef|raden"] = { 5, 6, -31, 1345 },
			["Nebubanana|raden"] = { 5, 6, -31, 1344 },
			["Daburghcuz|pagle"] = { 6, 3, -6, 241 },
			["Daddypompum|raden"] = { 7, 2, 133, 1251 },
			["Slumpfoo|raden"] = { 3, 6, -14, 920 },
			["Spongeboby|pagle"] = { 7, 2, 52, 1250 },
			["Dankenshroom|lei-shen"] = { 4, 4, 13, 1298 },
			["Jujubeanz|raden"] = { 3, 5, -2, 1329 },
			["Tochinoshin|galakras"] = { 4, 4, 4, 1297 },
			["Wongers|raden"] = { 5, 3, 38, 1166 },
			["Crapes|pagle"] = { 4, 3, 89, 1186 },
			["Dankenstein|lei-shen"] = { 1, 6, -61, 1227 },
			["Juliuscaesar|pagle"] = { 4, 3, 16, 1006 },
			["Livekirkly|raden"] = { 4, 3, 27, 14 },
			["Mondozen|raden"] = { 4, 3, 26, 1301 },
			["Nerdster|pagle"] = { 4, 3, 11, 1244 },
			["Deedanielss|lei-shen"] = { 0, 6, -9, 1156 },
			["Delvina|raden"] = { 2, 4, -17, 1219 },
			["Laddersavior|pagle"] = { 4, 2, -1, 28 },
			["Mekimeij|raden"] = { 3, 3, 0, 1134 },
			["Prettigood|raden"] = { 5, 1, 46, 1431 },
			["Shieldzx|lei-shen"] = { 3, 3, 55, 1006 },
			["Statticw|arugal-au"] = { 3, 3, -26, 977 },
			["Suxatheals|pagle"] = { 2, 4, -5, 1006 },
			["Suxatmage|immerseus"] = { 2, 4, 20, 1123 },
			["Tharealnerds|pagle"] = { 3, 3, 2, 1304 },
			["Whisper|raden"] = { 4, 2, 89, 1186 },
			["Xatyka|pagle"] = { 2, 3, -8, 1407 },
			["Blankisa|raden"] = { 1, 3, -14, 270 },
			["Compassiion|raden"] = { 3, 1, 28, 1328 },
			["Jumpercablez|raden"] = { 2, 2, 8, 1003 },
			["Kamikylol|pagle"] = { 0, 4, -31, 1165 },
			["Nikotina|galakras"] = { 1, 3, -7, 278 },
			["Chotter|pagle"] = { 0, 3, -3, 1312 },
			["Maddlexie|pagle"] = { 1, 2, -19, 1366 },
			["Statticdr|arugal-au"] = { 3, 0, 45, 1080 },
			["Weknwdatruth|pagle"] = { 3, 0, 38, 1228 },
			["Zappytits|galakras"] = { 3, 0, 25, 251 },
			["Bllackrat|raden"] = { 1, 1, 18, 1301 },
			["Boltboy|raden"] = { 2, 0, 9, 59 },
			["Codiplay|pagle"] = { 0, 2, -23, 1186 },
			["Fxd|arugal-au"] = { 0, 2, -17, 1061 },
			["Huntardspec|raden"] = { 1, 1, 10, 1203 },
			["Nurfthemonk|raden"] = { 1, 1, -4, 826 },
			["Statt|arugal-au"] = { 0, 2, -31, 1048 },
			["Cazzakzak|pagle"] = { 0, 1, 0, 1222 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 1006 },
			["Nazmirr|pagle"] = { 0, 1, -9, 1116 },
			["Statticmw|arugal-au"] = { 0, 1, -8, 953 },
		},
	},
}

