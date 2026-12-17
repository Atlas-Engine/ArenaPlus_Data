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
	built = 1797533988,
	builtText = "2026-12-17 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 20, 28, 176, 502 },
			["Nebuboom|nazgrim"] = { 20, 24, 54, 514 },
			["Bigf|arugal-au"] = { 20, 4, 110, 446 },
			["Jimcramer|raden"] = { 19, 4, 41, 460 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 406 },
			["Getdough|grobbulus"] = { 10, 4, 38, 703 },
			["Musician|raden"] = { 9, 5, -26, 655 },
			["Stealurgirl|raden"] = { 9, 5, -26, 647 },
			["Statticw|arugal-au"] = { 4, 8, -41, 580 },
			["Codiplay|pagle"] = { 6, 4, 48, 477 },
			["Dominis|lei-shen"] = { 3, 6, 34, 643 },
			["Natalia|raden"] = { 6, 2, 49, 701 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 586 },
			["Mikaylaa|raden"] = { 1, 2, -10, 693 },
			["Statt|arugal-au"] = { 2, 1, 1, 547 },
			["Deathundeath|pagle"] = { 0, 2, -3, 451 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 622 },
			["Nurfmedk|raden"] = { 2, 0, 12, 713 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 406 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 406 },
			["Reckology|raden"] = { 2, 0, 13, 712 },
			["Spongethroby|pagle"] = { 0, 1, -10, 586 },
			["Sunkencost|raden"] = { 1, 0, 12, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 23, 38, 10, 514 },
			["Musician|raden"] = { 35, 22, -76, 655 },
			["Stealurgirl|raden"] = { 35, 22, -76, 647 },
			["Dat|raden"] = { 21, 34, 196, 502 },
			["Bigf|arugal-au"] = { 24, 15, 25, 446 },
			["Dominis|lei-shen"] = { 19, 20, 319, 643 },
			["Jimcramer|raden"] = { 19, 4, 41, 460 },
			["Natalia|raden"] = { 12, 6, 62, 701 },
			["Getdough|grobbulus"] = { 12, 5, 48, 703 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 406 },
			["Nurfmedk|raden"] = { 13, 2, 73, 713 },
			["Reckology|raden"] = { 13, 2, 81, 712 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 926 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 960 },
			["Boltboy|raden"] = { 8, 4, 80, 1024 },
			["Innoofirgize|raden"] = { 8, 4, 23, 991 },
			["Statticw|arugal-au"] = { 4, 8, -41, 580 },
			["Çlix|pagle"] = { 5, 6, 13, 926 },
			["Pzychoze|lei-shen"] = { 3, 8, 49, 406 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 766 },
			["Wongers|raden"] = { 8, 3, 55, 758 },
			["Bamboi|pagle"] = { 6, 4, 20, 869 },
			["Codiplay|pagle"] = { 6, 4, 48, 477 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 730 },
			["Nattypriest|pagle"] = { 4, 6, 3, 994 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 829 },
			["Saintjuan|raden"] = { 4, 6, -34, 863 },
			["Jivara|pagle"] = { 5, 4, 34, 770 },
			["Xoxem|raden"] = { 6, 3, 80, 928 },
			["Gamingfiend|raden"] = { 5, 2, 23, 821 },
			["Champmage|raden"] = { 3, 3, -12, 739 },
			["Gomorrh|raden"] = { 3, 3, 39, 960 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 849 },
			["Nerdster|pagle"] = { 4, 2, 29, 868 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 1011 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 586 },
			["Mekimeij|raden"] = { 3, 2, -10, 801 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 780 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 946 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 946 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 946 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 1095 },
			["Dunk|raden"] = { 0, 4, 0, 839 },
			["Thaviks|raden"] = { 2, 2, 9, 993 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 1027 },
			["Blankisa|raden"] = { 1, 2, 12, 946 },
			["Jackelinc|pagle"] = { 2, 1, 7, 967 },
			["Magdalenia|pagle"] = { 0, 3, -36, 1002 },
			["Mikaylaa|raden"] = { 1, 2, -10, 693 },
			["Poizøønzx|galakras"] = { 3, 0, 10, 406 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 737 },
			["Spongethroby|pagle"] = { 1, 2, -7, 586 },
			["Statt|arugal-au"] = { 2, 1, 1, 547 },
			["Deathundeath|pagle"] = { 0, 2, -3, 451 },
			["Fatguccimane|raden"] = { 1, 1, 9, 766 },
			["Iemon|raden"] = { 1, 1, 0, 766 },
			["Lichkinng|pagle"] = { 0, 2, -8, 946 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 622 },
			["Mufasaz|pagle"] = { 0, 2, -6, 996 },
			["Omnixide|raden"] = { 0, 2, -16, 1110 },
			["Reflex|raden"] = { 0, 2, -18, 955 },
			["Steezy|raden"] = { 1, 1, -5, 992 },
			["Flameheart|raden"] = { 0, 1, -8, 766 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 1069 },
			["Kekmeister|raden"] = { 0, 1, 0, 894 },
			["Papabrew|raden"] = { 0, 1, 0, 766 },
			["Sunkencost|raden"] = { 1, 0, 12, 586 },
		},
	},
}

