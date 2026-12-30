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
	built = 1798588785,
	builtText = "2026-12-29 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 48, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 48, 22 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 48, 22 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 526 },
			["Sombodee|pagle"] = { 16, 2, 104, 526 },
			["Zuragoo|pagle"] = { 2, 16, -79, 526 },
			["Nurfwarr|raden"] = { 16, 1, 106, 526 },
			["Absolutzero|nazgrim"] = { 3, 0, 48, 22 },
			["Daddichill|raden"] = { 0, 1, -11, 659 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 22, 35, -9, 983 },
			["Nebuboom|nazgrim"] = { 14, 37, -174, 880 },
			["Sifus|pagle"] = { 25, 21, 458, 801 },
			["Pisch|arugal-au"] = { 22, 17, -7, 905 },
			["Äñtòñçhígûrh|raden"] = { 30, 7, 63, 1056 },
			["Virtuoso|raden"] = { 30, 7, 63, 1062 },
			["Haileyy|raden"] = { 12, 24, -25, 1125 },
			["Atreyuz|galakras"] = { 18, 17, 30, 981 },
			["Dankenbrew|lei-shen"] = { 17, 16, 8, 1100 },
			["Zuragoo|pagle"] = { 12, 21, 23, 526 },
			["Natalia|raden"] = { 11, 15, 5, 981 },
			["Kiluminati|pagle"] = { 11, 11, 182, 931 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 526 },
			["Sombodee|pagle"] = { 16, 2, 104, 526 },
			["Fingerplay|galakras"] = { 6, 11, -12, 1161 },
			["Nurfwarr|raden"] = { 16, 1, 106, 526 },
			["Zurrago|pagle"] = { 3, 14, -55, 958 },
			["Enhanstow|galakras"] = { 6, 9, 12, 1216 },
			["Reckology|raden"] = { 8, 7, -40, 892 },
			["Saintjuan|raden"] = { 7, 8, -70, 1299 },
			["Slumpfoo|raden"] = { 7, 8, 2, 1161 },
			["Statticw|arugal-au"] = { 8, 7, -23, 892 },
			["Charleez|nazgrim"] = { 8, 5, 73, 804 },
			["Lukexl|nazgrim"] = { 8, 5, 74, 801 },
			["Moneymay|pagle"] = { 10, 3, 88, 824 },
			["Bamboi|pagle"] = { 3, 8, -54, 1266 },
			["Lukesmash|raden"] = { 7, 4, 26, 827 },
			["Porkchopx|nazgrim"] = { 7, 4, 20, 827 },
			["Innoofirgize|raden"] = { 5, 5, -88, 1335 },
			["Volcoom|pagle"] = { 5, 5, 8, 1243 },
			["Absolutzero|nazgrim"] = { 6, 3, 59, 22 },
			["Blankisa|raden"] = { 1, 8, -50, 908 },
			["Orcsamabin|pagle"] = { 3, 6, -39, 1265 },
			["Wongers|raden"] = { 5, 4, 7, 1146 },
			["Naïlo|galakras"] = { 4, 4, 41, 1161 },
			["Nebupeach|nazgrim"] = { 3, 5, -14, 1285 },
			["Bigdkslams|raden"] = { 4, 3, 1, 1219 },
			["Daddypompum|raden"] = { 4, 3, 32, 1104 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 981 },
			["Maddlexie|pagle"] = { 4, 3, 0, 1360 },
			["Piratepete|raden"] = { 7, 0, 69, 999 },
			["Spongeboby|pagle"] = { 4, 3, 13, 1103 },
			["Wowmichael|pagle"] = { 4, 3, -7, 1000 },
			["Dèèdaniels|lei-shen"] = { 3, 3, 20, 1284 },
			["Roasted|raden"] = { 3, 3, 18, 1341 },
			["Dirtydiaperz|pagle"] = { 4, 1, 49, 1253 },
			["Isabellee|raden"] = { 3, 2, 9, 1086 },
			["Spongethroby|pagle"] = { 4, 1, 38, 1172 },
			["Thaviks|raden"] = { 3, 2, -10, 825 },
			["Thespot|pagle"] = { 4, 1, 49, 1252 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 981 },
			["Cconsequence|raden"] = { 2, 1, 16, 1291 },
			["Chotter|pagle"] = { 3, 0, 55, 1237 },
			["Delvina|raden"] = { 2, 1, 6, 1195 },
			["Gigawimpx|raden"] = { 1, 2, -6, 934 },
			["Jimin|raden"] = { 1, 2, 18, 855 },
			["Apechamp|raden"] = { 1, 1, 3, 1161 },
			["Buckup|pagle"] = { 1, 1, -8, 1378 },
			["Daddichill|raden"] = { 0, 2, -25, 659 },
			["Dankenstein|lei-shen"] = { 1, 1, 5, 1378 },
			["Dorsïl|galakras"] = { 0, 2, 0, 1194 },
			["Gabimaru|raden"] = { 2, 0, 42, 827 },
			["Ggegorg|pagle"] = { 0, 2, 0, 756 },
			["Hifvckface|raden"] = { 2, 0, 4, 1230 },
			["Longkidneygg|pagle"] = { 0, 2, 0, 1334 },
			["Rastafrost|galakras"] = { 0, 2, -18, 1299 },
			["Riptd|raden"] = { 2, 0, 47, 981 },
			["Trapfiendx|raden"] = { 2, 0, 24, 981 },
			["Xatica|pagle"] = { 0, 2, -25, 1206 },
			["Aronuti|lei-shen"] = { 0, 1, -2, 1172 },
			["Brètt|raden"] = { 0, 1, -4, 1407 },
			["Chumpele|raden"] = { 0, 1, -12, 1172 },
			["Chumpw|raden"] = { 0, 1, 0, 1165 },
			["Dêêdaniels|lei-shen"] = { 0, 1, 0, 1251 },
			["Knuckles|pagle"] = { 0, 1, -15, 1406 },
		},
	},
}

