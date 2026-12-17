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
	built = 1797537608,
	builtText = "2026-12-17 03:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 20, 28, 176, 562 },
			["Nebuboom|nazgrim"] = { 20, 24, 54, 574 },
			["Bigf|arugal-au"] = { 20, 4, 110, 507 },
			["Jimcramer|raden"] = { 19, 4, 41, 520 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 466 },
			["Musician|raden"] = { 9, 5, -26, 716 },
			["Stealurgirl|raden"] = { 9, 5, -26, 708 },
			["Statticw|arugal-au"] = { 4, 8, -41, 640 },
			["Codiplay|pagle"] = { 6, 4, 48, 538 },
			["Dominis|lei-shen"] = { 3, 6, 34, 703 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 646 },
			["Statt|arugal-au"] = { 2, 1, 1, 607 },
			["Deathundeath|pagle"] = { 0, 2, -3, 511 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 682 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 466 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 466 },
			["Spongethroby|pagle"] = { 0, 1, -10, 646 },
			["Sunkencost|raden"] = { 1, 0, 12, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 23, 38, 10, 574 },
			["Musician|raden"] = { 35, 22, -76, 716 },
			["Stealurgirl|raden"] = { 35, 22, -76, 708 },
			["Dat|raden"] = { 21, 34, 196, 562 },
			["Bigf|arugal-au"] = { 24, 15, 25, 507 },
			["Dominis|lei-shen"] = { 19, 20, 319, 703 },
			["Jimcramer|raden"] = { 19, 4, 41, 520 },
			["Natalia|raden"] = { 12, 6, 62, 761 },
			["Getdough|grobbulus"] = { 12, 5, 48, 763 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 466 },
			["Nurfmedk|raden"] = { 13, 2, 73, 773 },
			["Reckology|raden"] = { 13, 2, 81, 773 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 987 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 1020 },
			["Boltboy|raden"] = { 8, 4, 80, 1085 },
			["Innoofirgize|raden"] = { 8, 4, 23, 1051 },
			["Statticw|arugal-au"] = { 4, 8, -41, 640 },
			["Çlix|pagle"] = { 5, 6, 13, 986 },
			["Pzychoze|lei-shen"] = { 3, 8, 49, 466 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 826 },
			["Wongers|raden"] = { 8, 3, 55, 818 },
			["Bamboi|pagle"] = { 6, 4, 20, 930 },
			["Codiplay|pagle"] = { 6, 4, 48, 538 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 790 },
			["Nattypriest|pagle"] = { 4, 6, 3, 1054 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 889 },
			["Saintjuan|raden"] = { 4, 6, -34, 924 },
			["Jivara|pagle"] = { 5, 4, 34, 831 },
			["Xoxem|raden"] = { 6, 3, 80, 988 },
			["Gamingfiend|raden"] = { 5, 2, 23, 881 },
			["Champmage|raden"] = { 3, 3, -12, 800 },
			["Gomorrh|raden"] = { 3, 3, 39, 1021 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 909 },
			["Nerdster|pagle"] = { 4, 2, 29, 928 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 1072 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 646 },
			["Mekimeij|raden"] = { 3, 2, -10, 861 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 840 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 1006 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 1006 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 1006 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 1156 },
			["Dunk|raden"] = { 0, 4, 0, 900 },
			["Thaviks|raden"] = { 2, 2, 9, 1053 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 1087 },
			["Blankisa|raden"] = { 1, 2, 12, 1006 },
			["Jackelinc|pagle"] = { 2, 1, 7, 1028 },
			["Magdalenia|pagle"] = { 0, 3, -36, 1063 },
			["Mikaylaa|raden"] = { 1, 2, -10, 753 },
			["Poizøønzx|galakras"] = { 3, 0, 10, 466 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 798 },
			["Spongethroby|pagle"] = { 1, 2, -7, 646 },
			["Statt|arugal-au"] = { 2, 1, 1, 607 },
			["Deathundeath|pagle"] = { 0, 2, -3, 511 },
			["Fatguccimane|raden"] = { 1, 1, 9, 826 },
			["Iemon|raden"] = { 1, 1, 0, 826 },
			["Lichkinng|pagle"] = { 0, 2, -8, 1006 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 682 },
			["Mufasaz|pagle"] = { 0, 2, -6, 1056 },
			["Omnixide|raden"] = { 0, 2, -16, 1171 },
			["Reflex|raden"] = { 0, 2, -18, 1016 },
			["Steezy|raden"] = { 1, 1, -5, 1052 },
			["Flameheart|raden"] = { 0, 1, -8, 826 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 1129 },
			["Kekmeister|raden"] = { 0, 1, 0, 954 },
			["Papabrew|raden"] = { 0, 1, 0, 826 },
			["Sunkencost|raden"] = { 1, 0, 12, 646 },
		},
	},
}

