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
	built = 1797713986,
	builtText = "2026-12-19 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 7, 1, 60, 56 },
			["Jumpercablez|raden"] = { 3, 0, 23, 34 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 7, 1, 60, 56 },
			["Jumpercablez|raden"] = { 7, 1, 56, 34 },
			["Electabuzz|raden"] = { 2, 1, -2, 82 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 7, 1, 60, 56 },
			["Jumpercablez|raden"] = { 7, 1, 56, 34 },
			["Electabuzz|raden"] = { 2, 1, -2, 82 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 5, 16, -5, 719 },
			["Dominis|lei-shen"] = { 7, 1, 60, 56 },
			["Jumpercablez|raden"] = { 7, 1, 56, 34 },
			["Nebuboom|nazgrim"] = { 1, 7, -7, 706 },
			["Nurfthemonk|raden"] = { 6, 0, 33, 706 },
			["Onepiecem|pagle"] = { 2, 4, 24, 706 },
			["Electabuzz|raden"] = { 2, 1, -2, 82 },
			["Euspy|raden"] = { 3, 0, 30, 706 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 19, 16, 74, 56 },
			["Ginnette|raden"] = { 12, 15, 25, 844 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 808 },
			["Dat|raden"] = { 7, 19, -5, 719 },
			["Arianagrànde|raden"] = { 12, 12, 168, 807 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 802 },
			["Blinnker|pagle"] = { 16, 6, -7, 905 },
			["Jumpercablez|raden"] = { 12, 9, 75, 34 },
			["Atreyuz|galakras"] = { 9, 11, 5, 886 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 917 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 886 },
			["Cconsequence|raden"] = { 7, 8, -32, 733 },
			["Slumpfoo|raden"] = { 8, 7, -3, 776 },
			["Echodotx|raden"] = { 6, 8, 21, 817 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 947 },
			["Dohrow|pagle"] = { 6, 6, 31, 951 },
			["Phöoba|pagle"] = { 6, 6, 13, 952 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 706 },
			["Statticw|arugal-au"] = { 3, 6, -53, 735 },
			["Deadlifta|pagle"] = { 4, 4, 13, 936 },
			["Firegegg|pagle"] = { 0, 8, -37, 808 },
			["Forbes|pagle"] = { 7, 1, 55, 807 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 1016 },
			["Plum|raden"] = { 5, 3, 35, 1016 },
			["Promiseland|immerseus"] = { 0, 8, -94, 810 },
			["Bigdkslams|raden"] = { 5, 2, 12, 776 },
			["Boofed|raden"] = { 6, 1, -4, 798 },
			["Fingrplay|raden"] = { 4, 3, 71, 913 },
			["Livekirkly|raden"] = { 4, 3, 27, 1154 },
			["Nerdster|pagle"] = { 4, 3, 22, 1044 },
			["Nurfmedk|raden"] = { 5, 2, -15, 1051 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 706 },
			["Reckology|raden"] = { 5, 2, -13, 1051 },
			["Strikebike|pagle"] = { 4, 3, 80, 1044 },
			["Atiko|galakras"] = { 3, 3, -8, 865 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 873 },
			["Laddersavior|pagle"] = { 4, 2, -1, 1168 },
			["Lvl|raden"] = { 6, 0, 27, 730 },
			["Onepiecem|pagle"] = { 2, 4, 24, 706 },
			["Damacus|raden"] = { 5, 0, 23, 971 },
			["Qrux|pagle"] = { 5, 0, 23, 969 },
			["Blankisa|raden"] = { 1, 3, -14, 1410 },
			["Nikotina|galakras"] = { 1, 3, -7, 1418 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 908 },
			["Codiplay|pagle"] = { 2, 1, 8, 1046 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 1381 },
			["Electabuzz|raden"] = { 2, 1, -2, 82 },
			["Euspy|raden"] = { 3, 0, 30, 706 },
			["Kushgodx|raden"] = { 3, 0, 20, 741 },
			["Mekimeij|raden"] = { 2, 1, 5, 873 },
			["Nilio|raden"] = { 2, 1, 26, 898 },
			["Reckington|raden"] = { 3, 0, 10, 1017 },
			["Riptdy|raden"] = { 3, 0, 28, 742 },
			["Savvy|immerseus"] = { 3, 0, 15, 1138 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 706 },
			["Tortaslayer|raden"] = { 3, 0, 10, 1017 },
			["Zappytits|galakras"] = { 3, 0, 25, 1391 },
			["Boltboy|raden"] = { 2, 0, 9, 1199 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 886 },
			["Gamßezee|raden"] = { 2, 0, 9, 783 },
			["Innoofirgize|raden"] = { 2, 0, 6, 1137 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 970 },
		},
	},
}

