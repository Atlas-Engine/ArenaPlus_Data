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
	built = 1798239590,
	builtText = "2026-12-25 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Saintarmor|pagle"] = { 3, 6, -43, 48 },
			["Charleez|nazgrim"] = { 5, 0, 34, 33 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 34 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 58 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Saintarmor|pagle"] = { 8, 7, -23, 48 },
			["Guttaww|raden"] = { 6, 6, 122, 91 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 76 },
			["Crossottar|pagle"] = { 5, 5, 85, 96 },
			["Charleez|nazgrim"] = { 5, 0, 34, 33 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 34 },
			["Nerdster|pagle"] = { 3, 2, 19, 96 },
			["Dankorbs|pagle"] = { 4, 0, 24, 96 },
			["Zappytits|galakras"] = { 3, 1, 24, 132 },
			["Aarôn|raden"] = { 2, 1, -8, 96 },
			["Çøld|pagle"] = { 2, 1, 33, 176 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 58 },
			["Ggodg|pagle"] = { 1, 1, 19, 96 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 109 },
			["Shanktits|galakras"] = { 0, 1, -3, 96 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 96 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 19, 18, 220, 96 },
			["Saintarmor|pagle"] = { 8, 7, -23, 48 },
			["Guttaww|raden"] = { 6, 6, 122, 91 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 76 },
			["Charleez|nazgrim"] = { 5, 0, 34, 33 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 34 },
			["Nerdster|pagle"] = { 3, 2, 19, 96 },
			["Dankorbs|pagle"] = { 4, 0, 24, 96 },
			["Zappytits|galakras"] = { 3, 1, 24, 132 },
			["Aarôn|raden"] = { 2, 1, -8, 96 },
			["Çøld|pagle"] = { 2, 1, 33, 176 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 58 },
			["Ggodg|pagle"] = { 1, 1, 19, 96 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 109 },
			["Shanktits|galakras"] = { 0, 1, -3, 96 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 96 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 20, 18, 233, 96 },
			["Saintarmor|pagle"] = { 8, 7, -23, 48 },
			["Guttaww|raden"] = { 6, 6, 122, 91 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 76 },
			["Charleez|nazgrim"] = { 5, 0, 34, 33 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 34 },
			["Nerdster|pagle"] = { 3, 2, 19, 96 },
			["Dankorbs|pagle"] = { 4, 0, 24, 96 },
			["Zappytits|galakras"] = { 3, 1, 24, 132 },
			["Aarôn|raden"] = { 2, 1, -8, 96 },
			["Çøld|pagle"] = { 2, 1, 33, 176 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 58 },
			["Ggodg|pagle"] = { 1, 1, 19, 96 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 109 },
			["Shanktits|galakras"] = { 0, 1, -3, 96 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 96 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 20, 18, 233, 96 },
			["Roaches|raden"] = { 15, 10, 84, 895 },
			["Cconsequence|raden"] = { 14, 8, -20, 980 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 1097 },
			["Miposhká|lei-shen"] = { 5, 13, 74, 76 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 940 },
			["Zuragoo|pagle"] = { 5, 12, -25, 942 },
			["Jujubeanz|raden"] = { 4, 12, -54, 974 },
			["Saintarmor|pagle"] = { 8, 7, -23, 48 },
			["Piratepete|raden"] = { 7, 6, 55, 816 },
			["Daddypompum|raden"] = { 11, 1, 104, 1060 },
			["Guttaww|raden"] = { 6, 6, 122, 91 },
			["Spongeboby|pagle"] = { 11, 1, 52, 1059 },
			["Echodotx|raden"] = { 5, 6, 22, 907 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 996 },
			["Statticw|arugal-au"] = { 7, 4, 25, 996 },
			["Mikaylaa|raden"] = { 5, 5, -10, 996 },
			["Stattic|arugal-au"] = { 10, 0, 42, 962 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 816 },
			["Brètt|raden"] = { 2, 7, 31, 970 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 1072 },
			["Ggodg|pagle"] = { 2, 7, 15, 96 },
			["Dankorbs|pagle"] = { 5, 3, 15, 96 },
			["Zheani|raden"] = { 2, 6, -40, 1007 },
			["Deedaniels|raden"] = { 2, 4, -19, 833 },
			["Savvy|immerseus"] = { 2, 4, 30, 1176 },
			["Charleez|nazgrim"] = { 5, 0, 34, 33 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 969 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 34 },
			["Nerdster|pagle"] = { 3, 2, 19, 96 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 1104 },
			["Champlock|raden"] = { 1, 3, -9, 1078 },
			["Euspy|raden"] = { 4, 0, 56, 1223 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 1307 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 816 },
			["Someidiot|raden"] = { 1, 3, -13, 1077 },
			["Zappytits|galakras"] = { 3, 1, 24, 132 },
			["Aarôn|raden"] = { 2, 1, -8, 96 },
			["Çøld|pagle"] = { 2, 1, 33, 176 },
			["Dominis|lei-shen"] = { 1, 2, 5, 982 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 1357 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 816 },
			["Totemzz|immerseus"] = { 0, 3, 0, 1396 },
			["Westjet|raden"] = { 1, 2, 5, 1356 },
			["Wongers|raden"] = { 1, 2, -4, 983 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 58 },
			["Dankenelf|pagle"] = { 0, 2, -21, 1172 },
			["Blankisa|raden"] = { 0, 1, -4, 1376 },
			["Chotter|pagle"] = { 0, 1, -1, 1412 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 109 },
			["Isabellee|raden"] = { 0, 1, -3, 1356 },
			["Shanktits|galakras"] = { 0, 1, -3, 96 },
			["Steezy|raden"] = { 0, 1, -8, 996 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 96 },
		},
	},
}

