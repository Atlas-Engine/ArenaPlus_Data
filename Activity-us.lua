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
	built = 1798585189,
	builtText = "2026-12-29 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 466 },
			["Sombodee|pagle"] = { 16, 2, 104, 466 },
			["Zuragoo|pagle"] = { 2, 16, -79, 466 },
			["Nurfwarr|raden"] = { 16, 1, 106, 466 },
			["Ggegorg|pagle"] = { 0, 2, 0, 696 },
			["Daddichill|raden"] = { 0, 1, -11, 599 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 22, 35, -9, 923 },
			["Nebuboom|nazgrim"] = { 14, 37, -174, 820 },
			["Sifus|pagle"] = { 25, 21, 458, 741 },
			["Pisch|arugal-au"] = { 22, 17, -7, 845 },
			["Äñtòñçhígûrh|raden"] = { 30, 7, 63, 997 },
			["Virtuoso|raden"] = { 30, 7, 63, 1002 },
			["Haileyy|raden"] = { 12, 24, -25, 1065 },
			["Atreyuz|galakras"] = { 18, 17, 30, 921 },
			["Dankenbrew|lei-shen"] = { 17, 16, 8, 1040 },
			["Zuragoo|pagle"] = { 12, 21, 23, 466 },
			["Natalia|raden"] = { 11, 15, 5, 921 },
			["Kiluminati|pagle"] = { 11, 11, 182, 871 },
			["Sombodee|pagle"] = { 17, 3, 96, 466 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 466 },
			["Fingerplay|galakras"] = { 6, 11, -12, 1101 },
			["Nurfwarr|raden"] = { 16, 1, 106, 466 },
			["Zurrago|pagle"] = { 3, 14, -55, 898 },
			["Enhanstow|galakras"] = { 6, 9, 12, 1156 },
			["Reckology|raden"] = { 8, 7, -40, 833 },
			["Saintjuan|raden"] = { 7, 8, -70, 1239 },
			["Slumpfoo|raden"] = { 7, 8, 2, 1101 },
			["Statticw|arugal-au"] = { 8, 7, -23, 833 },
			["Charleez|nazgrim"] = { 8, 5, 73, 744 },
			["Lukexl|nazgrim"] = { 8, 5, 74, 741 },
			["Moneymay|pagle"] = { 10, 3, 88, 764 },
			["Bamboi|pagle"] = { 3, 8, -54, 1206 },
			["Lukesmash|raden"] = { 7, 4, 26, 767 },
			["Porkchopx|nazgrim"] = { 7, 4, 20, 767 },
			["Innoofirgize|raden"] = { 5, 5, -88, 1275 },
			["Volcoom|pagle"] = { 5, 5, 8, 1183 },
			["Blankisa|raden"] = { 1, 8, -50, 848 },
			["Orcsamabin|pagle"] = { 3, 6, -39, 1205 },
			["Wongers|raden"] = { 5, 4, 7, 1086 },
			["Naïlo|galakras"] = { 4, 4, 41, 1101 },
			["Nebupeach|nazgrim"] = { 3, 5, -14, 1225 },
			["Bigdkslams|raden"] = { 4, 3, 1, 1159 },
			["Daddypompum|raden"] = { 4, 3, 32, 1044 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 921 },
			["Maddlexie|pagle"] = { 4, 3, 0, 1300 },
			["Piratepete|raden"] = { 7, 0, 69, 939 },
			["Spongeboby|pagle"] = { 4, 3, 13, 1043 },
			["Wowmichael|pagle"] = { 4, 3, -7, 940 },
			["Absolutzero|nazgrim"] = { 3, 3, 11, 1342 },
			["Dèèdaniels|lei-shen"] = { 3, 3, 20, 1224 },
			["Roasted|raden"] = { 3, 3, 18, 1281 },
			["Dirtydiaperz|pagle"] = { 4, 1, 49, 1193 },
			["Isabellee|raden"] = { 3, 2, 9, 1027 },
			["Spongethroby|pagle"] = { 4, 1, 38, 1112 },
			["Thaviks|raden"] = { 3, 2, -10, 766 },
			["Thespot|pagle"] = { 4, 1, 49, 1192 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 921 },
			["Cconsequence|raden"] = { 2, 1, 16, 1231 },
			["Chotter|pagle"] = { 3, 0, 55, 1177 },
			["Daddichill|raden"] = { 1, 2, -15, 599 },
			["Delvina|raden"] = { 2, 1, 6, 1135 },
			["Gigawimpx|raden"] = { 1, 2, -6, 874 },
			["Jimin|raden"] = { 1, 2, 18, 795 },
			["Apechamp|raden"] = { 1, 1, 3, 1101 },
			["Buckup|pagle"] = { 1, 1, -8, 1318 },
			["Dankenstein|lei-shen"] = { 1, 1, 5, 1318 },
			["Dorsïl|galakras"] = { 0, 2, 0, 1134 },
			["Gabimaru|raden"] = { 2, 0, 42, 767 },
			["Ggegorg|pagle"] = { 0, 2, 0, 696 },
			["Hifvckface|raden"] = { 2, 0, 4, 1170 },
			["Longkidneygg|pagle"] = { 0, 2, 0, 1274 },
			["Mythologic|nazgrim"] = { 1, 1, 15, 1406 },
			["Rastafrost|galakras"] = { 0, 2, -18, 1239 },
			["Riptd|raden"] = { 2, 0, 47, 921 },
			["Trapfiendx|raden"] = { 2, 0, 24, 921 },
			["Xatica|pagle"] = { 0, 2, -25, 1146 },
			["Aronuti|lei-shen"] = { 0, 1, -2, 1112 },
			["Brètt|raden"] = { 0, 1, -4, 1347 },
			["Chumpele|raden"] = { 0, 1, -12, 1112 },
			["Chumpw|raden"] = { 0, 1, 0, 1105 },
			["Dêêdaniels|lei-shen"] = { 0, 1, 0, 1191 },
			["Knuckles|pagle"] = { 0, 1, -15, 1346 },
		},
	},
}

