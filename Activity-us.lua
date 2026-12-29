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
	built = 1798567192,
	builtText = "2026-12-29 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 10, -48, 166 },
			["Nurfwarr|raden"] = { 10, 0, 61, 166 },
			["Sombodee|pagle"] = { 10, 0, 65, 166 },
			["Zuragoo|pagle"] = { 0, 10, -54, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 166 },
			["Sombodee|pagle"] = { 16, 2, 104, 166 },
			["Zuragoo|pagle"] = { 2, 16, -79, 166 },
			["Nurfwarr|raden"] = { 16, 1, 106, 166 },
			["Daddichill|raden"] = { 0, 1, -11, 299 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 16, 22, 27, 623 },
			["Sifus|pagle"] = { 19, 19, 321, 441 },
			["Nebuboom|nazgrim"] = { 7, 29, -180, 520 },
			["Zuragoo|pagle"] = { 12, 21, 23, 166 },
			["Pisch|arugal-au"] = { 16, 12, -5, 545 },
			["Natalia|raden"] = { 11, 15, 5, 621 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 166 },
			["Sombodee|pagle"] = { 16, 2, 104, 166 },
			["Nurfwarr|raden"] = { 16, 1, 106, 166 },
			["Zurrago|pagle"] = { 3, 14, -55, 598 },
			["Reckology|raden"] = { 8, 7, -40, 533 },
			["Statticw|arugal-au"] = { 8, 7, -23, 533 },
			["Moneymay|pagle"] = { 10, 3, 88, 464 },
			["Äñtòñçhígûrh|raden"] = { 7, 4, -29, 697 },
			["Charleez|nazgrim"] = { 6, 5, 54, 444 },
			["Lukexl|nazgrim"] = { 6, 5, 54, 441 },
			["Virtuoso|raden"] = { 7, 4, -29, 702 },
			["Blankisa|raden"] = { 1, 8, -50, 548 },
			["Lukesmash|raden"] = { 4, 4, 0, 467 },
			["Porkchopx|nazgrim"] = { 4, 4, -4, 467 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 621 },
			["Piratepete|raden"] = { 7, 0, 69, 639 },
			["Wowmichael|pagle"] = { 4, 3, -7, 640 },
			["Atreyuz|galakras"] = { 3, 3, -5, 621 },
			["Thaviks|raden"] = { 3, 2, -10, 466 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 621 },
			["Gigawimpx|raden"] = { 1, 2, -6, 574 },
			["Jimin|raden"] = { 1, 2, 18, 495 },
			["Kiluminati|pagle"] = { 1, 2, 15, 571 },
			["Gabimaru|raden"] = { 2, 0, 42, 467 },
			["Ggegorg|pagle"] = { 0, 2, 0, 396 },
			["Riptd|raden"] = { 2, 0, 47, 621 },
			["Trapfiendx|raden"] = { 2, 0, 24, 621 },
			["Daddichill|raden"] = { 0, 1, -11, 299 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 22, 35, -9, 623 },
			["Nebuboom|nazgrim"] = { 14, 37, -174, 520 },
			["Sifus|pagle"] = { 25, 21, 458, 441 },
			["Pisch|arugal-au"] = { 22, 17, -7, 545 },
			["Äñtòñçhígûrh|raden"] = { 30, 7, 63, 697 },
			["Virtuoso|raden"] = { 30, 7, 63, 702 },
			["Haileyy|raden"] = { 12, 24, -25, 765 },
			["Atreyuz|galakras"] = { 18, 17, 30, 621 },
			["Dankenbrew|lei-shen"] = { 17, 16, 8, 740 },
			["Zuragoo|pagle"] = { 12, 21, 23, 166 },
			["Natalia|raden"] = { 11, 15, 5, 621 },
			["Kiluminati|pagle"] = { 11, 11, 182, 571 },
			["Sombodee|pagle"] = { 17, 3, 96, 166 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 166 },
			["Fingerplay|galakras"] = { 6, 11, -12, 801 },
			["Nurfwarr|raden"] = { 16, 1, 106, 166 },
			["Zurrago|pagle"] = { 3, 14, -55, 598 },
			["Enhanstow|galakras"] = { 6, 9, 12, 856 },
			["Reckology|raden"] = { 8, 7, -40, 533 },
			["Saintjuan|raden"] = { 7, 8, -70, 939 },
			["Slumpfoo|raden"] = { 7, 8, 2, 801 },
			["Statticw|arugal-au"] = { 8, 7, -23, 533 },
			["Charleez|nazgrim"] = { 8, 5, 73, 444 },
			["Lukexl|nazgrim"] = { 8, 5, 74, 441 },
			["Moneymay|pagle"] = { 10, 3, 88, 464 },
			["Bamboi|pagle"] = { 3, 8, -54, 906 },
			["Lukesmash|raden"] = { 7, 4, 26, 467 },
			["Porkchopx|nazgrim"] = { 7, 4, 20, 467 },
			["Innoofirgize|raden"] = { 5, 5, -88, 975 },
			["Volcoom|pagle"] = { 5, 5, 8, 883 },
			["Blankisa|raden"] = { 1, 8, -50, 548 },
			["Orcsamabin|pagle"] = { 3, 6, -39, 905 },
			["Wongers|raden"] = { 5, 4, 7, 786 },
			["Naïlo|galakras"] = { 4, 4, 41, 801 },
			["Nebupeach|nazgrim"] = { 3, 5, -14, 925 },
			["Bigdkslams|raden"] = { 4, 3, 1, 859 },
			["Daddypompum|raden"] = { 4, 3, 32, 744 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 621 },
			["Maddlexie|pagle"] = { 4, 3, 0, 1000 },
			["Piratepete|raden"] = { 7, 0, 69, 639 },
			["Spongeboby|pagle"] = { 4, 3, 13, 743 },
			["Wowmichael|pagle"] = { 4, 3, -7, 640 },
			["Absolutzero|nazgrim"] = { 3, 3, 11, 1042 },
			["Dèèdaniels|lei-shen"] = { 3, 3, 20, 924 },
			["Roasted|raden"] = { 3, 3, 18, 981 },
			["Dirtydiaperz|pagle"] = { 4, 1, 49, 893 },
			["Isabellee|raden"] = { 3, 2, 9, 727 },
			["Spongethroby|pagle"] = { 4, 1, 38, 812 },
			["Thaviks|raden"] = { 3, 2, -10, 466 },
			["Thespot|pagle"] = { 4, 1, 49, 893 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 621 },
			["Cconsequence|raden"] = { 2, 1, 16, 931 },
			["Chotter|pagle"] = { 3, 0, 55, 877 },
			["Daddichill|raden"] = { 1, 2, -15, 299 },
			["Delvina|raden"] = { 2, 1, 6, 835 },
			["Gigawimpx|raden"] = { 1, 2, -6, 574 },
			["Jimin|raden"] = { 1, 2, 18, 495 },
			["Apechamp|raden"] = { 1, 1, 3, 801 },
			["Buckup|pagle"] = { 1, 1, -8, 1018 },
			["Dankenstein|lei-shen"] = { 1, 1, 5, 1018 },
			["Dorsïl|galakras"] = { 0, 2, 0, 834 },
			["Gabimaru|raden"] = { 2, 0, 42, 467 },
			["Ggegorg|pagle"] = { 0, 2, 0, 396 },
			["Hifvckface|raden"] = { 2, 0, 4, 870 },
			["Longkidneygg|pagle"] = { 0, 2, 0, 974 },
			["Mythologic|nazgrim"] = { 1, 1, 15, 1106 },
			["Rastafrost|galakras"] = { 0, 2, -18, 939 },
			["Riptd|raden"] = { 2, 0, 47, 621 },
			["Trapfiendx|raden"] = { 2, 0, 24, 621 },
			["Xatica|pagle"] = { 0, 2, -25, 846 },
			["Aronuti|lei-shen"] = { 0, 1, -2, 812 },
			["Brètt|raden"] = { 0, 1, -4, 1047 },
			["Chumpele|raden"] = { 0, 1, -12, 812 },
			["Chumpw|raden"] = { 0, 1, 0, 805 },
			["Dêêdaniels|lei-shen"] = { 0, 1, 0, 891 },
			["Knuckles|pagle"] = { 0, 1, -15, 1046 },
		},
	},
}

