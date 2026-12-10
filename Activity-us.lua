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
	built = 1796932793,
	builtText = "2026-12-10 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 1, 0, 2, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Drogon|immerseus"] = { 0, 5, -28, 78 },
			["Gomorrh|raden"] = { 5, 0, 81, 77 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 78 },
			["Møønzx|galakras"] = { 1, 0, 2, 12 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Drogon|immerseus"] = { 0, 5, -28, 78 },
			["Gomorrh|raden"] = { 5, 0, 81, 77 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 78 },
			["Møønzx|galakras"] = { 1, 0, 2, 12 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Statticw|arugal-au"] = { 15, 5, 17, 599 },
			["Lunchmeat|nazgrim"] = { 2, 12, -26, 466 },
			["Zuragoo|pagle"] = { 2, 11, -29, 472 },
			["Crepes|pagle"] = { 2, 4, 3, 466 },
			["Gymsharkbadi|arugal-au"] = { 5, 1, 14, 644 },
			["Reckology|raden"] = { 5, 1, 5, 644 },
			["Drogon|immerseus"] = { 0, 5, -28, 78 },
			["Gomorrh|raden"] = { 5, 0, 81, 77 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 78 },
			["Verdex|raden"] = { 5, 0, 41, 646 },
			["Butthuff|pagle"] = { 0, 4, -17, 683 },
			["Brocodex|raden"] = { 0, 3, -21, 646 },
			["Codiplay|pagle"] = { 2, 1, 10, 543 },
			["Mòónfirebeam|raden"] = { 2, 1, 7, 543 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 696 },
			["Nguyen|raden"] = { 0, 2, -31, 646 },
			["Farcough|galakras"] = { 0, 1, -5, 637 },
			["Møønzx|galakras"] = { 1, 0, 2, 12 },
			["Stattic|arugal-au"] = { 0, 1, -18, 578 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 466 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Røach|raden"] = { 25, 32, 86, 965 },
			["Lunchmeat|nazgrim"] = { 9, 22, -35, 466 },
			["Atreyuz|galakras"] = { 10, 13, -40, 807 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 805 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 644 },
			["Reckology|raden"] = { 15, 6, 6, 644 },
			["Proudgoyim|raden"] = { 11, 9, 247, 1067 },
			["Statticw|arugal-au"] = { 15, 5, 17, 599 },
			["Møønzx|galakras"] = { 14, 4, 34, 12 },
			["Fingerplay|galakras"] = { 5, 10, 37, 958 },
			["Moneymay|pagle"] = { 5, 10, -22, 958 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 543 },
			["Zuragoo|pagle"] = { 2, 11, -29, 472 },
			["Møonxz|raden"] = { 8, 4, 76, 1096 },
			["Daburghcuz|pagle"] = { 6, 5, 9, 1321 },
			["Grássburner|pagle"] = { 6, 5, 20, 1186 },
			["Jung|immerseus"] = { 4, 7, 77, 1247 },
			["Pablosanchez|raden"] = { 4, 7, -49, 938 },
			["Chorizero|immerseus"] = { 4, 6, 22, 1101 },
			["Cvs|raden"] = { 6, 4, 105, 1237 },
			["Guanyîn|raden"] = { 6, 4, 1, 783 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 784 },
			["Eixilddam|pagle"] = { 8, 1, 55, 1197 },
			["Electabuzz|raden"] = { 4, 5, -34, 941 },
			["Reckington|raden"] = { 9, 0, 22, 788 },
			["Sheerwill|pagle"] = { 6, 3, 66, 1339 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 788 },
			["Dunkyb|raden"] = { 8, 0, 38, 1103 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 825 },
			["Marøon|raden"] = { 3, 5, 29, 1304 },
			["Arator|nazgrim"] = { 0, 7, 0, 1217 },
			["Regd|nazgrim"] = { 0, 7, -16, 1217 },
			["Whisper|raden"] = { 3, 4, 51, 1006 },
			["Crepes|pagle"] = { 2, 4, 3, 466 },
			["Euspy|raden"] = { 6, 0, 110, 1343 },
			["Getdough|grobbulus"] = { 2, 4, -60, 1361 },
			["Boltboy|raden"] = { 1, 4, -21, 1343 },
			["Drogon|immerseus"] = { 0, 5, -28, 78 },
			["Fingérplay|galakras"] = { 3, 2, 4, 867 },
			["Gomorrh|raden"] = { 5, 0, 81, 77 },
			["Lvl|raden"] = { 5, 0, 37, 728 },
			["Nøved|pagle"] = { 3, 2, 25, 869 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 1025 },
			["Survivorzx|raden"] = { 5, 0, 56, 1284 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 78 },
			["Verdex|raden"] = { 5, 0, 41, 646 },
			["Boofed|raden"] = { 4, 0, 20, 1065 },
			["Butthuff|pagle"] = { 0, 4, -17, 683 },
			["Cannipriest|raden"] = { 3, 1, 46, 1357 },
			["Chotter|pagle"] = { 2, 2, 28, 900 },
			["Tamerak|raden"] = { 3, 1, 39, 990 },
			["Blaggie|galakras"] = { 2, 1, 7, 725 },
			["Brocodex|raden"] = { 0, 3, -21, 646 },
			["Codiplay|pagle"] = { 2, 1, 10, 543 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 696 },
			["Glitcho|immerseus"] = { 1, 1, -9, 1373 },
			["Icelancer|pagle"] = { 0, 2, -25, 856 },
			["Jackelinc|pagle"] = { 1, 1, 19, 1081 },
			["Nguyen|raden"] = { 0, 2, -31, 646 },
			["Poizøønzx|galakras"] = { 2, 0, 2, 1438 },
			["Slumplord|raden"] = { 2, 0, 32, 729 },
			["Supaawar|pagle"] = { 1, 1, 21, 1116 },
			["Ashkaash|raden"] = { 0, 1, -12, 768 },
			["Blankisa|raden"] = { 0, 1, -8, 1377 },
			["Farcough|galakras"] = { 0, 1, -5, 637 },
			["Huntardspec|raden"] = { 0, 1, -2, 1154 },
			["Kiluminati|pagle"] = { 0, 1, 0, 734 },
			["Kongpho|pagle"] = { 0, 1, -12, 1373 },
			["Savvy|immerseus"] = { 1, 0, 4, 1008 },
			["Scarleth|nazgrim"] = { 0, 1, 0, 1300 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1431 },
			["Stattic|arugal-au"] = { 0, 1, -18, 578 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 466 },
		},
	},
}

