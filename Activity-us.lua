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
	built = 1797692386,
	builtText = "2026-12-19 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dat|raden"] = { 5, 16, -5, 359 },
			["Nebuboom|nazgrim"] = { 1, 7, -7, 346 },
			["Nurfthemonk|raden"] = { 6, 0, 33, 346 },
			["Onepiecem|pagle"] = { 2, 4, 24, 346 },
			["Euspy|raden"] = { 3, 0, 30, 346 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 12, 15, 14, 375 },
			["Ginnette|raden"] = { 12, 15, 25, 484 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 448 },
			["Dat|raden"] = { 7, 19, -5, 359 },
			["Arianagrànde|raden"] = { 12, 12, 168, 447 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 442 },
			["Blinnker|pagle"] = { 16, 6, -7, 545 },
			["Atreyuz|galakras"] = { 9, 11, 5, 526 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 557 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 526 },
			["Cconsequence|raden"] = { 7, 8, -32, 373 },
			["Slumpfoo|raden"] = { 8, 7, -3, 416 },
			["Echodotx|raden"] = { 6, 8, 21, 457 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 587 },
			["Jumpercablez|raden"] = { 5, 8, 19, 386 },
			["Dohrow|pagle"] = { 6, 6, 31, 591 },
			["Phöoba|pagle"] = { 6, 6, 13, 592 },
			["Statticw|arugal-au"] = { 3, 6, -53, 375 },
			["Deadlifta|pagle"] = { 4, 4, 13, 576 },
			["Firegegg|pagle"] = { 0, 8, -37, 448 },
			["Forbes|pagle"] = { 7, 1, 55, 447 },
			["Nebuboom|nazgrim"] = { 1, 7, -7, 346 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 656 },
			["Plum|raden"] = { 5, 3, 35, 656 },
			["Promiseland|immerseus"] = { 0, 8, -94, 450 },
			["Bigdkslams|raden"] = { 5, 2, 12, 416 },
			["Boofed|raden"] = { 6, 1, -4, 438 },
			["Fingrplay|raden"] = { 4, 3, 71, 553 },
			["Nerdster|pagle"] = { 4, 3, 22, 684 },
			["Nurfmedk|raden"] = { 5, 2, -15, 691 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 346 },
			["Reckology|raden"] = { 5, 2, -13, 691 },
			["Strikebike|pagle"] = { 4, 3, 80, 684 },
			["Atiko|galakras"] = { 3, 3, -8, 505 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 513 },
			["Lvl|raden"] = { 6, 0, 27, 370 },
			["Onepiecem|pagle"] = { 2, 4, 24, 346 },
			["Damacus|raden"] = { 5, 0, 23, 611 },
			["Qrux|pagle"] = { 5, 0, 23, 609 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 548 },
			["Codiplay|pagle"] = { 2, 1, 8, 686 },
			["Euspy|raden"] = { 3, 0, 30, 346 },
			["Kushgodx|raden"] = { 3, 0, 20, 381 },
			["Mekimeij|raden"] = { 2, 1, 5, 513 },
			["Nilio|raden"] = { 2, 1, 26, 538 },
			["Reckington|raden"] = { 3, 0, 10, 657 },
			["Riptdy|raden"] = { 3, 0, 28, 382 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 346 },
			["Tortaslayer|raden"] = { 3, 0, 10, 657 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 526 },
			["Gamßezee|raden"] = { 2, 0, 9, 423 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 610 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 12, 15, 14, 375 },
			["Ginnette|raden"] = { 12, 15, 25, 484 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 448 },
			["Dat|raden"] = { 7, 19, -5, 359 },
			["Arianagrànde|raden"] = { 12, 12, 168, 447 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 442 },
			["Blinnker|pagle"] = { 16, 6, -7, 545 },
			["Atreyuz|galakras"] = { 9, 11, 5, 526 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 557 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 526 },
			["Cconsequence|raden"] = { 7, 8, -32, 373 },
			["Slumpfoo|raden"] = { 8, 7, -3, 416 },
			["Echodotx|raden"] = { 6, 8, 21, 457 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 587 },
			["Jumpercablez|raden"] = { 5, 8, 19, 386 },
			["Dohrow|pagle"] = { 6, 6, 31, 591 },
			["Phöoba|pagle"] = { 6, 6, 13, 592 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 346 },
			["Statticw|arugal-au"] = { 3, 6, -53, 375 },
			["Deadlifta|pagle"] = { 4, 4, 13, 576 },
			["Firegegg|pagle"] = { 0, 8, -37, 448 },
			["Forbes|pagle"] = { 7, 1, 55, 447 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 656 },
			["Plum|raden"] = { 5, 3, 35, 656 },
			["Promiseland|immerseus"] = { 0, 8, -94, 450 },
			["Bigdkslams|raden"] = { 5, 2, 12, 416 },
			["Boofed|raden"] = { 6, 1, -4, 438 },
			["Fingrplay|raden"] = { 4, 3, 71, 553 },
			["Livekirkly|raden"] = { 4, 3, 27, 794 },
			["Nerdster|pagle"] = { 4, 3, 22, 684 },
			["Nurfmedk|raden"] = { 5, 2, -15, 691 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 346 },
			["Reckology|raden"] = { 5, 2, -13, 691 },
			["Strikebike|pagle"] = { 4, 3, 80, 684 },
			["Atiko|galakras"] = { 3, 3, -8, 505 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 513 },
			["Laddersavior|pagle"] = { 4, 2, -1, 808 },
			["Lvl|raden"] = { 6, 0, 27, 370 },
			["Onepiecem|pagle"] = { 2, 4, 24, 346 },
			["Damacus|raden"] = { 5, 0, 23, 611 },
			["Qrux|pagle"] = { 5, 0, 23, 609 },
			["Blankisa|raden"] = { 1, 3, -14, 1050 },
			["Nikotina|galakras"] = { 1, 3, -7, 1058 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 548 },
			["Codiplay|pagle"] = { 2, 1, 8, 686 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 1021 },
			["Euspy|raden"] = { 3, 0, 30, 346 },
			["Kushgodx|raden"] = { 3, 0, 20, 381 },
			["Mekimeij|raden"] = { 2, 1, 5, 513 },
			["Nilio|raden"] = { 2, 1, 26, 538 },
			["Reckington|raden"] = { 3, 0, 10, 657 },
			["Riptdy|raden"] = { 3, 0, 28, 382 },
			["Savvy|immerseus"] = { 3, 0, 15, 778 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 346 },
			["Tortaslayer|raden"] = { 3, 0, 10, 657 },
			["Zappytits|galakras"] = { 3, 0, 25, 1031 },
			["Boltboy|raden"] = { 2, 0, 9, 839 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 526 },
			["Gamßezee|raden"] = { 2, 0, 9, 423 },
			["Innoofirgize|raden"] = { 2, 0, 6, 777 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 610 },
		},
	},
}

