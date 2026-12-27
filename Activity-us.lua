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
	built = 1798333188,
	builtText = "2026-12-26 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Fingerplay|raden"] = { 4, 11, -42, 13 },
			["Kerm|pagle"] = { 1, 4, -29, 3 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fingerplay|raden"] = { 4, 11, -42, 13 },
			["Kerm|pagle"] = { 3, 4, -8, 3 },
			["Feeldarkness|pagle"] = { 1, 3, 10, 63 },
			["Seitanic|pagle"] = { 2, 0, 21, 84 },
			["Charleez|nazgrim"] = { 0, 1, -9, 107 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 107 },
			["Statt|arugal-au"] = { 1, 0, 3, 86 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guttaww|raden"] = { 14, 11, 265, 184 },
			["Çlix|pagle"] = { 16, 0, 108, 320 },
			["Crepes|pagle"] = { 16, 0, 86, 321 },
			["Fingerplay|raden"] = { 4, 11, -42, 13 },
			["Ggegorg|pagle"] = { 6, 7, 98, 351 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 264 },
			["Kerm|pagle"] = { 3, 4, -8, 3 },
			["Killshot|immerseus"] = { 1, 5, -39, 208 },
			["Lapancha|pagle"] = { 1, 5, -43, 207 },
			["Isåbell|pagle"] = { 5, 0, 38, 248 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 284 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 283 },
			["Feeldarkness|pagle"] = { 1, 3, 10, 63 },
			["Jerodox|pagle"] = { 2, 2, 40, 321 },
			["Teerabear|galakras"] = { 0, 4, -8, 339 },
			["Noskillewt|raden"] = { 2, 1, 31, 200 },
			["Seitanic|pagle"] = { 2, 0, 21, 84 },
			["Charleez|nazgrim"] = { 0, 1, -9, 107 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 107 },
			["Statt|arugal-au"] = { 1, 0, 3, 86 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Guttaww|raden"] = { 14, 11, 265, 184 },
			["Çlix|pagle"] = { 16, 0, 108, 320 },
			["Crepes|pagle"] = { 16, 0, 86, 321 },
			["Fingerplay|raden"] = { 4, 11, -42, 13 },
			["Ggegorg|pagle"] = { 6, 7, 98, 351 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 264 },
			["Crossottar|pagle"] = { 4, 3, 31, 501 },
			["Katterinna|raden"] = { 5, 2, 96, 559 },
			["Kerm|pagle"] = { 3, 4, -8, 3 },
			["Killshot|immerseus"] = { 1, 5, -39, 208 },
			["Lapancha|pagle"] = { 1, 5, -43, 207 },
			["Isåbell|pagle"] = { 5, 0, 38, 248 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 284 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 283 },
			["Feeldarkness|pagle"] = { 1, 3, 10, 63 },
			["Jerodox|pagle"] = { 2, 2, 40, 321 },
			["Teerabear|galakras"] = { 0, 4, -8, 339 },
			["Noskillewt|raden"] = { 2, 1, 31, 200 },
			["Shiftescape|galakras"] = { 0, 3, -15, 384 },
			["Seitanic|pagle"] = { 2, 0, 21, 84 },
			["Aarôn|raden"] = { 1, 0, 3, 526 },
			["Charleez|nazgrim"] = { 0, 1, -9, 107 },
			["Çøld|pagle"] = { 1, 0, 15, 525 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 107 },
			["Statt|arugal-au"] = { 1, 0, 3, 86 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Guttaww|raden"] = { 14, 13, 265, 184 },
			["Roaches|raden"] = { 12, 11, 37, 1062 },
			["Feeldarkness|pagle"] = { 4, 17, 69, 63 },
			["Ggegorg|pagle"] = { 6, 12, 98, 351 },
			["Haileyy|raden"] = { 9, 9, 90, 1296 },
			["Çlix|pagle"] = { 16, 0, 108, 320 },
			["Crepes|pagle"] = { 16, 0, 86, 321 },
			["Fingerplay|raden"] = { 4, 11, -42, 13 },
			["Charleez|nazgrim"] = { 7, 7, 10, 107 },
			["Lukexl|nazgrim"] = { 7, 7, 19, 107 },
			["Dankenelf|pagle"] = { 3, 10, -35, 1296 },
			["Mistyxo|raden"] = { 9, 4, 20, 1301 },
			["Miposhká|lei-shen"] = { 3, 9, 28, 994 },
			["Totemzz|immerseus"] = { 3, 9, 61, 983 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 1317 },
			["Naïlo|galakras"] = { 5, 6, 88, 1041 },
			["Reckula|raden"] = { 7, 4, 60, 1041 },
			["Statt|arugal-au"] = { 10, 1, 32, 86 },
			["Cconsequence|raden"] = { 9, 1, 55, 966 },
			["Ironheart|lei-shen"] = { 3, 7, 49, 264 },
			["Atiko|galakras"] = { 3, 6, -34, 969 },
			["Atreyuz|galakras"] = { 4, 5, 2, 1133 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 1144 },
			["Fngrplay|galakras"] = { 3, 6, -18, 967 },
			["Crossottar|pagle"] = { 5, 3, 42, 501 },
			["Djswaglordz|raden"] = { 7, 1, 134, 1128 },
			["Dohrow|pagle"] = { 1, 7, -52, 952 },
			["Jivara|pagle"] = { 4, 4, -15, 1205 },
			["Phöoba|pagle"] = { 1, 7, -62, 954 },
			["Scarykitty|raden"] = { 6, 2, -28, 1045 },
			["Annikà|nazgrim"] = { 0, 7, -43, 1084 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 1216 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 1081 },
			["Katterinna|raden"] = { 5, 2, 96, 559 },
			["Kerm|pagle"] = { 3, 4, -8, 3 },
			["Dörsil|pagle"] = { 3, 3, 58, 1205 },
			["Killshot|immerseus"] = { 1, 5, -39, 208 },
			["Lapancha|pagle"] = { 1, 5, -43, 207 },
			["Piratepete|raden"] = { 5, 1, 55, 1041 },
			["Sandbunny|pagle"] = { 5, 1, 19, 1192 },
			["Doorsil|galakras"] = { 4, 1, 15, 1260 },
			["Isåbell|pagle"] = { 5, 0, 38, 248 },
			["Nilio|raden"] = { 4, 1, 8, 1260 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 284 },
			["Shòckwâve|galakras"] = { 3, 2, 36, 283 },
			["Creamx|raden"] = { 2, 2, 2, 1232 },
			["Icarryhim|galakras"] = { 2, 2, -11, 1041 },
			["Jerodox|pagle"] = { 2, 2, 40, 321 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 1231 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 1229 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 791 },
			["Teerabear|galakras"] = { 0, 4, -8, 339 },
			["Noskillewt|raden"] = { 2, 1, 31, 200 },
			["Shiftescape|galakras"] = { 0, 3, -15, 384 },
			["Tamerac|raden"] = { 2, 1, -6, 1354 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 1337 },
			["Pridice|raden"] = { 0, 2, 0, 1344 },
			["Seitanic|pagle"] = { 2, 0, 21, 84 },
			["Theweave|raden"] = { 2, 0, 20, 1337 },
			["Aarôn|raden"] = { 1, 0, 3, 526 },
			["Carnilumen|pagle"] = { 0, 1, -6, 1296 },
			["Çøld|pagle"] = { 1, 0, 15, 525 },
			["Drgspit|pagle"] = { 0, 1, -5, 1335 },
		},
	},
}

