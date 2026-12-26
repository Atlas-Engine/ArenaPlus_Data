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
	built = 1798322393,
	builtText = "2026-12-26 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Guttaww|raden"] = { 7, 4, 134, 4 },
			["Killshot|immerseus"] = { 1, 5, -39, 28 },
			["Lapancha|pagle"] = { 1, 5, -43, 27 },
			["Noskillewt|raden"] = { 2, 1, 31, 20 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guttaww|raden"] = { 14, 11, 265, 4 },
			["Çlix|pagle"] = { 16, 0, 108, 140 },
			["Crepes|pagle"] = { 16, 0, 86, 141 },
			["Ggegorg|pagle"] = { 6, 7, 98, 171 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 85 },
			["Killshot|immerseus"] = { 1, 5, -39, 28 },
			["Lapancha|pagle"] = { 1, 5, -43, 27 },
			["Isåbell|pagle"] = { 5, 0, 38, 68 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 104 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 103 },
			["Jerodox|pagle"] = { 2, 2, 40, 141 },
			["Teerabear|galakras"] = { 0, 4, -8, 159 },
			["Noskillewt|raden"] = { 2, 1, 31, 20 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guttaww|raden"] = { 14, 11, 265, 4 },
			["Çlix|pagle"] = { 16, 0, 108, 140 },
			["Crepes|pagle"] = { 16, 0, 86, 141 },
			["Ggegorg|pagle"] = { 6, 7, 98, 171 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 85 },
			["Killshot|immerseus"] = { 1, 5, -39, 28 },
			["Lapancha|pagle"] = { 1, 5, -43, 27 },
			["Isåbell|pagle"] = { 5, 0, 38, 68 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 104 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 103 },
			["Jerodox|pagle"] = { 2, 2, 40, 141 },
			["Teerabear|galakras"] = { 0, 4, -8, 159 },
			["Noskillewt|raden"] = { 2, 1, 31, 20 },
			["Shiftescape|galakras"] = { 0, 3, -15, 204 },
			["Aarôn|raden"] = { 1, 0, 3, 346 },
			["Çøld|pagle"] = { 1, 0, 15, 345 },
			["Crossottar|pagle"] = { 0, 1, -2, 321 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guttaww|raden"] = { 14, 11, 265, 4 },
			["Çlix|pagle"] = { 16, 0, 108, 140 },
			["Crepes|pagle"] = { 16, 0, 86, 141 },
			["Ggegorg|pagle"] = { 6, 7, 98, 171 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 85 },
			["Crossottar|pagle"] = { 5, 3, 42, 321 },
			["Katterinna|raden"] = { 5, 2, 96, 379 },
			["Killshot|immerseus"] = { 1, 5, -39, 28 },
			["Lapancha|pagle"] = { 1, 5, -43, 27 },
			["Isåbell|pagle"] = { 5, 0, 38, 68 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 104 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 103 },
			["Jerodox|pagle"] = { 2, 2, 40, 141 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 611 },
			["Teerabear|galakras"] = { 0, 4, -8, 159 },
			["Noskillewt|raden"] = { 2, 1, 31, 20 },
			["Shiftescape|galakras"] = { 0, 3, -15, 204 },
			["Aarôn|raden"] = { 1, 0, 3, 346 },
			["Çøld|pagle"] = { 1, 0, 15, 345 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Guttaww|raden"] = { 17, 13, 323, 4 },
			["Roaches|raden"] = { 12, 11, 37, 883 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 1061 },
			["Charleez|nazgrim"] = { 12, 6, 53, 933 },
			["Ggegorg|pagle"] = { 6, 12, 98, 171 },
			["Haileyy|raden"] = { 9, 9, 90, 1116 },
			["Lukexl|nazgrim"] = { 12, 6, 64, 934 },
			["Çlix|pagle"] = { 16, 0, 108, 140 },
			["Crepes|pagle"] = { 16, 0, 86, 141 },
			["Dankenelf|pagle"] = { 3, 10, -35, 1116 },
			["Mistyxo|raden"] = { 9, 4, 20, 1121 },
			["Miposhká|lei-shen"] = { 3, 9, 28, 814 },
			["Totemzz|immerseus"] = { 3, 9, 61, 803 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 1137 },
			["Naïlo|galakras"] = { 5, 6, 88, 861 },
			["Reckula|raden"] = { 7, 4, 60, 861 },
			["Cconsequence|raden"] = { 9, 1, 55, 786 },
			["Crossottar|pagle"] = { 6, 4, 63, 321 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 85 },
			["Statt|arugal-au"] = { 9, 1, 29, 787 },
			["Atiko|galakras"] = { 3, 6, -34, 789 },
			["Atreyuz|galakras"] = { 4, 5, 2, 953 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 964 },
			["Fngrplay|galakras"] = { 3, 6, -18, 787 },
			["Saintarmor|pagle"] = { 3, 6, -43, 1428 },
			["Djswaglordz|raden"] = { 7, 1, 134, 948 },
			["Dohrow|pagle"] = { 1, 7, -52, 773 },
			["Jivara|pagle"] = { 4, 4, -15, 1025 },
			["Phöoba|pagle"] = { 1, 7, -62, 774 },
			["Scarykitty|raden"] = { 6, 2, -28, 865 },
			["Annikà|nazgrim"] = { 0, 7, -43, 904 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 1036 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 901 },
			["Katterinna|raden"] = { 5, 2, 96, 379 },
			["Dörsil|pagle"] = { 3, 3, 58, 1025 },
			["Killshot|immerseus"] = { 1, 5, -39, 28 },
			["Lapancha|pagle"] = { 1, 5, -43, 27 },
			["Piratepete|raden"] = { 5, 1, 55, 861 },
			["Sandbunny|pagle"] = { 5, 1, 19, 1012 },
			["Doorsil|galakras"] = { 4, 1, 15, 1080 },
			["Isåbell|pagle"] = { 5, 0, 38, 68 },
			["Nilio|raden"] = { 4, 1, 8, 1081 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 104 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 103 },
			["Creamx|raden"] = { 2, 2, 2, 1052 },
			["Icarryhim|galakras"] = { 2, 2, -11, 861 },
			["Jerodox|pagle"] = { 2, 2, 40, 141 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 1051 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 1049 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 611 },
			["Teerabear|galakras"] = { 0, 4, -8, 159 },
			["Noskillewt|raden"] = { 2, 1, 31, 20 },
			["Shiftescape|galakras"] = { 0, 3, -15, 204 },
			["Tamerac|raden"] = { 2, 1, -6, 1174 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 1438 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 1157 },
			["Pridice|raden"] = { 0, 2, 0, 1164 },
			["Superheal|nazgrim"] = { 0, 2, -10, 1305 },
			["Theweave|raden"] = { 2, 0, 20, 1158 },
			["Aarôn|raden"] = { 1, 0, 3, 346 },
			["Carnilumen|pagle"] = { 0, 1, -6, 1116 },
			["Çøld|pagle"] = { 1, 0, 15, 345 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 1326 },
			["Drgspit|pagle"] = { 0, 1, -5, 1155 },
			["Jackelinc|pagle"] = { 0, 1, -9, 1355 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 1336 },
		},
	},
}

