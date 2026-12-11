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
	built = 1796957993,
	builtText = "2026-12-10 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Jackelinc|pagle"] = { 4, 3, 57, 13 },
			["Sponsor|raden"] = { 2, 5, -51, 17 },
			["Youcutebb|raden"] = { 2, 5, -46, 16 },
			["Dat|raden"] = { 0, 2, 0, 52 },
			["Møønzx|galakras"] = { 2, 0, 3, 55 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 50 },
			["Herroo|galakras"] = { 0, 1, 0, 38 },
			["Reflex|raden"] = { 0, 1, 0, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 19, 8, 56, 135 },
			["Arator|nazgrim"] = { 10, 4, 40, 131 },
			["Lunchmeat|nazgrim"] = { 8, 5, -11, 166 },
			["Zuragoo|pagle"] = { 5, 3, 30, 108 },
			["Glinna|raden"] = { 4, 3, 20, 74 },
			["Jackelinc|pagle"] = { 4, 3, 57, 13 },
			["Sponsor|raden"] = { 2, 5, -51, 17 },
			["Youcutebb|raden"] = { 2, 5, -46, 16 },
			["Møønzx|galakras"] = { 2, 2, -14, 55 },
			["Dat|raden"] = { 0, 2, 0, 52 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 50 },
			["Herroo|galakras"] = { 0, 1, 0, 38 },
			["Reflex|raden"] = { 0, 1, 0, 25 },
			["Slumpfoo|raden"] = { 0, 1, -8, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 20, 10, 48, 135 },
			["Møønzx|galakras"] = { 17, 3, 65, 55 },
			["Sheerwill|pagle"] = { 14, 1, 42, 292 },
			["Arator|nazgrim"] = { 10, 4, 40, 131 },
			["Lunchmeat|nazgrim"] = { 8, 5, -11, 166 },
			["Zuragoo|pagle"] = { 5, 3, 30, 108 },
			["Glinna|raden"] = { 4, 3, 20, 74 },
			["Jackelinc|pagle"] = { 4, 3, 57, 13 },
			["Sponsor|raden"] = { 2, 5, -51, 17 },
			["Youcutebb|raden"] = { 2, 5, -46, 16 },
			["Jung|immerseus"] = { 1, 2, 9, 360 },
			["Dat|raden"] = { 0, 2, 0, 52 },
			["Kamikylol|pagle"] = { 2, 0, 24, 216 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 50 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 218 },
			["Herroo|galakras"] = { 0, 1, 0, 38 },
			["Reflex|raden"] = { 0, 1, 0, 25 },
			["Slumpfoo|raden"] = { 0, 1, -8, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Regd|nazgrim"] = { 20, 10, 48, 135 },
			["Møønzx|galakras"] = { 18, 3, 67, 55 },
			["Sheerwill|pagle"] = { 14, 1, 42, 292 },
			["Arator|nazgrim"] = { 10, 4, 40, 131 },
			["Lunchmeat|nazgrim"] = { 8, 5, -11, 166 },
			["Zuragoo|pagle"] = { 5, 3, 30, 108 },
			["Glinna|raden"] = { 4, 3, 20, 74 },
			["Jackelinc|pagle"] = { 4, 3, 57, 13 },
			["Sponsor|raden"] = { 2, 5, -51, 17 },
			["Youcutebb|raden"] = { 2, 5, -46, 16 },
			["Drogon|immerseus"] = { 0, 5, -28, 498 },
			["Gomorrh|raden"] = { 5, 0, 81, 497 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 498 },
			["Jung|immerseus"] = { 1, 2, 9, 360 },
			["Dat|raden"] = { 0, 2, 0, 52 },
			["Kamikylol|pagle"] = { 2, 0, 24, 216 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 50 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 218 },
			["Herroo|galakras"] = { 0, 1, 0, 38 },
			["Reflex|raden"] = { 0, 1, 0, 25 },
			["Slumpfoo|raden"] = { 0, 1, -8, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 31, 7, 99, 55 },
			["Røach|raden"] = { 12, 20, -32, 1385 },
			["Regd|nazgrim"] = { 20, 10, 48, 135 },
			["Lunchmeat|nazgrim"] = { 10, 17, -37, 166 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 1225 },
			["Atreyuz|galakras"] = { 9, 13, -50, 1227 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 1064 },
			["Reckology|raden"] = { 15, 6, 6, 1064 },
			["Zuragoo|pagle"] = { 7, 14, 1, 108 },
			["Statticw|arugal-au"] = { 15, 5, 17, 1019 },
			["Fingerplay|galakras"] = { 5, 10, 37, 1378 },
			["Moneymay|pagle"] = { 5, 10, -22, 1378 },
			["Sheerwill|pagle"] = { 14, 1, 42, 292 },
			["Arator|nazgrim"] = { 10, 4, 40, 131 },
			["Guanyîn|raden"] = { 6, 4, 1, 1203 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 1204 },
			["Electabuzz|raden"] = { 4, 5, -34, 1361 },
			["Pablosanchez|raden"] = { 4, 5, -23, 1358 },
			["Reckington|raden"] = { 9, 0, 22, 1208 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 1208 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 1245 },
			["Glinna|raden"] = { 4, 3, 20, 74 },
			["Jackelinc|pagle"] = { 4, 3, 57, 13 },
			["Sponsor|raden"] = { 2, 5, -51, 17 },
			["Youcutebb|raden"] = { 2, 5, -46, 16 },
			["Crepes|pagle"] = { 2, 4, 3, 886 },
			["Drogon|immerseus"] = { 0, 5, -28, 498 },
			["Fingérplay|galakras"] = { 3, 2, 4, 1287 },
			["Gomorrh|raden"] = { 5, 0, 81, 497 },
			["Lvl|raden"] = { 5, 0, 37, 1148 },
			["Nøved|pagle"] = { 3, 2, 25, 1289 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 498 },
			["Verdex|raden"] = { 5, 0, 41, 1066 },
			["Butthuff|pagle"] = { 0, 4, -17, 1103 },
			["Chotter|pagle"] = { 2, 2, 28, 1320 },
			["Tamerak|raden"] = { 3, 1, 39, 1410 },
			["Blaggie|galakras"] = { 2, 1, 7, 1145 },
			["Brocodex|raden"] = { 0, 3, -21, 1066 },
			["Codiplay|pagle"] = { 2, 1, 10, 963 },
			["Jung|immerseus"] = { 1, 2, 9, 360 },
			["Mòónfirebeam|raden"] = { 2, 1, 7, 963 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 1116 },
			["Dat|raden"] = { 0, 2, 0, 52 },
			["Icelancer|pagle"] = { 0, 2, -25, 1276 },
			["Kamikylol|pagle"] = { 2, 0, 24, 216 },
			["Nguyen|raden"] = { 0, 2, -31, 1066 },
			["Ohmsnothing|galakras"] = { 2, 0, 12, 50 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 218 },
			["Slumplord|raden"] = { 2, 0, 32, 1149 },
			["Ashkaash|raden"] = { 0, 1, -12, 1188 },
			["Farcough|galakras"] = { 0, 1, -5, 1057 },
			["Herroo|galakras"] = { 0, 1, 0, 38 },
			["Kiluminati|pagle"] = { 0, 1, 0, 1154 },
			["Reflex|raden"] = { 0, 1, 0, 25 },
			["Savvy|immerseus"] = { 1, 0, 4, 1428 },
			["Slumpfoo|raden"] = { 0, 1, -8, 106 },
			["Stattic|arugal-au"] = { 0, 1, -18, 998 },
			["Whisper|raden"] = { 0, 1, 0, 1426 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 886 },
		},
	},
}

