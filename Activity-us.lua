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
	built = 1797469188,
	builtText = "2026-12-16 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bilbonsaquet|raden"] = { 1, 3, 11, 15 },
			["Boltboy|raden"] = { 2, 1, 26, 46 },
			["Innoofirgize|raden"] = { 2, 1, 10, 46 },
			["Musician|raden"] = { 1, 1, -6, 46 },
			["Omnixide|raden"] = { 0, 2, -16, 30 },
			["Pzychoze|lei-shen"] = { 2, 0, 33, 46 },
			["Stealurgirl|raden"] = { 1, 1, -6, 46 },
			["Blankisa|raden"] = { 0, 1, -4, 46 },
			["Poizøønzx|galakras"] = { 1, 0, 2, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bilbonsaquet|raden"] = { 1, 3, 11, 15 },
			["Boltboy|raden"] = { 2, 1, 26, 46 },
			["Innoofirgize|raden"] = { 2, 1, 10, 46 },
			["Musician|raden"] = { 1, 1, -6, 46 },
			["Omnixide|raden"] = { 0, 2, -16, 30 },
			["Pzychoze|lei-shen"] = { 2, 0, 33, 46 },
			["Stealurgirl|raden"] = { 1, 1, -6, 46 },
			["Blankisa|raden"] = { 0, 1, -4, 46 },
			["Poizøønzx|galakras"] = { 1, 0, 2, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bilbonsaquet|raden"] = { 1, 3, 11, 15 },
			["Boltboy|raden"] = { 2, 1, 26, 46 },
			["Innoofirgize|raden"] = { 2, 1, 10, 46 },
			["Musician|raden"] = { 1, 1, -6, 46 },
			["Omnixide|raden"] = { 0, 2, -16, 30 },
			["Pzychoze|lei-shen"] = { 2, 0, 33, 46 },
			["Stealurgirl|raden"] = { 1, 1, -6, 46 },
			["Blankisa|raden"] = { 0, 1, -4, 46 },
			["Poizøønzx|galakras"] = { 1, 0, 2, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bilbonsaquet|raden"] = { 1, 3, 11, 15 },
			["Boltboy|raden"] = { 2, 1, 26, 46 },
			["Innoofirgize|raden"] = { 2, 1, 10, 46 },
			["Musician|raden"] = { 1, 1, -6, 46 },
			["Omnixide|raden"] = { 0, 2, -16, 30 },
			["Pzychoze|lei-shen"] = { 2, 0, 33, 46 },
			["Stealurgirl|raden"] = { 1, 1, -6, 46 },
			["Blankisa|raden"] = { 0, 1, -4, 46 },
			["Poizøønzx|galakras"] = { 1, 0, 2, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 13, 21, 254, 46 },
			["Nebuboom|nazgrim"] = { 8, 23, -119, 918 },
			["Steezy|raden"] = { 9, 15, 40, 804 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 1126 },
			["Reflex|raden"] = { 7, 13, 12, 980 },
			["Atreyuz|galakras"] = { 9, 10, 0, 1059 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 1085 },
			["Nilio|raden"] = { 9, 9, 71, 1035 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 766 },
			["Saintjuan|raden"] = { 12, 4, 66, 1090 },
			["Zheani|raden"] = { 8, 8, -29, 1056 },
			["Drgspit|pagle"] = { 4, 11, -42, 1126 },
			["Averthery|pagle"] = { 7, 7, 33, 1172 },
			["Fatguccimane|raden"] = { 10, 4, 133, 1095 },
			["Iemon|raden"] = { 10, 4, 94, 1095 },
			["Champlock|raden"] = { 8, 5, 6, 1281 },
			["Maddlexie|pagle"] = { 11, 2, 130, 1089 },
			["Slumpbucks|raden"] = { 6, 7, -36, 1204 },
			["Someidiot|raden"] = { 8, 5, 11, 1281 },
			["Statticw|arugal-au"] = { 9, 4, -24, 963 },
			["Ohmsnothing|galakras"] = { 6, 6, 35, 1346 },
			["Guanyîn|raden"] = { 6, 5, -13, 1056 },
			["Headchef|raden"] = { 7, 4, 24, 1298 },
			["Nebubanana|raden"] = { 7, 4, 24, 1241 },
			["Bigf|arugal-au"] = { 9, 1, 58, 923 },
			["Jimcramer|raden"] = { 9, 1, 40, 924 },
			["Lukesmash|raden"] = { 4, 5, -82, 1072 },
			["Magdalenia|pagle"] = { 6, 3, 46, 1253 },
			["Natalia|raden"] = { 6, 3, 38, 1229 },
			["Slumpfoo|raden"] = { 3, 6, -36, 1157 },
			["Efekz|immerseus"] = { 6, 2, 45, 995 },
			["Hoo|raden"] = { 2, 6, -19, 1001 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 993 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 1037 },
			["Trapfiendx|raden"] = { 2, 5, -27, 1063 },
			["Chotter|pagle"] = { 0, 6, -14, 1206 },
			["Codiplay|pagle"] = { 3, 3, 19, 1278 },
			["Drogon|immerseus"] = { 1, 5, -22, 1323 },
			["Hifukface|raden"] = { 2, 4, -20, 1336 },
			["Reckula|raden"] = { 1, 5, -24, 1302 },
			["Tharealnerds|pagle"] = { 1, 5, -24, 1317 },
			["Washeduptko|raden"] = { 1, 5, -28, 1301 },
			["Fabermors|pagle"] = { 2, 3, 23, 1126 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 911 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 15 },
			["Hustlehard|pagle"] = { 4, 0, 42, 1329 },
			["Lukew|pagle"] = { 2, 2, -6, 1157 },
			["Nattypriest|pagle"] = { 4, 0, 39, 1425 },
			["Plum|raden"] = { 3, 1, 2, 1226 },
			["Weknwdatruth|pagle"] = { 4, 0, 55, 1204 },
			["Woland|raden"] = { 4, 0, 90, 1424 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 1133 },
			["Boltboy|raden"] = { 2, 1, 26, 46 },
			["Gaylordzz|benediction"] = { 0, 3, -48, 1361 },
			["Innoofirgize|raden"] = { 2, 1, 10, 46 },
			["Sponsor|raden"] = { 2, 1, -6, 1240 },
			["Statt|arugal-au"] = { 1, 2, 0, 937 },
			["Stattic|arugal-au"] = { 3, 0, 16, 1082 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 946 },
			["Youcutebb|raden"] = { 2, 1, -6, 1242 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 1137 },
			["Iightz|raden"] = { 2, 0, 15, 1199 },
			["Musician|raden"] = { 1, 1, -6, 46 },
			["Notluke|raden"] = { 0, 2, -8, 946 },
			["Omnixide|raden"] = { 0, 2, -16, 30 },
			["Stealurgirl|raden"] = { 1, 1, -6, 46 },
			["Windstorm|raden"] = { 0, 2, -17, 1245 },
			["Blankisa|raden"] = { 0, 1, -4, 46 },
			["Carnilumen|pagle"] = { 1, 0, 10, 1126 },
			["Drazzuh|pagle"] = { 1, 0, 10, 879 },
			["Eixilddam|pagle"] = { 1, 0, 17, 1241 },
			["Forion|galakras"] = { 1, 0, 16, 1269 },
			["Gigawimpx|raden"] = { 0, 1, -11, 1126 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1306 },
			["Ironheart|lei-shen"] = { 1, 0, 13, 1414 },
			["Møønzx|galakras"] = { 1, 0, 1, 1306 },
			["Poizøønzx|galakras"] = { 1, 0, 2, 46 },
			["Radendznuts|raden"] = { 1, 0, 7, 1422 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1306 },
		},
	},
}

