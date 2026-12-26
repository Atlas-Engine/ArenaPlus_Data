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
	built = 1798293588,
	builtText = "2026-12-26 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 4, 2, 33, 51 },
			["Katterinna|raden"] = { 5, 1, 96, 19 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 5, 2, 44, 51 },
			["Katterinna|raden"] = { 5, 1, 96, 19 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 131 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dohrow|pagle"] = { 1, 7, -52, 292 },
			["Phöoba|pagle"] = { 1, 7, -62, 294 },
			["Crossottar|pagle"] = { 5, 2, 44, 51 },
			["Miposhká|lei-shen"] = { 3, 4, 30, 334 },
			["Totemzz|immerseus"] = { 3, 4, 61, 323 },
			["Atiko|galakras"] = { 3, 3, 0, 309 },
			["Cconsequence|raden"] = { 6, 0, 35, 306 },
			["Fngrplay|galakras"] = { 3, 3, 9, 307 },
			["Katterinna|raden"] = { 5, 1, 96, 19 },
			["Statt|arugal-au"] = { 6, 0, 21, 307 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 131 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 11, 37, 402 },
			["Haileyy|raden"] = { 9, 9, 90, 636 },
			["Feeldarkness|pagle"] = { 3, 14, 59, 581 },
			["Charleez|nazgrim"] = { 7, 6, 19, 453 },
			["Dankenelf|pagle"] = { 3, 10, -35, 636 },
			["Lukexl|nazgrim"] = { 7, 6, 27, 454 },
			["Mistyxo|raden"] = { 9, 4, 20, 641 },
			["Miposhká|lei-shen"] = { 3, 9, 28, 334 },
			["Totemzz|immerseus"] = { 3, 9, 61, 323 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 657 },
			["Naïlo|galakras"] = { 5, 6, 88, 381 },
			["Reckula|raden"] = { 7, 4, 60, 381 },
			["Cconsequence|raden"] = { 9, 1, 55, 306 },
			["Statt|arugal-au"] = { 9, 1, 29, 307 },
			["Atiko|galakras"] = { 3, 6, -34, 309 },
			["Atreyuz|galakras"] = { 4, 5, 2, 473 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 484 },
			["Fngrplay|galakras"] = { 3, 6, -18, 307 },
			["Djswaglordz|raden"] = { 7, 1, 134, 468 },
			["Dohrow|pagle"] = { 1, 7, -52, 292 },
			["Jivara|pagle"] = { 4, 4, -15, 545 },
			["Phöoba|pagle"] = { 1, 7, -62, 294 },
			["Scarykitty|raden"] = { 6, 2, -28, 385 },
			["Annikà|nazgrim"] = { 0, 7, -43, 424 },
			["Crossottar|pagle"] = { 5, 2, 44, 51 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 556 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 421 },
			["Dörsil|pagle"] = { 3, 3, 58, 545 },
			["Katterinna|raden"] = { 5, 1, 96, 19 },
			["Piratepete|raden"] = { 5, 1, 55, 381 },
			["Sandbunny|pagle"] = { 5, 1, 19, 532 },
			["Doorsil|galakras"] = { 4, 1, 15, 600 },
			["Ggegorg|pagle"] = { 0, 5, 0, 597 },
			["Nilio|raden"] = { 4, 1, 8, 600 },
			["Creamx|raden"] = { 2, 2, 2, 572 },
			["Icarryhim|galakras"] = { 2, 2, -11, 381 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 571 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 569 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 131 },
			["Tamerac|raden"] = { 2, 1, -6, 694 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 677 },
			["Pridice|raden"] = { 0, 2, 0, 684 },
			["Theweave|raden"] = { 2, 0, 20, 677 },
			["Carnilumen|pagle"] = { 0, 1, -6, 636 },
			["Drgspit|pagle"] = { 0, 1, -5, 675 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 26, 21, 298, 51 },
			["Miposhká|lei-shen"] = { 6, 18, 63, 334 },
			["Roaches|raden"] = { 12, 11, 37, 402 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 581 },
			["Charleez|nazgrim"] = { 12, 6, 53, 453 },
			["Haileyy|raden"] = { 9, 9, 90, 636 },
			["Lukexl|nazgrim"] = { 12, 6, 64, 454 },
			["Guttaww|raden"] = { 9, 8, 180, 740 },
			["Saintarmor|pagle"] = { 8, 7, -23, 948 },
			["Dankenelf|pagle"] = { 3, 10, -35, 636 },
			["Mistyxo|raden"] = { 9, 4, 20, 641 },
			["Totemzz|immerseus"] = { 3, 9, 61, 323 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 657 },
			["Naïlo|galakras"] = { 5, 6, 88, 381 },
			["Reckula|raden"] = { 7, 4, 60, 381 },
			["Cconsequence|raden"] = { 9, 1, 55, 306 },
			["Statt|arugal-au"] = { 9, 1, 29, 307 },
			["Atiko|galakras"] = { 3, 6, -34, 309 },
			["Atreyuz|galakras"] = { 4, 5, 2, 473 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 484 },
			["Fngrplay|galakras"] = { 3, 6, -18, 307 },
			["Djswaglordz|raden"] = { 7, 1, 134, 468 },
			["Dohrow|pagle"] = { 1, 7, -52, 292 },
			["Jivara|pagle"] = { 4, 4, -15, 545 },
			["Phöoba|pagle"] = { 1, 7, -62, 294 },
			["Scarykitty|raden"] = { 6, 2, -28, 385 },
			["Annikà|nazgrim"] = { 0, 7, -43, 424 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 556 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 421 },
			["Dörsil|pagle"] = { 3, 3, 58, 545 },
			["Katterinna|raden"] = { 5, 1, 96, 19 },
			["Piratepete|raden"] = { 5, 1, 55, 381 },
			["Sandbunny|pagle"] = { 5, 1, 19, 532 },
			["Doorsil|galakras"] = { 4, 1, 15, 600 },
			["Ggegorg|pagle"] = { 0, 5, 0, 597 },
			["Nerdster|pagle"] = { 3, 2, 19, 996 },
			["Nilio|raden"] = { 4, 1, 8, 600 },
			["Creamx|raden"] = { 2, 2, 2, 572 },
			["Dankorbs|pagle"] = { 4, 0, 24, 996 },
			["Icarryhim|galakras"] = { 2, 2, -11, 381 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 571 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 569 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 131 },
			["Zappytits|galakras"] = { 3, 1, 24, 1032 },
			["Aarôn|raden"] = { 2, 1, -8, 996 },
			["Çøld|pagle"] = { 2, 1, 33, 1076 },
			["Tamerac|raden"] = { 2, 1, -6, 694 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 958 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 677 },
			["Pridice|raden"] = { 0, 2, 0, 684 },
			["Superheal|nazgrim"] = { 0, 2, -10, 825 },
			["Theweave|raden"] = { 2, 0, 20, 677 },
			["Carnilumen|pagle"] = { 0, 1, -6, 636 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 846 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 1009 },
			["Drgspit|pagle"] = { 0, 1, -5, 675 },
			["Jackelinc|pagle"] = { 0, 1, -9, 875 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 856 },
			["Shanktits|galakras"] = { 0, 1, -3, 996 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 996 },
		},
	},
}

