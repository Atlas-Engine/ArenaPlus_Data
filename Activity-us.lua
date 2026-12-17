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
	built = 1797526786,
	builtText = "2026-12-17 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bigf|arugal-au"] = { 8, 2, 27, 326 },
			["Codiplay|pagle"] = { 4, 4, 20, 357 },
			["Jimcramer|raden"] = { 6, 2, -3, 340 },
			["Juliuscaesar|pagle"] = { 2, 2, -4, 286 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 286 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 286 },
			["Deathundeath|pagle"] = { 0, 1, -1, 331 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 21, 34, 196, 382 },
			["Nebuboom|nazgrim"] = { 21, 34, 2, 394 },
			["Bigf|arugal-au"] = { 24, 15, 25, 326 },
			["Musician|raden"] = { 22, 14, -62, 535 },
			["Stealurgirl|raden"] = { 22, 14, -62, 527 },
			["Dominis|lei-shen"] = { 11, 13, 171, 523 },
			["Jimcramer|raden"] = { 19, 4, 41, 340 },
			["Natalia|raden"] = { 12, 6, 62, 581 },
			["Getdough|grobbulus"] = { 12, 5, 48, 583 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 286 },
			["Nurfmedk|raden"] = { 12, 2, 61, 593 },
			["Reckology|raden"] = { 12, 2, 68, 592 },
			["Statticw|arugal-au"] = { 4, 8, -41, 460 },
			["Wongers|raden"] = { 8, 3, 55, 638 },
			["Codiplay|pagle"] = { 6, 4, 48, 357 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 610 },
			["Jivara|pagle"] = { 5, 4, 34, 650 },
			["Nebupeach|nazgrim"] = { 4, 5, 16, 709 },
			["Gamingfiend|raden"] = { 5, 2, 23, 701 },
			["Champmage|raden"] = { 3, 3, -12, 619 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 466 },
			["Mekimeij|raden"] = { 3, 2, -10, 681 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 660 },
			["Pzychoze|lei-shen"] = { 1, 4, 16, 286 },
			["Shieldzx|lei-shen"] = { 3, 2, 41, 646 },
			["Dunk|raden"] = { 0, 4, 0, 719 },
			["Mikaylaa|raden"] = { 1, 2, -10, 573 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 617 },
			["Spongethroby|pagle"] = { 1, 2, -7, 466 },
			["Statt|arugal-au"] = { 2, 1, 1, 427 },
			["Deathundeath|pagle"] = { 0, 2, -3, 331 },
			["Fatguccimane|raden"] = { 1, 1, 9, 646 },
			["Iemon|raden"] = { 1, 1, 0, 646 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 502 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 286 },
			["Flameheart|raden"] = { 0, 1, -8, 646 },
			["Papabrew|raden"] = { 0, 1, 0, 646 },
			["Sunkencost|raden"] = { 1, 0, 12, 466 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 23, 38, 10, 394 },
			["Musician|raden"] = { 35, 22, -76, 535 },
			["Stealurgirl|raden"] = { 35, 22, -76, 527 },
			["Dat|raden"] = { 21, 34, 196, 382 },
			["Bigf|arugal-au"] = { 24, 15, 25, 326 },
			["Dominis|lei-shen"] = { 19, 20, 319, 523 },
			["Jimcramer|raden"] = { 19, 4, 41, 340 },
			["Natalia|raden"] = { 12, 6, 62, 581 },
			["Getdough|grobbulus"] = { 12, 5, 48, 583 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 286 },
			["Nurfmedk|raden"] = { 13, 2, 73, 593 },
			["Reckology|raden"] = { 13, 2, 81, 592 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 806 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 840 },
			["Boltboy|raden"] = { 8, 4, 80, 904 },
			["Innoofirgize|raden"] = { 8, 4, 23, 871 },
			["Statticw|arugal-au"] = { 4, 8, -41, 460 },
			["Çlix|pagle"] = { 5, 6, 13, 806 },
			["Pzychoze|lei-shen"] = { 3, 8, 49, 286 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 646 },
			["Wongers|raden"] = { 8, 3, 55, 638 },
			["Bamboi|pagle"] = { 6, 4, 20, 749 },
			["Codiplay|pagle"] = { 6, 4, 48, 357 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 610 },
			["Nattypriest|pagle"] = { 4, 6, 3, 874 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 709 },
			["Saintjuan|raden"] = { 4, 6, -34, 743 },
			["Jivara|pagle"] = { 5, 4, 34, 650 },
			["Xoxem|raden"] = { 6, 3, 80, 808 },
			["Gamingfiend|raden"] = { 5, 2, 23, 701 },
			["Champmage|raden"] = { 3, 3, -12, 619 },
			["Gomorrh|raden"] = { 3, 3, 39, 840 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 729 },
			["Nerdster|pagle"] = { 4, 2, 29, 748 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 891 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 466 },
			["Mekimeij|raden"] = { 3, 2, -10, 681 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 660 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 826 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 826 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 826 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 975 },
			["Dunk|raden"] = { 0, 4, 0, 719 },
			["Thaviks|raden"] = { 2, 2, 9, 873 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 907 },
			["Blankisa|raden"] = { 1, 2, 12, 826 },
			["Jackelinc|pagle"] = { 2, 1, 7, 847 },
			["Magdalenia|pagle"] = { 0, 3, -36, 882 },
			["Mikaylaa|raden"] = { 1, 2, -10, 573 },
			["Poizøønzx|galakras"] = { 3, 0, 10, 286 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 617 },
			["Spongethroby|pagle"] = { 1, 2, -7, 466 },
			["Statt|arugal-au"] = { 2, 1, 1, 427 },
			["Deathundeath|pagle"] = { 0, 2, -3, 331 },
			["Fatguccimane|raden"] = { 1, 1, 9, 646 },
			["Iemon|raden"] = { 1, 1, 0, 646 },
			["Lichkinng|pagle"] = { 0, 2, -8, 826 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 502 },
			["Mufasaz|pagle"] = { 0, 2, -6, 876 },
			["Omnixide|raden"] = { 0, 2, -16, 990 },
			["Reflex|raden"] = { 0, 2, -18, 835 },
			["Steezy|raden"] = { 1, 1, -5, 872 },
			["Flameheart|raden"] = { 0, 1, -8, 646 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 949 },
			["Kekmeister|raden"] = { 0, 1, 0, 774 },
			["Papabrew|raden"] = { 0, 1, 0, 646 },
			["Sunkencost|raden"] = { 1, 0, 12, 466 },
		},
	},
}

