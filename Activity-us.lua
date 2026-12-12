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
	built = 1797037187,
	builtText = "2026-12-11 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cazzakzak|pagle"] = { 0, 2, 0, 46 },
			["Cvs|raden"] = { 2, 0, 39, 46 },
			["Nguyen|raden"] = { 2, 0, 19, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Glinna|raden"] = { 6, 0, 24, 107 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 46 },
			["Cvs|raden"] = { 2, 0, 39, 46 },
			["Nguyen|raden"] = { 2, 0, 19, 46 },
			["Tamerak|raden"] = { 0, 2, -22, 75 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 86 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 75 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glinna|raden"] = { 6, 0, 24, 107 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 46 },
			["Cvs|raden"] = { 2, 0, 39, 46 },
			["Nguyen|raden"] = { 2, 0, 19, 46 },
			["Strikebike|pagle"] = { 2, 0, 44, 316 },
			["Tamerak|raden"] = { 0, 2, -22, 75 },
			["Zappytits|galakras"] = { 2, 0, 21, 299 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 86 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 75 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glinna|raden"] = { 6, 0, 24, 107 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 46 },
			["Cvs|raden"] = { 2, 0, 39, 46 },
			["Nguyen|raden"] = { 2, 0, 19, 46 },
			["Strikebike|pagle"] = { 2, 0, 44, 316 },
			["Tamerak|raden"] = { 0, 2, -22, 75 },
			["Zappytits|galakras"] = { 2, 0, 21, 299 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 86 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 75 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 29, 31, -3, 916 },
			["Musician|raden"] = { 26, 27, -81, 919 },
			["Stealurgirl|raden"] = { 26, 27, -81, 920 },
			["Lunchmeat|nazgrim"] = { 20, 30, -51, 766 },
			["Reckington|raden"] = { 20, 3, 23, 939 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 939 },
			["Atreyuz|galakras"] = { 8, 14, -63, 1063 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 1075 },
			["Guanyîn|raden"] = { 13, 6, 61, 1006 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 1005 },
			["Drogon|immerseus"] = { 7, 11, 42, 1172 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 1172 },
			["Icarryhim|galakras"] = { 10, 4, 32, 1164 },
			["Glinna|raden"] = { 10, 3, 44, 107 },
			["Stattic|arugal-au"] = { 7, 4, 23, 921 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 766 },
			["Atiko|galakras"] = { 9, 1, 58, 996 },
			["Ðmac|immerseus"] = { 3, 7, -50, 1115 },
			["Gelonad|raden"] = { 6, 4, 4, 1228 },
			["Horniaf|pagle"] = { 3, 7, -67, 1115 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 1032 },
			["Nilio|raden"] = { 5, 4, 30, 1067 },
			["Reckology|raden"] = { 6, 3, 13, 1032 },
			["Tamerak|raden"] = { 4, 5, -2, 75 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 972 },
			["Jackelinc|pagle"] = { 4, 3, 57, 1333 },
			["Plum|raden"] = { 4, 3, 17, 1194 },
			["Sponsor|raden"] = { 2, 5, -51, 1337 },
			["Youcutebb|raden"] = { 2, 5, -46, 1336 },
			["Pablosanchez|raden"] = { 3, 3, 12, 1227 },
			["Donceno|nazgrim"] = { 2, 3, 2, 1226 },
			["Strikebike|pagle"] = { 4, 1, 89, 316 },
			["Afekz|immerseus"] = { 1, 2, 6, 1067 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 1194 },
			["Jujubeanz|raden"] = { 3, 0, 25, 1141 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 1156 },
			["Bobdabull|pagle"] = { 1, 1, 15, 1216 },
			["Cazzakzak|pagle"] = { 0, 2, 0, 46 },
			["Cvs|raden"] = { 2, 0, 39, 46 },
			["Dat|raden"] = { 0, 2, 0, 1372 },
			["Møønzx|galakras"] = { 2, 0, 3, 1375 },
			["Mufasaz|pagle"] = { 1, 1, 6, 1255 },
			["Nguyen|raden"] = { 2, 0, 19, 46 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 1369 },
			["Savagedruid|pagle"] = { 1, 1, 5, 1234 },
			["Statticw|arugal-au"] = { 1, 1, 2, 1057 },
			["Zappytits|galakras"] = { 2, 0, 21, 299 },
			["Zertraproze|immerseus"] = { 1, 1, -1, 86 },
			["Bichsluvsosa|pagle"] = { 0, 1, 0, 75 },
			["Drazzuh|pagle"] = { 0, 1, -8, 1194 },
			["Headbusterz|pagle"] = { 0, 1, -7, 1245 },
			["Herroo|galakras"] = { 0, 1, 0, 1358 },
			["Reflex|raden"] = { 0, 1, 0, 1345 },
			["Slumpfoo|raden"] = { 0, 1, -8, 1426 },
		},
	},
}

