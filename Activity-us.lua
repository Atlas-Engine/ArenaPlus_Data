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
	built = 1798570787,
	builtText = "2026-12-29 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 226 },
			["Sombodee|pagle"] = { 16, 2, 104, 226 },
			["Zuragoo|pagle"] = { 2, 16, -79, 226 },
			["Nurfwarr|raden"] = { 16, 1, 106, 226 },
			["Daddichill|raden"] = { 0, 1, -11, 359 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 16, 22, 27, 683 },
			["Sifus|pagle"] = { 19, 19, 321, 501 },
			["Nebuboom|nazgrim"] = { 7, 29, -180, 580 },
			["Zuragoo|pagle"] = { 12, 21, 23, 226 },
			["Pisch|arugal-au"] = { 16, 12, -5, 605 },
			["Natalia|raden"] = { 11, 15, 5, 681 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 226 },
			["Sombodee|pagle"] = { 16, 2, 104, 226 },
			["Nurfwarr|raden"] = { 16, 1, 106, 226 },
			["Zurrago|pagle"] = { 3, 14, -55, 658 },
			["Reckology|raden"] = { 8, 7, -40, 592 },
			["Statticw|arugal-au"] = { 8, 7, -23, 593 },
			["Moneymay|pagle"] = { 10, 3, 88, 524 },
			["Charleez|nazgrim"] = { 6, 5, 54, 504 },
			["Lukexl|nazgrim"] = { 6, 5, 54, 501 },
			["Blankisa|raden"] = { 1, 8, -50, 608 },
			["Lukesmash|raden"] = { 4, 4, 0, 527 },
			["Porkchopx|nazgrim"] = { 4, 4, -4, 527 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 681 },
			["Piratepete|raden"] = { 7, 0, 69, 699 },
			["Wowmichael|pagle"] = { 4, 3, -7, 700 },
			["Atreyuz|galakras"] = { 3, 3, -5, 681 },
			["Thaviks|raden"] = { 3, 2, -10, 526 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 681 },
			["Gigawimpx|raden"] = { 1, 2, -6, 634 },
			["Jimin|raden"] = { 1, 2, 18, 555 },
			["Kiluminati|pagle"] = { 1, 2, 15, 631 },
			["Gabimaru|raden"] = { 2, 0, 42, 527 },
			["Ggegorg|pagle"] = { 0, 2, 0, 456 },
			["Riptd|raden"] = { 2, 0, 47, 681 },
			["Trapfiendx|raden"] = { 2, 0, 24, 681 },
			["Daddichill|raden"] = { 0, 1, -11, 359 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 22, 35, -9, 683 },
			["Nebuboom|nazgrim"] = { 14, 37, -174, 580 },
			["Sifus|pagle"] = { 25, 21, 458, 501 },
			["Pisch|arugal-au"] = { 22, 17, -7, 605 },
			["Äñtòñçhígûrh|raden"] = { 30, 7, 63, 756 },
			["Virtuoso|raden"] = { 30, 7, 63, 762 },
			["Haileyy|raden"] = { 12, 24, -25, 825 },
			["Atreyuz|galakras"] = { 18, 17, 30, 681 },
			["Dankenbrew|lei-shen"] = { 17, 16, 8, 800 },
			["Zuragoo|pagle"] = { 12, 21, 23, 226 },
			["Natalia|raden"] = { 11, 15, 5, 681 },
			["Kiluminati|pagle"] = { 11, 11, 182, 631 },
			["Sombodee|pagle"] = { 17, 3, 96, 226 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 226 },
			["Fingerplay|galakras"] = { 6, 11, -12, 861 },
			["Nurfwarr|raden"] = { 16, 1, 106, 226 },
			["Zurrago|pagle"] = { 3, 14, -55, 658 },
			["Enhanstow|galakras"] = { 6, 9, 12, 916 },
			["Reckology|raden"] = { 8, 7, -40, 592 },
			["Saintjuan|raden"] = { 7, 8, -70, 999 },
			["Slumpfoo|raden"] = { 7, 8, 2, 861 },
			["Statticw|arugal-au"] = { 8, 7, -23, 593 },
			["Charleez|nazgrim"] = { 8, 5, 73, 504 },
			["Lukexl|nazgrim"] = { 8, 5, 74, 501 },
			["Moneymay|pagle"] = { 10, 3, 88, 524 },
			["Bamboi|pagle"] = { 3, 8, -54, 966 },
			["Lukesmash|raden"] = { 7, 4, 26, 527 },
			["Porkchopx|nazgrim"] = { 7, 4, 20, 527 },
			["Innoofirgize|raden"] = { 5, 5, -88, 1035 },
			["Volcoom|pagle"] = { 5, 5, 8, 943 },
			["Blankisa|raden"] = { 1, 8, -50, 608 },
			["Orcsamabin|pagle"] = { 3, 6, -39, 965 },
			["Wongers|raden"] = { 5, 4, 7, 846 },
			["Naïlo|galakras"] = { 4, 4, 41, 861 },
			["Nebupeach|nazgrim"] = { 3, 5, -14, 985 },
			["Bigdkslams|raden"] = { 4, 3, 1, 919 },
			["Daddypompum|raden"] = { 4, 3, 32, 804 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 681 },
			["Maddlexie|pagle"] = { 4, 3, 0, 1060 },
			["Piratepete|raden"] = { 7, 0, 69, 699 },
			["Spongeboby|pagle"] = { 4, 3, 13, 803 },
			["Wowmichael|pagle"] = { 4, 3, -7, 700 },
			["Absolutzero|nazgrim"] = { 3, 3, 11, 1102 },
			["Dèèdaniels|lei-shen"] = { 3, 3, 20, 984 },
			["Roasted|raden"] = { 3, 3, 18, 1041 },
			["Dirtydiaperz|pagle"] = { 4, 1, 49, 953 },
			["Isabellee|raden"] = { 3, 2, 9, 786 },
			["Spongethroby|pagle"] = { 4, 1, 38, 872 },
			["Thaviks|raden"] = { 3, 2, -10, 526 },
			["Thespot|pagle"] = { 4, 1, 49, 952 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 681 },
			["Cconsequence|raden"] = { 2, 1, 16, 991 },
			["Chotter|pagle"] = { 3, 0, 55, 937 },
			["Daddichill|raden"] = { 1, 2, -15, 359 },
			["Delvina|raden"] = { 2, 1, 6, 895 },
			["Gigawimpx|raden"] = { 1, 2, -6, 634 },
			["Jimin|raden"] = { 1, 2, 18, 555 },
			["Apechamp|raden"] = { 1, 1, 3, 861 },
			["Buckup|pagle"] = { 1, 1, -8, 1078 },
			["Dankenstein|lei-shen"] = { 1, 1, 5, 1078 },
			["Dorsïl|galakras"] = { 0, 2, 0, 894 },
			["Gabimaru|raden"] = { 2, 0, 42, 527 },
			["Ggegorg|pagle"] = { 0, 2, 0, 456 },
			["Hifvckface|raden"] = { 2, 0, 4, 930 },
			["Longkidneygg|pagle"] = { 0, 2, 0, 1034 },
			["Mythologic|nazgrim"] = { 1, 1, 15, 1166 },
			["Rastafrost|galakras"] = { 0, 2, -18, 999 },
			["Riptd|raden"] = { 2, 0, 47, 681 },
			["Trapfiendx|raden"] = { 2, 0, 24, 681 },
			["Xatica|pagle"] = { 0, 2, -25, 906 },
			["Aronuti|lei-shen"] = { 0, 1, -2, 872 },
			["Brètt|raden"] = { 0, 1, -4, 1107 },
			["Chumpele|raden"] = { 0, 1, -12, 872 },
			["Chumpw|raden"] = { 0, 1, 0, 865 },
			["Dêêdaniels|lei-shen"] = { 0, 1, 0, 951 },
			["Knuckles|pagle"] = { 0, 1, -15, 1106 },
		},
	},
}

