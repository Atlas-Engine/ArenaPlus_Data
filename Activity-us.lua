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
	built = 1797544789,
	builtText = "2026-12-17 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 1, 0, 9, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 1, 0, 9, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Pzychoze|lei-shen"] = { 1, 0, 9, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bigf|arugal-au"] = { 8, 2, 27, 626 },
			["Dat|raden"] = { 2, 7, -3, 682 },
			["Nebuboom|nazgrim"] = { 2, 7, -9, 694 },
			["Codiplay|pagle"] = { 4, 4, 20, 657 },
			["Jimcramer|raden"] = { 6, 2, -3, 640 },
			["Juliuscaesar|pagle"] = { 2, 2, -4, 586 },
			["Pzychoze|lei-shen"] = { 1, 2, 9, 46 },
			["Deathundeath|pagle"] = { 0, 2, -3, 631 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 23, 38, 10, 694 },
			["Musician|raden"] = { 35, 22, -76, 835 },
			["Stealurgirl|raden"] = { 35, 22, -76, 827 },
			["Dat|raden"] = { 21, 34, 196, 682 },
			["Bigf|arugal-au"] = { 24, 15, 25, 626 },
			["Dominis|lei-shen"] = { 19, 20, 319, 823 },
			["Jimcramer|raden"] = { 19, 4, 41, 640 },
			["Natalia|raden"] = { 12, 6, 62, 881 },
			["Getdough|grobbulus"] = { 12, 5, 48, 883 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 586 },
			["Nurfmedk|raden"] = { 13, 2, 73, 893 },
			["Reckology|raden"] = { 13, 2, 81, 892 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 1107 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 1140 },
			["Boltboy|raden"] = { 8, 4, 80, 1204 },
			["Innoofirgize|raden"] = { 8, 4, 23, 1171 },
			["Pzychoze|lei-shen"] = { 4, 8, 58, 46 },
			["Statticw|arugal-au"] = { 4, 8, -41, 760 },
			["Çlix|pagle"] = { 5, 6, 13, 1106 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 946 },
			["Wongers|raden"] = { 8, 3, 55, 938 },
			["Bamboi|pagle"] = { 6, 4, 20, 1049 },
			["Codiplay|pagle"] = { 6, 4, 48, 657 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 910 },
			["Nattypriest|pagle"] = { 4, 6, 3, 1174 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 1009 },
			["Saintjuan|raden"] = { 4, 6, -34, 1043 },
			["Jivara|pagle"] = { 5, 4, 34, 950 },
			["Xoxem|raden"] = { 6, 3, 80, 1108 },
			["Gamingfiend|raden"] = { 5, 2, 23, 1001 },
			["Champmage|raden"] = { 3, 3, -12, 919 },
			["Gomorrh|raden"] = { 3, 3, 39, 1140 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 1029 },
			["Nerdster|pagle"] = { 4, 2, 29, 1048 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 1191 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 766 },
			["Mekimeij|raden"] = { 3, 2, -10, 981 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 960 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 1126 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 1126 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 1126 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 1275 },
			["Dunk|raden"] = { 0, 4, 0, 1019 },
			["Thaviks|raden"] = { 2, 2, 9, 1173 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 1207 },
			["Blankisa|raden"] = { 1, 2, 12, 1126 },
			["Jackelinc|pagle"] = { 2, 1, 7, 1147 },
			["Magdalenia|pagle"] = { 0, 3, -36, 1182 },
			["Mikaylaa|raden"] = { 1, 2, -10, 873 },
			["Poizøønzx|galakras"] = { 3, 0, 10, 586 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 917 },
			["Spongethroby|pagle"] = { 1, 2, -7, 766 },
			["Statt|arugal-au"] = { 2, 1, 1, 727 },
			["Deathundeath|pagle"] = { 0, 2, -3, 631 },
			["Fatguccimane|raden"] = { 1, 1, 9, 946 },
			["Iemon|raden"] = { 1, 1, 0, 946 },
			["Lichkinng|pagle"] = { 0, 2, -8, 1126 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 802 },
			["Mufasaz|pagle"] = { 0, 2, -6, 1176 },
			["Omnixide|raden"] = { 0, 2, -16, 1290 },
			["Reflex|raden"] = { 0, 2, -18, 1135 },
			["Steezy|raden"] = { 1, 1, -5, 1172 },
			["Flameheart|raden"] = { 0, 1, -8, 946 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 1249 },
			["Kekmeister|raden"] = { 0, 1, 0, 1074 },
			["Papabrew|raden"] = { 0, 1, 0, 946 },
			["Sunkencost|raden"] = { 1, 0, 12, 766 },
		},
	},
}

