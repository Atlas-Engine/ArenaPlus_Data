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
	built = 1798480791,
	builtText = "2026-12-28 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dat|raden"] = { 12, 18, 35, 262 },
			["Nebuboom|nazgrim"] = { 12, 18, 0, 262 },
			["Lukesmash|raden"] = { 12, 3, 54, 321 },
			["Moneymay|pagle"] = { 5, 10, -12, 277 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 320 },
			["Zuragoo|pagle"] = { 5, 10, 13, 273 },
			["Lebenn|pagle"] = { 2, 0, 6, 261 },
			["Tneh|pagle"] = { 2, 0, 8, 261 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 11, 37, -108, 273 },
			["Dat|raden"] = { 19, 18, 104, 262 },
			["Nebuboom|nazgrim"] = { 19, 18, 52, 262 },
			["Atreyuz|galakras"] = { 12, 23, -148, 528 },
			["Dankenbrew|lei-shen"] = { 12, 20, -118, 549 },
			["Ggegorg|pagle"] = { 2, 28, 2, 441 },
			["Poolzyo|raden"] = { 17, 13, 50, 585 },
			["Røach|raden"] = { 17, 13, 74, 585 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 488 },
			["Saintjuan|raden"] = { 18, 11, 30, 490 },
			["Virtuoso|raden"] = { 15, 14, -41, 487 },
			["Moneymay|pagle"] = { 9, 19, -21, 277 },
			["Technique|raden"] = { 13, 7, 19, 488 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 553 },
			["Statt|arugal-au"] = { 10, 9, 22, 612 },
			["Fhisiod|raden"] = { 12, 5, 239, 474 },
			["Lukesmash|raden"] = { 12, 3, 54, 321 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 320 },
			["Dominis|lei-shen"] = { 6, 7, -40, 675 },
			["Zurrago|pagle"] = { 0, 13, -112, 441 },
			["Piratepete|raden"] = { 10, 2, 78, 621 },
			["Kiluminati|pagle"] = { 8, 3, 145, 611 },
			["Fatmanscoop|raden"] = { 10, 0, 58, 441 },
			["Guttaww|raden"] = { 5, 5, -13, 621 },
			["Maddlexie|pagle"] = { 5, 4, 27, 696 },
			["Totemzz|immerseus"] = { 2, 5, 37, 632 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 532 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 553 },
			["Lebenn|pagle"] = { 2, 0, 6, 261 },
			["Tneh|pagle"] = { 2, 0, 8, 261 },
			["Blankisa|raden"] = { 0, 1, -10, 629 },
			["Juliuscaesar|pagle"] = { 1, 0, 6, 621 },
			["Mythologic|nazgrim"] = { 0, 1, -10, 621 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 37, 45, 135, 262 },
			["Zuragoo|pagle"] = { 23, 49, -61, 273 },
			["Atreyuz|galakras"] = { 28, 36, -158, 528 },
			["Dankenbrew|lei-shen"] = { 28, 33, -132, 549 },
			["Dominis|lei-shen"] = { 22, 18, -7, 675 },
			["Guttaww|raden"] = { 22, 18, 70, 621 },
			["Ggegorg|pagle"] = { 5, 33, 46, 441 },
			["Dat|raden"] = { 19, 18, 104, 262 },
			["Saintjuan|raden"] = { 21, 14, 6, 490 },
			["Moneymay|pagle"] = { 9, 22, -54, 277 },
			["Poolzyo|raden"] = { 17, 13, 50, 585 },
			["Røach|raden"] = { 17, 13, 74, 585 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 488 },
			["Virtuoso|raden"] = { 15, 14, -41, 487 },
			["Tochinoshin|galakras"] = { 12, 12, 26, 808 },
			["Reckology|raden"] = { 18, 4, 75, 801 },
			["Technique|raden"] = { 13, 7, 19, 488 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 553 },
			["Statt|arugal-au"] = { 10, 9, 22, 612 },
			["Iimahyadiloh|pagle"] = { 6, 12, 90, 737 },
			["Rastafrost|galakras"] = { 8, 10, 20, 864 },
			["Fhisiod|raden"] = { 12, 5, 239, 474 },
			["Fatmanscoop|raden"] = { 14, 2, 72, 441 },
			["Fíngerplay|galakras"] = { 8, 7, 69, 912 },
			["Killa|immerseus"] = { 8, 7, 20, 864 },
			["Lukesmash|raden"] = { 12, 3, 54, 321 },
			["Lunchmeat|nazgrim"] = { 10, 5, 30, 981 },
			["Maddlexie|pagle"] = { 8, 7, 47, 696 },
			["Piratepete|raden"] = { 12, 3, 99, 621 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 320 },
			["Crossottar|pagle"] = { 9, 5, 116, 1096 },
			["Champlock|raden"] = { 4, 9, -60, 809 },
			["Feeldarkness|pagle"] = { 3, 10, -38, 834 },
			["Zurrago|pagle"] = { 0, 13, -112, 441 },
			["Juliuscaesar|pagle"] = { 11, 1, 67, 621 },
			["Statticw|arugal-au"] = { 11, 1, 83, 786 },
			["Xatyka|pagle"] = { 9, 3, 59, 881 },
			["Dörsil|pagle"] = { 3, 8, 63, 851 },
			["Kiluminati|pagle"] = { 8, 3, 145, 611 },
			["Daburghcuz|pagle"] = { 5, 4, -3, 897 },
			["Totemzz|immerseus"] = { 2, 6, 37, 632 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1141 },
			["Innoofirgize|raden"] = { 2, 5, -104, 1039 },
			["Ka|nazgrim"] = { 4, 3, 38, 981 },
			["Djsol|pagle"] = { 6, 0, 54, 1161 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 532 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 553 },
			["Drogon|immerseus"] = { 0, 4, -38, 931 },
			["Savvy|immerseus"] = { 1, 3, 18, 1038 },
			["Stattic|arugal-au"] = { 3, 1, 8, 993 },
			["Whatafear|pagle"] = { 1, 3, 19, 1022 },
			["Ynweaver|nazgrim"] = { 3, 1, 11, 981 },
			["Albomane|pagle"] = { 0, 3, 0, 1182 },
			["Iightz|raden"] = { 2, 1, 3, 830 },
			["Proudfather|lei-shen"] = { 0, 3, -27, 981 },
			["Chotter|pagle"] = { 0, 2, -5, 854 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 1156 },
			["Lebenn|pagle"] = { 2, 0, 6, 261 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 1074 },
			["Tneh|pagle"] = { 2, 0, 8, 261 },
			["Ut|nazgrim"] = { 0, 2, -18, 981 },
			["Bagelcave|nazgrim"] = { 1, 0, 14, 974 },
			["Blankisa|raden"] = { 0, 1, -10, 629 },
			["Dorsil|galakras"] = { 0, 1, -11, 911 },
			["Enhanstow|galakras"] = { 0, 1, -8, 931 },
			["Forbes|pagle"] = { 1, 0, 12, 974 },
			["Mekimeij|raden"] = { 1, 0, 7, 1020 },
			["Mythologic|nazgrim"] = { 0, 1, -10, 621 },
			["Psykadélik|lei-shen"] = { 1, 0, 13, 981 },
			["Sandbunny|pagle"] = { 0, 1, -12, 903 },
		},
		[2] = {
			["Atreyuz|galakras"] = { 1, 3, -2, 801 },
			["Daburghcuz|pagle"] = { 3, 1, 10, 801 },
			["Dankenbrew|lei-shen"] = { 1, 3, -7, 801 },
			["Enhanstow|galakras"] = { 3, 1, 288, 816 },
			["Killshot|immerseus"] = { 3, 1, 14, 816 },
		},
	},
}

