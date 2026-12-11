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
	built = 1797030004,
	builtText = "2026-12-11 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Zappytits|galakras"] = { 2, 0, 21, 179 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Strikebike|pagle"] = { 2, 0, 44, 196 },
			["Zappytits|galakras"] = { 2, 0, 21, 179 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 4, -22, 646 },
			["Strikebike|pagle"] = { 2, 0, 44, 196 },
			["Ynweaver|nazgrim"] = { 2, 0, 29, 646 },
			["Zappytits|galakras"] = { 2, 0, 21, 179 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 28, 35, -62, 646 },
			["Zuragoo|pagle"] = { 29, 31, -3, 796 },
			["Musician|raden"] = { 26, 27, -81, 800 },
			["Stealurgirl|raden"] = { 26, 27, -81, 800 },
			["Regd|nazgrim"] = { 19, 8, 56, 1336 },
			["Reckington|raden"] = { 20, 3, 23, 820 },
			["Xntrixxz|arugal-au"] = { 20, 3, 22, 819 },
			["Atreyuz|galakras"] = { 8, 14, -63, 943 },
			["Dankenbrew|lei-shen"] = { 8, 14, -63, 955 },
			["Guanyîn|raden"] = { 13, 6, 61, 887 },
			["Raijinkumax|pagle"] = { 13, 6, 82, 885 },
			["Drogon|immerseus"] = { 7, 11, 42, 1052 },
			["Tharealnerds|pagle"] = { 7, 11, 23, 1052 },
			["Arator|nazgrim"] = { 10, 4, 40, 1331 },
			["Icarryhim|galakras"] = { 10, 4, 32, 1045 },
			["Stattic|arugal-au"] = { 7, 4, 23, 801 },
			["Ynweaver|nazgrim"] = { 7, 4, 39, 646 },
			["Atiko|galakras"] = { 9, 1, 58, 876 },
			["Ðmac|immerseus"] = { 3, 7, -50, 995 },
			["Gelonad|raden"] = { 6, 4, 4, 1108 },
			["Horniaf|pagle"] = { 3, 7, -67, 995 },
			["Gymsharkbadi|arugal-au"] = { 6, 3, 28, 912 },
			["Nilio|raden"] = { 5, 4, 30, 947 },
			["Reckology|raden"] = { 6, 3, 13, 912 },
			["Bettyrage|nazgrim"] = { 1, 6, -21, 852 },
			["Glinna|raden"] = { 4, 3, 20, 1274 },
			["Jackelinc|pagle"] = { 4, 3, 57, 1213 },
			["Plum|raden"] = { 4, 3, 17, 1074 },
			["Sponsor|raden"] = { 2, 5, -51, 1217 },
			["Tamerak|raden"] = { 4, 3, 20, 1074 },
			["Youcutebb|raden"] = { 2, 5, -46, 1217 },
			["Pablosanchez|raden"] = { 3, 3, 12, 1107 },
			["Donceno|nazgrim"] = { 2, 3, 2, 1107 },
			["Strikebike|pagle"] = { 4, 1, 89, 196 },
			["Møønzx|galakras"] = { 2, 2, -14, 1255 },
			["Afekz|immerseus"] = { 1, 2, 6, 947 },
			["Daburghcuz|pagle"] = { 1, 2, -28, 1074 },
			["Jujubeanz|raden"] = { 3, 0, 25, 1021 },
			["Mistafistuh|pagle"] = { 2, 1, 17, 1036 },
			["Bobdabull|pagle"] = { 1, 1, 15, 1097 },
			["Dat|raden"] = { 0, 2, 0, 1253 },
			["Kamikylol|pagle"] = { 2, 0, 24, 1416 },
			["Mufasaz|pagle"] = { 1, 1, 6, 1135 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 1250 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 1418 },
			["Savagedruid|pagle"] = { 1, 1, 5, 1114 },
			["Statticw|arugal-au"] = { 1, 1, 2, 937 },
			["Zappytits|galakras"] = { 2, 0, 21, 179 },
			["Drazzuh|pagle"] = { 0, 1, -8, 1074 },
			["Headbusterz|pagle"] = { 0, 1, -7, 1125 },
			["Herroo|galakras"] = { 0, 1, 0, 1238 },
			["Reflex|raden"] = { 0, 1, 0, 1225 },
			["Slumpfoo|raden"] = { 0, 1, -8, 1307 },
		},
	},
}

