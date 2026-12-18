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
	built = 1797551987,
	builtText = "2026-12-17 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 3, 0, 6, 18 },
			["Volcoom|pagle"] = { 0, 3, -6, 23 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 3, 0, 6, 18 },
			["Volcoom|pagle"] = { 0, 3, -6, 23 },
			["Pzychoze|lei-shen"] = { 1, 0, 9, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Maddlexie|pagle"] = { 3, 0, 6, 18 },
			["Volcoom|pagle"] = { 0, 3, -6, 23 },
			["Pzychoze|lei-shen"] = { 1, 0, 9, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 2, 2, -4, 706 },
			["Maddlexie|pagle"] = { 3, 0, 6, 18 },
			["Pzychoze|lei-shen"] = { 1, 2, 9, 166 },
			["Volcoom|pagle"] = { 0, 3, -6, 23 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 23, 38, 10, 814 },
			["Musician|raden"] = { 35, 22, -76, 955 },
			["Stealurgirl|raden"] = { 35, 22, -76, 947 },
			["Dat|raden"] = { 21, 34, 196, 802 },
			["Bigf|arugal-au"] = { 24, 15, 25, 746 },
			["Dominis|lei-shen"] = { 19, 20, 319, 943 },
			["Jimcramer|raden"] = { 19, 4, 41, 760 },
			["Natalia|raden"] = { 12, 6, 62, 1001 },
			["Getdough|grobbulus"] = { 12, 5, 48, 1003 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 706 },
			["Nurfmedk|raden"] = { 13, 2, 73, 1013 },
			["Reckology|raden"] = { 13, 2, 81, 1012 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 1226 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 1260 },
			["Boltboy|raden"] = { 8, 4, 80, 1324 },
			["Innoofirgize|raden"] = { 8, 4, 23, 1291 },
			["Pzychoze|lei-shen"] = { 4, 8, 58, 166 },
			["Statticw|arugal-au"] = { 4, 8, -41, 880 },
			["Çlix|pagle"] = { 5, 6, 13, 1226 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 1066 },
			["Wongers|raden"] = { 8, 3, 55, 1058 },
			["Bamboi|pagle"] = { 6, 4, 20, 1169 },
			["Codiplay|pagle"] = { 6, 4, 48, 777 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 1030 },
			["Nattypriest|pagle"] = { 4, 6, 3, 1294 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 1129 },
			["Saintjuan|raden"] = { 4, 6, -34, 1163 },
			["Jivara|pagle"] = { 5, 4, 34, 1070 },
			["Xoxem|raden"] = { 6, 3, 80, 1228 },
			["Gamingfiend|raden"] = { 5, 2, 23, 1121 },
			["Champmage|raden"] = { 3, 3, -12, 1039 },
			["Gomorrh|raden"] = { 3, 3, 39, 1260 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 1149 },
			["Nerdster|pagle"] = { 4, 2, 29, 1168 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 1311 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 886 },
			["Mekimeij|raden"] = { 3, 2, -10, 1101 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 1080 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 1246 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 1246 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 1246 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 1395 },
			["Dunk|raden"] = { 0, 4, 0, 1139 },
			["Thaviks|raden"] = { 2, 2, 9, 1293 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 1327 },
			["Blankisa|raden"] = { 1, 2, 12, 1246 },
			["Jackelinc|pagle"] = { 2, 1, 7, 1267 },
			["Maddlexie|pagle"] = { 3, 0, 6, 18 },
			["Magdalenia|pagle"] = { 0, 3, -36, 1302 },
			["Mikaylaa|raden"] = { 1, 2, -10, 993 },
			["Poizøønzx|galakras"] = { 3, 0, 10, 706 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 1037 },
			["Spongethroby|pagle"] = { 1, 2, -7, 886 },
			["Statt|arugal-au"] = { 2, 1, 1, 847 },
			["Volcoom|pagle"] = { 0, 3, -6, 23 },
			["Deathundeath|pagle"] = { 0, 2, -3, 751 },
			["Fatguccimane|raden"] = { 1, 1, 9, 1066 },
			["Iemon|raden"] = { 1, 1, 0, 1066 },
			["Lichkinng|pagle"] = { 0, 2, -8, 1246 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 922 },
			["Mufasaz|pagle"] = { 0, 2, -6, 1296 },
			["Omnixide|raden"] = { 0, 2, -16, 1410 },
			["Reflex|raden"] = { 0, 2, -18, 1255 },
			["Steezy|raden"] = { 1, 1, -5, 1292 },
			["Flameheart|raden"] = { 0, 1, -8, 1066 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 1369 },
			["Kekmeister|raden"] = { 0, 1, 0, 1194 },
			["Papabrew|raden"] = { 0, 1, 0, 1066 },
			["Sunkencost|raden"] = { 1, 0, 12, 886 },
		},
	},
}

