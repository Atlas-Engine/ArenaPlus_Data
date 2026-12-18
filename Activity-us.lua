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
	built = 1797555592,
	builtText = "2026-12-17 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 7, 3, 27, 46 },
			["Bullshööt|galakras"] = { 6, 2, 13, 11 },
			["Zuragoo|pagle"] = { 6, 2, 16, 12 },
			["Çøld|pagle"] = { 1, 0, 24, 11 },
			["Magdalenia|pagle"] = { 0, 1, -8, 46 },
			["Nattypriest|pagle"] = { 1, 0, 15, 10 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 7, 3, 27, 46 },
			["Bullshööt|galakras"] = { 6, 2, 13, 11 },
			["Zuragoo|pagle"] = { 6, 2, 16, 12 },
			["Maddlexie|pagle"] = { 3, 0, 6, 78 },
			["Volcoom|pagle"] = { 0, 3, -6, 83 },
			["Çøld|pagle"] = { 1, 0, 24, 11 },
			["Magdalenia|pagle"] = { 0, 1, -8, 46 },
			["Nattypriest|pagle"] = { 1, 0, 15, 10 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 8, 3, 36, 46 },
			["Bullshööt|galakras"] = { 6, 2, 13, 11 },
			["Zuragoo|pagle"] = { 6, 2, 16, 12 },
			["Maddlexie|pagle"] = { 3, 0, 6, 78 },
			["Volcoom|pagle"] = { 0, 3, -6, 83 },
			["Çøld|pagle"] = { 1, 0, 24, 11 },
			["Magdalenia|pagle"] = { 0, 1, -8, 46 },
			["Nattypriest|pagle"] = { 1, 0, 15, 10 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 8, 3, 36, 46 },
			["Bullshööt|galakras"] = { 6, 2, 13, 11 },
			["Zuragoo|pagle"] = { 6, 2, 16, 12 },
			["Maddlexie|pagle"] = { 3, 0, 6, 78 },
			["Volcoom|pagle"] = { 0, 3, -6, 83 },
			["Çøld|pagle"] = { 1, 0, 24, 11 },
			["Magdalenia|pagle"] = { 0, 1, -8, 46 },
			["Nattypriest|pagle"] = { 1, 0, 15, 10 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 23, 38, 10, 874 },
			["Dat|raden"] = { 21, 34, 196, 862 },
			["Musician|raden"] = { 34, 21, -70, 1016 },
			["Stealurgirl|raden"] = { 34, 21, -70, 1007 },
			["Bigf|arugal-au"] = { 24, 15, 25, 806 },
			["Dominis|lei-shen"] = { 19, 20, 319, 1003 },
			["Jimcramer|raden"] = { 19, 4, 41, 820 },
			["Pzychoze|lei-shen"] = { 9, 11, 52, 46 },
			["Natalia|raden"] = { 12, 6, 62, 1061 },
			["Getdough|grobbulus"] = { 12, 5, 48, 1063 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 766 },
			["Nurfmedk|raden"] = { 13, 2, 73, 1073 },
			["Reckology|raden"] = { 13, 2, 81, 1073 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 1287 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 1320 },
			["Statticw|arugal-au"] = { 4, 8, -41, 940 },
			["Çlix|pagle"] = { 5, 6, 13, 1286 },
			["Nattypriest|pagle"] = { 5, 6, 18, 10 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 1126 },
			["Wongers|raden"] = { 8, 3, 55, 1118 },
			["Bamboi|pagle"] = { 6, 4, 20, 1229 },
			["Codiplay|pagle"] = { 6, 4, 48, 838 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 1090 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 1189 },
			["Saintjuan|raden"] = { 4, 6, -34, 1223 },
			["Boltboy|raden"] = { 6, 3, 54, 1385 },
			["Innoofirgize|raden"] = { 6, 3, 13, 1351 },
			["Jivara|pagle"] = { 5, 4, 34, 1131 },
			["Xoxem|raden"] = { 6, 3, 80, 1288 },
			["Bullshööt|galakras"] = { 6, 2, 13, 11 },
			["Zuragoo|pagle"] = { 6, 2, 16, 12 },
			["Gamingfiend|raden"] = { 5, 2, 23, 1181 },
			["Champmage|raden"] = { 3, 3, -12, 1099 },
			["Gomorrh|raden"] = { 3, 3, 39, 1321 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 1209 },
			["Nerdster|pagle"] = { 4, 2, 29, 1228 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 1371 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 946 },
			["Mekimeij|raden"] = { 3, 2, -10, 1161 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 1140 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 1306 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 1306 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 1306 },
			["Dunk|raden"] = { 0, 4, 0, 1199 },
			["Magdalenia|pagle"] = { 0, 4, -44, 46 },
			["Thaviks|raden"] = { 2, 2, 9, 1353 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 1387 },
			["Jackelinc|pagle"] = { 2, 1, 7, 1327 },
			["Maddlexie|pagle"] = { 3, 0, 6, 78 },
			["Mikaylaa|raden"] = { 1, 2, -10, 1053 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 1097 },
			["Spongethroby|pagle"] = { 1, 2, -7, 946 },
			["Statt|arugal-au"] = { 2, 1, 1, 907 },
			["Volcoom|pagle"] = { 0, 3, -6, 83 },
			["Blankisa|raden"] = { 1, 1, 16, 1306 },
			["Fatguccimane|raden"] = { 1, 1, 9, 1126 },
			["Iemon|raden"] = { 1, 1, 0, 1126 },
			["Lichkinng|pagle"] = { 0, 2, -8, 1306 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 982 },
			["Mufasaz|pagle"] = { 0, 2, -6, 1356 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 766 },
			["Reflex|raden"] = { 0, 2, -18, 1315 },
			["Steezy|raden"] = { 1, 1, -5, 1352 },
			["Çøld|pagle"] = { 1, 0, 24, 11 },
			["Flameheart|raden"] = { 0, 1, -8, 1126 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 1429 },
			["Kekmeister|raden"] = { 0, 1, 0, 1254 },
			["Papabrew|raden"] = { 0, 1, 0, 1126 },
			["Sunkencost|raden"] = { 1, 0, 12, 946 },
		},
	},
}

