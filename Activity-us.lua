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
	built = 1798484389,
	builtText = "2026-12-28 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dat|raden"] = { 12, 18, 35, 322 },
			["Nebuboom|nazgrim"] = { 12, 18, 0, 322 },
			["Moneymay|pagle"] = { 5, 10, -12, 337 },
			["Zuragoo|pagle"] = { 5, 10, 13, 333 },
			["Lebenn|pagle"] = { 2, 0, 6, 321 },
			["Tneh|pagle"] = { 2, 0, 8, 321 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 11, 37, -108, 333 },
			["Dat|raden"] = { 19, 18, 104, 322 },
			["Nebuboom|nazgrim"] = { 19, 18, 52, 322 },
			["Atreyuz|galakras"] = { 12, 23, -148, 588 },
			["Dankenbrew|lei-shen"] = { 12, 20, -118, 609 },
			["Poolzyo|raden"] = { 17, 13, 50, 645 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 548 },
			["Saintjuan|raden"] = { 18, 11, 30, 550 },
			["Virtuoso|raden"] = { 15, 14, -41, 547 },
			["Moneymay|pagle"] = { 9, 19, -21, 337 },
			["Røach|raden"] = { 14, 10, 55, 645 },
			["Technique|raden"] = { 13, 7, 19, 548 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 613 },
			["Statt|arugal-au"] = { 10, 9, 22, 672 },
			["Fhisiod|raden"] = { 12, 5, 239, 534 },
			["Lukesmash|raden"] = { 12, 3, 54, 381 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 380 },
			["Ggegorg|pagle"] = { 0, 13, -30, 501 },
			["Zurrago|pagle"] = { 0, 13, -112, 501 },
			["Piratepete|raden"] = { 10, 2, 78, 681 },
			["Fatmanscoop|raden"] = { 10, 0, 58, 501 },
			["Guttaww|raden"] = { 5, 5, -13, 681 },
			["Totemzz|immerseus"] = { 2, 5, 37, 692 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 592 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 613 },
			["Kiluminati|pagle"] = { 3, 2, 54, 671 },
			["Lebenn|pagle"] = { 2, 0, 6, 321 },
			["Tneh|pagle"] = { 2, 0, 8, 321 },
			["Blankisa|raden"] = { 0, 1, -10, 689 },
			["Juliuscaesar|pagle"] = { 1, 0, 6, 681 },
			["Mythologic|nazgrim"] = { 0, 1, -10, 681 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 37, 45, 135, 322 },
			["Zuragoo|pagle"] = { 23, 49, -61, 333 },
			["Atreyuz|galakras"] = { 28, 36, -158, 588 },
			["Dankenbrew|lei-shen"] = { 28, 33, -132, 609 },
			["Dominis|lei-shen"] = { 22, 18, -7, 735 },
			["Guttaww|raden"] = { 22, 18, 70, 681 },
			["Ggegorg|pagle"] = { 5, 33, 46, 501 },
			["Dat|raden"] = { 19, 18, 104, 322 },
			["Saintjuan|raden"] = { 21, 14, 6, 550 },
			["Moneymay|pagle"] = { 9, 22, -54, 337 },
			["Poolzyo|raden"] = { 17, 13, 50, 645 },
			["Røach|raden"] = { 17, 13, 74, 645 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 548 },
			["Virtuoso|raden"] = { 15, 14, -41, 547 },
			["Tochinoshin|galakras"] = { 12, 12, 26, 868 },
			["Reckology|raden"] = { 18, 4, 75, 861 },
			["Technique|raden"] = { 13, 7, 19, 548 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 613 },
			["Statt|arugal-au"] = { 10, 9, 22, 672 },
			["Iimahyadiloh|pagle"] = { 6, 12, 90, 797 },
			["Rastafrost|galakras"] = { 8, 10, 20, 924 },
			["Fhisiod|raden"] = { 12, 5, 239, 534 },
			["Fatmanscoop|raden"] = { 14, 2, 72, 501 },
			["Fíngerplay|galakras"] = { 8, 7, 69, 972 },
			["Killa|immerseus"] = { 8, 7, 20, 924 },
			["Lukesmash|raden"] = { 12, 3, 54, 381 },
			["Lunchmeat|nazgrim"] = { 10, 5, 30, 1041 },
			["Maddlexie|pagle"] = { 8, 7, 47, 756 },
			["Piratepete|raden"] = { 12, 3, 99, 681 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 380 },
			["Crossottar|pagle"] = { 9, 5, 116, 1156 },
			["Champlock|raden"] = { 4, 9, -60, 869 },
			["Feeldarkness|pagle"] = { 3, 10, -38, 894 },
			["Zurrago|pagle"] = { 0, 13, -112, 501 },
			["Juliuscaesar|pagle"] = { 11, 1, 67, 681 },
			["Statticw|arugal-au"] = { 11, 1, 83, 846 },
			["Xatyka|pagle"] = { 9, 3, 59, 941 },
			["Dörsil|pagle"] = { 3, 8, 63, 911 },
			["Kiluminati|pagle"] = { 8, 3, 145, 671 },
			["Daburghcuz|pagle"] = { 5, 4, -3, 957 },
			["Totemzz|immerseus"] = { 2, 6, 37, 692 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1201 },
			["Innoofirgize|raden"] = { 2, 5, -104, 1099 },
			["Ka|nazgrim"] = { 4, 3, 38, 1041 },
			["Djsol|pagle"] = { 6, 0, 54, 1221 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 592 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 613 },
			["Drogon|immerseus"] = { 0, 4, -38, 991 },
			["Savvy|immerseus"] = { 1, 3, 18, 1098 },
			["Stattic|arugal-au"] = { 3, 1, 8, 1053 },
			["Whatafear|pagle"] = { 1, 3, 19, 1082 },
			["Ynweaver|nazgrim"] = { 3, 1, 11, 1041 },
			["Albomane|pagle"] = { 0, 3, 0, 1242 },
			["Iightz|raden"] = { 2, 1, 3, 890 },
			["Proudfather|lei-shen"] = { 0, 3, -27, 1041 },
			["Chotter|pagle"] = { 0, 2, -5, 914 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 1216 },
			["Lebenn|pagle"] = { 2, 0, 6, 321 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 1134 },
			["Tneh|pagle"] = { 2, 0, 8, 321 },
			["Ut|nazgrim"] = { 0, 2, -18, 1041 },
			["Bagelcave|nazgrim"] = { 1, 0, 14, 1034 },
			["Blankisa|raden"] = { 0, 1, -10, 689 },
			["Dorsil|galakras"] = { 0, 1, -11, 971 },
			["Enhanstow|galakras"] = { 0, 1, -8, 991 },
			["Forbes|pagle"] = { 1, 0, 12, 1034 },
			["Mekimeij|raden"] = { 1, 0, 7, 1080 },
			["Mythologic|nazgrim"] = { 0, 1, -10, 681 },
			["Psykadélik|lei-shen"] = { 1, 0, 13, 1041 },
			["Sandbunny|pagle"] = { 0, 1, -12, 963 },
		},
		[2] = {
			["Atreyuz|galakras"] = { 1, 3, -2, 861 },
			["Daburghcuz|pagle"] = { 3, 1, 10, 861 },
			["Dankenbrew|lei-shen"] = { 1, 3, -7, 861 },
			["Enhanstow|galakras"] = { 3, 1, 288, 876 },
			["Killshot|immerseus"] = { 3, 1, 14, 876 },
		},
	},
}

