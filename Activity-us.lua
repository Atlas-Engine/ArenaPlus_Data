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
	built = 1798315191,
	builtText = "2026-12-26 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Çlix|pagle"] = { 16, 0, 108, 20 },
			["Crepes|pagle"] = { 16, 0, 86, 21 },
			["Guttaww|raden"] = { 7, 7, 131, 21 },
			["Ggegorg|pagle"] = { 6, 7, 98, 51 },
			["Ironheart|lei-shen"] = { 3, 4, 53, 21 },
			["Jerodox|pagle"] = { 2, 2, 40, 21 },
			["Teerabear|galakras"] = { 0, 4, -8, 39 },
			["Shòckwâve|galakras"] = { 1, 0, 15, 21 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Çlix|pagle"] = { 16, 0, 108, 20 },
			["Crepes|pagle"] = { 16, 0, 86, 21 },
			["Guttaww|raden"] = { 7, 7, 131, 21 },
			["Ggegorg|pagle"] = { 6, 7, 98, 51 },
			["Ironheart|lei-shen"] = { 3, 4, 53, 21 },
			["Jerodox|pagle"] = { 2, 2, 40, 21 },
			["Teerabear|galakras"] = { 0, 4, -8, 39 },
			["Shiftescape|galakras"] = { 0, 3, -15, 84 },
			["Shòckwâve|galakras"] = { 1, 0, 15, 21 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Çlix|pagle"] = { 16, 0, 108, 20 },
			["Crepes|pagle"] = { 16, 0, 86, 21 },
			["Guttaww|raden"] = { 7, 7, 131, 21 },
			["Ggegorg|pagle"] = { 6, 7, 98, 51 },
			["Ironheart|lei-shen"] = { 3, 4, 53, 21 },
			["Jerodox|pagle"] = { 2, 2, 40, 21 },
			["Teerabear|galakras"] = { 0, 4, -8, 39 },
			["Shiftescape|galakras"] = { 0, 3, -15, 84 },
			["Aarôn|raden"] = { 1, 0, 3, 226 },
			["Çøld|pagle"] = { 1, 0, 15, 225 },
			["Crossottar|pagle"] = { 0, 1, -2, 201 },
			["Katterinna|raden"] = { 0, 1, 0, 259 },
			["Shòckwâve|galakras"] = { 1, 0, 15, 21 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Çlix|pagle"] = { 16, 0, 108, 20 },
			["Crepes|pagle"] = { 16, 0, 86, 21 },
			["Guttaww|raden"] = { 7, 7, 131, 21 },
			["Ggegorg|pagle"] = { 6, 7, 98, 51 },
			["Crossottar|pagle"] = { 5, 3, 42, 201 },
			["Dohrow|pagle"] = { 1, 7, -52, 653 },
			["Phöoba|pagle"] = { 1, 7, -62, 654 },
			["Ironheart|lei-shen"] = { 3, 4, 53, 21 },
			["Katterinna|raden"] = { 5, 2, 96, 259 },
			["Miposhká|lei-shen"] = { 3, 4, 30, 694 },
			["Totemzz|immerseus"] = { 3, 4, 61, 683 },
			["Atiko|galakras"] = { 3, 3, 0, 669 },
			["Cconsequence|raden"] = { 6, 0, 35, 666 },
			["Fngrplay|galakras"] = { 3, 3, 9, 667 },
			["Statt|arugal-au"] = { 6, 0, 21, 667 },
			["Jerodox|pagle"] = { 2, 2, 40, 21 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 491 },
			["Teerabear|galakras"] = { 0, 4, -8, 39 },
			["Shiftescape|galakras"] = { 0, 3, -15, 84 },
			["Aarôn|raden"] = { 1, 0, 3, 226 },
			["Çøld|pagle"] = { 1, 0, 15, 225 },
			["Shòckwâve|galakras"] = { 1, 0, 15, 21 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Guttaww|raden"] = { 16, 15, 311, 21 },
			["Miposhká|lei-shen"] = { 6, 18, 63, 694 },
			["Roaches|raden"] = { 12, 11, 37, 762 },
			["Crossottar|pagle"] = { 11, 9, 148, 201 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 941 },
			["Charleez|nazgrim"] = { 12, 6, 53, 813 },
			["Ggegorg|pagle"] = { 6, 12, 98, 51 },
			["Haileyy|raden"] = { 9, 9, 90, 996 },
			["Lukexl|nazgrim"] = { 12, 6, 64, 814 },
			["Çlix|pagle"] = { 16, 0, 108, 20 },
			["Crepes|pagle"] = { 16, 0, 86, 21 },
			["Saintarmor|pagle"] = { 8, 7, -23, 1308 },
			["Dankenelf|pagle"] = { 3, 10, -35, 996 },
			["Mistyxo|raden"] = { 9, 4, 20, 1001 },
			["Totemzz|immerseus"] = { 3, 9, 61, 683 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 1017 },
			["Naïlo|galakras"] = { 5, 6, 88, 741 },
			["Reckula|raden"] = { 7, 4, 60, 741 },
			["Cconsequence|raden"] = { 9, 1, 55, 666 },
			["Statt|arugal-au"] = { 9, 1, 29, 667 },
			["Atiko|galakras"] = { 3, 6, -34, 669 },
			["Atreyuz|galakras"] = { 4, 5, 2, 833 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 844 },
			["Fngrplay|galakras"] = { 3, 6, -18, 667 },
			["Djswaglordz|raden"] = { 7, 1, 134, 828 },
			["Dohrow|pagle"] = { 1, 7, -52, 653 },
			["Jivara|pagle"] = { 4, 4, -15, 905 },
			["Phöoba|pagle"] = { 1, 7, -62, 654 },
			["Scarykitty|raden"] = { 6, 2, -28, 745 },
			["Annikà|nazgrim"] = { 0, 7, -43, 784 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 916 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 781 },
			["Ironheart|lei-shen"] = { 3, 4, 53, 21 },
			["Katterinna|raden"] = { 5, 2, 96, 259 },
			["Dörsil|pagle"] = { 3, 3, 58, 905 },
			["Piratepete|raden"] = { 5, 1, 55, 741 },
			["Sandbunny|pagle"] = { 5, 1, 19, 892 },
			["Doorsil|galakras"] = { 4, 1, 15, 960 },
			["Nerdster|pagle"] = { 3, 2, 19, 1356 },
			["Nilio|raden"] = { 4, 1, 8, 961 },
			["Aarôn|raden"] = { 3, 1, -5, 226 },
			["Çøld|pagle"] = { 3, 1, 48, 225 },
			["Creamx|raden"] = { 2, 2, 2, 932 },
			["Dankorbs|pagle"] = { 4, 0, 24, 1356 },
			["Icarryhim|galakras"] = { 2, 2, -11, 741 },
			["Jerodox|pagle"] = { 2, 2, 40, 21 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 931 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 929 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 491 },
			["Teerabear|galakras"] = { 0, 4, -8, 39 },
			["Zappytits|galakras"] = { 3, 1, 24, 1392 },
			["Shiftescape|galakras"] = { 0, 3, -15, 84 },
			["Tamerac|raden"] = { 2, 1, -6, 1054 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 1318 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 1037 },
			["Pridice|raden"] = { 0, 2, 0, 1044 },
			["Superheal|nazgrim"] = { 0, 2, -10, 1185 },
			["Theweave|raden"] = { 2, 0, 20, 1037 },
			["Carnilumen|pagle"] = { 0, 1, -6, 996 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 1206 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 1369 },
			["Drgspit|pagle"] = { 0, 1, -5, 1035 },
			["Jackelinc|pagle"] = { 0, 1, -9, 1235 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 1216 },
			["Shanktits|galakras"] = { 0, 1, -3, 1356 },
			["Shòckwâve|galakras"] = { 1, 0, 15, 21 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 1356 },
		},
	},
}

