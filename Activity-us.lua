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
	built = 1798491588,
	builtText = "2026-12-28 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 19, 18, 104, 442 },
			["Nebuboom|nazgrim"] = { 19, 18, 52, 442 },
			["Äñtòñçhígûrh|raden"] = { 8, 7, -24, 668 },
			["Lukesmash|raden"] = { 12, 3, 54, 501 },
			["Moneymay|pagle"] = { 5, 10, -12, 457 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 500 },
			["Virtuoso|raden"] = { 8, 7, -24, 667 },
			["Zuragoo|pagle"] = { 5, 10, 13, 453 },
			["Atreyuz|galakras"] = { 3, 10, -76, 708 },
			["Zurrago|pagle"] = { 0, 13, -112, 621 },
			["Saintjuan|raden"] = { 9, 2, 72, 670 },
			["Fatmanscoop|raden"] = { 10, 0, 58, 621 },
			["Fhisiod|raden"] = { 10, 0, 199, 654 },
			["Ggegorg|pagle"] = { 0, 10, -24, 621 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 712 },
			["Technique|raden"] = { 4, 2, 6, 668 },
			["Lebenn|pagle"] = { 2, 0, 6, 441 },
			["Tneh|pagle"] = { 2, 0, 8, 441 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 37, 45, 135, 442 },
			["Zuragoo|pagle"] = { 23, 49, -61, 453 },
			["Atreyuz|galakras"] = { 28, 36, -158, 708 },
			["Dankenbrew|lei-shen"] = { 28, 33, -132, 729 },
			["Dominis|lei-shen"] = { 22, 18, -7, 855 },
			["Guttaww|raden"] = { 22, 18, 70, 801 },
			["Ggegorg|pagle"] = { 5, 33, 46, 621 },
			["Dat|raden"] = { 19, 18, 104, 442 },
			["Saintjuan|raden"] = { 21, 14, 6, 670 },
			["Moneymay|pagle"] = { 9, 22, -54, 457 },
			["Poolzyo|raden"] = { 17, 13, 50, 764 },
			["Røach|raden"] = { 17, 13, 74, 765 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 668 },
			["Virtuoso|raden"] = { 15, 14, -41, 667 },
			["Tochinoshin|galakras"] = { 12, 12, 26, 988 },
			["Reckology|raden"] = { 18, 4, 75, 981 },
			["Technique|raden"] = { 13, 7, 19, 668 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 733 },
			["Statt|arugal-au"] = { 10, 9, 22, 792 },
			["Iimahyadiloh|pagle"] = { 6, 12, 90, 917 },
			["Rastafrost|galakras"] = { 8, 10, 20, 1044 },
			["Fhisiod|raden"] = { 12, 5, 239, 654 },
			["Fatmanscoop|raden"] = { 14, 2, 72, 621 },
			["Fíngerplay|galakras"] = { 8, 7, 69, 1092 },
			["Killa|immerseus"] = { 8, 7, 20, 1044 },
			["Lukesmash|raden"] = { 12, 3, 54, 501 },
			["Lunchmeat|nazgrim"] = { 10, 5, 30, 1161 },
			["Maddlexie|pagle"] = { 8, 7, 47, 876 },
			["Piratepete|raden"] = { 12, 3, 99, 801 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 500 },
			["Crossottar|pagle"] = { 9, 5, 116, 1276 },
			["Champlock|raden"] = { 4, 9, -60, 989 },
			["Feeldarkness|pagle"] = { 3, 10, -38, 1014 },
			["Zurrago|pagle"] = { 0, 13, -112, 621 },
			["Juliuscaesar|pagle"] = { 11, 1, 67, 801 },
			["Statticw|arugal-au"] = { 11, 1, 83, 966 },
			["Xatyka|pagle"] = { 9, 3, 59, 1061 },
			["Dörsil|pagle"] = { 3, 8, 63, 1031 },
			["Kiluminati|pagle"] = { 8, 3, 145, 791 },
			["Daburghcuz|pagle"] = { 5, 4, -3, 1077 },
			["Totemzz|immerseus"] = { 2, 6, 37, 812 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1321 },
			["Innoofirgize|raden"] = { 2, 5, -104, 1219 },
			["Ka|nazgrim"] = { 4, 3, 38, 1161 },
			["Djsol|pagle"] = { 6, 0, 54, 1341 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 712 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 733 },
			["Drogon|immerseus"] = { 0, 4, -38, 1111 },
			["Savvy|immerseus"] = { 1, 3, 18, 1218 },
			["Stattic|arugal-au"] = { 3, 1, 8, 1173 },
			["Whatafear|pagle"] = { 1, 3, 19, 1202 },
			["Ynweaver|nazgrim"] = { 3, 1, 11, 1161 },
			["Albomane|pagle"] = { 0, 3, 0, 1362 },
			["Iightz|raden"] = { 2, 1, 3, 1010 },
			["Proudfather|lei-shen"] = { 0, 3, -27, 1161 },
			["Chotter|pagle"] = { 0, 2, -5, 1034 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 1336 },
			["Lebenn|pagle"] = { 2, 0, 6, 441 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 1254 },
			["Tneh|pagle"] = { 2, 0, 8, 441 },
			["Ut|nazgrim"] = { 0, 2, -18, 1161 },
			["Bagelcave|nazgrim"] = { 1, 0, 14, 1154 },
			["Blankisa|raden"] = { 0, 1, -10, 809 },
			["Dorsil|galakras"] = { 0, 1, -11, 1091 },
			["Enhanstow|galakras"] = { 0, 1, -8, 1111 },
			["Forbes|pagle"] = { 1, 0, 12, 1154 },
			["Mekimeij|raden"] = { 1, 0, 7, 1200 },
			["Mythologic|nazgrim"] = { 0, 1, -10, 801 },
			["Psykadélik|lei-shen"] = { 1, 0, 13, 1161 },
			["Sandbunny|pagle"] = { 0, 1, -12, 1083 },
		},
		[2] = {
			["Atreyuz|galakras"] = { 1, 3, -2, 981 },
			["Daburghcuz|pagle"] = { 3, 1, 10, 981 },
			["Dankenbrew|lei-shen"] = { 1, 3, -7, 981 },
			["Enhanstow|galakras"] = { 3, 1, 288, 996 },
			["Killshot|immerseus"] = { 3, 1, 14, 996 },
		},
	},
}

