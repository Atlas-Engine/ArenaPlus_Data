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
	built = 1798297188,
	builtText = "2026-12-26 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 4, 2, 33, 111 },
			["Katterinna|raden"] = { 5, 1, 96, 79 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dohrow|pagle"] = { 1, 7, -52, 352 },
			["Phöoba|pagle"] = { 1, 7, -62, 354 },
			["Crossottar|pagle"] = { 5, 2, 44, 111 },
			["Katterinna|raden"] = { 5, 1, 96, 79 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 191 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 11, 37, 462 },
			["Haileyy|raden"] = { 9, 9, 90, 696 },
			["Feeldarkness|pagle"] = { 3, 14, 59, 641 },
			["Charleez|nazgrim"] = { 7, 6, 19, 513 },
			["Dankenelf|pagle"] = { 3, 10, -35, 696 },
			["Lukexl|nazgrim"] = { 7, 6, 27, 514 },
			["Mistyxo|raden"] = { 9, 4, 20, 701 },
			["Miposhká|lei-shen"] = { 3, 9, 28, 394 },
			["Totemzz|immerseus"] = { 3, 9, 61, 383 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 717 },
			["Naïlo|galakras"] = { 5, 6, 88, 441 },
			["Reckula|raden"] = { 7, 4, 60, 441 },
			["Cconsequence|raden"] = { 9, 1, 55, 366 },
			["Statt|arugal-au"] = { 9, 1, 29, 367 },
			["Atiko|galakras"] = { 3, 6, -34, 369 },
			["Atreyuz|galakras"] = { 4, 5, 2, 533 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 544 },
			["Fngrplay|galakras"] = { 3, 6, -18, 367 },
			["Djswaglordz|raden"] = { 7, 1, 134, 528 },
			["Dohrow|pagle"] = { 1, 7, -52, 352 },
			["Jivara|pagle"] = { 4, 4, -15, 605 },
			["Phöoba|pagle"] = { 1, 7, -62, 354 },
			["Scarykitty|raden"] = { 6, 2, -28, 445 },
			["Annikà|nazgrim"] = { 0, 7, -43, 484 },
			["Crossottar|pagle"] = { 5, 2, 44, 111 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 616 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 481 },
			["Dörsil|pagle"] = { 3, 3, 58, 605 },
			["Katterinna|raden"] = { 5, 1, 96, 79 },
			["Piratepete|raden"] = { 5, 1, 55, 441 },
			["Sandbunny|pagle"] = { 5, 1, 19, 592 },
			["Doorsil|galakras"] = { 4, 1, 15, 660 },
			["Ggegorg|pagle"] = { 0, 5, 0, 657 },
			["Nilio|raden"] = { 4, 1, 8, 660 },
			["Creamx|raden"] = { 2, 2, 2, 632 },
			["Icarryhim|galakras"] = { 2, 2, -11, 441 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 631 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 629 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 191 },
			["Carnilumen|pagle"] = { 0, 1, -6, 696 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 26, 21, 298, 111 },
			["Miposhká|lei-shen"] = { 6, 18, 63, 394 },
			["Roaches|raden"] = { 12, 11, 37, 462 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 641 },
			["Charleez|nazgrim"] = { 12, 6, 53, 513 },
			["Haileyy|raden"] = { 9, 9, 90, 696 },
			["Lukexl|nazgrim"] = { 12, 6, 64, 514 },
			["Guttaww|raden"] = { 9, 8, 180, 800 },
			["Saintarmor|pagle"] = { 8, 7, -23, 1008 },
			["Dankenelf|pagle"] = { 3, 10, -35, 696 },
			["Mistyxo|raden"] = { 9, 4, 20, 701 },
			["Totemzz|immerseus"] = { 3, 9, 61, 383 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 717 },
			["Naïlo|galakras"] = { 5, 6, 88, 441 },
			["Reckula|raden"] = { 7, 4, 60, 441 },
			["Cconsequence|raden"] = { 9, 1, 55, 366 },
			["Statt|arugal-au"] = { 9, 1, 29, 367 },
			["Atiko|galakras"] = { 3, 6, -34, 369 },
			["Atreyuz|galakras"] = { 4, 5, 2, 533 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 544 },
			["Fngrplay|galakras"] = { 3, 6, -18, 367 },
			["Djswaglordz|raden"] = { 7, 1, 134, 528 },
			["Dohrow|pagle"] = { 1, 7, -52, 352 },
			["Jivara|pagle"] = { 4, 4, -15, 605 },
			["Phöoba|pagle"] = { 1, 7, -62, 354 },
			["Scarykitty|raden"] = { 6, 2, -28, 445 },
			["Annikà|nazgrim"] = { 0, 7, -43, 484 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 616 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 481 },
			["Dörsil|pagle"] = { 3, 3, 58, 605 },
			["Katterinna|raden"] = { 5, 1, 96, 79 },
			["Piratepete|raden"] = { 5, 1, 55, 441 },
			["Sandbunny|pagle"] = { 5, 1, 19, 592 },
			["Doorsil|galakras"] = { 4, 1, 15, 660 },
			["Ggegorg|pagle"] = { 0, 5, 0, 657 },
			["Nerdster|pagle"] = { 3, 2, 19, 1056 },
			["Nilio|raden"] = { 4, 1, 8, 660 },
			["Creamx|raden"] = { 2, 2, 2, 632 },
			["Dankorbs|pagle"] = { 4, 0, 24, 1056 },
			["Icarryhim|galakras"] = { 2, 2, -11, 441 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 631 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 629 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 191 },
			["Zappytits|galakras"] = { 3, 1, 24, 1092 },
			["Aarôn|raden"] = { 2, 1, -8, 1056 },
			["Çøld|pagle"] = { 2, 1, 33, 1136 },
			["Tamerac|raden"] = { 2, 1, -6, 754 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 1018 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 737 },
			["Pridice|raden"] = { 0, 2, 0, 744 },
			["Superheal|nazgrim"] = { 0, 2, -10, 885 },
			["Theweave|raden"] = { 2, 0, 20, 737 },
			["Carnilumen|pagle"] = { 0, 1, -6, 696 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 906 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 1069 },
			["Drgspit|pagle"] = { 0, 1, -5, 735 },
			["Jackelinc|pagle"] = { 0, 1, -9, 935 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 916 },
			["Shanktits|galakras"] = { 0, 1, -3, 1056 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 1056 },
		},
	},
}

