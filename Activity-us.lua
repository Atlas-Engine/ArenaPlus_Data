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
	built = 1796950788,
	builtText = "2026-12-10 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 19, 8, 56, 15 },
			["Arator|nazgrim"] = { 10, 4, 40, 10 },
			["Lunchmeat|nazgrim"] = { 8, 5, -11, 46 },
			["Møønzx|galakras"] = { 0, 2, -17, 2 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 19, 8, 56, 15 },
			["Arator|nazgrim"] = { 10, 4, 40, 10 },
			["Lunchmeat|nazgrim"] = { 8, 5, -11, 46 },
			["Møønzx|galakras"] = { 7, 3, 29, 2 },
			["Sheerwill|pagle"] = { 7, 1, 23, 172 },
			["Kamikylol|pagle"] = { 2, 0, 24, 95 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 98 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 20, 10, 48, 15 },
			["Møønzx|galakras"] = { 16, 3, 64, 2 },
			["Sheerwill|pagle"] = { 14, 1, 42, 172 },
			["Arator|nazgrim"] = { 10, 4, 40, 10 },
			["Lunchmeat|nazgrim"] = { 8, 5, -11, 46 },
			["Jung|immerseus"] = { 1, 2, 9, 240 },
			["Kamikylol|pagle"] = { 2, 0, 24, 95 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 98 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 20, 10, 48, 15 },
			["Møønzx|galakras"] = { 16, 3, 64, 2 },
			["Sheerwill|pagle"] = { 14, 1, 42, 172 },
			["Arator|nazgrim"] = { 10, 4, 40, 10 },
			["Lunchmeat|nazgrim"] = { 8, 5, -11, 46 },
			["Drogon|immerseus"] = { 0, 5, -28, 378 },
			["Gomorrh|raden"] = { 5, 0, 81, 377 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 378 },
			["Jung|immerseus"] = { 1, 2, 9, 240 },
			["Kamikylol|pagle"] = { 2, 0, 24, 95 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 98 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 29, 7, 96, 2 },
			["Røach|raden"] = { 12, 20, -32, 1265 },
			["Regd|nazgrim"] = { 20, 10, 48, 15 },
			["Lunchmeat|nazgrim"] = { 10, 17, -37, 46 },
			["Atreyuz|galakras"] = { 10, 13, -40, 1107 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 1105 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 944 },
			["Reckology|raden"] = { 15, 6, 6, 943 },
			["Statticw|arugal-au"] = { 15, 5, 17, 899 },
			["Fingerplay|galakras"] = { 5, 10, 37, 1258 },
			["Moneymay|pagle"] = { 5, 10, -22, 1258 },
			["Sheerwill|pagle"] = { 14, 1, 42, 172 },
			["Arator|nazgrim"] = { 10, 4, 40, 10 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 843 },
			["Zuragoo|pagle"] = { 2, 11, -29, 772 },
			["Proudgoyim|raden"] = { 5, 6, 112, 1367 },
			["Chorizero|immerseus"] = { 4, 6, 22, 1401 },
			["Guanyîn|raden"] = { 6, 4, 1, 1083 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 1084 },
			["Electabuzz|raden"] = { 4, 5, -34, 1241 },
			["Pablosanchez|raden"] = { 4, 5, -23, 1238 },
			["Reckington|raden"] = { 9, 0, 22, 1088 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 1088 },
			["Dunkyb|raden"] = { 8, 0, 38, 1403 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 1125 },
			["Crepes|pagle"] = { 2, 4, 3, 766 },
			["Drogon|immerseus"] = { 0, 5, -28, 378 },
			["Fingérplay|galakras"] = { 3, 2, 4, 1167 },
			["Gomorrh|raden"] = { 5, 0, 81, 377 },
			["Lvl|raden"] = { 5, 0, 37, 1028 },
			["Nøved|pagle"] = { 3, 2, 25, 1169 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 1325 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 378 },
			["Verdex|raden"] = { 5, 0, 41, 946 },
			["Boofed|raden"] = { 4, 0, 20, 1365 },
			["Butthuff|pagle"] = { 0, 4, -17, 983 },
			["Chotter|pagle"] = { 2, 2, 28, 1200 },
			["Tamerak|raden"] = { 3, 1, 39, 1290 },
			["Blaggie|galakras"] = { 2, 1, 7, 1025 },
			["Brocodex|raden"] = { 0, 3, -21, 946 },
			["Codiplay|pagle"] = { 2, 1, 10, 843 },
			["Jung|immerseus"] = { 1, 2, 9, 240 },
			["Møonxz|raden"] = { 2, 1, 12, 1396 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 996 },
			["Icelancer|pagle"] = { 0, 2, -25, 1156 },
			["Jackelinc|pagle"] = { 1, 1, 19, 1381 },
			["Kamikylol|pagle"] = { 2, 0, 24, 95 },
			["Nguyen|raden"] = { 0, 2, -31, 946 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 98 },
			["Slumplord|raden"] = { 2, 0, 32, 1029 },
			["Supaawar|pagle"] = { 1, 1, 21, 1416 },
			["Ashkaash|raden"] = { 0, 1, -12, 1068 },
			["Farcough|galakras"] = { 0, 1, -5, 937 },
			["Kiluminati|pagle"] = { 0, 1, 0, 1034 },
			["Savvy|immerseus"] = { 1, 0, 4, 1308 },
			["Stattic|arugal-au"] = { 0, 1, -18, 878 },
			["Whisper|raden"] = { 0, 1, 0, 1306 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 766 },
		},
	},
}

