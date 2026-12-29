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
	built = 1798502387,
	builtText = "2026-12-28 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mythologic|nazgrim"] = { 1, 1, 15, 26 },
			["Sombodee|pagle"] = { 1, 1, -8, 40 },
			["Daddichill|raden"] = { 1, 0, 10, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mythologic|nazgrim"] = { 1, 1, 15, 26 },
			["Sombodee|pagle"] = { 1, 1, -8, 40 },
			["Daddichill|raden"] = { 1, 0, 10, 42 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mythologic|nazgrim"] = { 1, 1, 15, 26 },
			["Sombodee|pagle"] = { 1, 1, -8, 40 },
			["Daddichill|raden"] = { 1, 0, 10, 42 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 12, 18, 35, 622 },
			["Nebuboom|nazgrim"] = { 12, 18, 0, 622 },
			["Lukesmash|raden"] = { 12, 3, 54, 681 },
			["Moneymay|pagle"] = { 5, 10, -12, 637 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 680 },
			["Zuragoo|pagle"] = { 5, 10, 13, 633 },
			["Lebenn|pagle"] = { 2, 0, 6, 621 },
			["Mythologic|nazgrim"] = { 1, 1, 15, 26 },
			["Sombodee|pagle"] = { 1, 1, -8, 40 },
			["Tneh|pagle"] = { 2, 0, 8, 621 },
			["Daddichill|raden"] = { 1, 0, 10, 42 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 37, 45, 135, 622 },
			["Zuragoo|pagle"] = { 23, 49, -61, 633 },
			["Atreyuz|galakras"] = { 28, 36, -158, 888 },
			["Dankenbrew|lei-shen"] = { 28, 33, -132, 909 },
			["Guttaww|raden"] = { 22, 18, 70, 981 },
			["Ggegorg|pagle"] = { 5, 33, 46, 801 },
			["Dat|raden"] = { 19, 18, 104, 622 },
			["Dominis|lei-shen"] = { 19, 18, -23, 1035 },
			["Saintjuan|raden"] = { 21, 14, 6, 850 },
			["Poolzyo|raden"] = { 17, 13, 50, 944 },
			["Røach|raden"] = { 17, 13, 74, 945 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 848 },
			["Virtuoso|raden"] = { 15, 14, -41, 847 },
			["Moneymay|pagle"] = { 9, 19, -21, 637 },
			["Tochinoshin|galakras"] = { 12, 12, 26, 1168 },
			["Reckology|raden"] = { 18, 4, 75, 1161 },
			["Technique|raden"] = { 13, 7, 19, 847 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 913 },
			["Statt|arugal-au"] = { 10, 9, 22, 972 },
			["Iimahyadiloh|pagle"] = { 6, 12, 90, 1097 },
			["Rastafrost|galakras"] = { 8, 10, 20, 1224 },
			["Fhisiod|raden"] = { 12, 5, 239, 834 },
			["Fatmanscoop|raden"] = { 14, 2, 72, 801 },
			["Fíngerplay|galakras"] = { 8, 7, 69, 1272 },
			["Killa|immerseus"] = { 8, 7, 20, 1224 },
			["Lukesmash|raden"] = { 12, 3, 54, 681 },
			["Maddlexie|pagle"] = { 8, 7, 47, 1056 },
			["Piratepete|raden"] = { 12, 3, 99, 981 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 680 },
			["Champlock|raden"] = { 4, 9, -60, 1169 },
			["Feeldarkness|pagle"] = { 3, 10, -38, 1194 },
			["Zurrago|pagle"] = { 0, 13, -112, 801 },
			["Juliuscaesar|pagle"] = { 11, 1, 67, 981 },
			["Statticw|arugal-au"] = { 11, 1, 83, 1146 },
			["Xatyka|pagle"] = { 9, 3, 59, 1241 },
			["Dörsil|pagle"] = { 3, 8, 63, 1211 },
			["Kiluminati|pagle"] = { 8, 3, 145, 971 },
			["Daburghcuz|pagle"] = { 5, 4, -3, 1257 },
			["Lunchmeat|nazgrim"] = { 4, 5, -22, 1341 },
			["Totemzz|immerseus"] = { 2, 6, 37, 992 },
			["Innoofirgize|raden"] = { 2, 5, -104, 1399 },
			["Ka|nazgrim"] = { 4, 3, 38, 1341 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 892 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 913 },
			["Drogon|immerseus"] = { 0, 4, -38, 1291 },
			["Savvy|immerseus"] = { 1, 3, 18, 1398 },
			["Stattic|arugal-au"] = { 3, 1, 8, 1353 },
			["Whatafear|pagle"] = { 1, 3, 19, 1382 },
			["Ynweaver|nazgrim"] = { 3, 1, 11, 1341 },
			["Iightz|raden"] = { 2, 1, 3, 1190 },
			["Mythologic|nazgrim"] = { 1, 2, 5, 26 },
			["Proudfather|lei-shen"] = { 0, 3, -27, 1341 },
			["Chotter|pagle"] = { 0, 2, -5, 1214 },
			["Lebenn|pagle"] = { 2, 0, 6, 621 },
			["Sombodee|pagle"] = { 1, 1, -8, 40 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 1434 },
			["Tneh|pagle"] = { 2, 0, 8, 621 },
			["Ut|nazgrim"] = { 0, 2, -18, 1341 },
			["Bagelcave|nazgrim"] = { 1, 0, 14, 1334 },
			["Blankisa|raden"] = { 0, 1, -10, 989 },
			["Daddichill|raden"] = { 1, 0, 10, 42 },
			["Dorsil|galakras"] = { 0, 1, -11, 1271 },
			["Enhanstow|galakras"] = { 0, 1, -8, 1291 },
			["Forbes|pagle"] = { 1, 0, 12, 1334 },
			["Mekimeij|raden"] = { 1, 0, 7, 1380 },
			["Psykadélik|lei-shen"] = { 1, 0, 13, 1341 },
			["Sandbunny|pagle"] = { 0, 1, -12, 1263 },
		},
		[2] = {
			["Atreyuz|galakras"] = { 1, 3, -2, 1161 },
			["Daburghcuz|pagle"] = { 3, 1, 10, 1161 },
			["Dankenbrew|lei-shen"] = { 1, 3, -7, 1161 },
			["Enhanstow|galakras"] = { 3, 1, 288, 1176 },
			["Killshot|immerseus"] = { 3, 1, 14, 1176 },
		},
	},
}

