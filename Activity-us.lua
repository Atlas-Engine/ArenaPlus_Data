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
	built = 1797530388,
	builtText = "2026-12-17 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Juliuscaesar|pagle"] = { 2, 2, -4, 346 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 346 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 21, 34, 196, 442 },
			["Nebuboom|nazgrim"] = { 21, 34, 2, 454 },
			["Bigf|arugal-au"] = { 24, 15, 25, 386 },
			["Musician|raden"] = { 22, 14, -62, 595 },
			["Stealurgirl|raden"] = { 22, 14, -62, 587 },
			["Dominis|lei-shen"] = { 11, 13, 171, 583 },
			["Jimcramer|raden"] = { 19, 4, 41, 400 },
			["Natalia|raden"] = { 12, 6, 62, 641 },
			["Getdough|grobbulus"] = { 12, 5, 48, 643 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 346 },
			["Reckology|raden"] = { 12, 2, 68, 652 },
			["Statticw|arugal-au"] = { 4, 8, -41, 520 },
			["Wongers|raden"] = { 8, 3, 55, 698 },
			["Codiplay|pagle"] = { 6, 4, 48, 417 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 670 },
			["Champmage|raden"] = { 3, 3, -12, 679 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 526 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 720 },
			["Pzychoze|lei-shen"] = { 1, 4, 16, 346 },
			["Shieldzx|lei-shen"] = { 3, 2, 41, 706 },
			["Mikaylaa|raden"] = { 1, 2, -10, 633 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 677 },
			["Spongethroby|pagle"] = { 1, 2, -7, 526 },
			["Statt|arugal-au"] = { 2, 1, 1, 487 },
			["Deathundeath|pagle"] = { 0, 2, -3, 391 },
			["Fatguccimane|raden"] = { 1, 1, 9, 706 },
			["Iemon|raden"] = { 1, 1, 0, 706 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 562 },
			["Nurfmedk|raden"] = { 2, 0, 12, 653 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 346 },
			["Flameheart|raden"] = { 0, 1, -8, 706 },
			["Jivara|pagle"] = { 1, 0, 10, 710 },
			["Papabrew|raden"] = { 0, 1, 0, 706 },
			["Sunkencost|raden"] = { 1, 0, 12, 526 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 23, 38, 10, 454 },
			["Musician|raden"] = { 35, 22, -76, 595 },
			["Stealurgirl|raden"] = { 35, 22, -76, 587 },
			["Dat|raden"] = { 21, 34, 196, 442 },
			["Bigf|arugal-au"] = { 24, 15, 25, 386 },
			["Dominis|lei-shen"] = { 19, 20, 319, 583 },
			["Jimcramer|raden"] = { 19, 4, 41, 400 },
			["Natalia|raden"] = { 12, 6, 62, 641 },
			["Getdough|grobbulus"] = { 12, 5, 48, 643 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 346 },
			["Nurfmedk|raden"] = { 13, 2, 73, 653 },
			["Reckology|raden"] = { 13, 2, 81, 652 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 866 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 900 },
			["Boltboy|raden"] = { 8, 4, 80, 964 },
			["Innoofirgize|raden"] = { 8, 4, 23, 931 },
			["Statticw|arugal-au"] = { 4, 8, -41, 520 },
			["Çlix|pagle"] = { 5, 6, 13, 866 },
			["Pzychoze|lei-shen"] = { 3, 8, 49, 346 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 706 },
			["Wongers|raden"] = { 8, 3, 55, 698 },
			["Bamboi|pagle"] = { 6, 4, 20, 809 },
			["Codiplay|pagle"] = { 6, 4, 48, 417 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 670 },
			["Nattypriest|pagle"] = { 4, 6, 3, 934 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 769 },
			["Saintjuan|raden"] = { 4, 6, -34, 803 },
			["Jivara|pagle"] = { 5, 4, 34, 710 },
			["Xoxem|raden"] = { 6, 3, 80, 868 },
			["Gamingfiend|raden"] = { 5, 2, 23, 761 },
			["Champmage|raden"] = { 3, 3, -12, 679 },
			["Gomorrh|raden"] = { 3, 3, 39, 900 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 789 },
			["Nerdster|pagle"] = { 4, 2, 29, 808 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 951 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 526 },
			["Mekimeij|raden"] = { 3, 2, -10, 741 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 720 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 886 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 886 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 886 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 1035 },
			["Dunk|raden"] = { 0, 4, 0, 779 },
			["Thaviks|raden"] = { 2, 2, 9, 933 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 967 },
			["Blankisa|raden"] = { 1, 2, 12, 886 },
			["Jackelinc|pagle"] = { 2, 1, 7, 907 },
			["Magdalenia|pagle"] = { 0, 3, -36, 942 },
			["Mikaylaa|raden"] = { 1, 2, -10, 633 },
			["Poizøønzx|galakras"] = { 3, 0, 10, 346 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 677 },
			["Spongethroby|pagle"] = { 1, 2, -7, 526 },
			["Statt|arugal-au"] = { 2, 1, 1, 487 },
			["Deathundeath|pagle"] = { 0, 2, -3, 391 },
			["Fatguccimane|raden"] = { 1, 1, 9, 706 },
			["Iemon|raden"] = { 1, 1, 0, 706 },
			["Lichkinng|pagle"] = { 0, 2, -8, 886 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 562 },
			["Mufasaz|pagle"] = { 0, 2, -6, 936 },
			["Omnixide|raden"] = { 0, 2, -16, 1050 },
			["Reflex|raden"] = { 0, 2, -18, 895 },
			["Steezy|raden"] = { 1, 1, -5, 932 },
			["Flameheart|raden"] = { 0, 1, -8, 706 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 1009 },
			["Kekmeister|raden"] = { 0, 1, 0, 834 },
			["Papabrew|raden"] = { 0, 1, 0, 706 },
			["Sunkencost|raden"] = { 1, 0, 12, 526 },
		},
	},
}

