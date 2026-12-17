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
	built = 1797548389,
	builtText = "2026-12-17 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 1, 0, 9, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 1, 0, 9, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bigf|arugal-au"] = { 8, 2, 27, 686 },
			["Codiplay|pagle"] = { 4, 4, 20, 717 },
			["Jimcramer|raden"] = { 6, 2, -3, 700 },
			["Juliuscaesar|pagle"] = { 2, 2, -4, 646 },
			["Pzychoze|lei-shen"] = { 1, 2, 9, 106 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 646 },
			["Deathundeath|pagle"] = { 0, 1, -1, 691 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 23, 38, 10, 754 },
			["Musician|raden"] = { 35, 22, -76, 895 },
			["Stealurgirl|raden"] = { 35, 22, -76, 887 },
			["Dat|raden"] = { 21, 34, 196, 742 },
			["Bigf|arugal-au"] = { 24, 15, 25, 686 },
			["Dominis|lei-shen"] = { 19, 20, 319, 883 },
			["Jimcramer|raden"] = { 19, 4, 41, 700 },
			["Natalia|raden"] = { 12, 6, 62, 941 },
			["Getdough|grobbulus"] = { 12, 5, 48, 943 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 646 },
			["Nurfmedk|raden"] = { 13, 2, 73, 953 },
			["Reckology|raden"] = { 13, 2, 81, 952 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 1167 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 1200 },
			["Boltboy|raden"] = { 8, 4, 80, 1264 },
			["Innoofirgize|raden"] = { 8, 4, 23, 1231 },
			["Pzychoze|lei-shen"] = { 4, 8, 58, 106 },
			["Statticw|arugal-au"] = { 4, 8, -41, 820 },
			["Çlix|pagle"] = { 5, 6, 13, 1166 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 1006 },
			["Wongers|raden"] = { 8, 3, 55, 998 },
			["Bamboi|pagle"] = { 6, 4, 20, 1109 },
			["Codiplay|pagle"] = { 6, 4, 48, 717 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 970 },
			["Nattypriest|pagle"] = { 4, 6, 3, 1234 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 1069 },
			["Saintjuan|raden"] = { 4, 6, -34, 1103 },
			["Jivara|pagle"] = { 5, 4, 34, 1010 },
			["Xoxem|raden"] = { 6, 3, 80, 1168 },
			["Gamingfiend|raden"] = { 5, 2, 23, 1061 },
			["Champmage|raden"] = { 3, 3, -12, 979 },
			["Gomorrh|raden"] = { 3, 3, 39, 1200 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 1089 },
			["Nerdster|pagle"] = { 4, 2, 29, 1108 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 1251 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 826 },
			["Mekimeij|raden"] = { 3, 2, -10, 1041 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 1020 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 1186 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 1186 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 1186 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 1335 },
			["Dunk|raden"] = { 0, 4, 0, 1079 },
			["Thaviks|raden"] = { 2, 2, 9, 1233 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 1267 },
			["Blankisa|raden"] = { 1, 2, 12, 1186 },
			["Jackelinc|pagle"] = { 2, 1, 7, 1207 },
			["Magdalenia|pagle"] = { 0, 3, -36, 1242 },
			["Mikaylaa|raden"] = { 1, 2, -10, 933 },
			["Poizøønzx|galakras"] = { 3, 0, 10, 646 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 977 },
			["Spongethroby|pagle"] = { 1, 2, -7, 826 },
			["Statt|arugal-au"] = { 2, 1, 1, 787 },
			["Deathundeath|pagle"] = { 0, 2, -3, 691 },
			["Fatguccimane|raden"] = { 1, 1, 9, 1006 },
			["Iemon|raden"] = { 1, 1, 0, 1006 },
			["Lichkinng|pagle"] = { 0, 2, -8, 1186 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 862 },
			["Mufasaz|pagle"] = { 0, 2, -6, 1236 },
			["Omnixide|raden"] = { 0, 2, -16, 1350 },
			["Reflex|raden"] = { 0, 2, -18, 1195 },
			["Steezy|raden"] = { 1, 1, -5, 1232 },
			["Flameheart|raden"] = { 0, 1, -8, 1006 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 1309 },
			["Kekmeister|raden"] = { 0, 1, 0, 1134 },
			["Papabrew|raden"] = { 0, 1, 0, 1006 },
			["Sunkencost|raden"] = { 1, 0, 12, 826 },
		},
	},
}

