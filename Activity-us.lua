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
	built = 1797472790,
	builtText = "2026-12-16 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Boltboy|raden"] = { 6, 3, 54, 4 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 7 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Boltboy|raden"] = { 8, 4, 80, 4 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 75 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 7 },
			["Innoofirgize|raden"] = { 2, 1, 10, 106 },
			["Musician|raden"] = { 1, 1, -6, 106 },
			["Omnixide|raden"] = { 0, 2, -16, 90 },
			["Pzychoze|lei-shen"] = { 2, 0, 33, 106 },
			["Stealurgirl|raden"] = { 1, 1, -6, 106 },
			["Blankisa|raden"] = { 0, 1, -4, 106 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 49 },
			["Poizøønzx|galakras"] = { 1, 0, 2, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Boltboy|raden"] = { 8, 4, 80, 4 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 75 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 7 },
			["Innoofirgize|raden"] = { 2, 1, 10, 106 },
			["Musician|raden"] = { 1, 1, -6, 106 },
			["Omnixide|raden"] = { 0, 2, -16, 90 },
			["Pzychoze|lei-shen"] = { 2, 0, 33, 106 },
			["Stealurgirl|raden"] = { 1, 1, -6, 106 },
			["Blankisa|raden"] = { 0, 1, -4, 106 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 49 },
			["Poizøønzx|galakras"] = { 1, 0, 2, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Boltboy|raden"] = { 8, 4, 80, 4 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 75 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 7 },
			["Innoofirgize|raden"] = { 2, 1, 10, 106 },
			["Musician|raden"] = { 1, 1, -6, 106 },
			["Omnixide|raden"] = { 0, 2, -16, 90 },
			["Pzychoze|lei-shen"] = { 2, 0, 33, 106 },
			["Stealurgirl|raden"] = { 1, 1, -6, 106 },
			["Blankisa|raden"] = { 0, 1, -4, 106 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 49 },
			["Poizøønzx|galakras"] = { 1, 0, 2, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 13, 21, 254, 106 },
			["Steezy|raden"] = { 9, 15, 40, 864 },
			["Nebuboom|nazgrim"] = { 4, 17, -106, 978 },
			["Holidayhamii|pagle"] = { 4, 16, -4, 1186 },
			["Reflex|raden"] = { 7, 13, 12, 1040 },
			["Atreyuz|galakras"] = { 9, 10, 0, 1119 },
			["Dankenbrew|lei-shen"] = { 9, 10, 0, 1145 },
			["Nilio|raden"] = { 9, 9, 71, 1095 },
			["Juliuscaesar|pagle"] = { 10, 6, 83, 826 },
			["Saintjuan|raden"] = { 12, 4, 66, 1150 },
			["Zheani|raden"] = { 8, 8, -29, 1116 },
			["Averthery|pagle"] = { 7, 7, 33, 1232 },
			["Fatguccimane|raden"] = { 10, 4, 133, 1155 },
			["Iemon|raden"] = { 10, 4, 94, 1155 },
			["Champlock|raden"] = { 8, 5, 6, 1341 },
			["Maddlexie|pagle"] = { 11, 2, 130, 1149 },
			["Slumpbucks|raden"] = { 6, 7, -36, 1264 },
			["Someidiot|raden"] = { 8, 5, 11, 1341 },
			["Statticw|arugal-au"] = { 9, 4, -24, 1023 },
			["Boltboy|raden"] = { 8, 4, 80, 4 },
			["Drgspit|pagle"] = { 4, 8, -25, 1186 },
			["Ohmsnothing|galakras"] = { 6, 6, 35, 1406 },
			["Headchef|raden"] = { 7, 4, 24, 1358 },
			["Nebubanana|raden"] = { 7, 4, 24, 1301 },
			["Bigf|arugal-au"] = { 9, 1, 58, 983 },
			["Guanyîn|raden"] = { 5, 5, -19, 1116 },
			["Jimcramer|raden"] = { 9, 1, 40, 984 },
			["Lukesmash|raden"] = { 4, 5, -82, 1132 },
			["Magdalenia|pagle"] = { 6, 3, 46, 1313 },
			["Natalia|raden"] = { 6, 3, 38, 1289 },
			["Slumpfoo|raden"] = { 3, 6, -36, 1217 },
			["Efekz|immerseus"] = { 6, 2, 45, 1055 },
			["Hoo|raden"] = { 2, 6, -19, 1061 },
			["Orcsamabin|pagle"] = { 6, 2, 78, 1053 },
			["Questopresto|nazgrim"] = { 2, 6, -26, 1097 },
			["Trapfiendx|raden"] = { 2, 5, -27, 1123 },
			["Chotter|pagle"] = { 0, 6, -14, 1266 },
			["Codiplay|pagle"] = { 3, 3, 19, 1338 },
			["Drogon|immerseus"] = { 1, 5, -22, 1383 },
			["Hifukface|raden"] = { 2, 4, -20, 1396 },
			["Reckula|raden"] = { 1, 5, -24, 1362 },
			["Tharealnerds|pagle"] = { 1, 5, -24, 1377 },
			["Washeduptko|raden"] = { 1, 5, -28, 1361 },
			["Fabermors|pagle"] = { 2, 3, 23, 1186 },
			["Mistafistuh|pagle"] = { 4, 1, 43, 971 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 75 },
			["Hustlehard|pagle"] = { 4, 0, 42, 1389 },
			["Lukew|pagle"] = { 2, 2, -6, 1217 },
			["Plum|raden"] = { 3, 1, 2, 1286 },
			["Weknwdatruth|pagle"] = { 4, 0, 55, 1264 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 7 },
			["Bluntsntits|pagle"] = { 1, 2, -26, 1193 },
			["Gaylordzz|benediction"] = { 0, 3, -48, 1421 },
			["Innoofirgize|raden"] = { 2, 1, 10, 106 },
			["Sponsor|raden"] = { 2, 1, -6, 1300 },
			["Statt|arugal-au"] = { 1, 2, 0, 997 },
			["Stattic|arugal-au"] = { 3, 0, 16, 1142 },
			["Ynweaver|nazgrim"] = { 3, 0, 19, 1006 },
			["Youcutebb|raden"] = { 2, 1, -6, 1302 },
			["Gigasimpx|pagle"] = { 1, 1, 1, 1197 },
			["Iightz|raden"] = { 2, 0, 15, 1260 },
			["Musician|raden"] = { 1, 1, -6, 106 },
			["Notluke|raden"] = { 0, 2, -8, 1006 },
			["Omnixide|raden"] = { 0, 2, -16, 90 },
			["Stealurgirl|raden"] = { 1, 1, -6, 106 },
			["Windstorm|raden"] = { 0, 2, -17, 1305 },
			["Blankisa|raden"] = { 0, 1, -4, 106 },
			["Carnilumen|pagle"] = { 1, 0, 10, 1186 },
			["Drazzuh|pagle"] = { 1, 0, 10, 939 },
			["Eixilddam|pagle"] = { 1, 0, 17, 1301 },
			["Forion|galakras"] = { 1, 0, 16, 1329 },
			["Gigawimpx|raden"] = { 0, 1, -11, 1186 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 49 },
			["Hewters|lei-shen"] = { 1, 0, 5, 1366 },
			["Møønzx|galakras"] = { 1, 0, 1, 1366 },
			["Poizøønzx|galakras"] = { 1, 0, 2, 106 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1366 },
		},
	},
}

