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
	built = 1798592387,
	builtText = "2026-12-29 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Stitchesx|galakras"] = { 3, 1, 9, 46 },
			["Guttaww|raden"] = { 1, 0, 3, 46 },
			["Noskillewt|raden"] = { 1, 0, 6, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Stitchesx|galakras"] = { 3, 1, 9, 46 },
			["Absolutzero|nazgrim"] = { 3, 0, 48, 82 },
			["Guttaww|raden"] = { 1, 0, 3, 46 },
			["Noskillewt|raden"] = { 1, 0, 6, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stitchesx|galakras"] = { 3, 1, 9, 46 },
			["Absolutzero|nazgrim"] = { 3, 0, 48, 82 },
			["Guttaww|raden"] = { 1, 0, 3, 46 },
			["Noskillewt|raden"] = { 1, 0, 6, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 586 },
			["Sombodee|pagle"] = { 16, 2, 104, 586 },
			["Zuragoo|pagle"] = { 2, 16, -79, 586 },
			["Nurfwarr|raden"] = { 16, 1, 106, 586 },
			["Stitchesx|galakras"] = { 3, 1, 9, 46 },
			["Absolutzero|nazgrim"] = { 3, 0, 48, 82 },
			["Daddichill|raden"] = { 0, 1, -11, 719 },
			["Guttaww|raden"] = { 1, 0, 3, 46 },
			["Noskillewt|raden"] = { 1, 0, 6, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 22, 35, -9, 1043 },
			["Nebuboom|nazgrim"] = { 14, 37, -174, 940 },
			["Sifus|pagle"] = { 25, 21, 458, 861 },
			["Pisch|arugal-au"] = { 22, 17, -7, 965 },
			["Äñtòñçhígûrh|raden"] = { 30, 7, 63, 1116 },
			["Virtuoso|raden"] = { 30, 7, 63, 1122 },
			["Haileyy|raden"] = { 12, 24, -25, 1185 },
			["Atreyuz|galakras"] = { 18, 17, 30, 1041 },
			["Zuragoo|pagle"] = { 12, 21, 23, 586 },
			["Dankenbrew|lei-shen"] = { 14, 13, -3, 1160 },
			["Natalia|raden"] = { 11, 15, 5, 1041 },
			["Kiluminati|pagle"] = { 11, 11, 182, 991 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 586 },
			["Sombodee|pagle"] = { 16, 2, 104, 586 },
			["Fingerplay|galakras"] = { 6, 11, -12, 1221 },
			["Nurfwarr|raden"] = { 16, 1, 106, 586 },
			["Zurrago|pagle"] = { 3, 14, -55, 1018 },
			["Enhanstow|galakras"] = { 6, 9, 12, 1276 },
			["Reckology|raden"] = { 8, 7, -40, 952 },
			["Saintjuan|raden"] = { 7, 8, -70, 1359 },
			["Slumpfoo|raden"] = { 7, 8, 2, 1221 },
			["Statticw|arugal-au"] = { 8, 7, -23, 953 },
			["Charleez|nazgrim"] = { 8, 5, 73, 864 },
			["Lukexl|nazgrim"] = { 8, 5, 74, 861 },
			["Moneymay|pagle"] = { 10, 3, 88, 884 },
			["Bamboi|pagle"] = { 3, 8, -54, 1326 },
			["Lukesmash|raden"] = { 7, 4, 26, 887 },
			["Porkchopx|nazgrim"] = { 7, 4, 20, 887 },
			["Innoofirgize|raden"] = { 5, 5, -88, 1395 },
			["Volcoom|pagle"] = { 5, 5, 8, 1303 },
			["Blankisa|raden"] = { 1, 8, -50, 968 },
			["Orcsamabin|pagle"] = { 3, 6, -39, 1325 },
			["Wongers|raden"] = { 5, 4, 7, 1206 },
			["Naïlo|galakras"] = { 4, 4, 41, 1221 },
			["Nebupeach|nazgrim"] = { 3, 5, -14, 1345 },
			["Bigdkslams|raden"] = { 4, 3, 1, 1279 },
			["Daddypompum|raden"] = { 4, 3, 32, 1164 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 1041 },
			["Maddlexie|pagle"] = { 4, 3, 0, 1420 },
			["Piratepete|raden"] = { 7, 0, 69, 1059 },
			["Spongeboby|pagle"] = { 4, 3, 13, 1163 },
			["Wowmichael|pagle"] = { 4, 3, -7, 1060 },
			["Dèèdaniels|lei-shen"] = { 3, 3, 20, 1344 },
			["Roasted|raden"] = { 3, 3, 18, 1401 },
			["Dirtydiaperz|pagle"] = { 4, 1, 49, 1313 },
			["Isabellee|raden"] = { 3, 2, 9, 1146 },
			["Spongethroby|pagle"] = { 4, 1, 38, 1232 },
			["Thaviks|raden"] = { 3, 2, -10, 886 },
			["Thespot|pagle"] = { 4, 1, 49, 1312 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 1041 },
			["Stitchesx|galakras"] = { 3, 1, 9, 46 },
			["Absolutzero|nazgrim"] = { 3, 0, 48, 82 },
			["Cconsequence|raden"] = { 2, 1, 16, 1351 },
			["Chotter|pagle"] = { 3, 0, 55, 1297 },
			["Delvina|raden"] = { 2, 1, 6, 1255 },
			["Gigawimpx|raden"] = { 1, 2, -6, 994 },
			["Jimin|raden"] = { 1, 2, 18, 915 },
			["Apechamp|raden"] = { 1, 1, 3, 1221 },
			["Buckup|pagle"] = { 1, 1, -8, 1438 },
			["Daddichill|raden"] = { 0, 2, -25, 719 },
			["Dankenstein|lei-shen"] = { 1, 1, 5, 1438 },
			["Dorsïl|galakras"] = { 0, 2, 0, 1254 },
			["Gabimaru|raden"] = { 2, 0, 42, 887 },
			["Ggegorg|pagle"] = { 0, 2, 0, 816 },
			["Hifvckface|raden"] = { 2, 0, 4, 1290 },
			["Longkidneygg|pagle"] = { 0, 2, 0, 1394 },
			["Rastafrost|galakras"] = { 0, 2, -18, 1359 },
			["Riptd|raden"] = { 2, 0, 47, 1041 },
			["Trapfiendx|raden"] = { 2, 0, 24, 1041 },
			["Xatica|pagle"] = { 0, 2, -25, 1266 },
			["Aronuti|lei-shen"] = { 0, 1, -2, 1232 },
			["Chumpele|raden"] = { 0, 1, -12, 1232 },
			["Chumpw|raden"] = { 0, 1, 0, 1225 },
			["Dêêdaniels|lei-shen"] = { 0, 1, 0, 1311 },
			["Guttaww|raden"] = { 1, 0, 3, 46 },
			["Noskillewt|raden"] = { 1, 0, 6, 46 },
		},
	},
}

