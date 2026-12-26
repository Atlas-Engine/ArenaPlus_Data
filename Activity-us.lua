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
	built = 1798246788,
	builtText = "2026-12-25 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Guttaww|raden"] = { 3, 0, 58, 36 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 36 },
			["Ggodg|pagle"] = { 0, 2, 0, 14 },
			["Superheal|nazgrim"] = { 0, 2, -10, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Saintarmor|pagle"] = { 3, 6, -43, 168 },
			["Charleez|nazgrim"] = { 5, 0, 34, 153 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 154 },
			["Guttaww|raden"] = { 3, 0, 58, 36 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 178 },
			["Crossottar|pagle"] = { 1, 1, 21, 78 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 36 },
			["Ggodg|pagle"] = { 0, 2, 0, 14 },
			["Superheal|nazgrim"] = { 0, 2, -10, 45 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 66 },
			["Jackelinc|pagle"] = { 0, 1, -9, 95 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 76 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 7, 8, 97, 78 },
			["Guttaww|raden"] = { 9, 6, 180, 36 },
			["Saintarmor|pagle"] = { 8, 7, -23, 168 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 196 },
			["Charleez|nazgrim"] = { 5, 0, 34, 153 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 154 },
			["Nerdster|pagle"] = { 3, 2, 19, 216 },
			["Dankorbs|pagle"] = { 4, 0, 24, 216 },
			["Ggodg|pagle"] = { 1, 3, 19, 14 },
			["Zappytits|galakras"] = { 3, 1, 24, 252 },
			["Aarôn|raden"] = { 2, 1, -8, 216 },
			["Çøld|pagle"] = { 2, 1, 33, 296 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 178 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 36 },
			["Superheal|nazgrim"] = { 0, 2, -10, 45 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 66 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 229 },
			["Jackelinc|pagle"] = { 0, 1, -9, 95 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 76 },
			["Shanktits|galakras"] = { 0, 1, -3, 216 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 216 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 21, 19, 254, 78 },
			["Guttaww|raden"] = { 9, 6, 180, 36 },
			["Saintarmor|pagle"] = { 8, 7, -23, 168 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 196 },
			["Charleez|nazgrim"] = { 5, 0, 34, 153 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 154 },
			["Nerdster|pagle"] = { 3, 2, 19, 216 },
			["Dankorbs|pagle"] = { 4, 0, 24, 216 },
			["Ggodg|pagle"] = { 1, 3, 19, 14 },
			["Zappytits|galakras"] = { 3, 1, 24, 252 },
			["Aarôn|raden"] = { 2, 1, -8, 216 },
			["Çøld|pagle"] = { 2, 1, 33, 296 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 178 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 36 },
			["Superheal|nazgrim"] = { 0, 2, -10, 45 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 66 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 229 },
			["Jackelinc|pagle"] = { 0, 1, -9, 95 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 76 },
			["Shanktits|galakras"] = { 0, 1, -3, 216 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 216 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 21, 19, 254, 78 },
			["Roaches|raden"] = { 15, 10, 84, 1015 },
			["Cconsequence|raden"] = { 14, 8, -20, 1100 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 1217 },
			["Miposhká|lei-shen"] = { 5, 13, 74, 196 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 1060 },
			["Zuragoo|pagle"] = { 5, 12, -25, 1062 },
			["Jujubeanz|raden"] = { 4, 12, -54, 1094 },
			["Guttaww|raden"] = { 9, 6, 180, 36 },
			["Saintarmor|pagle"] = { 8, 7, -23, 168 },
			["Piratepete|raden"] = { 7, 6, 55, 936 },
			["Daddypompum|raden"] = { 11, 1, 104, 1180 },
			["Spongeboby|pagle"] = { 11, 1, 52, 1178 },
			["Echodotx|raden"] = { 5, 6, 22, 1027 },
			["Ggodg|pagle"] = { 2, 9, 15, 14 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 1116 },
			["Statticw|arugal-au"] = { 7, 4, 25, 1116 },
			["Mikaylaa|raden"] = { 5, 5, -10, 1116 },
			["Brètt|raden"] = { 2, 7, 31, 1090 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 1192 },
			["Dankorbs|pagle"] = { 5, 3, 15, 216 },
			["Zheani|raden"] = { 2, 6, -40, 1127 },
			["Deedaniels|raden"] = { 2, 4, -19, 953 },
			["Savvy|immerseus"] = { 2, 4, 30, 1296 },
			["Charleez|nazgrim"] = { 5, 0, 34, 153 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 1088 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 154 },
			["Nerdster|pagle"] = { 3, 2, 19, 216 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 1224 },
			["Champlock|raden"] = { 1, 3, -9, 1198 },
			["Euspy|raden"] = { 4, 0, 56, 1343 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 936 },
			["Someidiot|raden"] = { 1, 3, -13, 1197 },
			["Stattic|arugal-au"] = { 4, 0, 22, 1082 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 936 },
			["Zappytits|galakras"] = { 3, 1, 24, 252 },
			["Aarôn|raden"] = { 2, 1, -8, 216 },
			["Çøld|pagle"] = { 2, 1, 33, 296 },
			["Dominis|lei-shen"] = { 1, 2, 5, 1102 },
			["Feeldarkness|pagle"] = { 2, 1, 27, 36 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 936 },
			["Wongers|raden"] = { 1, 2, -4, 1103 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 178 },
			["Dankenelf|pagle"] = { 0, 2, -21, 1292 },
			["Superheal|nazgrim"] = { 0, 2, -10, 45 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 66 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 229 },
			["Jackelinc|pagle"] = { 0, 1, -9, 95 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 76 },
			["Shanktits|galakras"] = { 0, 1, -3, 216 },
			["Steezy|raden"] = { 0, 1, -8, 1116 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 216 },
		},
	},
}

