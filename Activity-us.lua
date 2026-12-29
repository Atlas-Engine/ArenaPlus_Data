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
	built = 1798574389,
	builtText = "2026-12-29 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 10, -48, 286 },
			["Nurfwarr|raden"] = { 10, 0, 61, 286 },
			["Sombodee|pagle"] = { 10, 0, 65, 286 },
			["Zuragoo|pagle"] = { 0, 10, -54, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 21, 23, 286 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 286 },
			["Sombodee|pagle"] = { 16, 2, 104, 286 },
			["Nurfwarr|raden"] = { 16, 1, 106, 286 },
			["Nebuboom|nazgrim"] = { 2, 13, -78, 640 },
			["Sifus|pagle"] = { 7, 7, 73, 561 },
			["Moneymay|pagle"] = { 10, 3, 88, 584 },
			["Charleez|nazgrim"] = { 6, 5, 54, 564 },
			["Lukexl|nazgrim"] = { 6, 5, 54, 561 },
			["Pisch|arugal-au"] = { 6, 5, -16, 665 },
			["Blankisa|raden"] = { 1, 8, -50, 668 },
			["Reckology|raden"] = { 4, 3, -25, 653 },
			["Statticw|arugal-au"] = { 4, 3, -19, 653 },
			["Thaviks|raden"] = { 3, 2, -10, 586 },
			["Gigawimpx|raden"] = { 1, 2, -6, 694 },
			["Jimin|raden"] = { 1, 2, 18, 615 },
			["Kiluminati|pagle"] = { 1, 2, 15, 691 },
			["Lukesmash|raden"] = { 1, 2, -7, 587 },
			["Porkchopx|nazgrim"] = { 1, 2, -7, 587 },
			["Zurrago|pagle"] = { 0, 3, -20, 718 },
			["Gabimaru|raden"] = { 2, 0, 42, 587 },
			["Ggegorg|pagle"] = { 0, 2, 0, 516 },
			["Daddichill|raden"] = { 0, 1, -11, 419 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 22, 35, -9, 743 },
			["Nebuboom|nazgrim"] = { 14, 37, -174, 640 },
			["Sifus|pagle"] = { 25, 21, 458, 561 },
			["Pisch|arugal-au"] = { 22, 17, -7, 665 },
			["Äñtòñçhígûrh|raden"] = { 30, 7, 63, 817 },
			["Virtuoso|raden"] = { 30, 7, 63, 822 },
			["Haileyy|raden"] = { 12, 24, -25, 885 },
			["Atreyuz|galakras"] = { 18, 17, 30, 741 },
			["Dankenbrew|lei-shen"] = { 17, 16, 8, 860 },
			["Zuragoo|pagle"] = { 12, 21, 23, 286 },
			["Natalia|raden"] = { 11, 15, 5, 741 },
			["Kiluminati|pagle"] = { 11, 11, 182, 691 },
			["Sombodee|pagle"] = { 17, 3, 96, 286 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 286 },
			["Fingerplay|galakras"] = { 6, 11, -12, 921 },
			["Nurfwarr|raden"] = { 16, 1, 106, 286 },
			["Zurrago|pagle"] = { 3, 14, -55, 718 },
			["Enhanstow|galakras"] = { 6, 9, 12, 976 },
			["Reckology|raden"] = { 8, 7, -40, 653 },
			["Saintjuan|raden"] = { 7, 8, -70, 1059 },
			["Slumpfoo|raden"] = { 7, 8, 2, 921 },
			["Statticw|arugal-au"] = { 8, 7, -23, 653 },
			["Charleez|nazgrim"] = { 8, 5, 73, 564 },
			["Lukexl|nazgrim"] = { 8, 5, 74, 561 },
			["Moneymay|pagle"] = { 10, 3, 88, 584 },
			["Bamboi|pagle"] = { 3, 8, -54, 1026 },
			["Lukesmash|raden"] = { 7, 4, 26, 587 },
			["Porkchopx|nazgrim"] = { 7, 4, 20, 587 },
			["Innoofirgize|raden"] = { 5, 5, -88, 1095 },
			["Volcoom|pagle"] = { 5, 5, 8, 1003 },
			["Blankisa|raden"] = { 1, 8, -50, 668 },
			["Orcsamabin|pagle"] = { 3, 6, -39, 1025 },
			["Wongers|raden"] = { 5, 4, 7, 906 },
			["Naïlo|galakras"] = { 4, 4, 41, 921 },
			["Nebupeach|nazgrim"] = { 3, 5, -14, 1045 },
			["Bigdkslams|raden"] = { 4, 3, 1, 979 },
			["Daddypompum|raden"] = { 4, 3, 32, 864 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 741 },
			["Maddlexie|pagle"] = { 4, 3, 0, 1120 },
			["Piratepete|raden"] = { 7, 0, 69, 759 },
			["Spongeboby|pagle"] = { 4, 3, 13, 863 },
			["Wowmichael|pagle"] = { 4, 3, -7, 760 },
			["Absolutzero|nazgrim"] = { 3, 3, 11, 1162 },
			["Dèèdaniels|lei-shen"] = { 3, 3, 20, 1044 },
			["Roasted|raden"] = { 3, 3, 18, 1101 },
			["Dirtydiaperz|pagle"] = { 4, 1, 49, 1013 },
			["Isabellee|raden"] = { 3, 2, 9, 847 },
			["Spongethroby|pagle"] = { 4, 1, 38, 932 },
			["Thaviks|raden"] = { 3, 2, -10, 586 },
			["Thespot|pagle"] = { 4, 1, 49, 1012 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 741 },
			["Cconsequence|raden"] = { 2, 1, 16, 1051 },
			["Chotter|pagle"] = { 3, 0, 55, 997 },
			["Daddichill|raden"] = { 1, 2, -15, 419 },
			["Delvina|raden"] = { 2, 1, 6, 955 },
			["Gigawimpx|raden"] = { 1, 2, -6, 694 },
			["Jimin|raden"] = { 1, 2, 18, 615 },
			["Apechamp|raden"] = { 1, 1, 3, 921 },
			["Buckup|pagle"] = { 1, 1, -8, 1138 },
			["Dankenstein|lei-shen"] = { 1, 1, 5, 1138 },
			["Dorsïl|galakras"] = { 0, 2, 0, 954 },
			["Gabimaru|raden"] = { 2, 0, 42, 587 },
			["Ggegorg|pagle"] = { 0, 2, 0, 516 },
			["Hifvckface|raden"] = { 2, 0, 4, 990 },
			["Longkidneygg|pagle"] = { 0, 2, 0, 1094 },
			["Mythologic|nazgrim"] = { 1, 1, 15, 1226 },
			["Rastafrost|galakras"] = { 0, 2, -18, 1059 },
			["Riptd|raden"] = { 2, 0, 47, 741 },
			["Trapfiendx|raden"] = { 2, 0, 24, 741 },
			["Xatica|pagle"] = { 0, 2, -25, 966 },
			["Aronuti|lei-shen"] = { 0, 1, -2, 932 },
			["Brètt|raden"] = { 0, 1, -4, 1167 },
			["Chumpele|raden"] = { 0, 1, -12, 932 },
			["Chumpw|raden"] = { 0, 1, 0, 925 },
			["Dêêdaniels|lei-shen"] = { 0, 1, 0, 1011 },
			["Knuckles|pagle"] = { 0, 1, -15, 1166 },
		},
	},
}

