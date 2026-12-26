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
	built = 1798325991,
	builtText = "2026-12-26 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guttaww|raden"] = { 7, 4, 134, 64 },
			["Killshot|immerseus"] = { 1, 5, -39, 88 },
			["Lapancha|pagle"] = { 1, 5, -43, 87 },
			["Isåbell|pagle"] = { 5, 0, 38, 128 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 164 },
			["Shòckwâve|galakras"] = { 2, 2, 21, 163 },
			["Ironheart|lei-shen"] = { 0, 3, -4, 145 },
			["Noskillewt|raden"] = { 2, 1, 31, 80 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guttaww|raden"] = { 14, 11, 265, 64 },
			["Çlix|pagle"] = { 16, 0, 108, 200 },
			["Crepes|pagle"] = { 16, 0, 86, 201 },
			["Ggegorg|pagle"] = { 6, 7, 98, 231 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 145 },
			["Killshot|immerseus"] = { 1, 5, -39, 88 },
			["Lapancha|pagle"] = { 1, 5, -43, 87 },
			["Isåbell|pagle"] = { 5, 0, 38, 128 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 164 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 163 },
			["Jerodox|pagle"] = { 2, 2, 40, 201 },
			["Teerabear|galakras"] = { 0, 4, -8, 219 },
			["Noskillewt|raden"] = { 2, 1, 31, 80 },
			["Shiftescape|galakras"] = { 0, 3, -15, 264 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guttaww|raden"] = { 14, 11, 265, 64 },
			["Çlix|pagle"] = { 16, 0, 108, 200 },
			["Crepes|pagle"] = { 16, 0, 86, 201 },
			["Ggegorg|pagle"] = { 6, 7, 98, 231 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 145 },
			["Crossottar|pagle"] = { 5, 3, 42, 381 },
			["Katterinna|raden"] = { 5, 2, 96, 439 },
			["Killshot|immerseus"] = { 1, 5, -39, 88 },
			["Lapancha|pagle"] = { 1, 5, -43, 87 },
			["Isåbell|pagle"] = { 5, 0, 38, 128 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 164 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 163 },
			["Jerodox|pagle"] = { 2, 2, 40, 201 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 671 },
			["Teerabear|galakras"] = { 0, 4, -8, 219 },
			["Noskillewt|raden"] = { 2, 1, 31, 80 },
			["Shiftescape|galakras"] = { 0, 3, -15, 264 },
			["Aarôn|raden"] = { 1, 0, 3, 406 },
			["Çøld|pagle"] = { 1, 0, 15, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Guttaww|raden"] = { 17, 13, 323, 64 },
			["Roaches|raden"] = { 12, 11, 37, 942 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 1121 },
			["Ggegorg|pagle"] = { 6, 12, 98, 231 },
			["Haileyy|raden"] = { 9, 9, 90, 1176 },
			["Çlix|pagle"] = { 16, 0, 108, 200 },
			["Crepes|pagle"] = { 16, 0, 86, 201 },
			["Charleez|nazgrim"] = { 7, 6, 19, 993 },
			["Dankenelf|pagle"] = { 3, 10, -35, 1176 },
			["Lukexl|nazgrim"] = { 7, 6, 27, 994 },
			["Mistyxo|raden"] = { 9, 4, 20, 1181 },
			["Miposhká|lei-shen"] = { 3, 9, 28, 874 },
			["Totemzz|immerseus"] = { 3, 9, 61, 863 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 1197 },
			["Naïlo|galakras"] = { 5, 6, 88, 921 },
			["Reckula|raden"] = { 7, 4, 60, 921 },
			["Cconsequence|raden"] = { 9, 1, 55, 846 },
			["Crossottar|pagle"] = { 6, 4, 63, 381 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 145 },
			["Statt|arugal-au"] = { 9, 1, 29, 847 },
			["Atiko|galakras"] = { 3, 6, -34, 849 },
			["Atreyuz|galakras"] = { 4, 5, 2, 1013 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 1024 },
			["Fngrplay|galakras"] = { 3, 6, -18, 847 },
			["Djswaglordz|raden"] = { 7, 1, 134, 1008 },
			["Dohrow|pagle"] = { 1, 7, -52, 833 },
			["Jivara|pagle"] = { 4, 4, -15, 1085 },
			["Phöoba|pagle"] = { 1, 7, -62, 834 },
			["Scarykitty|raden"] = { 6, 2, -28, 925 },
			["Annikà|nazgrim"] = { 0, 7, -43, 964 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 1096 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 961 },
			["Katterinna|raden"] = { 5, 2, 96, 439 },
			["Dörsil|pagle"] = { 3, 3, 58, 1085 },
			["Killshot|immerseus"] = { 1, 5, -39, 88 },
			["Lapancha|pagle"] = { 1, 5, -43, 87 },
			["Piratepete|raden"] = { 5, 1, 55, 921 },
			["Sandbunny|pagle"] = { 5, 1, 19, 1072 },
			["Doorsil|galakras"] = { 4, 1, 15, 1140 },
			["Isåbell|pagle"] = { 5, 0, 38, 128 },
			["Nilio|raden"] = { 4, 1, 8, 1141 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 164 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 163 },
			["Creamx|raden"] = { 2, 2, 2, 1112 },
			["Icarryhim|galakras"] = { 2, 2, -11, 921 },
			["Jerodox|pagle"] = { 2, 2, 40, 201 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 1111 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 1109 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 671 },
			["Teerabear|galakras"] = { 0, 4, -8, 219 },
			["Noskillewt|raden"] = { 2, 1, 31, 80 },
			["Shiftescape|galakras"] = { 0, 3, -15, 264 },
			["Tamerac|raden"] = { 2, 1, -6, 1234 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 1217 },
			["Pridice|raden"] = { 0, 2, 0, 1224 },
			["Superheal|nazgrim"] = { 0, 2, -10, 1365 },
			["Theweave|raden"] = { 2, 0, 20, 1217 },
			["Aarôn|raden"] = { 1, 0, 3, 406 },
			["Carnilumen|pagle"] = { 0, 1, -6, 1176 },
			["Çøld|pagle"] = { 1, 0, 15, 405 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 1386 },
			["Drgspit|pagle"] = { 0, 1, -5, 1215 },
			["Jackelinc|pagle"] = { 0, 1, -9, 1415 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 1396 },
		},
	},
}

