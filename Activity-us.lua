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
	built = 1797695990,
	builtText = "2026-12-19 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 12, 15, 14, 435 },
			["Ginnette|raden"] = { 12, 15, 25, 544 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 508 },
			["Dat|raden"] = { 7, 19, -5, 419 },
			["Arianagrànde|raden"] = { 12, 12, 168, 507 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 502 },
			["Blinnker|pagle"] = { 16, 6, -7, 606 },
			["Pzychoze|lei-shen"] = { 12, 6, 81, 586 },
			["Slumpfoo|raden"] = { 8, 7, -3, 476 },
			["Atreyuz|galakras"] = { 8, 6, 22, 586 },
			["Cconsequence|raden"] = { 6, 8, -36, 433 },
			["Dankenbrew|lei-shen"] = { 8, 6, 22, 617 },
			["Echodotx|raden"] = { 6, 8, 21, 517 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 648 },
			["Jumpercablez|raden"] = { 5, 8, 19, 446 },
			["Dohrow|pagle"] = { 6, 6, 31, 651 },
			["Phöoba|pagle"] = { 6, 6, 13, 652 },
			["Statticw|arugal-au"] = { 3, 6, -53, 435 },
			["Deadlifta|pagle"] = { 4, 4, 13, 636 },
			["Firegegg|pagle"] = { 0, 8, -37, 509 },
			["Forbes|pagle"] = { 7, 1, 55, 507 },
			["Nebuboom|nazgrim"] = { 1, 7, -7, 406 },
			["Promiseland|immerseus"] = { 0, 8, -94, 510 },
			["Bigdkslams|raden"] = { 5, 2, 12, 476 },
			["Boofed|raden"] = { 6, 1, -4, 498 },
			["Fingrplay|raden"] = { 4, 3, 71, 613 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 406 },
			["Atiko|galakras"] = { 3, 3, -8, 565 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 573 },
			["Lvl|raden"] = { 6, 0, 27, 431 },
			["Onepiecem|pagle"] = { 2, 4, 24, 406 },
			["Damacus|raden"] = { 5, 0, 23, 671 },
			["Nebupeach|nazgrim"] = { 2, 3, 13, 716 },
			["Plum|raden"] = { 2, 3, 1, 716 },
			["Qrux|pagle"] = { 5, 0, 23, 669 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 608 },
			["Euspy|raden"] = { 3, 0, 30, 406 },
			["Kushgodx|raden"] = { 3, 0, 20, 441 },
			["Mekimeij|raden"] = { 2, 1, 5, 573 },
			["Nilio|raden"] = { 2, 1, 26, 598 },
			["Reckington|raden"] = { 3, 0, 10, 717 },
			["Riptdy|raden"] = { 3, 0, 28, 442 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 406 },
			["Tortaslayer|raden"] = { 3, 0, 10, 717 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 586 },
			["Gamßezee|raden"] = { 2, 0, 9, 483 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 670 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 12, 15, 14, 435 },
			["Ginnette|raden"] = { 12, 15, 25, 544 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 508 },
			["Dat|raden"] = { 7, 19, -5, 419 },
			["Arianagrànde|raden"] = { 12, 12, 168, 507 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 502 },
			["Blinnker|pagle"] = { 16, 6, -7, 606 },
			["Atreyuz|galakras"] = { 9, 11, 5, 586 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 617 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 586 },
			["Cconsequence|raden"] = { 7, 8, -32, 433 },
			["Slumpfoo|raden"] = { 8, 7, -3, 476 },
			["Echodotx|raden"] = { 6, 8, 21, 517 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 648 },
			["Jumpercablez|raden"] = { 5, 8, 19, 446 },
			["Dohrow|pagle"] = { 6, 6, 31, 651 },
			["Phöoba|pagle"] = { 6, 6, 13, 652 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 406 },
			["Statticw|arugal-au"] = { 3, 6, -53, 435 },
			["Deadlifta|pagle"] = { 4, 4, 13, 636 },
			["Firegegg|pagle"] = { 0, 8, -37, 509 },
			["Forbes|pagle"] = { 7, 1, 55, 507 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 716 },
			["Plum|raden"] = { 5, 3, 35, 716 },
			["Promiseland|immerseus"] = { 0, 8, -94, 510 },
			["Bigdkslams|raden"] = { 5, 2, 12, 476 },
			["Boofed|raden"] = { 6, 1, -4, 498 },
			["Fingrplay|raden"] = { 4, 3, 71, 613 },
			["Livekirkly|raden"] = { 4, 3, 27, 854 },
			["Nerdster|pagle"] = { 4, 3, 22, 744 },
			["Nurfmedk|raden"] = { 5, 2, -15, 751 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 406 },
			["Reckology|raden"] = { 5, 2, -13, 751 },
			["Strikebike|pagle"] = { 4, 3, 80, 744 },
			["Atiko|galakras"] = { 3, 3, -8, 565 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 573 },
			["Laddersavior|pagle"] = { 4, 2, -1, 868 },
			["Lvl|raden"] = { 6, 0, 27, 431 },
			["Onepiecem|pagle"] = { 2, 4, 24, 406 },
			["Damacus|raden"] = { 5, 0, 23, 671 },
			["Qrux|pagle"] = { 5, 0, 23, 669 },
			["Blankisa|raden"] = { 1, 3, -14, 1110 },
			["Nikotina|galakras"] = { 1, 3, -7, 1118 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 608 },
			["Codiplay|pagle"] = { 2, 1, 8, 746 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 1081 },
			["Euspy|raden"] = { 3, 0, 30, 406 },
			["Kushgodx|raden"] = { 3, 0, 20, 441 },
			["Mekimeij|raden"] = { 2, 1, 5, 573 },
			["Nilio|raden"] = { 2, 1, 26, 598 },
			["Reckington|raden"] = { 3, 0, 10, 717 },
			["Riptdy|raden"] = { 3, 0, 28, 442 },
			["Savvy|immerseus"] = { 3, 0, 15, 838 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 406 },
			["Tortaslayer|raden"] = { 3, 0, 10, 717 },
			["Zappytits|galakras"] = { 3, 0, 25, 1091 },
			["Boltboy|raden"] = { 2, 0, 9, 899 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 586 },
			["Gamßezee|raden"] = { 2, 0, 9, 483 },
			["Innoofirgize|raden"] = { 2, 0, 6, 837 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 670 },
		},
	},
}

