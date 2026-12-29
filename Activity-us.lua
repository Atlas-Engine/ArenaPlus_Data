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
	built = 1798581590,
	builtText = "2026-12-29 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 21, 23, 406 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 406 },
			["Sombodee|pagle"] = { 16, 2, 104, 406 },
			["Nurfwarr|raden"] = { 16, 1, 106, 406 },
			["Sifus|pagle"] = { 7, 7, 73, 681 },
			["Moneymay|pagle"] = { 10, 3, 88, 704 },
			["Thaviks|raden"] = { 3, 2, -10, 706 },
			["Lukesmash|raden"] = { 1, 2, -7, 707 },
			["Porkchopx|nazgrim"] = { 1, 2, -7, 707 },
			["Charleez|nazgrim"] = { 0, 2, -8, 684 },
			["Gabimaru|raden"] = { 2, 0, 42, 707 },
			["Ggegorg|pagle"] = { 0, 2, 0, 636 },
			["Lukexl|nazgrim"] = { 0, 2, -8, 681 },
			["Daddichill|raden"] = { 0, 1, -11, 539 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 22, 35, -9, 863 },
			["Nebuboom|nazgrim"] = { 14, 37, -174, 760 },
			["Sifus|pagle"] = { 25, 21, 458, 681 },
			["Pisch|arugal-au"] = { 22, 17, -7, 785 },
			["Äñtòñçhígûrh|raden"] = { 30, 7, 63, 937 },
			["Virtuoso|raden"] = { 30, 7, 63, 942 },
			["Haileyy|raden"] = { 12, 24, -25, 1005 },
			["Atreyuz|galakras"] = { 18, 17, 30, 861 },
			["Dankenbrew|lei-shen"] = { 17, 16, 8, 980 },
			["Zuragoo|pagle"] = { 12, 21, 23, 406 },
			["Natalia|raden"] = { 11, 15, 5, 861 },
			["Kiluminati|pagle"] = { 11, 11, 182, 811 },
			["Sombodee|pagle"] = { 17, 3, 96, 406 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 406 },
			["Fingerplay|galakras"] = { 6, 11, -12, 1041 },
			["Nurfwarr|raden"] = { 16, 1, 106, 406 },
			["Zurrago|pagle"] = { 3, 14, -55, 838 },
			["Enhanstow|galakras"] = { 6, 9, 12, 1096 },
			["Reckology|raden"] = { 8, 7, -40, 773 },
			["Saintjuan|raden"] = { 7, 8, -70, 1179 },
			["Slumpfoo|raden"] = { 7, 8, 2, 1041 },
			["Statticw|arugal-au"] = { 8, 7, -23, 773 },
			["Charleez|nazgrim"] = { 8, 5, 73, 684 },
			["Lukexl|nazgrim"] = { 8, 5, 74, 681 },
			["Moneymay|pagle"] = { 10, 3, 88, 704 },
			["Bamboi|pagle"] = { 3, 8, -54, 1146 },
			["Lukesmash|raden"] = { 7, 4, 26, 707 },
			["Porkchopx|nazgrim"] = { 7, 4, 20, 707 },
			["Innoofirgize|raden"] = { 5, 5, -88, 1215 },
			["Volcoom|pagle"] = { 5, 5, 8, 1123 },
			["Blankisa|raden"] = { 1, 8, -50, 788 },
			["Orcsamabin|pagle"] = { 3, 6, -39, 1145 },
			["Wongers|raden"] = { 5, 4, 7, 1026 },
			["Naïlo|galakras"] = { 4, 4, 41, 1041 },
			["Nebupeach|nazgrim"] = { 3, 5, -14, 1165 },
			["Bigdkslams|raden"] = { 4, 3, 1, 1099 },
			["Daddypompum|raden"] = { 4, 3, 32, 984 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 861 },
			["Maddlexie|pagle"] = { 4, 3, 0, 1240 },
			["Piratepete|raden"] = { 7, 0, 69, 879 },
			["Spongeboby|pagle"] = { 4, 3, 13, 983 },
			["Wowmichael|pagle"] = { 4, 3, -7, 880 },
			["Absolutzero|nazgrim"] = { 3, 3, 11, 1282 },
			["Dèèdaniels|lei-shen"] = { 3, 3, 20, 1164 },
			["Roasted|raden"] = { 3, 3, 18, 1221 },
			["Dirtydiaperz|pagle"] = { 4, 1, 49, 1133 },
			["Isabellee|raden"] = { 3, 2, 9, 967 },
			["Spongethroby|pagle"] = { 4, 1, 38, 1052 },
			["Thaviks|raden"] = { 3, 2, -10, 706 },
			["Thespot|pagle"] = { 4, 1, 49, 1132 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 861 },
			["Cconsequence|raden"] = { 2, 1, 16, 1171 },
			["Chotter|pagle"] = { 3, 0, 55, 1117 },
			["Daddichill|raden"] = { 1, 2, -15, 539 },
			["Delvina|raden"] = { 2, 1, 6, 1075 },
			["Gigawimpx|raden"] = { 1, 2, -6, 814 },
			["Jimin|raden"] = { 1, 2, 18, 735 },
			["Apechamp|raden"] = { 1, 1, 3, 1041 },
			["Buckup|pagle"] = { 1, 1, -8, 1258 },
			["Dankenstein|lei-shen"] = { 1, 1, 5, 1258 },
			["Dorsïl|galakras"] = { 0, 2, 0, 1074 },
			["Gabimaru|raden"] = { 2, 0, 42, 707 },
			["Ggegorg|pagle"] = { 0, 2, 0, 636 },
			["Hifvckface|raden"] = { 2, 0, 4, 1110 },
			["Longkidneygg|pagle"] = { 0, 2, 0, 1214 },
			["Mythologic|nazgrim"] = { 1, 1, 15, 1346 },
			["Rastafrost|galakras"] = { 0, 2, -18, 1179 },
			["Riptd|raden"] = { 2, 0, 47, 861 },
			["Trapfiendx|raden"] = { 2, 0, 24, 861 },
			["Xatica|pagle"] = { 0, 2, -25, 1086 },
			["Aronuti|lei-shen"] = { 0, 1, -2, 1052 },
			["Brètt|raden"] = { 0, 1, -4, 1287 },
			["Chumpele|raden"] = { 0, 1, -12, 1052 },
			["Chumpw|raden"] = { 0, 1, 0, 1045 },
			["Dêêdaniels|lei-shen"] = { 0, 1, 0, 1131 },
			["Knuckles|pagle"] = { 0, 1, -15, 1286 },
		},
	},
}

