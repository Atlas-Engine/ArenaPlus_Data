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
	built = 1798495186,
	builtText = "2026-12-28 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 19, 18, 104, 502 },
			["Nebuboom|nazgrim"] = { 19, 18, 52, 502 },
			["Lukesmash|raden"] = { 12, 3, 54, 561 },
			["Moneymay|pagle"] = { 5, 10, -12, 517 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 560 },
			["Zuragoo|pagle"] = { 5, 10, 13, 513 },
			["Zurrago|pagle"] = { 0, 13, -112, 681 },
			["Fatmanscoop|raden"] = { 10, 0, 58, 681 },
			["Fhisiod|raden"] = { 10, 0, 199, 714 },
			["Ggegorg|pagle"] = { 0, 10, -24, 681 },
			["Lebenn|pagle"] = { 2, 0, 6, 501 },
			["Tneh|pagle"] = { 2, 0, 8, 501 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 37, 45, 135, 502 },
			["Zuragoo|pagle"] = { 23, 49, -61, 513 },
			["Atreyuz|galakras"] = { 28, 36, -158, 768 },
			["Dankenbrew|lei-shen"] = { 28, 33, -132, 789 },
			["Dominis|lei-shen"] = { 22, 18, -7, 915 },
			["Guttaww|raden"] = { 22, 18, 70, 861 },
			["Ggegorg|pagle"] = { 5, 33, 46, 681 },
			["Dat|raden"] = { 19, 18, 104, 502 },
			["Saintjuan|raden"] = { 21, 14, 6, 730 },
			["Moneymay|pagle"] = { 9, 22, -54, 517 },
			["Poolzyo|raden"] = { 17, 13, 50, 824 },
			["Røach|raden"] = { 17, 13, 74, 825 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 728 },
			["Virtuoso|raden"] = { 15, 14, -41, 727 },
			["Tochinoshin|galakras"] = { 12, 12, 26, 1048 },
			["Reckology|raden"] = { 18, 4, 75, 1041 },
			["Technique|raden"] = { 13, 7, 19, 727 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 793 },
			["Statt|arugal-au"] = { 10, 9, 22, 852 },
			["Iimahyadiloh|pagle"] = { 6, 12, 90, 977 },
			["Rastafrost|galakras"] = { 8, 10, 20, 1104 },
			["Fhisiod|raden"] = { 12, 5, 239, 714 },
			["Fatmanscoop|raden"] = { 14, 2, 72, 681 },
			["Fíngerplay|galakras"] = { 8, 7, 69, 1152 },
			["Killa|immerseus"] = { 8, 7, 20, 1104 },
			["Lukesmash|raden"] = { 12, 3, 54, 561 },
			["Lunchmeat|nazgrim"] = { 10, 5, 30, 1221 },
			["Maddlexie|pagle"] = { 8, 7, 47, 936 },
			["Piratepete|raden"] = { 12, 3, 99, 861 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 560 },
			["Crossottar|pagle"] = { 9, 5, 116, 1336 },
			["Champlock|raden"] = { 4, 9, -60, 1049 },
			["Feeldarkness|pagle"] = { 3, 10, -38, 1074 },
			["Zurrago|pagle"] = { 0, 13, -112, 681 },
			["Juliuscaesar|pagle"] = { 11, 1, 67, 861 },
			["Statticw|arugal-au"] = { 11, 1, 83, 1026 },
			["Xatyka|pagle"] = { 9, 3, 59, 1121 },
			["Dörsil|pagle"] = { 3, 8, 63, 1091 },
			["Kiluminati|pagle"] = { 8, 3, 145, 851 },
			["Daburghcuz|pagle"] = { 5, 4, -3, 1137 },
			["Totemzz|immerseus"] = { 2, 6, 37, 872 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1381 },
			["Innoofirgize|raden"] = { 2, 5, -104, 1279 },
			["Ka|nazgrim"] = { 4, 3, 38, 1221 },
			["Djsol|pagle"] = { 6, 0, 54, 1401 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 772 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 793 },
			["Drogon|immerseus"] = { 0, 4, -38, 1171 },
			["Savvy|immerseus"] = { 1, 3, 18, 1278 },
			["Stattic|arugal-au"] = { 3, 1, 8, 1233 },
			["Whatafear|pagle"] = { 1, 3, 19, 1261 },
			["Ynweaver|nazgrim"] = { 3, 1, 11, 1221 },
			["Albomane|pagle"] = { 0, 3, 0, 1422 },
			["Iightz|raden"] = { 2, 1, 3, 1070 },
			["Proudfather|lei-shen"] = { 0, 3, -27, 1221 },
			["Chotter|pagle"] = { 0, 2, -5, 1094 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 1396 },
			["Lebenn|pagle"] = { 2, 0, 6, 501 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 1314 },
			["Tneh|pagle"] = { 2, 0, 8, 501 },
			["Ut|nazgrim"] = { 0, 2, -18, 1221 },
			["Bagelcave|nazgrim"] = { 1, 0, 14, 1214 },
			["Blankisa|raden"] = { 0, 1, -10, 869 },
			["Dorsil|galakras"] = { 0, 1, -11, 1151 },
			["Enhanstow|galakras"] = { 0, 1, -8, 1171 },
			["Forbes|pagle"] = { 1, 0, 12, 1214 },
			["Mekimeij|raden"] = { 1, 0, 7, 1260 },
			["Mythologic|nazgrim"] = { 0, 1, -10, 861 },
			["Psykadélik|lei-shen"] = { 1, 0, 13, 1221 },
			["Sandbunny|pagle"] = { 0, 1, -12, 1143 },
		},
		[2] = {
			["Atreyuz|galakras"] = { 1, 3, -2, 1041 },
			["Daburghcuz|pagle"] = { 3, 1, 10, 1041 },
			["Dankenbrew|lei-shen"] = { 1, 3, -7, 1041 },
			["Enhanstow|galakras"] = { 3, 1, 288, 1056 },
			["Killshot|immerseus"] = { 3, 1, 14, 1056 },
		},
	},
}

