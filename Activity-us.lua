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
	built = 1798477191,
	builtText = "2026-12-28 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dat|raden"] = { 12, 18, 35, 202 },
			["Nebuboom|nazgrim"] = { 12, 18, 0, 202 },
			["Lukesmash|raden"] = { 12, 3, 54, 261 },
			["Moneymay|pagle"] = { 5, 10, -12, 217 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 260 },
			["Zuragoo|pagle"] = { 5, 10, 13, 213 },
			["Lebenn|pagle"] = { 2, 0, 6, 201 },
			["Tneh|pagle"] = { 2, 0, 8, 201 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 11, 37, -108, 213 },
			["Dat|raden"] = { 19, 18, 104, 202 },
			["Nebuboom|nazgrim"] = { 19, 18, 52, 202 },
			["Atreyuz|galakras"] = { 12, 23, -148, 468 },
			["Dankenbrew|lei-shen"] = { 12, 20, -118, 489 },
			["Ggegorg|pagle"] = { 2, 28, 2, 381 },
			["Poolzyo|raden"] = { 17, 13, 50, 525 },
			["Røach|raden"] = { 17, 13, 74, 525 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 428 },
			["Saintjuan|raden"] = { 18, 11, 30, 430 },
			["Virtuoso|raden"] = { 15, 14, -41, 427 },
			["Moneymay|pagle"] = { 9, 19, -21, 217 },
			["Technique|raden"] = { 13, 7, 19, 428 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 493 },
			["Statt|arugal-au"] = { 10, 9, 22, 552 },
			["Fhisiod|raden"] = { 12, 5, 239, 414 },
			["Lukesmash|raden"] = { 12, 3, 54, 261 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 260 },
			["Dominis|lei-shen"] = { 6, 7, -40, 615 },
			["Guttaww|raden"] = { 6, 7, -28, 561 },
			["Zurrago|pagle"] = { 0, 13, -112, 381 },
			["Piratepete|raden"] = { 10, 2, 78, 561 },
			["Kiluminati|pagle"] = { 8, 3, 145, 551 },
			["Fatmanscoop|raden"] = { 10, 0, 58, 381 },
			["Maddlexie|pagle"] = { 5, 4, 27, 636 },
			["Totemzz|immerseus"] = { 2, 5, 37, 572 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 472 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 493 },
			["Lebenn|pagle"] = { 2, 0, 6, 201 },
			["Tneh|pagle"] = { 2, 0, 8, 201 },
			["Blankisa|raden"] = { 0, 1, -10, 569 },
			["Iimahyadiloh|pagle"] = { 1, 0, 23, 677 },
			["Juliuscaesar|pagle"] = { 1, 0, 6, 561 },
			["Mythologic|nazgrim"] = { 0, 1, -10, 561 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Nebuboom|nazgrim"] = { 37, 45, 135, 202 },
			["Zuragoo|pagle"] = { 23, 49, -61, 213 },
			["Atreyuz|galakras"] = { 28, 36, -158, 468 },
			["Dankenbrew|lei-shen"] = { 28, 33, -132, 489 },
			["Dominis|lei-shen"] = { 22, 18, -7, 615 },
			["Guttaww|raden"] = { 22, 18, 70, 561 },
			["Ggegorg|pagle"] = { 5, 33, 46, 381 },
			["Dat|raden"] = { 19, 18, 104, 202 },
			["Saintjuan|raden"] = { 21, 14, 6, 430 },
			["Moneymay|pagle"] = { 9, 22, -54, 217 },
			["Poolzyo|raden"] = { 17, 13, 50, 525 },
			["Røach|raden"] = { 17, 13, 74, 525 },
			["Äñtòñçhígûrh|raden"] = { 15, 14, -41, 428 },
			["Virtuoso|raden"] = { 15, 14, -41, 427 },
			["Tochinoshin|galakras"] = { 12, 12, 26, 748 },
			["Reckology|raden"] = { 18, 4, 75, 741 },
			["Technique|raden"] = { 13, 7, 19, 428 },
			["Questopresto|nazgrim"] = { 10, 9, 60, 493 },
			["Statt|arugal-au"] = { 10, 9, 22, 552 },
			["Iimahyadiloh|pagle"] = { 6, 12, 90, 677 },
			["Rastafrost|galakras"] = { 8, 10, 20, 804 },
			["Fhisiod|raden"] = { 12, 5, 239, 414 },
			["Fatmanscoop|raden"] = { 14, 2, 72, 381 },
			["Fíngerplay|galakras"] = { 8, 7, 69, 852 },
			["Killa|immerseus"] = { 8, 7, 20, 804 },
			["Lukesmash|raden"] = { 12, 3, 54, 261 },
			["Lunchmeat|nazgrim"] = { 10, 5, 30, 921 },
			["Maddlexie|pagle"] = { 8, 7, 47, 636 },
			["Piratepete|raden"] = { 12, 3, 99, 561 },
			["Porkchopx|nazgrim"] = { 12, 3, 36, 260 },
			["Crossottar|pagle"] = { 9, 5, 116, 1036 },
			["Champlock|raden"] = { 4, 9, -60, 749 },
			["Feeldarkness|pagle"] = { 3, 10, -38, 774 },
			["Zurrago|pagle"] = { 0, 13, -112, 381 },
			["Juliuscaesar|pagle"] = { 11, 1, 67, 561 },
			["Statticw|arugal-au"] = { 11, 1, 83, 726 },
			["Xatyka|pagle"] = { 9, 3, 59, 821 },
			["Dörsil|pagle"] = { 3, 8, 63, 791 },
			["Kiluminati|pagle"] = { 8, 3, 145, 551 },
			["Daburghcuz|pagle"] = { 5, 4, -3, 837 },
			["Totemzz|immerseus"] = { 2, 6, 37, 572 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1081 },
			["Innoofirgize|raden"] = { 2, 5, -104, 979 },
			["Ka|nazgrim"] = { 4, 3, 38, 921 },
			["Djsol|pagle"] = { 6, 0, 54, 1101 },
			["Nebupeach|nazgrim"] = { 3, 3, -4, 472 },
			["Statticmw|arugal-au"] = { 3, 3, 22, 493 },
			["Drogon|immerseus"] = { 0, 4, -38, 871 },
			["Savvy|immerseus"] = { 1, 3, 18, 978 },
			["Stattic|arugal-au"] = { 3, 1, 8, 933 },
			["Whatafear|pagle"] = { 1, 3, 19, 962 },
			["Ynweaver|nazgrim"] = { 3, 1, 11, 921 },
			["Albomane|pagle"] = { 0, 3, 0, 1122 },
			["Iightz|raden"] = { 2, 1, 3, 770 },
			["Proudfather|lei-shen"] = { 0, 3, -27, 921 },
			["Chotter|pagle"] = { 0, 2, -5, 794 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 1096 },
			["Lebenn|pagle"] = { 2, 0, 6, 201 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 1014 },
			["Tneh|pagle"] = { 2, 0, 8, 201 },
			["Ut|nazgrim"] = { 0, 2, -18, 921 },
			["Bagelcave|nazgrim"] = { 1, 0, 14, 914 },
			["Blankisa|raden"] = { 0, 1, -10, 569 },
			["Dorsil|galakras"] = { 0, 1, -11, 851 },
			["Enhanstow|galakras"] = { 0, 1, -8, 871 },
			["Forbes|pagle"] = { 1, 0, 12, 914 },
			["Mekimeij|raden"] = { 1, 0, 7, 960 },
			["Mythologic|nazgrim"] = { 0, 1, -10, 561 },
			["Psykadélik|lei-shen"] = { 1, 0, 13, 921 },
			["Sandbunny|pagle"] = { 0, 1, -12, 843 },
		},
		[2] = {
			["Atreyuz|galakras"] = { 1, 3, -2, 741 },
			["Daburghcuz|pagle"] = { 3, 1, 10, 741 },
			["Dankenbrew|lei-shen"] = { 1, 3, -7, 741 },
			["Enhanstow|galakras"] = { 3, 1, 288, 756 },
			["Killshot|immerseus"] = { 3, 1, 14, 756 },
		},
	},
}

