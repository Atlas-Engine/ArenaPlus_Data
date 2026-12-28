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
	built = 1798498786,
	builtText = "2026-12-28 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 12, 18, 35, 562 },
			["Nebuboom|nazgrim"] = { 12, 18, 0, 562 },
			["Lukesmash|raden"] = { 12, 3, 54, 621 },
			["Moneymay|pagle"] = { 5, 10, -12, 577 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 620 },
			["Zuragoo|pagle"] = { 5, 10, 13, 573 },
			["Lebenn|pagle"] = { 2, 0, 6, 561 },
			["Tneh|pagle"] = { 2, 0, 8, 561 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 37, 45, 135, 562 },
			["Zuragoo|pagle"] = { 23, 49, -61, 573 },
			["Atreyuz|galakras"] = { 28, 36, -158, 828 },
			["Dankenbrew|lei-shen"] = { 28, 33, -132, 849 },
			["Dominis|lei-shen"] = { 22, 18, -7, 975 },
			["Guttaww|raden"] = { 22, 18, 70, 921 },
			["Ggegorg|pagle"] = { 5, 33, 46, 741 },
			["Dat|raden"] = { 19, 18, 104, 562 },
			["Saintjuan|raden"] = { 21, 14, 6, 790 },
			["Poolzyo|raden"] = { 17, 13, 50, 884 },
			["Røach|raden"] = { 17, 13, 74, 885 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 788 },
			["Virtuoso|raden"] = { 15, 14, -41, 787 },
			["Moneymay|pagle"] = { 9, 19, -21, 577 },
			["Tochinoshin|galakras"] = { 12, 12, 26, 1108 },
			["Reckology|raden"] = { 18, 4, 75, 1101 },
			["Technique|raden"] = { 13, 7, 19, 787 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 853 },
			["Statt|arugal-au"] = { 10, 9, 22, 912 },
			["Iimahyadiloh|pagle"] = { 6, 12, 90, 1037 },
			["Rastafrost|galakras"] = { 8, 10, 20, 1164 },
			["Fhisiod|raden"] = { 12, 5, 239, 774 },
			["Fatmanscoop|raden"] = { 14, 2, 72, 741 },
			["Fíngerplay|galakras"] = { 8, 7, 69, 1212 },
			["Killa|immerseus"] = { 8, 7, 20, 1164 },
			["Lukesmash|raden"] = { 12, 3, 54, 621 },
			["Maddlexie|pagle"] = { 8, 7, 47, 996 },
			["Piratepete|raden"] = { 12, 3, 99, 921 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 620 },
			["Champlock|raden"] = { 4, 9, -60, 1109 },
			["Feeldarkness|pagle"] = { 3, 10, -38, 1134 },
			["Zurrago|pagle"] = { 0, 13, -112, 741 },
			["Juliuscaesar|pagle"] = { 11, 1, 67, 921 },
			["Statticw|arugal-au"] = { 11, 1, 83, 1086 },
			["Xatyka|pagle"] = { 9, 3, 59, 1181 },
			["Dörsil|pagle"] = { 3, 8, 63, 1151 },
			["Kiluminati|pagle"] = { 8, 3, 145, 911 },
			["Crossottar|pagle"] = { 7, 3, 102, 1396 },
			["Daburghcuz|pagle"] = { 5, 4, -3, 1197 },
			["Lunchmeat|nazgrim"] = { 4, 5, -22, 1281 },
			["Totemzz|immerseus"] = { 2, 6, 37, 932 },
			["Innoofirgize|raden"] = { 2, 5, -104, 1339 },
			["Ka|nazgrim"] = { 4, 3, 38, 1281 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 832 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 853 },
			["Drogon|immerseus"] = { 0, 4, -38, 1231 },
			["Savvy|immerseus"] = { 1, 3, 18, 1338 },
			["Stattic|arugal-au"] = { 3, 1, 8, 1293 },
			["Whatafear|pagle"] = { 1, 3, 19, 1321 },
			["Ynweaver|nazgrim"] = { 3, 1, 11, 1281 },
			["Iightz|raden"] = { 2, 1, 3, 1130 },
			["Proudfather|lei-shen"] = { 0, 3, -27, 1281 },
			["Chotter|pagle"] = { 0, 2, -5, 1154 },
			["Lebenn|pagle"] = { 2, 0, 6, 561 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 1374 },
			["Tneh|pagle"] = { 2, 0, 8, 561 },
			["Ut|nazgrim"] = { 0, 2, -18, 1281 },
			["Bagelcave|nazgrim"] = { 1, 0, 14, 1274 },
			["Blankisa|raden"] = { 0, 1, -10, 929 },
			["Dorsil|galakras"] = { 0, 1, -11, 1211 },
			["Enhanstow|galakras"] = { 0, 1, -8, 1231 },
			["Forbes|pagle"] = { 1, 0, 12, 1274 },
			["Mekimeij|raden"] = { 1, 0, 7, 1320 },
			["Mythologic|nazgrim"] = { 0, 1, -10, 921 },
			["Psykadélik|lei-shen"] = { 1, 0, 13, 1281 },
			["Sandbunny|pagle"] = { 0, 1, -12, 1203 },
		},
		[2] = {
			["Atreyuz|galakras"] = { 1, 3, -2, 1101 },
			["Daburghcuz|pagle"] = { 3, 1, 10, 1101 },
			["Dankenbrew|lei-shen"] = { 1, 3, -7, 1101 },
			["Enhanstow|galakras"] = { 3, 1, 288, 1116 },
			["Killshot|immerseus"] = { 3, 1, 14, 1116 },
		},
	},
}

