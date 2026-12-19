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
	built = 1797721191,
	builtText = "2026-12-19 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 8, 32, 11 },
			["Cconsequence|raden"] = { 6, 2, 13, 8 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 31 },
			["Chotter|pagle"] = { 0, 2, -17, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 9, 29, 11 },
			["Cconsequence|raden"] = { 7, 2, 22, 8 },
			["Dominis|lei-shen"] = { 7, 1, 60, 176 },
			["Jumpercablez|raden"] = { 3, 0, 23, 154 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 31 },
			["Chotter|pagle"] = { 0, 2, -17, 46 },
			["Maddlexie|pagle"] = { 1, 0, 5, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 9, 29, 11 },
			["Cconsequence|raden"] = { 7, 2, 22, 8 },
			["Dominis|lei-shen"] = { 7, 1, 60, 176 },
			["Jumpercablez|raden"] = { 7, 1, 56, 154 },
			["Electabuzz|raden"] = { 2, 1, -2, 202 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 31 },
			["Chotter|pagle"] = { 0, 2, -17, 46 },
			["Maddlexie|pagle"] = { 1, 0, 5, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 9, 29, 11 },
			["Cconsequence|raden"] = { 7, 2, 22, 8 },
			["Dominis|lei-shen"] = { 7, 1, 60, 176 },
			["Jumpercablez|raden"] = { 7, 1, 56, 154 },
			["Electabuzz|raden"] = { 2, 1, -2, 202 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 31 },
			["Chotter|pagle"] = { 0, 2, -17, 46 },
			["Maddlexie|pagle"] = { 1, 0, 5, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 19, 16, 74, 176 },
			["Ginnette|raden"] = { 12, 15, 25, 964 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 928 },
			["Dat|raden"] = { 7, 19, -5, 839 },
			["Arianagrànde|raden"] = { 12, 12, 168, 927 },
			["Cconsequence|raden"] = { 14, 10, -10, 8 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 922 },
			["Blinnker|pagle"] = { 16, 6, -7, 1026 },
			["Jumpercablez|raden"] = { 12, 9, 75, 154 },
			["Atreyuz|galakras"] = { 9, 11, 5, 1006 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 1037 },
			["Firegegg|pagle"] = { 2, 17, -8, 11 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 1006 },
			["Slumpfoo|raden"] = { 8, 7, -3, 896 },
			["Echodotx|raden"] = { 6, 8, 21, 937 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 1068 },
			["Dohrow|pagle"] = { 6, 6, 31, 1071 },
			["Phöoba|pagle"] = { 6, 6, 13, 1072 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 826 },
			["Statticw|arugal-au"] = { 3, 6, -53, 855 },
			["Deadlifta|pagle"] = { 4, 4, 13, 1056 },
			["Forbes|pagle"] = { 7, 1, 55, 927 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 1136 },
			["Plum|raden"] = { 5, 3, 35, 1136 },
			["Promiseland|immerseus"] = { 0, 8, -94, 930 },
			["Bigdkslams|raden"] = { 5, 2, 12, 896 },
			["Boofed|raden"] = { 6, 1, -4, 918 },
			["Fingrplay|raden"] = { 4, 3, 71, 1033 },
			["Livekirkly|raden"] = { 4, 3, 27, 1274 },
			["Nerdster|pagle"] = { 4, 3, 22, 1164 },
			["Nurfmedk|raden"] = { 5, 2, -15, 1171 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 826 },
			["Reckology|raden"] = { 5, 2, -13, 1171 },
			["Strikebike|pagle"] = { 4, 3, 80, 1164 },
			["Atiko|galakras"] = { 3, 3, -8, 985 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 993 },
			["Laddersavior|pagle"] = { 4, 2, -1, 1288 },
			["Lvl|raden"] = { 6, 0, 27, 851 },
			["Onepiecem|pagle"] = { 2, 4, 24, 826 },
			["Damacus|raden"] = { 5, 0, 23, 1091 },
			["Qrux|pagle"] = { 5, 0, 23, 1089 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 1029 },
			["Codiplay|pagle"] = { 2, 1, 8, 1166 },
			["Electabuzz|raden"] = { 2, 1, -2, 202 },
			["Euspy|raden"] = { 3, 0, 30, 826 },
			["Kushgodx|raden"] = { 3, 0, 20, 861 },
			["Mekimeij|raden"] = { 2, 1, 5, 993 },
			["Nilio|raden"] = { 2, 1, 26, 1018 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 31 },
			["Reckington|raden"] = { 3, 0, 10, 1137 },
			["Riptdy|raden"] = { 3, 0, 28, 862 },
			["Savvy|immerseus"] = { 3, 0, 15, 1258 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 826 },
			["Tortaslayer|raden"] = { 3, 0, 10, 1137 },
			["Boltboy|raden"] = { 2, 0, 9, 1319 },
			["Chotter|pagle"] = { 0, 2, -17, 46 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 1006 },
			["Gamßezee|raden"] = { 2, 0, 9, 903 },
			["Innoofirgize|raden"] = { 2, 0, 6, 1257 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 1090 },
			["Maddlexie|pagle"] = { 1, 0, 5, 106 },
		},
	},
}

