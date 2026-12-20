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
	built = 1797728388,
	builtText = "2026-12-19 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Piratepete|raden"] = { 7, 3, 127, 46 },
			["Jackelinc|pagle"] = { 1, 2, 10, 46 },
			["Nebupeach|nazgrim"] = { 2, 0, 13, 46 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 8, 32, 131 },
			["Piratepete|raden"] = { 7, 3, 127, 46 },
			["Cconsequence|raden"] = { 6, 2, 13, 128 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 118 },
			["Jackelinc|pagle"] = { 1, 2, 10, 46 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 151 },
			["Chotter|pagle"] = { 0, 2, -17, 166 },
			["Nebupeach|nazgrim"] = { 2, 0, 13, 46 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 9, 29, 131 },
			["Piratepete|raden"] = { 7, 3, 127, 46 },
			["Cconsequence|raden"] = { 7, 2, 22, 128 },
			["Dominis|lei-shen"] = { 7, 1, 60, 296 },
			["Jumpercablez|raden"] = { 7, 1, 56, 274 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 118 },
			["Electabuzz|raden"] = { 2, 1, -2, 322 },
			["Jackelinc|pagle"] = { 1, 2, 10, 46 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 151 },
			["Chotter|pagle"] = { 0, 2, -17, 166 },
			["Nebupeach|nazgrim"] = { 2, 0, 13, 46 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 46 },
			["Maddlexie|pagle"] = { 1, 0, 5, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 9, 29, 131 },
			["Piratepete|raden"] = { 7, 3, 127, 46 },
			["Cconsequence|raden"] = { 7, 2, 22, 128 },
			["Dominis|lei-shen"] = { 7, 1, 60, 296 },
			["Jumpercablez|raden"] = { 7, 1, 56, 274 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 118 },
			["Electabuzz|raden"] = { 2, 1, -2, 322 },
			["Jackelinc|pagle"] = { 1, 2, 10, 46 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 151 },
			["Chotter|pagle"] = { 0, 2, -17, 166 },
			["Nebupeach|nazgrim"] = { 2, 0, 13, 46 },
			["Pzychoze|lei-shen"] = { 0, 2, -18, 46 },
			["Maddlexie|pagle"] = { 1, 0, 5, 226 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 19, 16, 74, 296 },
			["Ginnette|raden"] = { 12, 15, 25, 1084 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 1048 },
			["Dat|raden"] = { 7, 19, -5, 959 },
			["Arianagrànde|raden"] = { 12, 12, 168, 1047 },
			["Cconsequence|raden"] = { 14, 10, -10, 128 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 1042 },
			["Blinnker|pagle"] = { 16, 6, -7, 1146 },
			["Jumpercablez|raden"] = { 12, 9, 75, 274 },
			["Pzychoze|lei-shen"] = { 13, 8, 75, 46 },
			["Atreyuz|galakras"] = { 9, 11, 5, 1126 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 1157 },
			["Firegegg|pagle"] = { 2, 17, -8, 131 },
			["Slumpfoo|raden"] = { 8, 7, -3, 1016 },
			["Echodotx|raden"] = { 6, 8, 21, 1057 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 1187 },
			["Dohrow|pagle"] = { 6, 6, 31, 1191 },
			["Phöoba|pagle"] = { 6, 6, 13, 1192 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 946 },
			["Nebupeach|nazgrim"] = { 7, 3, 69, 46 },
			["Piratepete|raden"] = { 7, 3, 127, 46 },
			["Statticw|arugal-au"] = { 3, 6, -53, 975 },
			["Deadlifta|pagle"] = { 4, 4, 13, 1176 },
			["Forbes|pagle"] = { 7, 1, 55, 1047 },
			["Plum|raden"] = { 5, 3, 35, 1256 },
			["Promiseland|immerseus"] = { 0, 8, -94, 1050 },
			["Bigdkslams|raden"] = { 5, 2, 12, 1016 },
			["Boofed|raden"] = { 6, 1, -4, 1038 },
			["Fingrplay|raden"] = { 4, 3, 71, 1153 },
			["Livekirkly|raden"] = { 4, 3, 27, 1394 },
			["Nerdster|pagle"] = { 4, 3, 22, 1284 },
			["Nurfmedk|raden"] = { 5, 2, -15, 1291 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 946 },
			["Reckology|raden"] = { 5, 2, -13, 1291 },
			["Strikebike|pagle"] = { 4, 3, 80, 1284 },
			["Atiko|galakras"] = { 3, 3, -8, 1105 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 1113 },
			["Laddersavior|pagle"] = { 4, 2, -1, 1408 },
			["Lvl|raden"] = { 6, 0, 27, 970 },
			["Onepiecem|pagle"] = { 2, 4, 24, 946 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 118 },
			["Damacus|raden"] = { 5, 0, 23, 1211 },
			["Qrux|pagle"] = { 5, 0, 23, 1209 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 1148 },
			["Codiplay|pagle"] = { 2, 1, 8, 1286 },
			["Electabuzz|raden"] = { 2, 1, -2, 322 },
			["Euspy|raden"] = { 3, 0, 30, 946 },
			["Jackelinc|pagle"] = { 1, 2, 10, 46 },
			["Kushgodx|raden"] = { 3, 0, 20, 981 },
			["Mekimeij|raden"] = { 2, 1, 5, 1113 },
			["Nilio|raden"] = { 2, 1, 26, 1138 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 151 },
			["Reckington|raden"] = { 3, 0, 10, 1257 },
			["Riptdy|raden"] = { 3, 0, 28, 982 },
			["Savvy|immerseus"] = { 3, 0, 15, 1378 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 946 },
			["Tortaslayer|raden"] = { 3, 0, 10, 1257 },
			["Boltboy|raden"] = { 2, 0, 9, 1439 },
			["Chotter|pagle"] = { 0, 2, -17, 166 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 1126 },
			["Gamßezee|raden"] = { 2, 0, 9, 1023 },
			["Innoofirgize|raden"] = { 2, 0, 6, 1377 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 1210 },
			["Maddlexie|pagle"] = { 1, 0, 5, 226 },
		},
	},
}

