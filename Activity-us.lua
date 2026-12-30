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
	built = 1798599594,
	builtText = "2026-12-29 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 6, 2, -30, 17 },
			["Virtuoso|raden"] = { 6, 2, -30, 17 },
			["Absolutzero|nazgrim"] = { 1, 2, -11, 49 },
			["Dankenbrew|lei-shen"] = { 2, 1, 17, 37 },
			["Champlock|raden"] = { 0, 2, -18, 17 },
			["Someidiot|raden"] = { 0, 2, -23, 17 },
			["Dankenshroom|lei-shen"] = { 1, 0, 10, 30 },
			["Jujubeanz|raden"] = { 0, 1, -9, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 6, 2, -30, 17 },
			["Virtuoso|raden"] = { 6, 2, -30, 17 },
			["Stitchesx|galakras"] = { 3, 1, 9, 166 },
			["Absolutzero|nazgrim"] = { 1, 2, -11, 49 },
			["Dankenbrew|lei-shen"] = { 2, 1, 17, 37 },
			["Lavablob|pagle"] = { 0, 3, -11, 81 },
			["Nebuboom|nazgrim"] = { 0, 3, -10, 73 },
			["Champlock|raden"] = { 0, 2, -18, 17 },
			["Someidiot|raden"] = { 0, 2, -23, 17 },
			["Dankenshroom|lei-shen"] = { 1, 0, 10, 30 },
			["Guttaww|raden"] = { 1, 0, 3, 166 },
			["Jujubeanz|raden"] = { 0, 1, -9, 42 },
			["Noskillewt|raden"] = { 1, 0, 6, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 6, 2, -30, 17 },
			["Virtuoso|raden"] = { 6, 2, -30, 17 },
			["Absolutzero|nazgrim"] = { 4, 2, 37, 49 },
			["Stitchesx|galakras"] = { 3, 1, 9, 166 },
			["Dankenbrew|lei-shen"] = { 2, 1, 17, 37 },
			["Lavablob|pagle"] = { 0, 3, -11, 81 },
			["Nebuboom|nazgrim"] = { 0, 3, -10, 73 },
			["Champlock|raden"] = { 0, 2, -18, 17 },
			["Someidiot|raden"] = { 0, 2, -23, 17 },
			["Dankenshroom|lei-shen"] = { 1, 0, 10, 30 },
			["Guttaww|raden"] = { 1, 0, 3, 166 },
			["Jujubeanz|raden"] = { 0, 1, -9, 42 },
			["Noskillewt|raden"] = { 1, 0, 6, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 10, -48, 706 },
			["Nurfwarr|raden"] = { 10, 0, 61, 706 },
			["Sombodee|pagle"] = { 10, 0, 65, 706 },
			["Zuragoo|pagle"] = { 0, 10, -54, 706 },
			["Äñtòñçhígûrh|raden"] = { 6, 2, -30, 17 },
			["Virtuoso|raden"] = { 6, 2, -30, 17 },
			["Absolutzero|nazgrim"] = { 4, 2, 37, 49 },
			["Stitchesx|galakras"] = { 3, 1, 9, 166 },
			["Dankenbrew|lei-shen"] = { 2, 1, 17, 37 },
			["Lavablob|pagle"] = { 0, 3, -11, 81 },
			["Nebuboom|nazgrim"] = { 0, 3, -10, 73 },
			["Champlock|raden"] = { 0, 2, -18, 17 },
			["Someidiot|raden"] = { 0, 2, -23, 17 },
			["Dankenshroom|lei-shen"] = { 1, 0, 10, 30 },
			["Guttaww|raden"] = { 1, 0, 3, 166 },
			["Jujubeanz|raden"] = { 0, 1, -9, 42 },
			["Noskillewt|raden"] = { 1, 0, 6, 166 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 22, 35, -9, 1163 },
			["Nebuboom|nazgrim"] = { 14, 40, -184, 73 },
			["Sifus|pagle"] = { 24, 21, 435, 981 },
			["Äñtòñçhígûrh|raden"] = { 32, 7, 29, 17 },
			["Virtuoso|raden"] = { 32, 7, 29, 17 },
			["Haileyy|raden"] = { 11, 22, -13, 1305 },
			["Zuragoo|pagle"] = { 12, 21, 23, 706 },
			["Pisch|arugal-au"] = { 17, 15, -32, 1085 },
			["Natalia|raden"] = { 11, 15, 5, 1161 },
			["Dankenbrew|lei-shen"] = { 13, 11, 24, 37 },
			["Kiluminati|pagle"] = { 11, 11, 182, 1111 },
			["Atreyuz|galakras"] = { 11, 10, 18, 1161 },
			["Lunchmeat|nazgrim"] = { 2, 16, -64, 706 },
			["Sombodee|pagle"] = { 16, 2, 104, 706 },
			["Nurfwarr|raden"] = { 16, 1, 106, 706 },
			["Zurrago|pagle"] = { 3, 14, -55, 1138 },
			["Enhanstow|galakras"] = { 6, 9, 12, 1396 },
			["Reckology|raden"] = { 8, 7, -40, 1073 },
			["Statticw|arugal-au"] = { 8, 7, -23, 1073 },
			["Charleez|nazgrim"] = { 8, 5, 73, 984 },
			["Lukexl|nazgrim"] = { 8, 5, 74, 981 },
			["Moneymay|pagle"] = { 10, 3, 88, 1004 },
			["Fingerplay|galakras"] = { 5, 6, 22, 1341 },
			["Lukesmash|raden"] = { 7, 4, 26, 1007 },
			["Porkchopx|nazgrim"] = { 7, 4, 20, 1007 },
			["Slumpfoo|raden"] = { 3, 7, -26, 1341 },
			["Volcoom|pagle"] = { 5, 5, 8, 1423 },
			["Blankisa|raden"] = { 1, 8, -50, 1088 },
			["Wongers|raden"] = { 5, 4, 7, 1326 },
			["Naïlo|galakras"] = { 4, 4, 41, 1341 },
			["Daddypompum|raden"] = { 4, 3, 32, 1284 },
			["Iimahyadiloh|pagle"] = { 4, 3, 73, 1161 },
			["Piratepete|raden"] = { 7, 0, 69, 1179 },
			["Spongeboby|pagle"] = { 4, 3, 13, 1283 },
			["Wowmichael|pagle"] = { 4, 3, -7, 1180 },
			["Absolutzero|nazgrim"] = { 4, 2, 37, 49 },
			["Dirtydiaperz|pagle"] = { 4, 1, 49, 1433 },
			["Isabellee|raden"] = { 3, 2, 9, 1267 },
			["Spongethroby|pagle"] = { 4, 1, 38, 1352 },
			["Thaviks|raden"] = { 3, 2, -10, 1006 },
			["Thespot|pagle"] = { 4, 1, 49, 1433 },
			["Judaahh|arugal-au"] = { 2, 2, 15, 1161 },
			["Stitchesx|galakras"] = { 3, 1, 9, 166 },
			["Chotter|pagle"] = { 3, 0, 55, 1417 },
			["Delvina|raden"] = { 2, 1, 6, 1375 },
			["Gigawimpx|raden"] = { 1, 2, -6, 1114 },
			["Jimin|raden"] = { 1, 2, 18, 1035 },
			["Lavablob|pagle"] = { 0, 3, -11, 81 },
			["Apechamp|raden"] = { 1, 1, 3, 1341 },
			["Bigdkslams|raden"] = { 0, 2, -23, 1399 },
			["Champlock|raden"] = { 0, 2, -18, 17 },
			["Dorsïl|galakras"] = { 0, 2, 0, 1374 },
			["Gabimaru|raden"] = { 2, 0, 42, 1007 },
			["Ggegorg|pagle"] = { 0, 2, 0, 936 },
			["Hifvckface|raden"] = { 2, 0, 4, 1410 },
			["Riptd|raden"] = { 2, 0, 47, 1161 },
			["Someidiot|raden"] = { 0, 2, -23, 17 },
			["Trapfiendx|raden"] = { 2, 0, 24, 1161 },
			["Xatica|pagle"] = { 0, 2, -25, 1386 },
			["Aronuti|lei-shen"] = { 0, 1, -2, 1352 },
			["Chumpele|raden"] = { 0, 1, -12, 1352 },
			["Chumpw|raden"] = { 0, 1, 0, 1345 },
			["Daddichill|raden"] = { 0, 1, -11, 839 },
			["Dankenshroom|lei-shen"] = { 1, 0, 10, 30 },
			["Dêêdaniels|lei-shen"] = { 0, 1, 0, 1431 },
			["Guttaww|raden"] = { 1, 0, 3, 166 },
			["Jujubeanz|raden"] = { 0, 1, -9, 42 },
			["Noskillewt|raden"] = { 1, 0, 6, 166 },
		},
	},
}

