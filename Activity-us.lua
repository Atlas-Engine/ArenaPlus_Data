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
	built = 1797044390,
	builtText = "2026-12-11 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Promiseland|immerseus"] = { 5, 10, 34, 33 },
			["Cvs|raden"] = { 4, 3, 62, 29 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Promiseland|immerseus"] = { 5, 10, 34, 33 },
			["Cvs|raden"] = { 6, 3, 101, 29 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 89 },
			["Volcoom|pagle"] = { 0, 3, -20, 73 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 166 },
			["Nguyen|raden"] = { 2, 0, 19, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Promiseland|immerseus"] = { 5, 10, 34, 33 },
			["Cvs|raden"] = { 6, 3, 101, 29 },
			["Glinna|raden"] = { 6, 0, 24, 227 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 89 },
			["Volcoom|pagle"] = { 0, 3, -20, 73 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 166 },
			["Nguyen|raden"] = { 2, 0, 19, 166 },
			["Tamerak|raden"] = { 0, 2, -22, 195 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 206 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 195 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Promiseland|immerseus"] = { 5, 10, 34, 33 },
			["Cvs|raden"] = { 6, 3, 101, 29 },
			["Glinna|raden"] = { 6, 0, 24, 227 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 89 },
			["Volcoom|pagle"] = { 0, 3, -20, 73 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 166 },
			["Nguyen|raden"] = { 2, 0, 19, 166 },
			["Strikebike|pagle"] = { 2, 0, 44, 436 },
			["Tamerak|raden"] = { 0, 2, -22, 195 },
			["Zappytits|galakras"] = { 2, 0, 21, 419 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 206 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 195 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 26, 27, -81, 1040 },
			["Stealurgirl|raden"] = { 26, 27, -81, 1040 },
			["Zuragoo|pagle"] = { 24, 28, -33, 1036 },
			["Lunchmeat|nazgrim"] = { 20, 30, -51, 886 },
			["Reckington|raden"] = { 20, 3, 23, 1060 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 1059 },
			["Atreyuz|galakras"] = { 8, 14, -63, 1183 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 1195 },
			["Guanyîn|raden"] = { 13, 6, 61, 1126 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 1125 },
			["Drogon|immerseus"] = { 7, 11, 42, 1292 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 1292 },
			["Promiseland|immerseus"] = { 5, 10, 34, 33 },
			["Icarryhim|galakras"] = { 10, 4, 32, 1284 },
			["Stattic|arugal-au"] = { 7, 4, 23, 1041 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 886 },
			["Atiko|galakras"] = { 9, 1, 58, 1116 },
			["Ðmac|immerseus"] = { 3, 7, -50, 1235 },
			["Gelonad|raden"] = { 6, 4, 4, 1348 },
			["Horniaf|pagle"] = { 3, 7, -67, 1235 },
			["Cvs|raden"] = { 6, 3, 101, 29 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 1152 },
			["Nilio|raden"] = { 5, 4, 30, 1187 },
			["Reckology|raden"] = { 6, 3, 13, 1152 },
			["Tamerak|raden"] = { 4, 5, -2, 195 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 1092 },
			["Plum|raden"] = { 4, 3, 17, 1314 },
			["Glinna|raden"] = { 6, 0, 24, 227 },
			["Pablosanchez|raden"] = { 3, 3, 12, 1347 },
			["Donceno|nazgrim"] = { 2, 3, 2, 1346 },
			["Strikebike|pagle"] = { 4, 1, 89, 436 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 89 },
			["Afekz|immerseus"] = { 1, 2, 6, 1187 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 1314 },
			["Jujubeanz|raden"] = { 3, 0, 25, 1261 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 1276 },
			["Volcoom|pagle"] = { 0, 3, -20, 73 },
			["Bobdabull|pagle"] = { 1, 1, 15, 1337 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 166 },
			["Mufasaz|pagle"] = { 1, 1, 6, 1375 },
			["Nguyen|raden"] = { 2, 0, 19, 166 },
			["Savagedruid|pagle"] = { 1, 1, 5, 1354 },
			["Statticw|arugal-au"] = { 1, 1, 2, 1177 },
			["Zappytits|galakras"] = { 2, 0, 21, 419 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 206 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 195 },
			["Drazzuh|pagle"] = { 0, 1, -8, 1314 },
			["Headbusterz|pagle"] = { 0, 1, -7, 1365 },
		},
	},
}

