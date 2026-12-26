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
	built = 1798300786,
	builtText = "2026-12-26 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Katterinna|raden"] = { 0, 1, 0, 19 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Katterinna|raden"] = { 5, 2, 96, 19 },
			["Crossottar|pagle"] = { 4, 2, 33, 171 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 5, 2, 44, 171 },
			["Katterinna|raden"] = { 5, 2, 96, 19 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 251 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 11, 37, 522 },
			["Charleez|nazgrim"] = { 7, 6, 19, 573 },
			["Lukexl|nazgrim"] = { 7, 6, 27, 574 },
			["Miposhká|lei-shen"] = { 3, 9, 28, 454 },
			["Totemzz|immerseus"] = { 3, 9, 61, 443 },
			["Naïlo|galakras"] = { 5, 6, 88, 501 },
			["Reckula|raden"] = { 7, 4, 60, 501 },
			["Cconsequence|raden"] = { 9, 1, 55, 426 },
			["Statt|arugal-au"] = { 9, 1, 29, 427 },
			["Atiko|galakras"] = { 3, 6, -34, 428 },
			["Atreyuz|galakras"] = { 4, 5, 2, 593 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 604 },
			["Fngrplay|galakras"] = { 3, 6, -18, 427 },
			["Djswaglordz|raden"] = { 7, 1, 134, 587 },
			["Dohrow|pagle"] = { 1, 7, -52, 412 },
			["Jivara|pagle"] = { 4, 4, -15, 665 },
			["Phöoba|pagle"] = { 1, 7, -62, 414 },
			["Annikà|nazgrim"] = { 0, 7, -43, 544 },
			["Crossottar|pagle"] = { 5, 2, 44, 171 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 676 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 541 },
			["Katterinna|raden"] = { 5, 2, 96, 19 },
			["Scarykitty|raden"] = { 5, 2, -33, 505 },
			["Dörsil|pagle"] = { 3, 3, 58, 665 },
			["Piratepete|raden"] = { 5, 1, 55, 501 },
			["Sandbunny|pagle"] = { 5, 1, 19, 651 },
			["Ggegorg|pagle"] = { 0, 5, 0, 716 },
			["Creamx|raden"] = { 2, 2, 2, 692 },
			["Icarryhim|galakras"] = { 2, 2, -11, 501 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 691 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 689 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 251 },
			["Feeldarkness|pagle"] = { 0, 2, 0, 701 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 25, 21, 285, 171 },
			["Miposhká|lei-shen"] = { 6, 18, 63, 454 },
			["Roaches|raden"] = { 12, 11, 37, 522 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 701 },
			["Charleez|nazgrim"] = { 12, 6, 53, 573 },
			["Haileyy|raden"] = { 9, 9, 90, 756 },
			["Lukexl|nazgrim"] = { 12, 6, 64, 574 },
			["Guttaww|raden"] = { 9, 8, 180, 860 },
			["Saintarmor|pagle"] = { 8, 7, -23, 1068 },
			["Dankenelf|pagle"] = { 3, 10, -35, 756 },
			["Mistyxo|raden"] = { 9, 4, 20, 761 },
			["Totemzz|immerseus"] = { 3, 9, 61, 443 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 777 },
			["Naïlo|galakras"] = { 5, 6, 88, 501 },
			["Reckula|raden"] = { 7, 4, 60, 501 },
			["Cconsequence|raden"] = { 9, 1, 55, 426 },
			["Statt|arugal-au"] = { 9, 1, 29, 427 },
			["Atiko|galakras"] = { 3, 6, -34, 428 },
			["Atreyuz|galakras"] = { 4, 5, 2, 593 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 604 },
			["Fngrplay|galakras"] = { 3, 6, -18, 427 },
			["Djswaglordz|raden"] = { 7, 1, 134, 587 },
			["Dohrow|pagle"] = { 1, 7, -52, 412 },
			["Jivara|pagle"] = { 4, 4, -15, 665 },
			["Phöoba|pagle"] = { 1, 7, -62, 414 },
			["Scarykitty|raden"] = { 6, 2, -28, 505 },
			["Annikà|nazgrim"] = { 0, 7, -43, 544 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 676 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 541 },
			["Katterinna|raden"] = { 5, 2, 96, 19 },
			["Dörsil|pagle"] = { 3, 3, 58, 665 },
			["Piratepete|raden"] = { 5, 1, 55, 501 },
			["Sandbunny|pagle"] = { 5, 1, 19, 651 },
			["Doorsil|galakras"] = { 4, 1, 15, 720 },
			["Ggegorg|pagle"] = { 0, 5, 0, 716 },
			["Nerdster|pagle"] = { 3, 2, 19, 1116 },
			["Nilio|raden"] = { 4, 1, 8, 720 },
			["Creamx|raden"] = { 2, 2, 2, 692 },
			["Dankorbs|pagle"] = { 4, 0, 24, 1116 },
			["Icarryhim|galakras"] = { 2, 2, -11, 501 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 691 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 689 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 251 },
			["Zappytits|galakras"] = { 3, 1, 24, 1151 },
			["Aarôn|raden"] = { 2, 1, -8, 1116 },
			["Çøld|pagle"] = { 2, 1, 33, 1196 },
			["Tamerac|raden"] = { 2, 1, -6, 814 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 1078 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 797 },
			["Pridice|raden"] = { 0, 2, 0, 804 },
			["Superheal|nazgrim"] = { 0, 2, -10, 945 },
			["Theweave|raden"] = { 2, 0, 20, 797 },
			["Carnilumen|pagle"] = { 0, 1, -6, 756 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 965 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 1129 },
			["Drgspit|pagle"] = { 0, 1, -5, 795 },
			["Jackelinc|pagle"] = { 0, 1, -9, 995 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 976 },
			["Shanktits|galakras"] = { 0, 1, -3, 1116 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 1116 },
		},
	},
}

