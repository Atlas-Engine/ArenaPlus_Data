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
	built = 1798487991,
	builtText = "2026-12-28 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 19, 18, 104, 382 },
			["Nebuboom|nazgrim"] = { 19, 18, 52, 382 },
			["Zuragoo|pagle"] = { 5, 17, -21, 393 },
			["Moneymay|pagle"] = { 5, 14, -30, 397 },
			["Äñtòñçhígûrh|raden"] = { 8, 7, -24, 608 },
			["Lukesmash|raden"] = { 12, 3, 54, 441 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 440 },
			["Virtuoso|raden"] = { 8, 7, -24, 607 },
			["Atreyuz|galakras"] = { 3, 10, -76, 648 },
			["Ggegorg|pagle"] = { 0, 13, -30, 561 },
			["Zurrago|pagle"] = { 0, 13, -112, 561 },
			["Saintjuan|raden"] = { 9, 2, 72, 610 },
			["Technique|raden"] = { 9, 2, 55, 608 },
			["Dankenbrew|lei-shen"] = { 3, 7, -46, 669 },
			["Fatmanscoop|raden"] = { 10, 0, 58, 561 },
			["Fhisiod|raden"] = { 10, 0, 199, 594 },
			["Poolzyo|raden"] = { 4, 4, -24, 705 },
			["Røach|raden"] = { 4, 4, -19, 705 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 652 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 673 },
			["Lebenn|pagle"] = { 2, 0, 6, 381 },
			["Questopresto|nazgrim"] = { 0, 2, -12, 673 },
			["Tneh|pagle"] = { 2, 0, 8, 381 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 37, 45, 135, 382 },
			["Zuragoo|pagle"] = { 23, 49, -61, 393 },
			["Atreyuz|galakras"] = { 28, 36, -158, 648 },
			["Dankenbrew|lei-shen"] = { 28, 33, -132, 669 },
			["Dominis|lei-shen"] = { 22, 18, -7, 795 },
			["Guttaww|raden"] = { 22, 18, 70, 741 },
			["Ggegorg|pagle"] = { 5, 33, 46, 561 },
			["Dat|raden"] = { 19, 18, 104, 382 },
			["Saintjuan|raden"] = { 21, 14, 6, 610 },
			["Moneymay|pagle"] = { 9, 22, -54, 397 },
			["Poolzyo|raden"] = { 17, 13, 50, 705 },
			["Røach|raden"] = { 17, 13, 74, 705 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 608 },
			["Virtuoso|raden"] = { 15, 14, -41, 607 },
			["Tochinoshin|galakras"] = { 12, 12, 26, 928 },
			["Reckology|raden"] = { 18, 4, 75, 921 },
			["Technique|raden"] = { 13, 7, 19, 608 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 673 },
			["Statt|arugal-au"] = { 10, 9, 22, 732 },
			["Iimahyadiloh|pagle"] = { 6, 12, 90, 857 },
			["Rastafrost|galakras"] = { 8, 10, 20, 984 },
			["Fhisiod|raden"] = { 12, 5, 239, 594 },
			["Fatmanscoop|raden"] = { 14, 2, 72, 561 },
			["Fíngerplay|galakras"] = { 8, 7, 69, 1032 },
			["Killa|immerseus"] = { 8, 7, 20, 984 },
			["Lukesmash|raden"] = { 12, 3, 54, 441 },
			["Lunchmeat|nazgrim"] = { 10, 5, 30, 1101 },
			["Maddlexie|pagle"] = { 8, 7, 47, 816 },
			["Piratepete|raden"] = { 12, 3, 99, 741 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 440 },
			["Crossottar|pagle"] = { 9, 5, 116, 1216 },
			["Champlock|raden"] = { 4, 9, -60, 929 },
			["Feeldarkness|pagle"] = { 3, 10, -38, 954 },
			["Zurrago|pagle"] = { 0, 13, -112, 561 },
			["Juliuscaesar|pagle"] = { 11, 1, 67, 741 },
			["Statticw|arugal-au"] = { 11, 1, 83, 906 },
			["Xatyka|pagle"] = { 9, 3, 59, 1001 },
			["Dörsil|pagle"] = { 3, 8, 63, 971 },
			["Kiluminati|pagle"] = { 8, 3, 145, 731 },
			["Daburghcuz|pagle"] = { 5, 4, -3, 1017 },
			["Totemzz|immerseus"] = { 2, 6, 37, 752 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1261 },
			["Innoofirgize|raden"] = { 2, 5, -104, 1159 },
			["Ka|nazgrim"] = { 4, 3, 38, 1101 },
			["Djsol|pagle"] = { 6, 0, 54, 1281 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 652 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 673 },
			["Drogon|immerseus"] = { 0, 4, -38, 1051 },
			["Savvy|immerseus"] = { 1, 3, 18, 1158 },
			["Stattic|arugal-au"] = { 3, 1, 8, 1113 },
			["Whatafear|pagle"] = { 1, 3, 19, 1142 },
			["Ynweaver|nazgrim"] = { 3, 1, 11, 1101 },
			["Albomane|pagle"] = { 0, 3, 0, 1302 },
			["Iightz|raden"] = { 2, 1, 3, 950 },
			["Proudfather|lei-shen"] = { 0, 3, -27, 1101 },
			["Chotter|pagle"] = { 0, 2, -5, 974 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 1276 },
			["Lebenn|pagle"] = { 2, 0, 6, 381 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 1194 },
			["Tneh|pagle"] = { 2, 0, 8, 381 },
			["Ut|nazgrim"] = { 0, 2, -18, 1101 },
			["Bagelcave|nazgrim"] = { 1, 0, 14, 1094 },
			["Blankisa|raden"] = { 0, 1, -10, 749 },
			["Dorsil|galakras"] = { 0, 1, -11, 1031 },
			["Enhanstow|galakras"] = { 0, 1, -8, 1051 },
			["Forbes|pagle"] = { 1, 0, 12, 1094 },
			["Mekimeij|raden"] = { 1, 0, 7, 1140 },
			["Mythologic|nazgrim"] = { 0, 1, -10, 741 },
			["Psykadélik|lei-shen"] = { 1, 0, 13, 1101 },
			["Sandbunny|pagle"] = { 0, 1, -12, 1023 },
		},
		[2] = {
			["Atreyuz|galakras"] = { 1, 3, -2, 921 },
			["Daburghcuz|pagle"] = { 3, 1, 10, 921 },
			["Dankenbrew|lei-shen"] = { 1, 3, -7, 921 },
			["Enhanstow|galakras"] = { 3, 1, 288, 936 },
			["Killshot|immerseus"] = { 3, 1, 14, 936 },
		},
	},
}

