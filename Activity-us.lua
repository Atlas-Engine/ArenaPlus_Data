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
	built = 1797735586,
	builtText = "2026-12-19 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Huntardspec|raden"] = { 1, 6, -26, 47 },
			["Statticw|arugal-au"] = { 4, 0, 23, 53 },
			["Cconsequence|raden"] = { 0, 2, -15, 51 },
			["Stattic|arugal-au"] = { 0, 2, -32, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Piratepete|raden"] = { 7, 3, 127, 166 },
			["Huntardspec|raden"] = { 1, 6, -26, 47 },
			["Deedaniels|raden"] = { 3, 1, 17, 84 },
			["Haileyy|raden"] = { 3, 1, 38, 63 },
			["Statticw|arugal-au"] = { 4, 0, 23, 53 },
			["Jackelinc|pagle"] = { 1, 2, 10, 166 },
			["Cconsequence|raden"] = { 0, 2, -15, 51 },
			["Nebupeach|nazgrim"] = { 2, 0, 13, 166 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 166 },
			["Stattic|arugal-au"] = { 0, 2, -32, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 7, 4, 7, 51 },
			["Firegegg|pagle"] = { 2, 9, 29, 251 },
			["Piratepete|raden"] = { 7, 3, 127, 166 },
			["Huntardspec|raden"] = { 1, 6, -26, 47 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 238 },
			["Deedaniels|raden"] = { 3, 1, 17, 84 },
			["Haileyy|raden"] = { 3, 1, 38, 63 },
			["Statticw|arugal-au"] = { 4, 0, 23, 53 },
			["Jackelinc|pagle"] = { 1, 2, 10, 166 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 271 },
			["Chotter|pagle"] = { 0, 2, -17, 286 },
			["Nebupeach|nazgrim"] = { 2, 0, 13, 166 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 166 },
			["Stattic|arugal-au"] = { 0, 2, -32, 40 },
			["Maddlexie|pagle"] = { 1, 0, 5, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 7, 4, 7, 51 },
			["Firegegg|pagle"] = { 2, 9, 29, 251 },
			["Piratepete|raden"] = { 7, 3, 127, 166 },
			["Dominis|lei-shen"] = { 7, 1, 60, 416 },
			["Jumpercablez|raden"] = { 7, 1, 56, 394 },
			["Huntardspec|raden"] = { 1, 6, -26, 47 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 238 },
			["Deedaniels|raden"] = { 3, 1, 17, 84 },
			["Haileyy|raden"] = { 3, 1, 38, 63 },
			["Statticw|arugal-au"] = { 4, 0, 23, 53 },
			["Electabuzz|raden"] = { 2, 1, -2, 442 },
			["Jackelinc|pagle"] = { 1, 2, 10, 166 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 271 },
			["Chotter|pagle"] = { 0, 2, -17, 286 },
			["Nebupeach|nazgrim"] = { 2, 0, 13, 166 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 166 },
			["Stattic|arugal-au"] = { 0, 2, -32, 40 },
			["Maddlexie|pagle"] = { 1, 0, 5, 346 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 19, 16, 74, 416 },
			["Ginnette|raden"] = { 12, 15, 25, 1204 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 1168 },
			["Cconsequence|raden"] = { 14, 12, -25, 51 },
			["Dat|raden"] = { 7, 19, -5, 1079 },
			["Arianagrànde|raden"] = { 12, 12, 168, 1167 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 1162 },
			["Blinnker|pagle"] = { 16, 6, -7, 1265 },
			["Jumpercablez|raden"] = { 12, 9, 75, 394 },
			["Pzychoze|lei-shen"] = { 13, 8, 75, 166 },
			["Atreyuz|galakras"] = { 9, 11, 5, 1246 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 1277 },
			["Firegegg|pagle"] = { 2, 17, -8, 251 },
			["Slumpfoo|raden"] = { 8, 7, -3, 1136 },
			["Echodotx|raden"] = { 6, 8, 21, 1177 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 1307 },
			["Statticw|arugal-au"] = { 7, 6, -30, 53 },
			["Dohrow|pagle"] = { 6, 6, 31, 1311 },
			["Phöoba|pagle"] = { 6, 6, 13, 1312 },
			["Nebupeach|nazgrim"] = { 7, 3, 69, 166 },
			["Piratepete|raden"] = { 7, 3, 127, 166 },
			["Deadlifta|pagle"] = { 4, 4, 13, 1296 },
			["Forbes|pagle"] = { 7, 1, 55, 1167 },
			["Nebuboom|nazgrim"] = { 1, 7, -7, 1066 },
			["Plum|raden"] = { 5, 3, 35, 1376 },
			["Promiseland|immerseus"] = { 0, 8, -94, 1170 },
			["Bigdkslams|raden"] = { 5, 2, 12, 1136 },
			["Boofed|raden"] = { 6, 1, -4, 1158 },
			["Fingrplay|raden"] = { 4, 3, 71, 1273 },
			["Huntardspec|raden"] = { 1, 6, -26, 47 },
			["Nerdster|pagle"] = { 4, 3, 22, 1404 },
			["Nurfmedk|raden"] = { 5, 2, -15, 1411 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 1066 },
			["Reckology|raden"] = { 5, 2, -13, 1411 },
			["Strikebike|pagle"] = { 4, 3, 80, 1404 },
			["Atiko|galakras"] = { 3, 3, -8, 1225 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 1233 },
			["Lvl|raden"] = { 6, 0, 27, 1090 },
			["Onepiecem|pagle"] = { 2, 4, 24, 1066 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 238 },
			["Damacus|raden"] = { 5, 0, 23, 1331 },
			["Qrux|pagle"] = { 5, 0, 23, 1329 },
			["Deedaniels|raden"] = { 3, 1, 17, 84 },
			["Haileyy|raden"] = { 3, 1, 38, 63 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 1268 },
			["Codiplay|pagle"] = { 2, 1, 8, 1406 },
			["Electabuzz|raden"] = { 2, 1, -2, 442 },
			["Euspy|raden"] = { 3, 0, 30, 1066 },
			["Jackelinc|pagle"] = { 1, 2, 10, 166 },
			["Kushgodx|raden"] = { 3, 0, 20, 1101 },
			["Mekimeij|raden"] = { 2, 1, 5, 1233 },
			["Nilio|raden"] = { 2, 1, 26, 1258 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 271 },
			["Reckington|raden"] = { 3, 0, 10, 1377 },
			["Riptdy|raden"] = { 3, 0, 28, 1102 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 1066 },
			["Tortaslayer|raden"] = { 3, 0, 10, 1377 },
			["Chotter|pagle"] = { 0, 2, -17, 286 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 1246 },
			["Gamßezee|raden"] = { 2, 0, 9, 1143 },
			["Stattic|arugal-au"] = { 0, 2, -32, 40 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 1330 },
			["Maddlexie|pagle"] = { 1, 0, 5, 346 },
		},
	},
}

