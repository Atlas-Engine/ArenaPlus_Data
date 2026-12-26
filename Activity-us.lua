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
	built = 1798243190,
	builtText = "2026-12-25 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 1, 1, 21, 18 },
			["Jackelinc|pagle"] = { 0, 1, -9, 35 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Saintarmor|pagle"] = { 8, 7, -23, 108 },
			["Crossottar|pagle"] = { 6, 6, 106, 18 },
			["Guttaww|raden"] = { 6, 6, 122, 151 },
			["Miposhká|lei-shen"] = { 3, 8, 35, 136 },
			["Charleez|nazgrim"] = { 5, 0, 34, 93 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 94 },
			["Nerdster|pagle"] = { 3, 2, 19, 156 },
			["Dankorbs|pagle"] = { 4, 0, 24, 156 },
			["Aarôn|raden"] = { 2, 1, -8, 156 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 118 },
			["Ggodg|pagle"] = { 1, 1, 19, 156 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 169 },
			["Jackelinc|pagle"] = { 0, 1, -9, 35 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 16 },
			["Shanktits|galakras"] = { 0, 1, -3, 156 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 156 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 20, 19, 241, 18 },
			["Saintarmor|pagle"] = { 8, 7, -23, 108 },
			["Guttaww|raden"] = { 6, 6, 122, 151 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 136 },
			["Charleez|nazgrim"] = { 5, 0, 34, 93 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 94 },
			["Nerdster|pagle"] = { 3, 2, 19, 156 },
			["Dankorbs|pagle"] = { 4, 0, 24, 156 },
			["Zappytits|galakras"] = { 3, 1, 24, 192 },
			["Aarôn|raden"] = { 2, 1, -8, 156 },
			["Çøld|pagle"] = { 2, 1, 33, 236 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 118 },
			["Ggodg|pagle"] = { 1, 1, 19, 156 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 169 },
			["Jackelinc|pagle"] = { 0, 1, -9, 35 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 16 },
			["Shanktits|galakras"] = { 0, 1, -3, 156 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 156 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 21, 19, 254, 18 },
			["Saintarmor|pagle"] = { 8, 7, -23, 108 },
			["Guttaww|raden"] = { 6, 6, 122, 151 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 136 },
			["Charleez|nazgrim"] = { 5, 0, 34, 93 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 94 },
			["Nerdster|pagle"] = { 3, 2, 19, 156 },
			["Dankorbs|pagle"] = { 4, 0, 24, 156 },
			["Zappytits|galakras"] = { 3, 1, 24, 192 },
			["Aarôn|raden"] = { 2, 1, -8, 156 },
			["Çøld|pagle"] = { 2, 1, 33, 236 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 118 },
			["Ggodg|pagle"] = { 1, 1, 19, 156 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 169 },
			["Jackelinc|pagle"] = { 0, 1, -9, 35 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 16 },
			["Shanktits|galakras"] = { 0, 1, -3, 156 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 156 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 21, 19, 254, 18 },
			["Roaches|raden"] = { 15, 10, 84, 955 },
			["Cconsequence|raden"] = { 14, 8, -20, 1040 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 1157 },
			["Miposhká|lei-shen"] = { 5, 13, 74, 136 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 1000 },
			["Zuragoo|pagle"] = { 5, 12, -25, 1002 },
			["Jujubeanz|raden"] = { 4, 12, -54, 1034 },
			["Saintarmor|pagle"] = { 8, 7, -23, 108 },
			["Piratepete|raden"] = { 7, 6, 55, 876 },
			["Daddypompum|raden"] = { 11, 1, 104, 1120 },
			["Guttaww|raden"] = { 6, 6, 122, 151 },
			["Spongeboby|pagle"] = { 11, 1, 52, 1119 },
			["Echodotx|raden"] = { 5, 6, 22, 967 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 1056 },
			["Statticw|arugal-au"] = { 7, 4, 25, 1056 },
			["Mikaylaa|raden"] = { 5, 5, -10, 1056 },
			["Stattic|arugal-au"] = { 10, 0, 42, 1022 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 876 },
			["Brètt|raden"] = { 2, 7, 31, 1030 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 1132 },
			["Ggodg|pagle"] = { 2, 7, 15, 156 },
			["Dankorbs|pagle"] = { 5, 3, 15, 156 },
			["Zheani|raden"] = { 2, 6, -40, 1067 },
			["Deedaniels|raden"] = { 2, 4, -19, 893 },
			["Savvy|immerseus"] = { 2, 4, 30, 1236 },
			["Charleez|nazgrim"] = { 5, 0, 34, 93 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 1029 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 94 },
			["Nerdster|pagle"] = { 3, 2, 19, 156 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 1164 },
			["Champlock|raden"] = { 1, 3, -9, 1138 },
			["Euspy|raden"] = { 4, 0, 56, 1283 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 876 },
			["Someidiot|raden"] = { 1, 3, -13, 1137 },
			["Zappytits|galakras"] = { 3, 1, 24, 192 },
			["Aarôn|raden"] = { 2, 1, -8, 156 },
			["Çøld|pagle"] = { 2, 1, 33, 236 },
			["Dominis|lei-shen"] = { 1, 2, 5, 1042 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 1417 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 876 },
			["Westjet|raden"] = { 1, 2, 5, 1416 },
			["Wongers|raden"] = { 1, 2, -4, 1043 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 118 },
			["Dankenelf|pagle"] = { 0, 2, -21, 1232 },
			["Blankisa|raden"] = { 0, 1, -4, 1436 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 169 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 1367 },
			["Isabellee|raden"] = { 0, 1, -3, 1416 },
			["Jackelinc|pagle"] = { 0, 1, -9, 35 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 16 },
			["Shanktits|galakras"] = { 0, 1, -3, 156 },
			["Steezy|raden"] = { 0, 1, -8, 1056 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 156 },
		},
	},
}

