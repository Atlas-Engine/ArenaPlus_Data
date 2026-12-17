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
	built = 1797541195,
	builtText = "2026-12-17 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 20, 28, 176, 622 },
			["Nebuboom|nazgrim"] = { 20, 24, 54, 634 },
			["Bigf|arugal-au"] = { 20, 4, 110, 566 },
			["Jimcramer|raden"] = { 12, 3, 3, 580 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 526 },
			["Statticw|arugal-au"] = { 4, 8, -41, 700 },
			["Codiplay|pagle"] = { 6, 4, 48, 598 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 706 },
			["Statt|arugal-au"] = { 2, 1, 1, 667 },
			["Deathundeath|pagle"] = { 0, 2, -3, 571 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 526 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 526 },
			["Spongethroby|pagle"] = { 0, 1, -10, 706 },
			["Sunkencost|raden"] = { 1, 0, 12, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 23, 38, 10, 634 },
			["Musician|raden"] = { 35, 22, -76, 776 },
			["Stealurgirl|raden"] = { 35, 22, -76, 767 },
			["Dat|raden"] = { 21, 34, 196, 622 },
			["Bigf|arugal-au"] = { 24, 15, 25, 566 },
			["Dominis|lei-shen"] = { 19, 20, 319, 763 },
			["Jimcramer|raden"] = { 19, 4, 41, 580 },
			["Natalia|raden"] = { 12, 6, 62, 821 },
			["Getdough|grobbulus"] = { 12, 5, 48, 823 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 526 },
			["Nurfmedk|raden"] = { 13, 2, 73, 833 },
			["Reckology|raden"] = { 13, 2, 81, 833 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 1047 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 1080 },
			["Boltboy|raden"] = { 8, 4, 80, 1145 },
			["Innoofirgize|raden"] = { 8, 4, 23, 1111 },
			["Statticw|arugal-au"] = { 4, 8, -41, 700 },
			["Çlix|pagle"] = { 5, 6, 13, 1046 },
			["Pzychoze|lei-shen"] = { 3, 8, 49, 526 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 886 },
			["Wongers|raden"] = { 8, 3, 55, 878 },
			["Bamboi|pagle"] = { 6, 4, 20, 989 },
			["Codiplay|pagle"] = { 6, 4, 48, 598 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 850 },
			["Nattypriest|pagle"] = { 4, 6, 3, 1114 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 949 },
			["Saintjuan|raden"] = { 4, 6, -34, 983 },
			["Jivara|pagle"] = { 5, 4, 34, 891 },
			["Xoxem|raden"] = { 6, 3, 80, 1048 },
			["Gamingfiend|raden"] = { 5, 2, 23, 941 },
			["Champmage|raden"] = { 3, 3, -12, 859 },
			["Gomorrh|raden"] = { 3, 3, 39, 1081 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 969 },
			["Nerdster|pagle"] = { 4, 2, 29, 988 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 1131 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 706 },
			["Mekimeij|raden"] = { 3, 2, -10, 921 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 900 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 1066 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 1066 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 1066 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 1216 },
			["Dunk|raden"] = { 0, 4, 0, 959 },
			["Thaviks|raden"] = { 2, 2, 9, 1113 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 1147 },
			["Blankisa|raden"] = { 1, 2, 12, 1066 },
			["Jackelinc|pagle"] = { 2, 1, 7, 1088 },
			["Magdalenia|pagle"] = { 0, 3, -36, 1123 },
			["Mikaylaa|raden"] = { 1, 2, -10, 813 },
			["Poizøønzx|galakras"] = { 3, 0, 10, 526 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 858 },
			["Spongethroby|pagle"] = { 1, 2, -7, 706 },
			["Statt|arugal-au"] = { 2, 1, 1, 667 },
			["Deathundeath|pagle"] = { 0, 2, -3, 571 },
			["Fatguccimane|raden"] = { 1, 1, 9, 886 },
			["Iemon|raden"] = { 1, 1, 0, 886 },
			["Lichkinng|pagle"] = { 0, 2, -8, 1066 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 742 },
			["Mufasaz|pagle"] = { 0, 2, -6, 1116 },
			["Omnixide|raden"] = { 0, 2, -16, 1231 },
			["Reflex|raden"] = { 0, 2, -18, 1075 },
			["Steezy|raden"] = { 1, 1, -5, 1112 },
			["Flameheart|raden"] = { 0, 1, -8, 886 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 1189 },
			["Kekmeister|raden"] = { 0, 1, 0, 1014 },
			["Papabrew|raden"] = { 0, 1, 0, 886 },
			["Sunkencost|raden"] = { 1, 0, 12, 706 },
		},
	},
}

