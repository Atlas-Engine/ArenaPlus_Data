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
	built = 1798253992,
	builtText = "2026-12-25 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Tamerac|raden"] = { 2, 1, -6, 34 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 17 },
			["Theweave|raden"] = { 2, 0, 20, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Guttaww|raden"] = { 3, 2, 58, 80 },
			["Tamerac|raden"] = { 2, 1, -6, 34 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 156 },
			["Ggodg|pagle"] = { 0, 2, 0, 134 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 17 },
			["Superheal|nazgrim"] = { 0, 2, -10, 165 },
			["Theweave|raden"] = { 2, 0, 20, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Guttaww|raden"] = { 9, 8, 180, 80 },
			["Saintarmor|pagle"] = { 8, 7, -23, 288 },
			["Crossottar|pagle"] = { 6, 6, 106, 198 },
			["Miposhká|lei-shen"] = { 3, 8, 35, 316 },
			["Charleez|nazgrim"] = { 5, 0, 34, 273 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 274 },
			["Nerdster|pagle"] = { 3, 2, 19, 336 },
			["Dankorbs|pagle"] = { 4, 0, 24, 336 },
			["Ggodg|pagle"] = { 1, 3, 19, 134 },
			["Aarôn|raden"] = { 2, 1, -8, 336 },
			["Tamerac|raden"] = { 2, 1, -6, 34 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 298 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 156 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 17 },
			["Superheal|nazgrim"] = { 0, 2, -10, 165 },
			["Theweave|raden"] = { 2, 0, 20, 18 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 186 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 349 },
			["Jackelinc|pagle"] = { 0, 1, -9, 215 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 196 },
			["Shanktits|galakras"] = { 0, 1, -3, 336 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 336 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 21, 19, 254, 198 },
			["Guttaww|raden"] = { 9, 8, 180, 80 },
			["Saintarmor|pagle"] = { 8, 7, -23, 288 },
			["Miposhká|lei-shen"] = { 3, 9, 35, 316 },
			["Charleez|nazgrim"] = { 5, 0, 34, 273 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 274 },
			["Nerdster|pagle"] = { 3, 2, 19, 336 },
			["Dankorbs|pagle"] = { 4, 0, 24, 336 },
			["Ggodg|pagle"] = { 1, 3, 19, 134 },
			["Zappytits|galakras"] = { 3, 1, 24, 372 },
			["Aarôn|raden"] = { 2, 1, -8, 336 },
			["Çøld|pagle"] = { 2, 1, 33, 416 },
			["Tamerac|raden"] = { 2, 1, -6, 34 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 298 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 156 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 17 },
			["Superheal|nazgrim"] = { 0, 2, -10, 165 },
			["Theweave|raden"] = { 2, 0, 20, 18 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 186 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 349 },
			["Jackelinc|pagle"] = { 0, 1, -9, 215 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 196 },
			["Shanktits|galakras"] = { 0, 1, -3, 336 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 336 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 21, 19, 254, 198 },
			["Roaches|raden"] = { 15, 10, 84, 1135 },
			["Cconsequence|raden"] = { 14, 8, -20, 1220 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 1337 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 1180 },
			["Guttaww|raden"] = { 9, 8, 180, 80 },
			["Zuragoo|pagle"] = { 5, 12, -25, 1182 },
			["Jujubeanz|raden"] = { 4, 12, -54, 1214 },
			["Miposhká|lei-shen"] = { 4, 11, 50, 316 },
			["Saintarmor|pagle"] = { 8, 7, -23, 288 },
			["Piratepete|raden"] = { 7, 6, 55, 1056 },
			["Daddypompum|raden"] = { 11, 1, 104, 1300 },
			["Spongeboby|pagle"] = { 11, 1, 52, 1299 },
			["Echodotx|raden"] = { 5, 6, 22, 1147 },
			["Ggodg|pagle"] = { 2, 9, 15, 134 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 1236 },
			["Statticw|arugal-au"] = { 7, 4, 25, 1236 },
			["Mikaylaa|raden"] = { 5, 5, -10, 1236 },
			["Brètt|raden"] = { 2, 7, 31, 1210 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 1312 },
			["Dankorbs|pagle"] = { 5, 3, 15, 336 },
			["Zheani|raden"] = { 2, 6, -40, 1247 },
			["Deedaniels|raden"] = { 2, 4, -19, 1073 },
			["Charleez|nazgrim"] = { 5, 0, 34, 273 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 1209 },
			["Lukexl|nazgrim"] = { 5, 0, 37, 274 },
			["Nerdster|pagle"] = { 3, 2, 19, 336 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 1344 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 1056 },
			["Stattic|arugal-au"] = { 4, 0, 22, 1202 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 1056 },
			["Zappytits|galakras"] = { 3, 1, 24, 372 },
			["Aarôn|raden"] = { 2, 1, -8, 336 },
			["Çøld|pagle"] = { 2, 1, 33, 416 },
			["Dominis|lei-shen"] = { 1, 2, 5, 1222 },
			["Savvy|immerseus"] = { 1, 2, 7, 1416 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 1056 },
			["Tamerac|raden"] = { 2, 1, -6, 34 },
			["Wongers|raden"] = { 1, 2, -4, 1223 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 298 },
			["Champlock|raden"] = { 1, 1, -1, 1318 },
			["Dankenelf|pagle"] = { 0, 2, -21, 1412 },
			["Feeldarkness|pagle"] = { 2, 0, 27, 156 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 17 },
			["Someidiot|raden"] = { 1, 1, -3, 1317 },
			["Superheal|nazgrim"] = { 0, 2, -10, 165 },
			["Theweave|raden"] = { 2, 0, 20, 18 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 186 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 349 },
			["Jackelinc|pagle"] = { 0, 1, -9, 215 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 196 },
			["Shanktits|galakras"] = { 0, 1, -3, 336 },
			["Steezy|raden"] = { 0, 1, -8, 1236 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 336 },
		},
	},
}

