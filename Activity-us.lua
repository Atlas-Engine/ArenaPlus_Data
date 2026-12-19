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
	built = 1797717590,
	builtText = "2026-12-19 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 1, 0, 9, 46 },
			["Firegegg|pagle"] = { 0, 1, -3, 46 },
			["Maddlexie|pagle"] = { 1, 0, 5, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 7, 1, 60, 116 },
			["Jumpercablez|raden"] = { 7, 1, 56, 94 },
			["Electabuzz|raden"] = { 2, 1, -2, 142 },
			["Cconsequence|raden"] = { 1, 0, 9, 46 },
			["Firegegg|pagle"] = { 0, 1, -3, 46 },
			["Maddlexie|pagle"] = { 1, 0, 5, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 7, 1, 60, 116 },
			["Jumpercablez|raden"] = { 7, 1, 56, 94 },
			["Electabuzz|raden"] = { 2, 1, -2, 142 },
			["Cconsequence|raden"] = { 1, 0, 9, 46 },
			["Firegegg|pagle"] = { 0, 1, -3, 46 },
			["Maddlexie|pagle"] = { 1, 0, 5, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 7, 1, 60, 116 },
			["Jumpercablez|raden"] = { 7, 1, 56, 94 },
			["Electabuzz|raden"] = { 2, 1, -2, 142 },
			["Cconsequence|raden"] = { 1, 0, 9, 46 },
			["Firegegg|pagle"] = { 0, 1, -3, 46 },
			["Maddlexie|pagle"] = { 1, 0, 5, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 19, 16, 74, 116 },
			["Ginnette|raden"] = { 12, 15, 25, 904 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 868 },
			["Dat|raden"] = { 7, 19, -5, 779 },
			["Arianagrànde|raden"] = { 12, 12, 168, 867 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 862 },
			["Blinnker|pagle"] = { 16, 6, -7, 966 },
			["Jumpercablez|raden"] = { 12, 9, 75, 94 },
			["Atreyuz|galakras"] = { 9, 11, 5, 946 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 977 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 946 },
			["Cconsequence|raden"] = { 8, 8, -23, 46 },
			["Slumpfoo|raden"] = { 8, 7, -3, 836 },
			["Echodotx|raden"] = { 6, 8, 21, 877 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 1008 },
			["Dohrow|pagle"] = { 6, 6, 31, 1011 },
			["Phöoba|pagle"] = { 6, 6, 13, 1012 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 766 },
			["Firegegg|pagle"] = { 0, 9, -40, 46 },
			["Statticw|arugal-au"] = { 3, 6, -53, 795 },
			["Deadlifta|pagle"] = { 4, 4, 13, 996 },
			["Forbes|pagle"] = { 7, 1, 55, 867 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 1076 },
			["Plum|raden"] = { 5, 3, 35, 1076 },
			["Promiseland|immerseus"] = { 0, 8, -94, 870 },
			["Bigdkslams|raden"] = { 5, 2, 12, 836 },
			["Boofed|raden"] = { 6, 1, -4, 858 },
			["Fingrplay|raden"] = { 4, 3, 71, 973 },
			["Livekirkly|raden"] = { 4, 3, 27, 1214 },
			["Nerdster|pagle"] = { 4, 3, 22, 1104 },
			["Nurfmedk|raden"] = { 5, 2, -15, 1111 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 766 },
			["Reckology|raden"] = { 5, 2, -13, 1111 },
			["Strikebike|pagle"] = { 4, 3, 80, 1104 },
			["Atiko|galakras"] = { 3, 3, -8, 925 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 933 },
			["Laddersavior|pagle"] = { 4, 2, -1, 1228 },
			["Lvl|raden"] = { 6, 0, 27, 791 },
			["Onepiecem|pagle"] = { 2, 4, 24, 766 },
			["Damacus|raden"] = { 5, 0, 23, 1031 },
			["Qrux|pagle"] = { 5, 0, 23, 1029 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 968 },
			["Codiplay|pagle"] = { 2, 1, 8, 1106 },
			["Electabuzz|raden"] = { 2, 1, -2, 142 },
			["Euspy|raden"] = { 3, 0, 30, 766 },
			["Kushgodx|raden"] = { 3, 0, 20, 801 },
			["Mekimeij|raden"] = { 2, 1, 5, 933 },
			["Nilio|raden"] = { 2, 1, 26, 958 },
			["Reckington|raden"] = { 3, 0, 10, 1077 },
			["Riptdy|raden"] = { 3, 0, 28, 802 },
			["Savvy|immerseus"] = { 3, 0, 15, 1198 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 766 },
			["Tortaslayer|raden"] = { 3, 0, 10, 1077 },
			["Boltboy|raden"] = { 2, 0, 9, 1259 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 946 },
			["Gamßezee|raden"] = { 2, 0, 9, 843 },
			["Innoofirgize|raden"] = { 2, 0, 6, 1197 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 1030 },
			["Maddlexie|pagle"] = { 1, 0, 5, 46 },
		},
	},
}

