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
	built = 1796947190,
	builtText = "2026-12-10 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kamikylol|pagle"] = { 2, 0, 24, 36 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 15, 1, 79, 98 },
			["Sheerwill|pagle"] = { 14, 1, 42, 112 },
			["Jung|immerseus"] = { 1, 2, 9, 180 },
			["Regd|nazgrim"] = { 1, 2, -8, 166 },
			["Kamikylol|pagle"] = { 2, 0, 24, 36 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 38 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 16, 1, 81, 98 },
			["Sheerwill|pagle"] = { 14, 1, 42, 112 },
			["Drogon|immerseus"] = { 0, 5, -28, 318 },
			["Gomorrh|raden"] = { 5, 0, 81, 317 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 318 },
			["Jung|immerseus"] = { 1, 2, 9, 180 },
			["Regd|nazgrim"] = { 1, 2, -8, 166 },
			["Kamikylol|pagle"] = { 2, 0, 24, 36 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 38 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 16, 1, 81, 98 },
			["Sheerwill|pagle"] = { 14, 1, 42, 112 },
			["Crepes|pagle"] = { 2, 4, 3, 706 },
			["Lunchmeat|nazgrim"] = { 1, 5, -14, 706 },
			["Zuragoo|pagle"] = { 1, 5, -17, 712 },
			["Drogon|immerseus"] = { 0, 5, -28, 318 },
			["Gomorrh|raden"] = { 5, 0, 81, 317 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 318 },
			["Jung|immerseus"] = { 1, 2, 9, 180 },
			["Regd|nazgrim"] = { 1, 2, -8, 166 },
			["Kamikylol|pagle"] = { 2, 0, 24, 36 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 38 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 29, 5, 113, 98 },
			["Røach|raden"] = { 12, 20, -32, 1205 },
			["Atreyuz|galakras"] = { 10, 13, -40, 1047 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 1045 },
			["Lunchmeat|nazgrim"] = { 5, 17, -17, 706 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 884 },
			["Reckology|raden"] = { 15, 6, 6, 883 },
			["Statticw|arugal-au"] = { 15, 5, 17, 839 },
			["Fingerplay|galakras"] = { 5, 10, 37, 1198 },
			["Moneymay|pagle"] = { 5, 10, -22, 1198 },
			["Sheerwill|pagle"] = { 14, 1, 42, 112 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 783 },
			["Zuragoo|pagle"] = { 2, 11, -29, 712 },
			["Proudgoyim|raden"] = { 5, 6, 112, 1307 },
			["Chorizero|immerseus"] = { 4, 6, 22, 1341 },
			["Guanyîn|raden"] = { 6, 4, 1, 1023 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 1024 },
			["Eixilddam|pagle"] = { 8, 1, 55, 1437 },
			["Electabuzz|raden"] = { 4, 5, -34, 1181 },
			["Pablosanchez|raden"] = { 4, 5, -23, 1178 },
			["Reckington|raden"] = { 9, 0, 22, 1028 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 1028 },
			["Dunkyb|raden"] = { 8, 0, 38, 1343 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 1065 },
			["Grássburner|pagle"] = { 4, 3, 6, 1426 },
			["Whisper|raden"] = { 3, 4, 51, 1246 },
			["Crepes|pagle"] = { 2, 4, 3, 706 },
			["Drogon|immerseus"] = { 0, 5, -28, 318 },
			["Fingérplay|galakras"] = { 3, 2, 4, 1107 },
			["Gomorrh|raden"] = { 5, 0, 81, 317 },
			["Lvl|raden"] = { 5, 0, 37, 968 },
			["Nøved|pagle"] = { 3, 2, 25, 1109 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 1265 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 318 },
			["Verdex|raden"] = { 5, 0, 41, 886 },
			["Boofed|raden"] = { 4, 0, 20, 1305 },
			["Butthuff|pagle"] = { 0, 4, -17, 923 },
			["Chotter|pagle"] = { 2, 2, 28, 1140 },
			["Tamerak|raden"] = { 3, 1, 39, 1230 },
			["Blaggie|galakras"] = { 2, 1, 7, 965 },
			["Brocodex|raden"] = { 0, 3, -21, 886 },
			["Codiplay|pagle"] = { 2, 1, 10, 783 },
			["Jung|immerseus"] = { 1, 2, 9, 180 },
			["Møonxz|raden"] = { 2, 1, 12, 1336 },
			["Regd|nazgrim"] = { 1, 2, -8, 166 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 936 },
			["Icelancer|pagle"] = { 0, 2, -25, 1096 },
			["Jackelinc|pagle"] = { 1, 1, 19, 1321 },
			["Kamikylol|pagle"] = { 2, 0, 24, 36 },
			["Nguyen|raden"] = { 0, 2, -31, 886 },
			["Psykadélik|lei-shen"] = { 2, 0, 12, 38 },
			["Slumplord|raden"] = { 2, 0, 32, 969 },
			["Supaawar|pagle"] = { 1, 1, 21, 1356 },
			["Ashkaash|raden"] = { 0, 1, -12, 1008 },
			["Farcough|galakras"] = { 0, 1, -5, 877 },
			["Huntardspec|raden"] = { 0, 1, -2, 1394 },
			["Kiluminati|pagle"] = { 0, 1, 0, 974 },
			["Savvy|immerseus"] = { 1, 0, 4, 1248 },
			["Stattic|arugal-au"] = { 0, 1, -18, 818 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 706 },
		},
	},
}

