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
	built = 1797523187,
	builtText = "2026-12-17 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bigf|arugal-au"] = { 8, 2, 27, 266 },
			["Dat|raden"] = { 2, 7, -3, 322 },
			["Nebuboom|nazgrim"] = { 2, 7, -9, 334 },
			["Codiplay|pagle"] = { 4, 4, 20, 297 },
			["Jimcramer|raden"] = { 6, 2, -3, 280 },
			["Juliuscaesar|pagle"] = { 2, 2, -4, 226 },
			["Deathundeath|pagle"] = { 0, 2, -3, 271 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 226 },
			["Pzychoze|lei-shen"] = { 0, 2, 0, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 21, 34, 196, 322 },
			["Nebuboom|nazgrim"] = { 21, 34, 2, 334 },
			["Bigf|arugal-au"] = { 24, 15, 25, 266 },
			["Musician|raden"] = { 22, 14, -62, 475 },
			["Stealurgirl|raden"] = { 22, 14, -62, 467 },
			["Dominis|lei-shen"] = { 11, 13, 171, 463 },
			["Jimcramer|raden"] = { 19, 4, 41, 280 },
			["Natalia|raden"] = { 12, 6, 62, 521 },
			["Getdough|grobbulus"] = { 12, 5, 48, 523 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 226 },
			["Nurfmedk|raden"] = { 12, 2, 61, 533 },
			["Reckology|raden"] = { 12, 2, 68, 532 },
			["Statticw|arugal-au"] = { 4, 8, -41, 400 },
			["Wongers|raden"] = { 8, 3, 55, 578 },
			["Codiplay|pagle"] = { 6, 4, 48, 297 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 550 },
			["Jivara|pagle"] = { 5, 4, 34, 590 },
			["Nebupeach|nazgrim"] = { 4, 5, 16, 649 },
			["Saintjuan|raden"] = { 4, 5, -17, 683 },
			["Gamingfiend|raden"] = { 5, 2, 23, 641 },
			["Bamboi|pagle"] = { 4, 2, 21, 689 },
			["Champmage|raden"] = { 3, 3, -12, 559 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 669 },
			["Nerdster|pagle"] = { 4, 2, 29, 688 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 406 },
			["Mekimeij|raden"] = { 3, 2, -10, 621 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 600 },
			["Pzychoze|lei-shen"] = { 1, 4, 16, 226 },
			["Shieldzx|lei-shen"] = { 3, 2, 41, 586 },
			["Dunk|raden"] = { 0, 4, 0, 659 },
			["Mikaylaa|raden"] = { 1, 2, -10, 513 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 557 },
			["Spongethroby|pagle"] = { 1, 2, -7, 406 },
			["Statt|arugal-au"] = { 2, 1, 1, 367 },
			["Deathundeath|pagle"] = { 0, 2, -3, 271 },
			["Fatguccimane|raden"] = { 1, 1, 9, 586 },
			["Iemon|raden"] = { 1, 1, 0, 586 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 442 },
			["Poizøønzx|galakras"] = { 2, 0, 8, 226 },
			["Flameheart|raden"] = { 0, 1, -8, 586 },
			["Kekmeister|raden"] = { 0, 1, 0, 714 },
			["Papabrew|raden"] = { 0, 1, 0, 586 },
			["Sunkencost|raden"] = { 1, 0, 12, 406 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 23, 38, 10, 334 },
			["Musician|raden"] = { 35, 22, -76, 475 },
			["Stealurgirl|raden"] = { 35, 22, -76, 467 },
			["Dat|raden"] = { 21, 34, 196, 322 },
			["Bigf|arugal-au"] = { 24, 15, 25, 266 },
			["Dominis|lei-shen"] = { 19, 20, 319, 463 },
			["Jimcramer|raden"] = { 19, 4, 41, 280 },
			["Natalia|raden"] = { 12, 6, 62, 521 },
			["Getdough|grobbulus"] = { 12, 5, 48, 523 },
			["Juliuscaesar|pagle"] = { 6, 9, 11, 226 },
			["Nurfmedk|raden"] = { 13, 2, 73, 533 },
			["Reckology|raden"] = { 13, 2, 81, 532 },
			["Tharealnerds|pagle"] = { 7, 8, -1, 746 },
			["Gaylordzz|benediction"] = { 8, 5, 67, 780 },
			["Boltboy|raden"] = { 8, 4, 80, 844 },
			["Innoofirgize|raden"] = { 8, 4, 23, 811 },
			["Statticw|arugal-au"] = { 4, 8, -41, 400 },
			["Çlix|pagle"] = { 5, 6, 13, 746 },
			["Pzychoze|lei-shen"] = { 3, 8, 49, 226 },
			["Shieldzx|lei-shen"] = { 6, 5, 69, 586 },
			["Wongers|raden"] = { 8, 3, 55, 578 },
			["Bamboi|pagle"] = { 6, 4, 20, 689 },
			["Codiplay|pagle"] = { 6, 4, 48, 297 },
			["Juicedaddy|pagle"] = { 3, 7, -58, 550 },
			["Nattypriest|pagle"] = { 4, 6, 3, 814 },
			["Nebupeach|nazgrim"] = { 4, 6, 3, 649 },
			["Saintjuan|raden"] = { 4, 6, -34, 683 },
			["Jivara|pagle"] = { 5, 4, 34, 590 },
			["Xoxem|raden"] = { 6, 3, 80, 748 },
			["Gamingfiend|raden"] = { 5, 2, 23, 641 },
			["Champmage|raden"] = { 3, 3, -12, 559 },
			["Gomorrh|raden"] = { 3, 3, 39, 780 },
			["Jizzyreincar|raden"] = { 3, 3, -1, 669 },
			["Nerdster|pagle"] = { 4, 2, 29, 688 },
			["Aronuti|lei-shen"] = { 1, 4, -6, 831 },
			["Holidayhamii|pagle"] = { 1, 4, -18, 406 },
			["Mekimeij|raden"] = { 3, 2, -10, 621 },
			["Mòónfirebeam|raden"] = { 1, 4, -33, 600 },
			["Ojpimpson|galakras"] = { 1, 4, -5, 766 },
			["Shòckwâve|galakras"] = { 1, 4, -10, 766 },
			["Weknwdatruth|pagle"] = { 4, 1, 35, 766 },
			["Bilbonsaquet|raden"] = { 1, 3, 11, 915 },
			["Dunk|raden"] = { 0, 4, 0, 659 },
			["Thaviks|raden"] = { 2, 2, 9, 813 },
			["Zmoke|lei-shen"] = { 1, 3, 0, 847 },
			["Blankisa|raden"] = { 1, 2, 12, 766 },
			["Jackelinc|pagle"] = { 2, 1, 7, 787 },
			["Magdalenia|pagle"] = { 0, 3, -36, 822 },
			["Mikaylaa|raden"] = { 1, 2, -10, 513 },
			["Poizøønzx|galakras"] = { 3, 0, 10, 226 },
			["Skoopdiwoop|pagle"] = { 2, 1, 42, 557 },
			["Spongethroby|pagle"] = { 1, 2, -7, 406 },
			["Statt|arugal-au"] = { 2, 1, 1, 367 },
			["Deathundeath|pagle"] = { 0, 2, -3, 271 },
			["Fatguccimane|raden"] = { 1, 1, 9, 586 },
			["Iemon|raden"] = { 1, 1, 0, 586 },
			["Lichkinng|pagle"] = { 0, 2, -8, 766 },
			["Longkidneygg|pagle"] = { 1, 1, 18, 442 },
			["Mufasaz|pagle"] = { 0, 2, -6, 816 },
			["Omnixide|raden"] = { 0, 2, -16, 930 },
			["Reflex|raden"] = { 0, 2, -18, 775 },
			["Steezy|raden"] = { 1, 1, -5, 812 },
			["Flameheart|raden"] = { 0, 1, -8, 586 },
			["Gkazz|lei-shen"] = { 0, 1, -4, 889 },
			["Kekmeister|raden"] = { 0, 1, 0, 714 },
			["Papabrew|raden"] = { 0, 1, 0, 586 },
			["Sunkencost|raden"] = { 1, 0, 12, 406 },
		},
	},
}

