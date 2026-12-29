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
	built = 1798577989,
	builtText = "2026-12-29 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 10, -48, 346 },
			["Nurfwarr|raden"] = { 10, 0, 61, 346 },
			["Sombodee|pagle"] = { 10, 0, 65, 346 },
			["Zuragoo|pagle"] = { 0, 10, -54, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 21, 23, 346 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 346 },
			["Sombodee|pagle"] = { 16, 2, 104, 346 },
			["Nurfwarr|raden"] = { 16, 1, 106, 346 },
			["Nebuboom|nazgrim"] = { 2, 13, -78, 700 },
			["Sifus|pagle"] = { 7, 7, 73, 621 },
			["Moneymay|pagle"] = { 10, 3, 88, 644 },
			["Charleez|nazgrim"] = { 6, 5, 54, 624 },
			["Lukexl|nazgrim"] = { 6, 5, 54, 621 },
			["Reckology|raden"] = { 4, 3, -25, 713 },
			["Statticw|arugal-au"] = { 4, 3, -19, 713 },
			["Thaviks|raden"] = { 3, 2, -10, 646 },
			["Jimin|raden"] = { 1, 2, 18, 675 },
			["Lukesmash|raden"] = { 1, 2, -7, 647 },
			["Porkchopx|nazgrim"] = { 1, 2, -7, 647 },
			["Gabimaru|raden"] = { 2, 0, 42, 647 },
			["Ggegorg|pagle"] = { 0, 2, 0, 576 },
			["Daddichill|raden"] = { 0, 1, -11, 479 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 22, 35, -9, 803 },
			["Nebuboom|nazgrim"] = { 14, 37, -174, 700 },
			["Sifus|pagle"] = { 25, 21, 458, 621 },
			["Pisch|arugal-au"] = { 22, 17, -7, 725 },
			["Äñtòñçhígûrh|raden"] = { 30, 7, 63, 877 },
			["Virtuoso|raden"] = { 30, 7, 63, 882 },
			["Haileyy|raden"] = { 12, 24, -25, 945 },
			["Atreyuz|galakras"] = { 18, 17, 30, 801 },
			["Dankenbrew|lei-shen"] = { 17, 16, 8, 920 },
			["Zuragoo|pagle"] = { 12, 21, 23, 346 },
			["Natalia|raden"] = { 11, 15, 5, 801 },
			["Kiluminati|pagle"] = { 11, 11, 182, 751 },
			["Sombodee|pagle"] = { 17, 3, 96, 346 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 346 },
			["Fingerplay|galakras"] = { 6, 11, -12, 981 },
			["Nurfwarr|raden"] = { 16, 1, 106, 346 },
			["Zurrago|pagle"] = { 3, 14, -55, 778 },
			["Enhanstow|galakras"] = { 6, 9, 12, 1036 },
			["Reckology|raden"] = { 8, 7, -40, 713 },
			["Saintjuan|raden"] = { 7, 8, -70, 1119 },
			["Slumpfoo|raden"] = { 7, 8, 2, 981 },
			["Statticw|arugal-au"] = { 8, 7, -23, 713 },
			["Charleez|nazgrim"] = { 8, 5, 73, 624 },
			["Lukexl|nazgrim"] = { 8, 5, 74, 621 },
			["Moneymay|pagle"] = { 10, 3, 88, 644 },
			["Bamboi|pagle"] = { 3, 8, -54, 1086 },
			["Lukesmash|raden"] = { 7, 4, 26, 647 },
			["Porkchopx|nazgrim"] = { 7, 4, 20, 647 },
			["Innoofirgize|raden"] = { 5, 5, -88, 1155 },
			["Volcoom|pagle"] = { 5, 5, 8, 1063 },
			["Blankisa|raden"] = { 1, 8, -50, 728 },
			["Orcsamabin|pagle"] = { 3, 6, -39, 1085 },
			["Wongers|raden"] = { 5, 4, 7, 966 },
			["Naïlo|galakras"] = { 4, 4, 41, 981 },
			["Nebupeach|nazgrim"] = { 3, 5, -14, 1105 },
			["Bigdkslams|raden"] = { 4, 3, 1, 1039 },
			["Daddypompum|raden"] = { 4, 3, 32, 924 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 801 },
			["Maddlexie|pagle"] = { 4, 3, 0, 1180 },
			["Piratepete|raden"] = { 7, 0, 69, 819 },
			["Spongeboby|pagle"] = { 4, 3, 13, 923 },
			["Wowmichael|pagle"] = { 4, 3, -7, 820 },
			["Absolutzero|nazgrim"] = { 3, 3, 11, 1222 },
			["Dèèdaniels|lei-shen"] = { 3, 3, 20, 1104 },
			["Roasted|raden"] = { 3, 3, 18, 1161 },
			["Dirtydiaperz|pagle"] = { 4, 1, 49, 1073 },
			["Isabellee|raden"] = { 3, 2, 9, 907 },
			["Spongethroby|pagle"] = { 4, 1, 38, 992 },
			["Thaviks|raden"] = { 3, 2, -10, 646 },
			["Thespot|pagle"] = { 4, 1, 49, 1072 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 801 },
			["Cconsequence|raden"] = { 2, 1, 16, 1111 },
			["Chotter|pagle"] = { 3, 0, 55, 1057 },
			["Daddichill|raden"] = { 1, 2, -15, 479 },
			["Delvina|raden"] = { 2, 1, 6, 1015 },
			["Gigawimpx|raden"] = { 1, 2, -6, 754 },
			["Jimin|raden"] = { 1, 2, 18, 675 },
			["Apechamp|raden"] = { 1, 1, 3, 981 },
			["Buckup|pagle"] = { 1, 1, -8, 1198 },
			["Dankenstein|lei-shen"] = { 1, 1, 5, 1198 },
			["Dorsïl|galakras"] = { 0, 2, 0, 1014 },
			["Gabimaru|raden"] = { 2, 0, 42, 647 },
			["Ggegorg|pagle"] = { 0, 2, 0, 576 },
			["Hifvckface|raden"] = { 2, 0, 4, 1050 },
			["Longkidneygg|pagle"] = { 0, 2, 0, 1154 },
			["Mythologic|nazgrim"] = { 1, 1, 15, 1286 },
			["Rastafrost|galakras"] = { 0, 2, -18, 1119 },
			["Riptd|raden"] = { 2, 0, 47, 801 },
			["Trapfiendx|raden"] = { 2, 0, 24, 801 },
			["Xatica|pagle"] = { 0, 2, -25, 1026 },
			["Aronuti|lei-shen"] = { 0, 1, -2, 992 },
			["Brètt|raden"] = { 0, 1, -4, 1227 },
			["Chumpele|raden"] = { 0, 1, -12, 992 },
			["Chumpw|raden"] = { 0, 1, 0, 985 },
			["Dêêdaniels|lei-shen"] = { 0, 1, 0, 1071 },
			["Knuckles|pagle"] = { 0, 1, -15, 1226 },
		},
	},
}

