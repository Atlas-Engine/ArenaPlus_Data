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
	built = 1797559198,
	builtText = "2026-12-17 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Boltboy|raden"] = { 3, 4, -12, 15 },
			["Innoofirgize|raden"] = { 3, 4, -37, 14 },
			["Musician|raden"] = { 5, 2, 19, 51 },
			["Nebuboom|nazgrim"] = { 2, 5, -18, 16 },
			["Musa|raden"] = { 5, 1, 115, 5 },
			["Xatica|pagle"] = { 4, 1, 28, 25 },
			["Saintjuan|raden"] = { 1, 2, -12, 24 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 7, 3, 27, 106 },
			["Bullshööt|galakras"] = { 6, 2, 13, 71 },
			["Zuragoo|pagle"] = { 6, 2, 16, 72 },
			["Boltboy|raden"] = { 3, 4, -12, 15 },
			["Innoofirgize|raden"] = { 3, 4, -37, 14 },
			["Musician|raden"] = { 5, 2, 19, 51 },
			["Nebuboom|nazgrim"] = { 2, 5, -18, 16 },
			["Musa|raden"] = { 5, 1, 115, 5 },
			["Xatica|pagle"] = { 4, 1, 28, 25 },
			["Maddlexie|pagle"] = { 3, 0, 6, 138 },
			["Saintjuan|raden"] = { 1, 2, -12, 24 },
			["Volcoom|pagle"] = { 0, 3, -6, 144 },
			["Çøld|pagle"] = { 1, 0, 24, 71 },
			["Magdalenia|pagle"] = { 0, 1, -8, 106 },
			["Nattypriest|pagle"] = { 1, 0, 15, 70 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 8, 3, 36, 106 },
			["Bullshööt|galakras"] = { 6, 2, 13, 71 },
			["Zuragoo|pagle"] = { 6, 2, 16, 72 },
			["Boltboy|raden"] = { 3, 4, -12, 15 },
			["Innoofirgize|raden"] = { 3, 4, -37, 14 },
			["Musician|raden"] = { 5, 2, 19, 51 },
			["Nebuboom|nazgrim"] = { 2, 5, -18, 16 },
			["Musa|raden"] = { 5, 1, 115, 5 },
			["Xatica|pagle"] = { 4, 1, 28, 25 },
			["Maddlexie|pagle"] = { 3, 0, 6, 138 },
			["Saintjuan|raden"] = { 1, 2, -12, 24 },
			["Volcoom|pagle"] = { 0, 3, -6, 144 },
			["Çøld|pagle"] = { 1, 0, 24, 71 },
			["Magdalenia|pagle"] = { 0, 1, -8, 106 },
			["Nattypriest|pagle"] = { 1, 0, 15, 70 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 8, 3, 36, 106 },
			["Bullshööt|galakras"] = { 6, 2, 13, 71 },
			["Zuragoo|pagle"] = { 6, 2, 16, 72 },
			["Boltboy|raden"] = { 3, 4, -12, 15 },
			["Innoofirgize|raden"] = { 3, 4, -37, 14 },
			["Musician|raden"] = { 5, 2, 19, 51 },
			["Nebuboom|nazgrim"] = { 2, 5, -18, 16 },
			["Musa|raden"] = { 5, 1, 115, 5 },
			["Xatica|pagle"] = { 4, 1, 28, 25 },
			["Maddlexie|pagle"] = { 3, 0, 6, 138 },
			["Saintjuan|raden"] = { 1, 2, -12, 24 },
			["Volcoom|pagle"] = { 0, 3, -6, 144 },
			["Çøld|pagle"] = { 1, 0, 24, 71 },
			["Magdalenia|pagle"] = { 0, 1, -8, 106 },
			["Nattypriest|pagle"] = { 1, 0, 15, 70 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 25, 43, -8, 16 },
			["Musician|raden"] = { 39, 23, -51, 51 },
			["Dat|raden"] = { 21, 34, 196, 922 },
			["Stealurgirl|raden"] = { 34, 21, -70, 1068 },
			["Bigf|arugal-au"] = { 24, 15, 25, 867 },
			["Dominis|lei-shen"] = { 19, 20, 319, 1063 },
			["Jimcramer|raden"] = { 19, 4, 41, 880 },
			["Pzychoze|lei-shen"] = { 9, 11, 52, 106 },
			["Natalia|raden"] = { 12, 6, 62, 1121 },
			["Getdough|grobbulus"] = { 12, 5, 48, 1123 },
			["Innoofirgize|raden"] = { 9, 7, -24, 14 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 826 },
			["Nurfmedk|raden"] = { 13, 2, 73, 1133 },
			["Reckology|raden"] = { 13, 2, 81, 1133 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 1347 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 1380 },
			["Saintjuan|raden"] = { 5, 8, -46, 24 },
			["Statticw|arugal-au"] = { 4, 8, -41, 1000 },
			["Çlix|pagle"] = { 5, 6, 13, 1346 },
			["Nattypriest|pagle"] = { 5, 6, 18, 70 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 1186 },
			["Wongers|raden"] = { 8, 3, 55, 1178 },
			["Bamboi|pagle"] = { 6, 4, 20, 1289 },
			["Codiplay|pagle"] = { 6, 4, 48, 898 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 1150 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 1249 },
			["Jivara|pagle"] = { 5, 4, 34, 1191 },
			["Xoxem|raden"] = { 6, 3, 80, 1348 },
			["Bullshööt|galakras"] = { 6, 2, 13, 71 },
			["Zuragoo|pagle"] = { 6, 2, 16, 72 },
			["Boltboy|raden"] = { 3, 4, -12, 15 },
			["Gamingfiend|raden"] = { 5, 2, 23, 1241 },
			["Champmage|raden"] = { 3, 3, -12, 1160 },
			["Gomorrh|raden"] = { 3, 3, 39, 1381 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 1269 },
			["Musa|raden"] = { 5, 1, 115, 5 },
			["Nerdster|pagle"] = { 4, 2, 29, 1288 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 1431 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 1006 },
			["Mekimeij|raden"] = { 3, 2, -10, 1221 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 1200 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 1366 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 1366 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 1366 },
			["Xatica|pagle"] = { 4, 1, 28, 25 },
			["Dunk|raden"] = { 0, 4, 0, 1259 },
			["Magdalenia|pagle"] = { 0, 4, -44, 106 },
			["Thaviks|raden"] = { 2, 2, 9, 1413 },
			["Jackelinc|pagle"] = { 2, 1, 7, 1388 },
			["Maddlexie|pagle"] = { 3, 0, 6, 138 },
			["Mikaylaa|raden"] = { 1, 2, -10, 1113 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 1158 },
			["Spongethroby|pagle"] = { 1, 2, -7, 1006 },
			["Statt|arugal-au"] = { 2, 1, 1, 967 },
			["Volcoom|pagle"] = { 0, 3, -6, 144 },
			["Blankisa|raden"] = { 1, 1, 16, 1366 },
			["Fatguccimane|raden"] = { 1, 1, 9, 1186 },
			["Iemon|raden"] = { 1, 1, 0, 1186 },
			["Lichkinng|pagle"] = { 0, 2, -8, 1366 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 1042 },
			["Mufasaz|pagle"] = { 0, 2, -6, 1416 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 826 },
			["Reflex|raden"] = { 0, 2, -18, 1376 },
			["Steezy|raden"] = { 1, 1, -5, 1412 },
			["Çøld|pagle"] = { 1, 0, 24, 71 },
			["Flameheart|raden"] = { 0, 1, -8, 1186 },
			["Kekmeister|raden"] = { 0, 1, 0, 1314 },
			["Papabrew|raden"] = { 0, 1, 0, 1186 },
			["Sunkencost|raden"] = { 1, 0, 12, 1006 },
		},
	},
}

