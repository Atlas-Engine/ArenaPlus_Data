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
	built = 1797033611,
	builtText = "2026-12-11 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Glinna|raden"] = { 6, 0, 24, 47 },
			["Tamerak|raden"] = { 0, 2, -22, 15 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 26 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Glinna|raden"] = { 6, 0, 24, 47 },
			["Tamerak|raden"] = { 0, 2, -22, 15 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 26 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 15 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glinna|raden"] = { 6, 0, 24, 47 },
			["Strikebike|pagle"] = { 2, 0, 44, 256 },
			["Tamerak|raden"] = { 0, 2, -22, 15 },
			["Zappytits|galakras"] = { 2, 0, 21, 239 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 26 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 15 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glinna|raden"] = { 6, 0, 24, 47 },
			["Lunchmeat|nazgrim"] = { 0, 4, -22, 706 },
			["Strikebike|pagle"] = { 2, 0, 44, 256 },
			["Tamerak|raden"] = { 0, 2, -22, 15 },
			["Ynweaver|nazgrim"] = { 2, 0, 29, 706 },
			["Zappytits|galakras"] = { 2, 0, 21, 239 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 26 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 15 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 706 },
			["Zuragoo|pagle"] = { 29, 31, -3, 856 },
			["Musician|raden"] = { 26, 27, -81, 860 },
			["Stealurgirl|raden"] = { 26, 27, -81, 860 },
			["Regd|nazgrim"] = { 19, 8, 56, 1396 },
			["Reckington|raden"] = { 20, 3, 23, 880 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 879 },
			["Atreyuz|galakras"] = { 8, 14, -63, 1003 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 1015 },
			["Guanyîn|raden"] = { 13, 6, 61, 947 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 945 },
			["Drogon|immerseus"] = { 7, 11, 42, 1113 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 1112 },
			["Arator|nazgrim"] = { 10, 4, 40, 1391 },
			["Icarryhim|galakras"] = { 10, 4, 32, 1105 },
			["Glinna|raden"] = { 10, 3, 44, 47 },
			["Stattic|arugal-au"] = { 7, 4, 23, 861 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 706 },
			["Atiko|galakras"] = { 9, 1, 58, 936 },
			["Ðmac|immerseus"] = { 3, 7, -50, 1055 },
			["Gelonad|raden"] = { 6, 4, 4, 1168 },
			["Horniaf|pagle"] = { 3, 7, -67, 1056 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 972 },
			["Nilio|raden"] = { 5, 4, 30, 1008 },
			["Reckology|raden"] = { 6, 3, 13, 972 },
			["Tamerak|raden"] = { 4, 5, -2, 15 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 912 },
			["Jackelinc|pagle"] = { 4, 3, 57, 1273 },
			["Plum|raden"] = { 4, 3, 17, 1134 },
			["Sponsor|raden"] = { 2, 5, -51, 1277 },
			["Youcutebb|raden"] = { 2, 5, -46, 1277 },
			["Pablosanchez|raden"] = { 3, 3, 12, 1167 },
			["Donceno|nazgrim"] = { 2, 3, 2, 1167 },
			["Strikebike|pagle"] = { 4, 1, 89, 256 },
			["Møønzx|galakras"] = { 2, 2, -14, 1315 },
			["Afekz|immerseus"] = { 1, 2, 6, 1007 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 1134 },
			["Jujubeanz|raden"] = { 3, 0, 25, 1082 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 1097 },
			["Bobdabull|pagle"] = { 1, 1, 15, 1157 },
			["Dat|raden"] = { 0, 2, 0, 1313 },
			["Mufasaz|pagle"] = { 1, 1, 6, 1195 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 1310 },
			["Savagedruid|pagle"] = { 1, 1, 5, 1174 },
			["Statticw|arugal-au"] = { 1, 1, 2, 997 },
			["Zappytits|galakras"] = { 2, 0, 21, 239 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 26 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 15 },
			["Drazzuh|pagle"] = { 0, 1, -8, 1134 },
			["Headbusterz|pagle"] = { 0, 1, -7, 1185 },
			["Herroo|galakras"] = { 0, 1, 0, 1298 },
			["Reflex|raden"] = { 0, 1, 0, 1285 },
			["Slumpfoo|raden"] = { 0, 1, -8, 1367 },
		},
	},
}

