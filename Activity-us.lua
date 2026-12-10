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
	built = 1796929193,
	builtText = "2026-12-10 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Drogon|immerseus"] = { 0, 5, -28, 18 },
			["Gomorrh|raden"] = { 5, 0, 81, 17 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Drogon|immerseus"] = { 0, 5, -28, 18 },
			["Gomorrh|raden"] = { 5, 0, 81, 17 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Drogon|immerseus"] = { 0, 5, -28, 18 },
			["Gomorrh|raden"] = { 5, 0, 81, 17 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 18 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Statticw|arugal-au"] = { 15, 5, 17, 539 },
			["Lunchmeat|nazgrim"] = { 2, 12, -26, 406 },
			["Zuragoo|pagle"] = { 2, 11, -29, 412 },
			["Crepes|pagle"] = { 2, 4, 3, 406 },
			["Gymsharkbadi|arugal-au"] = { 5, 1, 14, 584 },
			["Reckology|raden"] = { 5, 1, 5, 584 },
			["Drogon|immerseus"] = { 0, 5, -28, 18 },
			["Gomorrh|raden"] = { 5, 0, 81, 17 },
			["Lvl|raden"] = { 5, 0, 37, 668 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 18 },
			["Verdex|raden"] = { 5, 0, 41, 586 },
			["Butthuff|pagle"] = { 0, 4, -17, 623 },
			["Møønzx|galakras"] = { 3, 1, 4, 715 },
			["Blaggie|galakras"] = { 2, 1, 7, 665 },
			["Brocodex|raden"] = { 0, 3, -21, 586 },
			["Codiplay|pagle"] = { 2, 1, 10, 483 },
			["Mòónfirebeam|raden"] = { 2, 1, 7, 483 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 636 },
			["Nguyen|raden"] = { 0, 2, -31, 586 },
			["Slumplord|raden"] = { 2, 0, 32, 669 },
			["Ashkaash|raden"] = { 0, 1, -12, 708 },
			["Farcough|galakras"] = { 0, 1, -5, 577 },
			["Kiluminati|pagle"] = { 0, 1, 0, 674 },
			["Stattic|arugal-au"] = { 0, 1, -18, 518 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 406 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Røach|raden"] = { 25, 32, 86, 905 },
			["Lunchmeat|nazgrim"] = { 9, 22, -35, 406 },
			["Atreyuz|galakras"] = { 10, 13, -40, 747 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 745 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 584 },
			["Reckology|raden"] = { 15, 6, 6, 584 },
			["Proudgoyim|raden"] = { 11, 9, 247, 1007 },
			["Statticw|arugal-au"] = { 15, 5, 17, 539 },
			["Møønzx|galakras"] = { 13, 4, 32, 715 },
			["Fingerplay|galakras"] = { 5, 10, 37, 898 },
			["Moneymay|pagle"] = { 5, 10, -22, 898 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 483 },
			["Zuragoo|pagle"] = { 2, 11, -29, 412 },
			["Møonxz|raden"] = { 8, 4, 76, 1036 },
			["Pablosanchez|raden"] = { 4, 8, -52, 878 },
			["Daburghcuz|pagle"] = { 6, 5, 9, 1261 },
			["Grássburner|pagle"] = { 6, 5, 20, 1126 },
			["Jung|immerseus"] = { 4, 7, 77, 1187 },
			["Chorizero|immerseus"] = { 4, 6, 22, 1041 },
			["Cvs|raden"] = { 6, 4, 105, 1177 },
			["Guanyîn|raden"] = { 6, 4, 1, 723 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 724 },
			["Eixilddam|pagle"] = { 8, 1, 55, 1137 },
			["Electabuzz|raden"] = { 4, 5, -34, 881 },
			["Reckington|raden"] = { 9, 0, 22, 728 },
			["Sheerwill|pagle"] = { 6, 3, 66, 1279 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 728 },
			["Dunkyb|raden"] = { 8, 0, 38, 1043 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 765 },
			["Marøon|raden"] = { 3, 5, 29, 1244 },
			["Arator|nazgrim"] = { 0, 7, 0, 1157 },
			["Euspy|raden"] = { 7, 0, 130, 1283 },
			["Regd|nazgrim"] = { 0, 7, -16, 1157 },
			["Whisper|raden"] = { 3, 4, 51, 946 },
			["Crepes|pagle"] = { 2, 4, 3, 406 },
			["Getdough|grobbulus"] = { 2, 4, -60, 1301 },
			["Boltboy|raden"] = { 1, 4, -21, 1283 },
			["Drogon|immerseus"] = { 0, 5, -28, 18 },
			["Fingérplay|galakras"] = { 3, 2, 4, 807 },
			["Gomorrh|raden"] = { 5, 0, 81, 17 },
			["Lvl|raden"] = { 5, 0, 37, 668 },
			["Nøved|pagle"] = { 3, 2, 25, 809 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 965 },
			["Survivorzx|raden"] = { 5, 0, 56, 1224 },
			["Tharealnerds|pagle"] = { 0, 5, -36, 18 },
			["Verdex|raden"] = { 5, 0, 41, 586 },
			["Boofed|raden"] = { 4, 0, 20, 1005 },
			["Butthuff|pagle"] = { 0, 4, -17, 623 },
			["Cannipriest|raden"] = { 3, 1, 46, 1297 },
			["Chotter|pagle"] = { 2, 2, 28, 840 },
			["Tamerak|raden"] = { 3, 1, 39, 930 },
			["Blaggie|galakras"] = { 2, 1, 7, 665 },
			["Brocodex|raden"] = { 0, 3, -21, 586 },
			["Codiplay|pagle"] = { 2, 1, 10, 483 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 636 },
			["Glitcho|immerseus"] = { 1, 1, -9, 1313 },
			["Icelancer|pagle"] = { 0, 2, -25, 796 },
			["Jackelinc|pagle"] = { 1, 1, 19, 1021 },
			["Nguyen|raden"] = { 0, 2, -31, 586 },
			["Poizøønzx|galakras"] = { 2, 0, 2, 1378 },
			["Slumplord|raden"] = { 2, 0, 32, 669 },
			["Supaawar|pagle"] = { 1, 1, 21, 1056 },
			["Ashkaash|raden"] = { 0, 1, -12, 708 },
			["Blankisa|raden"] = { 0, 1, -8, 1317 },
			["Farcough|galakras"] = { 0, 1, -5, 577 },
			["Huntardspec|raden"] = { 0, 1, -2, 1094 },
			["Kiluminati|pagle"] = { 0, 1, 0, 674 },
			["Kongpho|pagle"] = { 0, 1, -12, 1313 },
			["Savvy|immerseus"] = { 1, 0, 4, 948 },
			["Scarleth|nazgrim"] = { 0, 1, 0, 1240 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1371 },
			["Stattic|arugal-au"] = { 0, 1, -18, 518 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 406 },
		},
	},
}

