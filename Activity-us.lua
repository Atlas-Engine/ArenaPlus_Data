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
	built = 1796954391,
	builtText = "2026-12-10 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 5, 3, 30, 48 },
			["Glinna|raden"] = { 4, 3, 20, 14 },
			["Slumpfoo|raden"] = { 0, 1, -8, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 19, 8, 56, 75 },
			["Arator|nazgrim"] = { 10, 4, 40, 70 },
			["Lunchmeat|nazgrim"] = { 8, 5, -11, 106 },
			["Zuragoo|pagle"] = { 5, 3, 30, 48 },
			["Glinna|raden"] = { 4, 3, 20, 14 },
			["Kamikylol|pagle"] = { 2, 0, 24, 156 },
			["Møønzx|galakras"] = { 0, 2, -17, 63 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 158 },
			["Slumpfoo|raden"] = { 0, 1, -8, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 20, 10, 48, 75 },
			["Møønzx|galakras"] = { 15, 3, 62, 63 },
			["Sheerwill|pagle"] = { 14, 1, 42, 232 },
			["Arator|nazgrim"] = { 10, 4, 40, 70 },
			["Lunchmeat|nazgrim"] = { 8, 5, -11, 106 },
			["Zuragoo|pagle"] = { 5, 3, 30, 48 },
			["Glinna|raden"] = { 4, 3, 20, 14 },
			["Jung|immerseus"] = { 1, 2, 9, 300 },
			["Kamikylol|pagle"] = { 2, 0, 24, 156 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 158 },
			["Slumpfoo|raden"] = { 0, 1, -8, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 20, 10, 48, 75 },
			["Møønzx|galakras"] = { 16, 3, 64, 63 },
			["Sheerwill|pagle"] = { 14, 1, 42, 232 },
			["Arator|nazgrim"] = { 10, 4, 40, 70 },
			["Lunchmeat|nazgrim"] = { 8, 5, -11, 106 },
			["Zuragoo|pagle"] = { 5, 3, 30, 48 },
			["Glinna|raden"] = { 4, 3, 20, 14 },
			["Drogon|immerseus"] = { 0, 5, -28, 438 },
			["Gomorrh|raden"] = { 5, 0, 81, 437 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 438 },
			["Jung|immerseus"] = { 1, 2, 9, 300 },
			["Kamikylol|pagle"] = { 2, 0, 24, 156 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 158 },
			["Slumpfoo|raden"] = { 0, 1, -8, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 29, 7, 96, 63 },
			["Røach|raden"] = { 12, 20, -32, 1325 },
			["Regd|nazgrim"] = { 20, 10, 48, 75 },
			["Lunchmeat|nazgrim"] = { 10, 17, -37, 106 },
			["Atreyuz|galakras"] = { 10, 13, -40, 1167 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 1165 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 1004 },
			["Reckology|raden"] = { 15, 6, 6, 1004 },
			["Zuragoo|pagle"] = { 7, 14, 1, 48 },
			["Statticw|arugal-au"] = { 15, 5, 17, 959 },
			["Fingerplay|galakras"] = { 5, 10, 37, 1318 },
			["Moneymay|pagle"] = { 5, 10, -22, 1318 },
			["Sheerwill|pagle"] = { 14, 1, 42, 232 },
			["Arator|nazgrim"] = { 10, 4, 40, 70 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 903 },
			["Proudgoyim|raden"] = { 5, 6, 112, 1427 },
			["Guanyîn|raden"] = { 6, 4, 1, 1143 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 1144 },
			["Electabuzz|raden"] = { 4, 5, -34, 1301 },
			["Pablosanchez|raden"] = { 4, 5, -23, 1298 },
			["Reckington|raden"] = { 9, 0, 22, 1148 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 1148 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 1185 },
			["Glinna|raden"] = { 4, 3, 20, 14 },
			["Crepes|pagle"] = { 2, 4, 3, 826 },
			["Drogon|immerseus"] = { 0, 5, -28, 438 },
			["Fingérplay|galakras"] = { 3, 2, 4, 1227 },
			["Gomorrh|raden"] = { 5, 0, 81, 437 },
			["Lvl|raden"] = { 5, 0, 37, 1088 },
			["Nøved|pagle"] = { 3, 2, 25, 1229 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 1385 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 438 },
			["Verdex|raden"] = { 5, 0, 41, 1006 },
			["Boofed|raden"] = { 4, 0, 20, 1425 },
			["Butthuff|pagle"] = { 0, 4, -17, 1043 },
			["Chotter|pagle"] = { 2, 2, 28, 1260 },
			["Tamerak|raden"] = { 3, 1, 39, 1350 },
			["Blaggie|galakras"] = { 2, 1, 7, 1085 },
			["Brocodex|raden"] = { 0, 3, -21, 1006 },
			["Codiplay|pagle"] = { 2, 1, 10, 903 },
			["Jung|immerseus"] = { 1, 2, 9, 300 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 1056 },
			["Icelancer|pagle"] = { 0, 2, -25, 1216 },
			["Kamikylol|pagle"] = { 2, 0, 24, 156 },
			["Nguyen|raden"] = { 0, 2, -31, 1006 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 158 },
			["Slumplord|raden"] = { 2, 0, 32, 1089 },
			["Ashkaash|raden"] = { 0, 1, -12, 1128 },
			["Farcough|galakras"] = { 0, 1, -5, 997 },
			["Kiluminati|pagle"] = { 0, 1, 0, 1094 },
			["Savvy|immerseus"] = { 1, 0, 4, 1368 },
			["Slumpfoo|raden"] = { 0, 1, -8, 46 },
			["Stattic|arugal-au"] = { 0, 1, -18, 938 },
			["Whisper|raden"] = { 0, 1, 0, 1366 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 826 },
		},
	},
}

