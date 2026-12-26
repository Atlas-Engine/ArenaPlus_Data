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
	built = 1798250391,
	builtText = "2026-12-25 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Guttaww|raden"] = { 0, 2, 0, 20 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guttaww|raden"] = { 3, 2, 58, 20 },
			["Crossottar|pagle"] = { 1, 1, 21, 138 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 96 },
			["Ggodg|pagle"] = { 0, 2, 0, 74 },
			["Superheal|nazgrim"] = { 0, 2, -10, 105 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 126 },
			["Jackelinc|pagle"] = { 0, 1, -9, 155 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 136 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guttaww|raden"] = { 9, 8, 180, 20 },
			["Saintarmor|pagle"] = { 8, 7, -23, 228 },
			["Crossottar|pagle"] = { 6, 6, 106, 138 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 256 },
			["Charleez|nazgrim"] = { 5, 0, 34, 213 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 214 },
			["Nerdster|pagle"] = { 3, 2, 19, 276 },
			["Dankorbs|pagle"] = { 4, 0, 24, 276 },
			["Ggodg|pagle"] = { 1, 3, 19, 74 },
			["Zappytits|galakras"] = { 3, 1, 24, 312 },
			["Aarôn|raden"] = { 2, 1, -8, 276 },
			["Çøld|pagle"] = { 2, 1, 33, 356 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 238 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 96 },
			["Superheal|nazgrim"] = { 0, 2, -10, 105 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 126 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 289 },
			["Jackelinc|pagle"] = { 0, 1, -9, 155 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 136 },
			["Shanktits|galakras"] = { 0, 1, -3, 276 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 276 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 21, 19, 254, 138 },
			["Guttaww|raden"] = { 9, 8, 180, 20 },
			["Saintarmor|pagle"] = { 8, 7, -23, 228 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 256 },
			["Charleez|nazgrim"] = { 5, 0, 34, 213 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 214 },
			["Nerdster|pagle"] = { 3, 2, 19, 276 },
			["Dankorbs|pagle"] = { 4, 0, 24, 276 },
			["Ggodg|pagle"] = { 1, 3, 19, 74 },
			["Zappytits|galakras"] = { 3, 1, 24, 312 },
			["Aarôn|raden"] = { 2, 1, -8, 276 },
			["Çøld|pagle"] = { 2, 1, 33, 356 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 238 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 96 },
			["Superheal|nazgrim"] = { 0, 2, -10, 105 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 126 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 289 },
			["Jackelinc|pagle"] = { 0, 1, -9, 155 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 136 },
			["Shanktits|galakras"] = { 0, 1, -3, 276 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 276 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 21, 19, 254, 138 },
			["Roaches|raden"] = { 15, 10, 84, 1075 },
			["Cconsequence|raden"] = { 14, 8, -20, 1160 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 1277 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 1120 },
			["Guttaww|raden"] = { 9, 8, 180, 20 },
			["Zuragoo|pagle"] = { 5, 12, -25, 1122 },
			["Jujubeanz|raden"] = { 4, 12, -54, 1154 },
			["Miposhká|lei-shen"] = { 4, 11, 50, 256 },
			["Saintarmor|pagle"] = { 8, 7, -23, 228 },
			["Piratepete|raden"] = { 7, 6, 55, 996 },
			["Daddypompum|raden"] = { 11, 1, 104, 1240 },
			["Spongeboby|pagle"] = { 11, 1, 52, 1239 },
			["Echodotx|raden"] = { 5, 6, 22, 1087 },
			["Ggodg|pagle"] = { 2, 9, 15, 74 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 1176 },
			["Statticw|arugal-au"] = { 7, 4, 25, 1176 },
			["Mikaylaa|raden"] = { 5, 5, -10, 1176 },
			["Brètt|raden"] = { 2, 7, 31, 1150 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 1252 },
			["Dankorbs|pagle"] = { 5, 3, 15, 276 },
			["Zheani|raden"] = { 2, 6, -40, 1187 },
			["Deedaniels|raden"] = { 2, 4, -19, 1013 },
			["Charleez|nazgrim"] = { 5, 0, 34, 213 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 1149 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 214 },
			["Nerdster|pagle"] = { 3, 2, 19, 276 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 1284 },
			["Champlock|raden"] = { 1, 3, -9, 1258 },
			["Euspy|raden"] = { 4, 0, 56, 1403 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 996 },
			["Someidiot|raden"] = { 1, 3, -13, 1257 },
			["Stattic|arugal-au"] = { 4, 0, 22, 1142 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 996 },
			["Zappytits|galakras"] = { 3, 1, 24, 312 },
			["Aarôn|raden"] = { 2, 1, -8, 276 },
			["Çøld|pagle"] = { 2, 1, 33, 356 },
			["Dominis|lei-shen"] = { 1, 2, 5, 1162 },
			["Savvy|immerseus"] = { 1, 2, 7, 1356 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 996 },
			["Wongers|raden"] = { 1, 2, -4, 1163 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 238 },
			["Dankenelf|pagle"] = { 0, 2, -21, 1352 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 96 },
			["Superheal|nazgrim"] = { 0, 2, -10, 105 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 126 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 289 },
			["Jackelinc|pagle"] = { 0, 1, -9, 155 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 136 },
			["Shanktits|galakras"] = { 0, 1, -3, 276 },
			["Steezy|raden"] = { 0, 1, -8, 1176 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 276 },
		},
	},
}

