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
	built = 1798329591,
	builtText = "2026-12-26 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Feeldarkness|pagle"] = { 1, 3, 10, 3 },
			["Charleez|nazgrim"] = { 0, 1, -9, 47 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 47 },
			["Statt|arugal-au"] = { 1, 0, 3, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guttaww|raden"] = { 7, 4, 134, 124 },
			["Killshot|immerseus"] = { 1, 5, -39, 148 },
			["Lapancha|pagle"] = { 1, 5, -43, 147 },
			["Feeldarkness|pagle"] = { 1, 3, 10, 3 },
			["Noskillewt|raden"] = { 2, 1, 31, 140 },
			["Charleez|nazgrim"] = { 0, 1, -9, 47 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 47 },
			["Statt|arugal-au"] = { 1, 0, 3, 26 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guttaww|raden"] = { 14, 11, 265, 124 },
			["Çlix|pagle"] = { 16, 0, 108, 260 },
			["Crepes|pagle"] = { 16, 0, 86, 261 },
			["Ggegorg|pagle"] = { 6, 7, 98, 291 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 205 },
			["Killshot|immerseus"] = { 1, 5, -39, 148 },
			["Lapancha|pagle"] = { 1, 5, -43, 147 },
			["Isåbell|pagle"] = { 5, 0, 38, 188 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 224 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 223 },
			["Feeldarkness|pagle"] = { 1, 3, 10, 3 },
			["Jerodox|pagle"] = { 2, 2, 40, 261 },
			["Teerabear|galakras"] = { 0, 4, -8, 279 },
			["Noskillewt|raden"] = { 2, 1, 31, 140 },
			["Shiftescape|galakras"] = { 0, 3, -15, 324 },
			["Charleez|nazgrim"] = { 0, 1, -9, 47 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 47 },
			["Statt|arugal-au"] = { 1, 0, 3, 26 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guttaww|raden"] = { 14, 11, 265, 124 },
			["Çlix|pagle"] = { 16, 0, 108, 260 },
			["Crepes|pagle"] = { 16, 0, 86, 261 },
			["Ggegorg|pagle"] = { 6, 7, 98, 291 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 205 },
			["Crossottar|pagle"] = { 4, 3, 31, 441 },
			["Katterinna|raden"] = { 5, 2, 96, 499 },
			["Killshot|immerseus"] = { 1, 5, -39, 148 },
			["Lapancha|pagle"] = { 1, 5, -43, 147 },
			["Isåbell|pagle"] = { 5, 0, 38, 188 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 224 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 223 },
			["Feeldarkness|pagle"] = { 1, 3, 10, 3 },
			["Jerodox|pagle"] = { 2, 2, 40, 261 },
			["Teerabear|galakras"] = { 0, 4, -8, 279 },
			["Noskillewt|raden"] = { 2, 1, 31, 140 },
			["Shiftescape|galakras"] = { 0, 3, -15, 324 },
			["Aarôn|raden"] = { 1, 0, 3, 466 },
			["Charleez|nazgrim"] = { 0, 1, -9, 47 },
			["Çøld|pagle"] = { 1, 0, 15, 465 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 47 },
			["Statt|arugal-au"] = { 1, 0, 3, 26 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Guttaww|raden"] = { 17, 13, 323, 124 },
			["Feeldarkness|pagle"] = { 6, 17, 96, 3 },
			["Roaches|raden"] = { 12, 11, 37, 1002 },
			["Ggegorg|pagle"] = { 6, 12, 98, 291 },
			["Haileyy|raden"] = { 9, 9, 90, 1236 },
			["Çlix|pagle"] = { 16, 0, 108, 260 },
			["Crepes|pagle"] = { 16, 0, 86, 261 },
			["Charleez|nazgrim"] = { 7, 7, 10, 47 },
			["Lukexl|nazgrim"] = { 7, 7, 19, 47 },
			["Dankenelf|pagle"] = { 3, 10, -35, 1236 },
			["Mistyxo|raden"] = { 9, 4, 20, 1241 },
			["Miposhká|lei-shen"] = { 3, 9, 28, 934 },
			["Totemzz|immerseus"] = { 3, 9, 61, 923 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 1257 },
			["Naïlo|galakras"] = { 5, 6, 88, 981 },
			["Reckula|raden"] = { 7, 4, 60, 981 },
			["Statt|arugal-au"] = { 10, 1, 32, 26 },
			["Cconsequence|raden"] = { 9, 1, 55, 906 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 205 },
			["Atiko|galakras"] = { 3, 6, -34, 909 },
			["Atreyuz|galakras"] = { 4, 5, 2, 1073 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 1084 },
			["Fngrplay|galakras"] = { 3, 6, -18, 907 },
			["Crossottar|pagle"] = { 5, 3, 42, 441 },
			["Djswaglordz|raden"] = { 7, 1, 134, 1068 },
			["Dohrow|pagle"] = { 1, 7, -52, 893 },
			["Jivara|pagle"] = { 4, 4, -15, 1145 },
			["Phöoba|pagle"] = { 1, 7, -62, 894 },
			["Scarykitty|raden"] = { 6, 2, -28, 985 },
			["Annikà|nazgrim"] = { 0, 7, -43, 1024 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 1156 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 1021 },
			["Katterinna|raden"] = { 5, 2, 96, 499 },
			["Dörsil|pagle"] = { 3, 3, 58, 1145 },
			["Killshot|immerseus"] = { 1, 5, -39, 148 },
			["Lapancha|pagle"] = { 1, 5, -43, 147 },
			["Piratepete|raden"] = { 5, 1, 55, 981 },
			["Sandbunny|pagle"] = { 5, 1, 19, 1132 },
			["Doorsil|galakras"] = { 4, 1, 15, 1200 },
			["Isåbell|pagle"] = { 5, 0, 38, 188 },
			["Nilio|raden"] = { 4, 1, 8, 1201 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 224 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 223 },
			["Creamx|raden"] = { 2, 2, 2, 1172 },
			["Icarryhim|galakras"] = { 2, 2, -11, 981 },
			["Jerodox|pagle"] = { 2, 2, 40, 261 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 1171 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 1169 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 731 },
			["Teerabear|galakras"] = { 0, 4, -8, 279 },
			["Noskillewt|raden"] = { 2, 1, 31, 140 },
			["Shiftescape|galakras"] = { 0, 3, -15, 324 },
			["Tamerac|raden"] = { 2, 1, -6, 1294 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 1277 },
			["Pridice|raden"] = { 0, 2, 0, 1284 },
			["Superheal|nazgrim"] = { 0, 2, -10, 1425 },
			["Theweave|raden"] = { 2, 0, 20, 1277 },
			["Aarôn|raden"] = { 1, 0, 3, 466 },
			["Carnilumen|pagle"] = { 0, 1, -6, 1236 },
			["Çøld|pagle"] = { 1, 0, 15, 465 },
			["Drgspit|pagle"] = { 0, 1, -5, 1275 },
		},
	},
}

