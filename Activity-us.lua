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
	built = 1798289987,
	builtText = "2026-12-26 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Richhomiemoj|raden"] = { 0, 4, 0, 71 },
			["Crossottar|pagle"] = { 1, 0, 11, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 11, 37, 342 },
			["Reckula|raden"] = { 7, 4, 60, 321 },
			["Cconsequence|raden"] = { 9, 1, 55, 246 },
			["Statt|arugal-au"] = { 9, 1, 29, 247 },
			["Atiko|galakras"] = { 3, 6, -34, 248 },
			["Fngrplay|galakras"] = { 3, 6, -18, 247 },
			["Dohrow|pagle"] = { 1, 7, -52, 232 },
			["Phöoba|pagle"] = { 1, 7, -62, 234 },
			["Miposhká|lei-shen"] = { 3, 4, 30, 274 },
			["Totemzz|immerseus"] = { 3, 4, 61, 263 },
			["Scarykitty|raden"] = { 4, 2, -38, 325 },
			["Icarryhim|galakras"] = { 2, 2, -11, 321 },
			["Naïlo|galakras"] = { 2, 2, 39, 321 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 71 },
			["Piratepete|raden"] = { 2, 1, 21, 321 },
			["Crossottar|pagle"] = { 1, 0, 11, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 11, 37, 342 },
			["Haileyy|raden"] = { 9, 9, 90, 576 },
			["Feeldarkness|pagle"] = { 3, 14, 59, 521 },
			["Charleez|nazgrim"] = { 7, 6, 19, 393 },
			["Dankenelf|pagle"] = { 3, 10, -35, 576 },
			["Lukexl|nazgrim"] = { 7, 6, 27, 394 },
			["Mistyxo|raden"] = { 9, 4, 20, 581 },
			["Miposhká|lei-shen"] = { 3, 9, 28, 274 },
			["Totemzz|immerseus"] = { 3, 9, 61, 263 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 597 },
			["Naïlo|galakras"] = { 5, 6, 88, 321 },
			["Reckula|raden"] = { 7, 4, 60, 321 },
			["Cconsequence|raden"] = { 9, 1, 55, 246 },
			["Statt|arugal-au"] = { 9, 1, 29, 247 },
			["Atiko|galakras"] = { 3, 6, -34, 248 },
			["Atreyuz|galakras"] = { 4, 5, 2, 413 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 424 },
			["Fngrplay|galakras"] = { 3, 6, -18, 247 },
			["Djswaglordz|raden"] = { 7, 1, 134, 407 },
			["Dohrow|pagle"] = { 1, 7, -52, 232 },
			["Jivara|pagle"] = { 4, 4, -15, 485 },
			["Phöoba|pagle"] = { 1, 7, -62, 234 },
			["Scarykitty|raden"] = { 6, 2, -28, 325 },
			["Annikà|nazgrim"] = { 0, 7, -43, 364 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 496 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 361 },
			["Dörsil|pagle"] = { 3, 3, 58, 485 },
			["Piratepete|raden"] = { 5, 1, 55, 321 },
			["Sandbunny|pagle"] = { 5, 1, 19, 472 },
			["Doorsil|galakras"] = { 4, 1, 15, 540 },
			["Ggegorg|pagle"] = { 0, 5, 0, 537 },
			["Nilio|raden"] = { 4, 1, 8, 540 },
			["Creamx|raden"] = { 2, 2, 2, 512 },
			["Icarryhim|galakras"] = { 2, 2, -11, 321 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 511 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 509 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 71 },
			["Tamerac|raden"] = { 2, 1, -6, 634 },
			["Guttaww|raden"] = { 0, 2, 0, 680 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 617 },
			["Pridice|raden"] = { 0, 2, 0, 624 },
			["Theweave|raden"] = { 2, 0, 20, 617 },
			["Carnilumen|pagle"] = { 0, 1, -6, 576 },
			["Crossottar|pagle"] = { 1, 0, 11, 104 },
			["Drgspit|pagle"] = { 0, 1, -5, 615 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 22, 19, 265, 104 },
			["Miposhká|lei-shen"] = { 6, 18, 63, 274 },
			["Roaches|raden"] = { 12, 11, 37, 342 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 521 },
			["Charleez|nazgrim"] = { 12, 6, 53, 393 },
			["Haileyy|raden"] = { 9, 9, 90, 576 },
			["Lukexl|nazgrim"] = { 12, 6, 64, 394 },
			["Guttaww|raden"] = { 9, 8, 180, 680 },
			["Saintarmor|pagle"] = { 8, 7, -23, 888 },
			["Dankenelf|pagle"] = { 3, 10, -35, 576 },
			["Mistyxo|raden"] = { 9, 4, 20, 581 },
			["Totemzz|immerseus"] = { 3, 9, 61, 263 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 597 },
			["Naïlo|galakras"] = { 5, 6, 88, 321 },
			["Reckula|raden"] = { 7, 4, 60, 321 },
			["Cconsequence|raden"] = { 9, 1, 55, 246 },
			["Statt|arugal-au"] = { 9, 1, 29, 247 },
			["Atiko|galakras"] = { 3, 6, -34, 248 },
			["Atreyuz|galakras"] = { 4, 5, 2, 413 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 424 },
			["Fngrplay|galakras"] = { 3, 6, -18, 247 },
			["Djswaglordz|raden"] = { 7, 1, 134, 407 },
			["Dohrow|pagle"] = { 1, 7, -52, 232 },
			["Jivara|pagle"] = { 4, 4, -15, 485 },
			["Phöoba|pagle"] = { 1, 7, -62, 234 },
			["Scarykitty|raden"] = { 6, 2, -28, 325 },
			["Annikà|nazgrim"] = { 0, 7, -43, 364 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 496 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 361 },
			["Dörsil|pagle"] = { 3, 3, 58, 485 },
			["Piratepete|raden"] = { 5, 1, 55, 321 },
			["Sandbunny|pagle"] = { 5, 1, 19, 472 },
			["Doorsil|galakras"] = { 4, 1, 15, 540 },
			["Ggegorg|pagle"] = { 0, 5, 0, 537 },
			["Nerdster|pagle"] = { 3, 2, 19, 936 },
			["Nilio|raden"] = { 4, 1, 8, 540 },
			["Creamx|raden"] = { 2, 2, 2, 512 },
			["Dankorbs|pagle"] = { 4, 0, 24, 936 },
			["Icarryhim|galakras"] = { 2, 2, -11, 321 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 511 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 509 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 71 },
			["Zappytits|galakras"] = { 3, 1, 24, 972 },
			["Aarôn|raden"] = { 2, 1, -8, 936 },
			["Çøld|pagle"] = { 2, 1, 33, 1016 },
			["Tamerac|raden"] = { 2, 1, -6, 634 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 898 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 617 },
			["Pridice|raden"] = { 0, 2, 0, 624 },
			["Superheal|nazgrim"] = { 0, 2, -10, 765 },
			["Theweave|raden"] = { 2, 0, 20, 617 },
			["Carnilumen|pagle"] = { 0, 1, -6, 576 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 786 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 949 },
			["Drgspit|pagle"] = { 0, 1, -5, 615 },
			["Jackelinc|pagle"] = { 0, 1, -9, 815 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 796 },
			["Shanktits|galakras"] = { 0, 1, -3, 936 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 936 },
		},
	},
}

