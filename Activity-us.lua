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
	built = 1798505987,
	builtText = "2026-12-28 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 3, 11, 22 },
			["Dankenbrew|lei-shen"] = { 3, 3, 11, 26 },
			["Brètt|raden"] = { 0, 1, -4, 27 },
			["Knuckles|pagle"] = { 0, 1, -15, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 3, 11, 22 },
			["Dankenbrew|lei-shen"] = { 3, 3, 11, 26 },
			["Mythologic|nazgrim"] = { 1, 1, 15, 86 },
			["Sombodee|pagle"] = { 1, 1, -8, 100 },
			["Brètt|raden"] = { 0, 1, -4, 27 },
			["Daddichill|raden"] = { 1, 0, 10, 102 },
			["Knuckles|pagle"] = { 0, 1, -15, 26 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 3, 11, 22 },
			["Dankenbrew|lei-shen"] = { 3, 3, 11, 26 },
			["Mythologic|nazgrim"] = { 1, 1, 15, 86 },
			["Sombodee|pagle"] = { 1, 1, -8, 100 },
			["Brètt|raden"] = { 0, 1, -4, 27 },
			["Daddichill|raden"] = { 1, 0, 10, 102 },
			["Knuckles|pagle"] = { 0, 1, -15, 26 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 12, 18, 35, 682 },
			["Nebuboom|nazgrim"] = { 12, 18, 0, 682 },
			["Moneymay|pagle"] = { 5, 10, -12, 697 },
			["Zuragoo|pagle"] = { 5, 10, 13, 693 },
			["Absolutzero|nazgrim"] = { 3, 3, 11, 22 },
			["Dankenbrew|lei-shen"] = { 3, 3, 11, 26 },
			["Lebenn|pagle"] = { 2, 0, 6, 681 },
			["Mythologic|nazgrim"] = { 1, 1, 15, 86 },
			["Sombodee|pagle"] = { 1, 1, -8, 100 },
			["Tneh|pagle"] = { 2, 0, 8, 681 },
			["Brètt|raden"] = { 0, 1, -4, 27 },
			["Daddichill|raden"] = { 1, 0, 10, 102 },
			["Knuckles|pagle"] = { 0, 1, -15, 26 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 37, 45, 135, 682 },
			["Zuragoo|pagle"] = { 23, 49, -61, 693 },
			["Dankenbrew|lei-shen"] = { 31, 36, -121, 26 },
			["Atreyuz|galakras"] = { 28, 36, -158, 948 },
			["Guttaww|raden"] = { 22, 18, 70, 1041 },
			["Ggegorg|pagle"] = { 5, 33, 46, 861 },
			["Dat|raden"] = { 19, 18, 104, 682 },
			["Dominis|lei-shen"] = { 19, 18, -23, 1095 },
			["Saintjuan|raden"] = { 21, 14, 6, 910 },
			["Poolzyo|raden"] = { 17, 13, 50, 1004 },
			["Røach|raden"] = { 17, 13, 74, 1005 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 908 },
			["Virtuoso|raden"] = { 15, 14, -41, 907 },
			["Moneymay|pagle"] = { 9, 19, -21, 697 },
			["Tochinoshin|galakras"] = { 12, 12, 26, 1228 },
			["Reckology|raden"] = { 18, 4, 75, 1221 },
			["Technique|raden"] = { 13, 7, 19, 907 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 973 },
			["Statt|arugal-au"] = { 10, 9, 22, 1032 },
			["Iimahyadiloh|pagle"] = { 6, 12, 90, 1157 },
			["Rastafrost|galakras"] = { 8, 10, 20, 1284 },
			["Fhisiod|raden"] = { 12, 5, 239, 894 },
			["Fatmanscoop|raden"] = { 14, 2, 72, 861 },
			["Fíngerplay|galakras"] = { 8, 7, 69, 1332 },
			["Killa|immerseus"] = { 8, 7, 20, 1284 },
			["Lukesmash|raden"] = { 12, 3, 54, 741 },
			["Maddlexie|pagle"] = { 8, 7, 47, 1116 },
			["Piratepete|raden"] = { 12, 3, 99, 1041 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 740 },
			["Champlock|raden"] = { 4, 9, -60, 1229 },
			["Feeldarkness|pagle"] = { 3, 10, -38, 1254 },
			["Zurrago|pagle"] = { 0, 13, -112, 861 },
			["Juliuscaesar|pagle"] = { 11, 1, 67, 1041 },
			["Statticw|arugal-au"] = { 11, 1, 83, 1206 },
			["Xatyka|pagle"] = { 9, 3, 59, 1301 },
			["Dörsil|pagle"] = { 3, 8, 63, 1271 },
			["Kiluminati|pagle"] = { 8, 3, 145, 1031 },
			["Daburghcuz|pagle"] = { 5, 4, -3, 1317 },
			["Lunchmeat|nazgrim"] = { 4, 5, -22, 1401 },
			["Totemzz|immerseus"] = { 2, 6, 37, 1052 },
			["Ka|nazgrim"] = { 4, 3, 38, 1401 },
			["Absolutzero|nazgrim"] = { 3, 3, 11, 22 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 952 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 973 },
			["Drogon|immerseus"] = { 0, 4, -38, 1351 },
			["Stattic|arugal-au"] = { 3, 1, 8, 1413 },
			["Ynweaver|nazgrim"] = { 3, 1, 11, 1401 },
			["Iightz|raden"] = { 2, 1, 3, 1250 },
			["Mythologic|nazgrim"] = { 1, 2, 5, 86 },
			["Proudfather|lei-shen"] = { 0, 3, -27, 1401 },
			["Chotter|pagle"] = { 0, 2, -5, 1274 },
			["Lebenn|pagle"] = { 2, 0, 6, 681 },
			["Sombodee|pagle"] = { 1, 1, -8, 100 },
			["Tneh|pagle"] = { 2, 0, 8, 681 },
			["Ut|nazgrim"] = { 0, 2, -18, 1401 },
			["Bagelcave|nazgrim"] = { 1, 0, 14, 1394 },
			["Blankisa|raden"] = { 0, 1, -10, 1049 },
			["Brètt|raden"] = { 0, 1, -4, 27 },
			["Daddichill|raden"] = { 1, 0, 10, 102 },
			["Dorsil|galakras"] = { 0, 1, -11, 1331 },
			["Enhanstow|galakras"] = { 0, 1, -8, 1351 },
			["Forbes|pagle"] = { 1, 0, 12, 1394 },
			["Knuckles|pagle"] = { 0, 1, -15, 26 },
			["Mekimeij|raden"] = { 1, 0, 7, 1440 },
			["Psykadélik|lei-shen"] = { 1, 0, 13, 1401 },
			["Sandbunny|pagle"] = { 0, 1, -12, 1323 },
		},
		[2] = {
			["Atreyuz|galakras"] = { 1, 3, -2, 1221 },
			["Daburghcuz|pagle"] = { 3, 1, 10, 1221 },
			["Dankenbrew|lei-shen"] = { 1, 3, -7, 1221 },
			["Enhanstow|galakras"] = { 3, 1, 288, 1236 },
			["Killshot|immerseus"] = { 3, 1, 14, 1236 },
		},
	},
}

