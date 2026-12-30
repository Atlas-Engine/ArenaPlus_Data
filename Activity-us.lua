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
	built = 1798595988,
	builtText = "2026-12-29 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lavablob|pagle"] = { 0, 3, -11, 21 },
			["Nebuboom|nazgrim"] = { 0, 3, -10, 13 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Stitchesx|galakras"] = { 3, 1, 9, 106 },
			["Absolutzero|nazgrim"] = { 3, 0, 48, 142 },
			["Lavablob|pagle"] = { 0, 3, -11, 21 },
			["Nebuboom|nazgrim"] = { 0, 3, -10, 13 },
			["Guttaww|raden"] = { 1, 0, 3, 106 },
			["Noskillewt|raden"] = { 1, 0, 6, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stitchesx|galakras"] = { 3, 1, 9, 106 },
			["Absolutzero|nazgrim"] = { 3, 0, 48, 142 },
			["Lavablob|pagle"] = { 0, 3, -11, 21 },
			["Nebuboom|nazgrim"] = { 0, 3, -10, 13 },
			["Guttaww|raden"] = { 1, 0, 3, 106 },
			["Noskillewt|raden"] = { 1, 0, 6, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 10, -48, 646 },
			["Nurfwarr|raden"] = { 10, 0, 61, 646 },
			["Sombodee|pagle"] = { 10, 0, 65, 646 },
			["Zuragoo|pagle"] = { 0, 10, -54, 646 },
			["Stitchesx|galakras"] = { 3, 1, 9, 106 },
			["Absolutzero|nazgrim"] = { 3, 0, 48, 142 },
			["Lavablob|pagle"] = { 0, 3, -11, 21 },
			["Nebuboom|nazgrim"] = { 0, 3, -10, 13 },
			["Guttaww|raden"] = { 1, 0, 3, 106 },
			["Noskillewt|raden"] = { 1, 0, 6, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 22, 35, -9, 1103 },
			["Nebuboom|nazgrim"] = { 14, 40, -184, 13 },
			["Sifus|pagle"] = { 24, 21, 435, 921 },
			["Pisch|arugal-au"] = { 21, 17, -18, 1025 },
			["Haileyy|raden"] = { 11, 22, -13, 1245 },
			["Zuragoo|pagle"] = { 12, 21, 23, 646 },
			["Äñtòñçhígûrh|raden"] = { 26, 5, 59, 1176 },
			["Virtuoso|raden"] = { 26, 5, 59, 1182 },
			["Natalia|raden"] = { 11, 15, 5, 1101 },
			["Kiluminati|pagle"] = { 11, 11, 182, 1051 },
			["Atreyuz|galakras"] = { 11, 10, 18, 1101 },
			["Dankenbrew|lei-shen"] = { 11, 10, 7, 1220 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 646 },
			["Sombodee|pagle"] = { 16, 2, 104, 646 },
			["Fingerplay|galakras"] = { 6, 11, -12, 1281 },
			["Nurfwarr|raden"] = { 16, 1, 106, 646 },
			["Zurrago|pagle"] = { 3, 14, -55, 1078 },
			["Enhanstow|galakras"] = { 6, 9, 12, 1336 },
			["Reckology|raden"] = { 8, 7, -40, 1013 },
			["Statticw|arugal-au"] = { 8, 7, -23, 1013 },
			["Charleez|nazgrim"] = { 8, 5, 73, 924 },
			["Lukexl|nazgrim"] = { 8, 5, 74, 921 },
			["Moneymay|pagle"] = { 10, 3, 88, 944 },
			["Bamboi|pagle"] = { 3, 8, -54, 1386 },
			["Lukesmash|raden"] = { 7, 4, 26, 947 },
			["Porkchopx|nazgrim"] = { 7, 4, 20, 947 },
			["Slumpfoo|raden"] = { 3, 7, -26, 1281 },
			["Volcoom|pagle"] = { 5, 5, 8, 1363 },
			["Blankisa|raden"] = { 1, 8, -50, 1028 },
			["Orcsamabin|pagle"] = { 3, 6, -39, 1385 },
			["Wongers|raden"] = { 5, 4, 7, 1266 },
			["Naïlo|galakras"] = { 4, 4, 41, 1281 },
			["Daddypompum|raden"] = { 4, 3, 32, 1224 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 1101 },
			["Piratepete|raden"] = { 7, 0, 69, 1119 },
			["Spongeboby|pagle"] = { 4, 3, 13, 1223 },
			["Wowmichael|pagle"] = { 4, 3, -7, 1120 },
			["Dèèdaniels|lei-shen"] = { 3, 3, 20, 1404 },
			["Dirtydiaperz|pagle"] = { 4, 1, 49, 1373 },
			["Isabellee|raden"] = { 3, 2, 9, 1207 },
			["Nebupeach|nazgrim"] = { 0, 5, -47, 1405 },
			["Saintjuan|raden"] = { 0, 5, -61, 1419 },
			["Spongethroby|pagle"] = { 4, 1, 38, 1292 },
			["Thaviks|raden"] = { 3, 2, -10, 946 },
			["Thespot|pagle"] = { 4, 1, 49, 1372 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 1101 },
			["Stitchesx|galakras"] = { 3, 1, 9, 106 },
			["Absolutzero|nazgrim"] = { 3, 0, 48, 142 },
			["Bigdkslams|raden"] = { 1, 2, -13, 1339 },
			["Cconsequence|raden"] = { 2, 1, 16, 1411 },
			["Chotter|pagle"] = { 3, 0, 55, 1357 },
			["Delvina|raden"] = { 2, 1, 6, 1315 },
			["Gigawimpx|raden"] = { 1, 2, -6, 1054 },
			["Jimin|raden"] = { 1, 2, 18, 975 },
			["Lavablob|pagle"] = { 0, 3, -11, 21 },
			["Apechamp|raden"] = { 1, 1, 3, 1281 },
			["Dorsïl|galakras"] = { 0, 2, 0, 1314 },
			["Gabimaru|raden"] = { 2, 0, 42, 947 },
			["Ggegorg|pagle"] = { 0, 2, 0, 876 },
			["Hifvckface|raden"] = { 2, 0, 4, 1350 },
			["Rastafrost|galakras"] = { 0, 2, -18, 1419 },
			["Riptd|raden"] = { 2, 0, 47, 1101 },
			["Trapfiendx|raden"] = { 2, 0, 24, 1101 },
			["Xatica|pagle"] = { 0, 2, -25, 1326 },
			["Aronuti|lei-shen"] = { 0, 1, -2, 1292 },
			["Chumpele|raden"] = { 0, 1, -12, 1292 },
			["Chumpw|raden"] = { 0, 1, 0, 1285 },
			["Daddichill|raden"] = { 0, 1, -11, 779 },
			["Dêêdaniels|lei-shen"] = { 0, 1, 0, 1371 },
			["Guttaww|raden"] = { 1, 0, 3, 106 },
			["Noskillewt|raden"] = { 1, 0, 6, 106 },
		},
	},
}

