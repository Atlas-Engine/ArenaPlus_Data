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
	built = 1797724791,
	builtText = "2026-12-19 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Wowamazingcc|raden"] = { 6, 0, 31, 58 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 9, 29, 71 },
			["Cconsequence|raden"] = { 7, 2, 22, 68 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 58 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 91 },
			["Chotter|pagle"] = { 0, 2, -17, 106 },
			["Maddlexie|pagle"] = { 1, 0, 5, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 9, 29, 71 },
			["Cconsequence|raden"] = { 7, 2, 22, 68 },
			["Dominis|lei-shen"] = { 7, 1, 60, 236 },
			["Jumpercablez|raden"] = { 7, 1, 56, 214 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 58 },
			["Electabuzz|raden"] = { 2, 1, -2, 262 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 91 },
			["Chotter|pagle"] = { 0, 2, -17, 106 },
			["Maddlexie|pagle"] = { 1, 0, 5, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Firegegg|pagle"] = { 2, 9, 29, 71 },
			["Cconsequence|raden"] = { 7, 2, 22, 68 },
			["Dominis|lei-shen"] = { 7, 1, 60, 236 },
			["Jumpercablez|raden"] = { 7, 1, 56, 214 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 58 },
			["Electabuzz|raden"] = { 2, 1, -2, 262 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 91 },
			["Chotter|pagle"] = { 0, 2, -17, 106 },
			["Maddlexie|pagle"] = { 1, 0, 5, 166 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 19, 16, 74, 236 },
			["Ginnette|raden"] = { 12, 15, 25, 1024 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 988 },
			["Dat|raden"] = { 7, 19, -5, 899 },
			["Arianagrànde|raden"] = { 12, 12, 168, 987 },
			["Cconsequence|raden"] = { 14, 10, -10, 68 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 982 },
			["Blinnker|pagle"] = { 16, 6, -7, 1086 },
			["Jumpercablez|raden"] = { 12, 9, 75, 214 },
			["Atreyuz|galakras"] = { 9, 11, 5, 1066 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 1097 },
			["Firegegg|pagle"] = { 2, 17, -8, 71 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 1066 },
			["Slumpfoo|raden"] = { 8, 7, -3, 956 },
			["Echodotx|raden"] = { 6, 8, 21, 997 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 1128 },
			["Dohrow|pagle"] = { 6, 6, 31, 1131 },
			["Phöoba|pagle"] = { 6, 6, 13, 1132 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 886 },
			["Statticw|arugal-au"] = { 3, 6, -53, 915 },
			["Deadlifta|pagle"] = { 4, 4, 13, 1116 },
			["Forbes|pagle"] = { 7, 1, 55, 987 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 1196 },
			["Plum|raden"] = { 5, 3, 35, 1196 },
			["Promiseland|immerseus"] = { 0, 8, -94, 990 },
			["Bigdkslams|raden"] = { 5, 2, 12, 956 },
			["Boofed|raden"] = { 6, 1, -4, 978 },
			["Fingrplay|raden"] = { 4, 3, 71, 1093 },
			["Livekirkly|raden"] = { 4, 3, 27, 1334 },
			["Nerdster|pagle"] = { 4, 3, 22, 1224 },
			["Nurfmedk|raden"] = { 5, 2, -15, 1231 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 886 },
			["Reckology|raden"] = { 5, 2, -13, 1231 },
			["Strikebike|pagle"] = { 4, 3, 80, 1224 },
			["Atiko|galakras"] = { 3, 3, -8, 1045 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 1053 },
			["Laddersavior|pagle"] = { 4, 2, -1, 1348 },
			["Lvl|raden"] = { 6, 0, 27, 911 },
			["Onepiecem|pagle"] = { 2, 4, 24, 886 },
			["Wowamazingcc|raden"] = { 6, 0, 31, 58 },
			["Damacus|raden"] = { 5, 0, 23, 1151 },
			["Qrux|pagle"] = { 5, 0, 23, 1149 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 1089 },
			["Codiplay|pagle"] = { 2, 1, 8, 1226 },
			["Electabuzz|raden"] = { 2, 1, -2, 262 },
			["Euspy|raden"] = { 3, 0, 30, 886 },
			["Kushgodx|raden"] = { 3, 0, 20, 921 },
			["Mekimeij|raden"] = { 2, 1, 5, 1053 },
			["Nilio|raden"] = { 2, 1, 26, 1078 },
			["Oliverqueenn|galakras"] = { 0, 3, -12, 91 },
			["Reckington|raden"] = { 3, 0, 10, 1197 },
			["Riptdy|raden"] = { 3, 0, 28, 922 },
			["Savvy|immerseus"] = { 3, 0, 15, 1318 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 886 },
			["Tortaslayer|raden"] = { 3, 0, 10, 1197 },
			["Boltboy|raden"] = { 2, 0, 9, 1379 },
			["Chotter|pagle"] = { 0, 2, -17, 106 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 1066 },
			["Gamßezee|raden"] = { 2, 0, 9, 963 },
			["Innoofirgize|raden"] = { 2, 0, 6, 1317 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 1150 },
			["Maddlexie|pagle"] = { 1, 0, 5, 166 },
		},
	},
}

