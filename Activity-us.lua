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
	built = 1798304386,
	builtText = "2026-12-26 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Aarôn|raden"] = { 1, 0, 3, 46 },
			["Çøld|pagle"] = { 1, 0, 15, 45 },
			["Crossottar|pagle"] = { 0, 1, -2, 21 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Aarôn|raden"] = { 1, 0, 3, 46 },
			["Çøld|pagle"] = { 1, 0, 15, 45 },
			["Crossottar|pagle"] = { 0, 1, -2, 21 },
			["Katterinna|raden"] = { 0, 1, 0, 79 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 5, 3, 42, 21 },
			["Katterinna|raden"] = { 5, 2, 96, 79 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 311 },
			["Aarôn|raden"] = { 1, 0, 3, 46 },
			["Çøld|pagle"] = { 1, 0, 15, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 11, 37, 582 },
			["Charleez|nazgrim"] = { 7, 6, 19, 633 },
			["Lukexl|nazgrim"] = { 7, 6, 27, 634 },
			["Miposhká|lei-shen"] = { 3, 9, 28, 514 },
			["Totemzz|immerseus"] = { 3, 9, 61, 503 },
			["Reckula|raden"] = { 7, 4, 60, 561 },
			["Cconsequence|raden"] = { 9, 1, 55, 486 },
			["Statt|arugal-au"] = { 9, 1, 29, 487 },
			["Atiko|galakras"] = { 3, 6, -34, 488 },
			["Atreyuz|galakras"] = { 4, 5, 2, 653 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 664 },
			["Fngrplay|galakras"] = { 3, 6, -18, 487 },
			["Crossottar|pagle"] = { 5, 3, 42, 21 },
			["Djswaglordz|raden"] = { 7, 1, 134, 647 },
			["Dohrow|pagle"] = { 1, 7, -52, 472 },
			["Phöoba|pagle"] = { 1, 7, -62, 474 },
			["Annikà|nazgrim"] = { 0, 7, -43, 604 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 601 },
			["Katterinna|raden"] = { 5, 2, 96, 79 },
			["Naïlo|galakras"] = { 2, 4, 39, 561 },
			["Scarykitty|raden"] = { 4, 2, -38, 565 },
			["Icarryhim|galakras"] = { 2, 2, -11, 561 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 311 },
			["Piratepete|raden"] = { 2, 1, 21, 561 },
			["Sandbunny|pagle"] = { 2, 1, 1, 711 },
			["Aarôn|raden"] = { 1, 0, 3, 46 },
			["Çøld|pagle"] = { 1, 0, 15, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 25, 22, 283, 21 },
			["Miposhká|lei-shen"] = { 6, 18, 63, 514 },
			["Roaches|raden"] = { 12, 11, 37, 582 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 761 },
			["Charleez|nazgrim"] = { 12, 6, 53, 633 },
			["Haileyy|raden"] = { 9, 9, 90, 816 },
			["Lukexl|nazgrim"] = { 12, 6, 64, 634 },
			["Guttaww|raden"] = { 9, 8, 180, 920 },
			["Saintarmor|pagle"] = { 8, 7, -23, 1128 },
			["Dankenelf|pagle"] = { 3, 10, -35, 816 },
			["Mistyxo|raden"] = { 9, 4, 20, 821 },
			["Totemzz|immerseus"] = { 3, 9, 61, 503 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 837 },
			["Naïlo|galakras"] = { 5, 6, 88, 561 },
			["Reckula|raden"] = { 7, 4, 60, 561 },
			["Cconsequence|raden"] = { 9, 1, 55, 486 },
			["Statt|arugal-au"] = { 9, 1, 29, 487 },
			["Atiko|galakras"] = { 3, 6, -34, 488 },
			["Atreyuz|galakras"] = { 4, 5, 2, 653 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 664 },
			["Fngrplay|galakras"] = { 3, 6, -18, 487 },
			["Djswaglordz|raden"] = { 7, 1, 134, 647 },
			["Dohrow|pagle"] = { 1, 7, -52, 472 },
			["Jivara|pagle"] = { 4, 4, -15, 725 },
			["Phöoba|pagle"] = { 1, 7, -62, 474 },
			["Scarykitty|raden"] = { 6, 2, -28, 565 },
			["Annikà|nazgrim"] = { 0, 7, -43, 604 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 736 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 601 },
			["Katterinna|raden"] = { 5, 2, 96, 79 },
			["Dörsil|pagle"] = { 3, 3, 58, 725 },
			["Piratepete|raden"] = { 5, 1, 55, 561 },
			["Sandbunny|pagle"] = { 5, 1, 19, 711 },
			["Doorsil|galakras"] = { 4, 1, 15, 780 },
			["Ggegorg|pagle"] = { 0, 5, 0, 776 },
			["Nerdster|pagle"] = { 3, 2, 19, 1176 },
			["Nilio|raden"] = { 4, 1, 8, 780 },
			["Aarôn|raden"] = { 3, 1, -5, 46 },
			["Çøld|pagle"] = { 3, 1, 48, 45 },
			["Creamx|raden"] = { 2, 2, 2, 752 },
			["Dankorbs|pagle"] = { 4, 0, 24, 1176 },
			["Icarryhim|galakras"] = { 2, 2, -11, 561 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 751 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 749 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 311 },
			["Zappytits|galakras"] = { 3, 1, 24, 1211 },
			["Tamerac|raden"] = { 2, 1, -6, 874 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 1138 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 857 },
			["Pridice|raden"] = { 0, 2, 0, 864 },
			["Superheal|nazgrim"] = { 0, 2, -10, 1005 },
			["Theweave|raden"] = { 2, 0, 20, 857 },
			["Carnilumen|pagle"] = { 0, 1, -6, 816 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 1025 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 1189 },
			["Drgspit|pagle"] = { 0, 1, -5, 855 },
			["Jackelinc|pagle"] = { 0, 1, -9, 1055 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 1036 },
			["Shanktits|galakras"] = { 0, 1, -3, 1176 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 1176 },
		},
	},
}

