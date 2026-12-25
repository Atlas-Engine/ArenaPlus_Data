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
	built = 1798235989,
	builtText = "2026-12-25 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Guttaww|raden"] = { 6, 6, 122, 31 },
			["Miposhká|lei-shen"] = { 3, 8, 35, 16 },
			["Crossottar|pagle"] = { 5, 5, 85, 36 },
			["Saintarmor|pagle"] = { 5, 1, 20, 36 },
			["Nerdster|pagle"] = { 3, 2, 19, 36 },
			["Dankorbs|pagle"] = { 4, 0, 24, 36 },
			["Aarôn|raden"] = { 2, 1, -8, 36 },
			["Ggodg|pagle"] = { 1, 1, 19, 36 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 49 },
			["Shanktits|galakras"] = { 0, 1, -3, 36 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 6, 7, 76, 36 },
			["Guttaww|raden"] = { 6, 6, 122, 31 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 16 },
			["Saintarmor|pagle"] = { 5, 1, 20, 36 },
			["Nerdster|pagle"] = { 3, 2, 19, 36 },
			["Dankorbs|pagle"] = { 4, 0, 24, 36 },
			["Zappytits|galakras"] = { 3, 1, 24, 72 },
			["Aarôn|raden"] = { 2, 1, -8, 36 },
			["Çøld|pagle"] = { 2, 1, 33, 116 },
			["Ggodg|pagle"] = { 1, 1, 19, 36 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 49 },
			["Shanktits|galakras"] = { 0, 1, -3, 36 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 36 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 19, 18, 220, 36 },
			["Guttaww|raden"] = { 6, 6, 122, 31 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 16 },
			["Saintarmor|pagle"] = { 5, 1, 20, 36 },
			["Nerdster|pagle"] = { 3, 2, 19, 36 },
			["Dankorbs|pagle"] = { 4, 0, 24, 36 },
			["Zappytits|galakras"] = { 3, 1, 24, 72 },
			["Aarôn|raden"] = { 2, 1, -8, 36 },
			["Çøld|pagle"] = { 2, 1, 33, 116 },
			["Ggodg|pagle"] = { 1, 1, 19, 36 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 49 },
			["Shanktits|galakras"] = { 0, 1, -3, 36 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 36 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 20, 18, 233, 36 },
			["Guttaww|raden"] = { 6, 6, 122, 31 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 16 },
			["Saintarmor|pagle"] = { 5, 1, 20, 36 },
			["Nerdster|pagle"] = { 3, 2, 19, 36 },
			["Dankorbs|pagle"] = { 4, 0, 24, 36 },
			["Zappytits|galakras"] = { 3, 1, 24, 72 },
			["Aarôn|raden"] = { 2, 1, -8, 36 },
			["Çøld|pagle"] = { 2, 1, 33, 116 },
			["Ggodg|pagle"] = { 1, 1, 19, 36 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 49 },
			["Shanktits|galakras"] = { 0, 1, -3, 36 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 36 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 20, 18, 233, 36 },
			["Roaches|raden"] = { 15, 10, 84, 835 },
			["Cconsequence|raden"] = { 15, 8, -17, 920 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 1037 },
			["Miposhká|lei-shen"] = { 5, 13, 74, 16 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 880 },
			["Zuragoo|pagle"] = { 5, 12, -25, 882 },
			["Jujubeanz|raden"] = { 4, 12, -54, 914 },
			["Piratepete|raden"] = { 7, 6, 55, 756 },
			["Daddypompum|raden"] = { 11, 1, 104, 1000 },
			["Guttaww|raden"] = { 6, 6, 122, 31 },
			["Spongeboby|pagle"] = { 11, 1, 52, 998 },
			["Echodotx|raden"] = { 5, 6, 22, 847 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 936 },
			["Statticw|arugal-au"] = { 7, 4, 25, 936 },
			["Mikaylaa|raden"] = { 5, 5, -10, 936 },
			["Stattic|arugal-au"] = { 10, 0, 42, 902 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 756 },
			["Brètt|raden"] = { 2, 7, 31, 910 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 1012 },
			["Ggodg|pagle"] = { 2, 7, 15, 36 },
			["Dankorbs|pagle"] = { 5, 3, 15, 36 },
			["Zheani|raden"] = { 2, 6, -40, 947 },
			["Deedaniels|raden"] = { 2, 4, -19, 773 },
			["Saintarmor|pagle"] = { 5, 1, 20, 36 },
			["Savvy|immerseus"] = { 2, 4, 30, 1116 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 908 },
			["Nerdster|pagle"] = { 3, 2, 19, 36 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 1044 },
			["Champlock|raden"] = { 1, 3, -9, 1018 },
			["Euspy|raden"] = { 4, 0, 56, 1163 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 1247 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 756 },
			["Someidiot|raden"] = { 1, 3, -13, 1017 },
			["Zappytits|galakras"] = { 3, 1, 24, 72 },
			["Aarôn|raden"] = { 2, 1, -8, 36 },
			["Çøld|pagle"] = { 2, 1, 33, 116 },
			["Dominis|lei-shen"] = { 1, 2, 5, 922 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 1297 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 756 },
			["Totemzz|immerseus"] = { 0, 3, 0, 1336 },
			["Westjet|raden"] = { 1, 2, 5, 1296 },
			["Wongers|raden"] = { 1, 2, -4, 923 },
			["Dankenelf|pagle"] = { 0, 2, -21, 1112 },
			["Blankisa|raden"] = { 0, 1, -4, 1316 },
			["Chotter|pagle"] = { 0, 1, -1, 1352 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 49 },
			["Isabellee|raden"] = { 0, 1, -3, 1296 },
			["Mythologic|nazgrim"] = { 1, 0, 7, 1400 },
			["Shanktits|galakras"] = { 0, 1, -3, 36 },
			["Steezy|raden"] = { 0, 1, -8, 936 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 36 },
		},
	},
}

