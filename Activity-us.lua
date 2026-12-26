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
	built = 1798318786,
	builtText = "2026-12-26 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 44 },
			["Shòckwâve|galakras"] = { 2, 2, 21, 43 },
			["Ironheart|lei-shen"] = { 0, 3, -4, 24 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Çlix|pagle"] = { 16, 0, 108, 80 },
			["Crepes|pagle"] = { 16, 0, 86, 81 },
			["Guttaww|raden"] = { 7, 7, 131, 81 },
			["Ggegorg|pagle"] = { 6, 7, 98, 111 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 24 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 44 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 43 },
			["Jerodox|pagle"] = { 2, 2, 40, 81 },
			["Teerabear|galakras"] = { 0, 4, -8, 99 },
			["Shiftescape|galakras"] = { 0, 3, -15, 144 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Çlix|pagle"] = { 16, 0, 108, 80 },
			["Crepes|pagle"] = { 16, 0, 86, 81 },
			["Guttaww|raden"] = { 7, 7, 131, 81 },
			["Ggegorg|pagle"] = { 6, 7, 98, 111 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 24 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 44 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 43 },
			["Jerodox|pagle"] = { 2, 2, 40, 81 },
			["Teerabear|galakras"] = { 0, 4, -8, 99 },
			["Shiftescape|galakras"] = { 0, 3, -15, 144 },
			["Aarôn|raden"] = { 1, 0, 3, 286 },
			["Çøld|pagle"] = { 1, 0, 15, 285 },
			["Crossottar|pagle"] = { 0, 1, -2, 261 },
			["Katterinna|raden"] = { 0, 1, 0, 319 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Çlix|pagle"] = { 16, 0, 108, 80 },
			["Crepes|pagle"] = { 16, 0, 86, 81 },
			["Guttaww|raden"] = { 7, 7, 131, 81 },
			["Ggegorg|pagle"] = { 6, 7, 98, 111 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 24 },
			["Crossottar|pagle"] = { 5, 3, 42, 261 },
			["Dohrow|pagle"] = { 1, 7, -52, 712 },
			["Phöoba|pagle"] = { 1, 7, -62, 714 },
			["Katterinna|raden"] = { 5, 2, 96, 319 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 44 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 43 },
			["Jerodox|pagle"] = { 2, 2, 40, 81 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 551 },
			["Teerabear|galakras"] = { 0, 4, -8, 99 },
			["Shiftescape|galakras"] = { 0, 3, -15, 144 },
			["Aarôn|raden"] = { 1, 0, 3, 286 },
			["Çøld|pagle"] = { 1, 0, 15, 285 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Guttaww|raden"] = { 16, 15, 311, 81 },
			["Miposhká|lei-shen"] = { 6, 17, 63, 754 },
			["Roaches|raden"] = { 12, 11, 37, 822 },
			["Crossottar|pagle"] = { 11, 9, 148, 261 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 1001 },
			["Charleez|nazgrim"] = { 12, 6, 53, 873 },
			["Ggegorg|pagle"] = { 6, 12, 98, 111 },
			["Haileyy|raden"] = { 9, 9, 90, 1056 },
			["Lukexl|nazgrim"] = { 12, 6, 64, 874 },
			["Çlix|pagle"] = { 16, 0, 108, 80 },
			["Crepes|pagle"] = { 16, 0, 86, 81 },
			["Saintarmor|pagle"] = { 8, 7, -23, 1368 },
			["Dankenelf|pagle"] = { 3, 10, -35, 1056 },
			["Mistyxo|raden"] = { 9, 4, 20, 1061 },
			["Totemzz|immerseus"] = { 3, 9, 61, 743 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 1077 },
			["Naïlo|galakras"] = { 5, 6, 88, 801 },
			["Reckula|raden"] = { 7, 4, 60, 801 },
			["Cconsequence|raden"] = { 9, 1, 55, 726 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 24 },
			["Statt|arugal-au"] = { 9, 1, 29, 727 },
			["Atiko|galakras"] = { 3, 6, -34, 728 },
			["Atreyuz|galakras"] = { 4, 5, 2, 893 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 904 },
			["Fngrplay|galakras"] = { 3, 6, -18, 727 },
			["Djswaglordz|raden"] = { 7, 1, 134, 887 },
			["Dohrow|pagle"] = { 1, 7, -52, 712 },
			["Jivara|pagle"] = { 4, 4, -15, 965 },
			["Phöoba|pagle"] = { 1, 7, -62, 714 },
			["Scarykitty|raden"] = { 6, 2, -28, 805 },
			["Annikà|nazgrim"] = { 0, 7, -43, 844 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 976 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 841 },
			["Katterinna|raden"] = { 5, 2, 96, 319 },
			["Dörsil|pagle"] = { 3, 3, 58, 965 },
			["Piratepete|raden"] = { 5, 1, 55, 801 },
			["Sandbunny|pagle"] = { 5, 1, 19, 951 },
			["Doorsil|galakras"] = { 4, 1, 15, 1020 },
			["Nerdster|pagle"] = { 3, 2, 19, 1416 },
			["Nilio|raden"] = { 4, 1, 8, 1020 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 44 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 43 },
			["Aarôn|raden"] = { 3, 1, -5, 286 },
			["Creamx|raden"] = { 2, 2, 2, 992 },
			["Dankorbs|pagle"] = { 4, 0, 24, 1416 },
			["Icarryhim|galakras"] = { 2, 2, -11, 801 },
			["Jerodox|pagle"] = { 2, 2, 40, 81 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 991 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 989 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 551 },
			["Teerabear|galakras"] = { 0, 4, -8, 99 },
			["Shiftescape|galakras"] = { 0, 3, -15, 144 },
			["Tamerac|raden"] = { 2, 1, -6, 1114 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 1378 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 1097 },
			["Pridice|raden"] = { 0, 2, 0, 1104 },
			["Superheal|nazgrim"] = { 0, 2, -10, 1245 },
			["Theweave|raden"] = { 2, 0, 20, 1097 },
			["Carnilumen|pagle"] = { 0, 1, -6, 1056 },
			["Çøld|pagle"] = { 1, 0, 15, 285 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 1265 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 1429 },
			["Drgspit|pagle"] = { 0, 1, -5, 1095 },
			["Jackelinc|pagle"] = { 0, 1, -9, 1295 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 1276 },
			["Shanktits|galakras"] = { 0, 1, -3, 1416 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 1416 },
		},
	},
}

