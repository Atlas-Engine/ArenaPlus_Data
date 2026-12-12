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
	built = 1797040787,
	builtText = "2026-12-11 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Peakedintbc|pagle"] = { 2, 2, 3, 29 },
			["Volcoom|pagle"] = { 0, 3, -20, 13 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Glinna|raden"] = { 6, 0, 24, 167 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 29 },
			["Volcoom|pagle"] = { 0, 3, -20, 13 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 106 },
			["Cvs|raden"] = { 2, 0, 39, 106 },
			["Nguyen|raden"] = { 2, 0, 19, 106 },
			["Tamerak|raden"] = { 0, 2, -22, 135 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 146 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 135 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glinna|raden"] = { 6, 0, 24, 167 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 29 },
			["Volcoom|pagle"] = { 0, 3, -20, 13 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 106 },
			["Cvs|raden"] = { 2, 0, 39, 106 },
			["Nguyen|raden"] = { 2, 0, 19, 106 },
			["Tamerak|raden"] = { 0, 2, -22, 135 },
			["Zappytits|galakras"] = { 2, 0, 21, 359 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 146 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 135 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glinna|raden"] = { 6, 0, 24, 167 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 29 },
			["Volcoom|pagle"] = { 0, 3, -20, 13 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 106 },
			["Cvs|raden"] = { 2, 0, 39, 106 },
			["Nguyen|raden"] = { 2, 0, 19, 106 },
			["Strikebike|pagle"] = { 2, 0, 44, 376 },
			["Tamerak|raden"] = { 0, 2, -22, 135 },
			["Zappytits|galakras"] = { 2, 0, 21, 359 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 146 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 135 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Musician|raden"] = { 26, 27, -81, 979 },
			["Stealurgirl|raden"] = { 26, 27, -81, 980 },
			["Zuragoo|pagle"] = { 24, 28, -33, 976 },
			["Lunchmeat|nazgrim"] = { 20, 30, -51, 826 },
			["Reckington|raden"] = { 20, 3, 23, 999 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 999 },
			["Atreyuz|galakras"] = { 8, 14, -63, 1123 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 1135 },
			["Guanyîn|raden"] = { 13, 6, 61, 1066 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 1065 },
			["Drogon|immerseus"] = { 7, 11, 42, 1232 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 1232 },
			["Icarryhim|galakras"] = { 10, 4, 32, 1224 },
			["Stattic|arugal-au"] = { 7, 4, 23, 981 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 826 },
			["Atiko|galakras"] = { 9, 1, 58, 1056 },
			["Ðmac|immerseus"] = { 3, 7, -50, 1175 },
			["Gelonad|raden"] = { 6, 4, 4, 1288 },
			["Horniaf|pagle"] = { 3, 7, -67, 1175 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 1092 },
			["Nilio|raden"] = { 5, 4, 30, 1127 },
			["Reckology|raden"] = { 6, 3, 13, 1092 },
			["Tamerak|raden"] = { 4, 5, -2, 135 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 1032 },
			["Jackelinc|pagle"] = { 4, 3, 57, 1393 },
			["Plum|raden"] = { 4, 3, 17, 1254 },
			["Sponsor|raden"] = { 2, 5, -51, 1397 },
			["Youcutebb|raden"] = { 2, 5, -46, 1396 },
			["Glinna|raden"] = { 6, 0, 24, 167 },
			["Pablosanchez|raden"] = { 3, 3, 12, 1287 },
			["Donceno|nazgrim"] = { 2, 3, 2, 1286 },
			["Strikebike|pagle"] = { 4, 1, 89, 376 },
			["Peakedintbc|pagle"] = { 2, 2, 3, 29 },
			["Afekz|immerseus"] = { 1, 2, 6, 1127 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 1254 },
			["Jujubeanz|raden"] = { 3, 0, 25, 1201 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 1216 },
			["Volcoom|pagle"] = { 0, 3, -20, 13 },
			["Bobdabull|pagle"] = { 1, 1, 15, 1276 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 106 },
			["Cvs|raden"] = { 2, 0, 39, 106 },
			["Dat|raden"] = { 0, 2, 0, 1432 },
			["Møønzx|galakras"] = { 2, 0, 3, 1435 },
			["Mufasaz|pagle"] = { 1, 1, 6, 1315 },
			["Nguyen|raden"] = { 2, 0, 19, 106 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 1429 },
			["Savagedruid|pagle"] = { 1, 1, 5, 1294 },
			["Statticw|arugal-au"] = { 1, 1, 2, 1117 },
			["Zappytits|galakras"] = { 2, 0, 21, 359 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 146 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 135 },
			["Drazzuh|pagle"] = { 0, 1, -8, 1254 },
			["Headbusterz|pagle"] = { 0, 1, -7, 1305 },
			["Herroo|galakras"] = { 0, 1, 0, 1418 },
			["Reflex|raden"] = { 0, 1, 0, 1405 },
		},
	},
}

