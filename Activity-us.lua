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
	built = 1797731993,
	builtText = "2026-12-19 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Deedaniels|raden"] = { 3, 1, 17, 24 },
			["Haileyy|raden"] = { 3, 1, 38, 3 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Piratepete|raden"] = { 7, 3, 127, 106 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 178 },
			["Deedaniels|raden"] = { 3, 1, 17, 24 },
			["Haileyy|raden"] = { 3, 1, 38, 3 },
			["Jackelinc|pagle"] = { 1, 2, 10, 106 },
			["Nebupeach|nazgrim"] = { 2, 0, 13, 106 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 9, 29, 191 },
			["Piratepete|raden"] = { 7, 3, 127, 106 },
			["Cconsequence|raden"] = { 7, 2, 22, 188 },
			["Dominis|lei-shen"] = { 7, 1, 60, 356 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 178 },
			["Deedaniels|raden"] = { 3, 1, 17, 24 },
			["Haileyy|raden"] = { 3, 1, 38, 3 },
			["Jackelinc|pagle"] = { 1, 2, 10, 106 },
			["Jumpercablez|raden"] = { 3, 0, 23, 334 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 211 },
			["Chotter|pagle"] = { 0, 2, -17, 226 },
			["Nebupeach|nazgrim"] = { 2, 0, 13, 106 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 106 },
			["Maddlexie|pagle"] = { 1, 0, 5, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 9, 29, 191 },
			["Piratepete|raden"] = { 7, 3, 127, 106 },
			["Cconsequence|raden"] = { 7, 2, 22, 188 },
			["Dominis|lei-shen"] = { 7, 1, 60, 356 },
			["Jumpercablez|raden"] = { 7, 1, 56, 334 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 178 },
			["Deedaniels|raden"] = { 3, 1, 17, 24 },
			["Haileyy|raden"] = { 3, 1, 38, 3 },
			["Electabuzz|raden"] = { 2, 1, -2, 382 },
			["Jackelinc|pagle"] = { 1, 2, 10, 106 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 211 },
			["Chotter|pagle"] = { 0, 2, -17, 226 },
			["Nebupeach|nazgrim"] = { 2, 0, 13, 106 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 106 },
			["Maddlexie|pagle"] = { 1, 0, 5, 286 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 19, 16, 74, 356 },
			["Ginnette|raden"] = { 12, 15, 25, 1144 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 1108 },
			["Dat|raden"] = { 7, 19, -5, 1019 },
			["Arianagrànde|raden"] = { 12, 12, 168, 1107 },
			["Cconsequence|raden"] = { 14, 10, -10, 188 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 1102 },
			["Blinnker|pagle"] = { 16, 6, -7, 1206 },
			["Jumpercablez|raden"] = { 12, 9, 75, 334 },
			["Pzychoze|lei-shen"] = { 13, 8, 75, 106 },
			["Atreyuz|galakras"] = { 9, 11, 5, 1186 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 1217 },
			["Firegegg|pagle"] = { 2, 17, -8, 191 },
			["Slumpfoo|raden"] = { 8, 7, -3, 1076 },
			["Echodotx|raden"] = { 6, 8, 21, 1117 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 1248 },
			["Dohrow|pagle"] = { 6, 6, 31, 1252 },
			["Phöoba|pagle"] = { 6, 6, 13, 1252 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 1006 },
			["Nebupeach|nazgrim"] = { 7, 3, 69, 106 },
			["Piratepete|raden"] = { 7, 3, 127, 106 },
			["Statticw|arugal-au"] = { 3, 6, -53, 1035 },
			["Deadlifta|pagle"] = { 4, 4, 13, 1236 },
			["Forbes|pagle"] = { 7, 1, 55, 1107 },
			["Plum|raden"] = { 5, 3, 35, 1316 },
			["Promiseland|immerseus"] = { 0, 8, -94, 1110 },
			["Bigdkslams|raden"] = { 5, 2, 12, 1076 },
			["Boofed|raden"] = { 6, 1, -4, 1098 },
			["Fingrplay|raden"] = { 4, 3, 71, 1213 },
			["Nerdster|pagle"] = { 4, 3, 22, 1344 },
			["Nurfmedk|raden"] = { 5, 2, -15, 1351 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 1006 },
			["Reckology|raden"] = { 5, 2, -13, 1351 },
			["Strikebike|pagle"] = { 4, 3, 80, 1344 },
			["Atiko|galakras"] = { 3, 3, -8, 1165 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 1173 },
			["Lvl|raden"] = { 6, 0, 27, 1031 },
			["Onepiecem|pagle"] = { 2, 4, 24, 1006 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 178 },
			["Damacus|raden"] = { 5, 0, 23, 1271 },
			["Qrux|pagle"] = { 5, 0, 23, 1270 },
			["Deedaniels|raden"] = { 3, 1, 17, 24 },
			["Haileyy|raden"] = { 3, 1, 38, 3 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 1209 },
			["Codiplay|pagle"] = { 2, 1, 8, 1346 },
			["Electabuzz|raden"] = { 2, 1, -2, 382 },
			["Euspy|raden"] = { 3, 0, 30, 1006 },
			["Jackelinc|pagle"] = { 1, 2, 10, 106 },
			["Kushgodx|raden"] = { 3, 0, 20, 1042 },
			["Mekimeij|raden"] = { 2, 1, 5, 1173 },
			["Nilio|raden"] = { 2, 1, 26, 1198 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 211 },
			["Reckington|raden"] = { 3, 0, 10, 1317 },
			["Riptdy|raden"] = { 3, 0, 28, 1042 },
			["Savvy|immerseus"] = { 3, 0, 15, 1438 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 1006 },
			["Tortaslayer|raden"] = { 3, 0, 10, 1317 },
			["Chotter|pagle"] = { 0, 2, -17, 226 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 1186 },
			["Gamßezee|raden"] = { 2, 0, 9, 1083 },
			["Innoofirgize|raden"] = { 2, 0, 6, 1437 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 1270 },
			["Maddlexie|pagle"] = { 1, 0, 5, 286 },
		},
	},
}

