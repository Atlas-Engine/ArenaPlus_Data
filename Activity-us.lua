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
	built = 1796936388,
	builtText = "2026-12-10 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Drogon|immerseus"] = { 0, 5, -28, 138 },
			["Gomorrh|raden"] = { 5, 0, 81, 137 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 138 },
			["Møønzx|galakras"] = { 1, 0, 2, 72 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Drogon|immerseus"] = { 0, 5, -28, 138 },
			["Gomorrh|raden"] = { 5, 0, 81, 137 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 138 },
			["Møønzx|galakras"] = { 1, 0, 2, 72 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Statticw|arugal-au"] = { 15, 5, 17, 659 },
			["Lunchmeat|nazgrim"] = { 2, 12, -26, 526 },
			["Zuragoo|pagle"] = { 2, 11, -29, 532 },
			["Crepes|pagle"] = { 2, 4, 3, 526 },
			["Gymsharkbadi|arugal-au"] = { 5, 1, 14, 704 },
			["Reckology|raden"] = { 5, 1, 5, 703 },
			["Drogon|immerseus"] = { 0, 5, -28, 138 },
			["Gomorrh|raden"] = { 5, 0, 81, 137 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 138 },
			["Verdex|raden"] = { 5, 0, 41, 706 },
			["Brocodex|raden"] = { 0, 3, -21, 706 },
			["Codiplay|pagle"] = { 2, 1, 10, 603 },
			["Mòónfirebeam|raden"] = { 2, 1, 7, 603 },
			["Nguyen|raden"] = { 0, 2, -31, 706 },
			["Farcough|galakras"] = { 0, 1, -5, 697 },
			["Møønzx|galakras"] = { 1, 0, 2, 72 },
			["Stattic|arugal-au"] = { 0, 1, -18, 638 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 526 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Røach|raden"] = { 25, 32, 86, 1025 },
			["Lunchmeat|nazgrim"] = { 9, 22, -35, 526 },
			["Atreyuz|galakras"] = { 10, 13, -40, 867 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 865 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 704 },
			["Reckology|raden"] = { 15, 6, 6, 703 },
			["Proudgoyim|raden"] = { 11, 9, 247, 1127 },
			["Statticw|arugal-au"] = { 15, 5, 17, 659 },
			["Møønzx|galakras"] = { 14, 4, 34, 72 },
			["Fingerplay|galakras"] = { 5, 10, 37, 1018 },
			["Moneymay|pagle"] = { 5, 10, -22, 1018 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 603 },
			["Zuragoo|pagle"] = { 2, 11, -29, 532 },
			["Møonxz|raden"] = { 8, 4, 76, 1156 },
			["Daburghcuz|pagle"] = { 6, 5, 9, 1381 },
			["Grássburner|pagle"] = { 6, 5, 20, 1246 },
			["Jung|immerseus"] = { 4, 7, 77, 1307 },
			["Pablosanchez|raden"] = { 4, 7, -49, 998 },
			["Chorizero|immerseus"] = { 4, 6, 22, 1161 },
			["Cvs|raden"] = { 6, 4, 105, 1297 },
			["Guanyîn|raden"] = { 6, 4, 1, 843 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 844 },
			["Eixilddam|pagle"] = { 8, 1, 55, 1257 },
			["Electabuzz|raden"] = { 4, 5, -34, 1001 },
			["Reckington|raden"] = { 9, 0, 22, 848 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 848 },
			["Dunkyb|raden"] = { 8, 0, 38, 1163 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 885 },
			["Marøon|raden"] = { 3, 5, 29, 1364 },
			["Arator|nazgrim"] = { 0, 7, 0, 1277 },
			["Regd|nazgrim"] = { 0, 7, -16, 1277 },
			["Whisper|raden"] = { 3, 4, 51, 1066 },
			["Crepes|pagle"] = { 2, 4, 3, 526 },
			["Euspy|raden"] = { 6, 0, 110, 1403 },
			["Getdough|grobbulus"] = { 2, 4, -60, 1421 },
			["Boltboy|raden"] = { 1, 4, -21, 1403 },
			["Drogon|immerseus"] = { 0, 5, -28, 138 },
			["Fingérplay|galakras"] = { 3, 2, 4, 927 },
			["Gomorrh|raden"] = { 5, 0, 81, 137 },
			["Lvl|raden"] = { 5, 0, 37, 788 },
			["Nøved|pagle"] = { 3, 2, 25, 929 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 1085 },
			["Sheerwill|pagle"] = { 4, 1, 57, 1399 },
			["Survivorzx|raden"] = { 5, 0, 56, 1344 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 138 },
			["Verdex|raden"] = { 5, 0, 41, 706 },
			["Boofed|raden"] = { 4, 0, 20, 1125 },
			["Butthuff|pagle"] = { 0, 4, -17, 743 },
			["Cannipriest|raden"] = { 3, 1, 46, 1417 },
			["Chotter|pagle"] = { 2, 2, 28, 960 },
			["Tamerak|raden"] = { 3, 1, 39, 1050 },
			["Blaggie|galakras"] = { 2, 1, 7, 785 },
			["Brocodex|raden"] = { 0, 3, -21, 706 },
			["Codiplay|pagle"] = { 2, 1, 10, 603 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 756 },
			["Glitcho|immerseus"] = { 1, 1, -9, 1433 },
			["Icelancer|pagle"] = { 0, 2, -25, 916 },
			["Jackelinc|pagle"] = { 1, 1, 19, 1141 },
			["Nguyen|raden"] = { 0, 2, -31, 706 },
			["Slumplord|raden"] = { 2, 0, 32, 789 },
			["Supaawar|pagle"] = { 1, 1, 21, 1176 },
			["Ashkaash|raden"] = { 0, 1, -12, 828 },
			["Blankisa|raden"] = { 0, 1, -8, 1437 },
			["Farcough|galakras"] = { 0, 1, -5, 697 },
			["Huntardspec|raden"] = { 0, 1, -2, 1214 },
			["Kiluminati|pagle"] = { 0, 1, 0, 794 },
			["Kongpho|pagle"] = { 0, 1, -12, 1433 },
			["Savvy|immerseus"] = { 1, 0, 4, 1068 },
			["Scarleth|nazgrim"] = { 0, 1, 0, 1360 },
			["Stattic|arugal-au"] = { 0, 1, -18, 638 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 526 },
		},
	},
}

