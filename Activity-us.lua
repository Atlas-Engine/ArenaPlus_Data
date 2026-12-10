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
	built = 1796925590,
	builtText = "2026-12-10 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crepes|pagle"] = { 2, 4, 3, 346 },
			["Lunchmeat|nazgrim"] = { 1, 5, -14, 346 },
			["Zuragoo|pagle"] = { 1, 5, -17, 352 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 524 },
			["Reckology|raden"] = { 15, 6, 6, 523 },
			["Dankenbrew|lei-shen"] = { 9, 11, -27, 685 },
			["Statticw|arugal-au"] = { 15, 5, 17, 479 },
			["Atreyuz|galakras"] = { 9, 10, -17, 687 },
			["Lunchmeat|nazgrim"] = { 2, 12, -26, 346 },
			["Møønzx|galakras"] = { 10, 4, 21, 655 },
			["Zuragoo|pagle"] = { 2, 11, -29, 352 },
			["Guanyîn|raden"] = { 6, 4, 1, 663 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 664 },
			["Crepes|pagle"] = { 2, 4, 3, 346 },
			["Humanpvpisez|pagle"] = { 4, 2, -12, 705 },
			["Lvl|raden"] = { 5, 0, 37, 608 },
			["Verdex|raden"] = { 5, 0, 41, 526 },
			["Butthuff|pagle"] = { 0, 4, -17, 563 },
			["Blaggie|galakras"] = { 2, 1, 7, 605 },
			["Brocodex|raden"] = { 0, 3, -21, 526 },
			["Codiplay|pagle"] = { 2, 1, 10, 423 },
			["Mòónfirebeam|raden"] = { 2, 1, 7, 423 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 576 },
			["Nguyen|raden"] = { 0, 2, -31, 526 },
			["Reckington|raden"] = { 2, 0, 6, 668 },
			["Slumplord|raden"] = { 2, 0, 32, 609 },
			["Xntrixxz|arugal-au"] = { 2, 0, 6, 668 },
			["Ashkaash|raden"] = { 0, 1, -12, 648 },
			["Farcough|galakras"] = { 0, 1, -5, 517 },
			["Kiluminati|pagle"] = { 0, 1, 0, 614 },
			["Stattic|arugal-au"] = { 0, 1, -18, 458 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 346 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Røach|raden"] = { 25, 32, 86, 845 },
			["Lunchmeat|nazgrim"] = { 9, 22, -35, 346 },
			["Atreyuz|galakras"] = { 10, 13, -40, 687 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 685 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 524 },
			["Reckology|raden"] = { 15, 6, 6, 523 },
			["Proudgoyim|raden"] = { 11, 9, 247, 947 },
			["Statticw|arugal-au"] = { 15, 5, 17, 479 },
			["Møønzx|galakras"] = { 13, 4, 32, 655 },
			["Fingerplay|galakras"] = { 5, 10, 37, 838 },
			["Moneymay|pagle"] = { 5, 10, -22, 838 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 423 },
			["Zuragoo|pagle"] = { 2, 11, -29, 352 },
			["Møonxz|raden"] = { 8, 4, 76, 976 },
			["Pablosanchez|raden"] = { 4, 8, -52, 818 },
			["Daburghcuz|pagle"] = { 6, 5, 9, 1201 },
			["Grássburner|pagle"] = { 6, 5, 20, 1066 },
			["Jung|immerseus"] = { 4, 7, 77, 1127 },
			["Chorizero|immerseus"] = { 4, 6, 22, 981 },
			["Cvs|raden"] = { 6, 4, 105, 1117 },
			["Guanyîn|raden"] = { 6, 4, 1, 663 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 664 },
			["Eixilddam|pagle"] = { 8, 1, 55, 1077 },
			["Electabuzz|raden"] = { 4, 5, -34, 821 },
			["Reckington|raden"] = { 9, 0, 22, 668 },
			["Sheerwill|pagle"] = { 6, 3, 66, 1219 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 668 },
			["Dunkyb|raden"] = { 8, 0, 38, 983 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 705 },
			["Marøon|raden"] = { 3, 5, 29, 1184 },
			["Arator|nazgrim"] = { 0, 7, 0, 1097 },
			["Euspy|raden"] = { 7, 0, 130, 1223 },
			["Regd|nazgrim"] = { 0, 7, -16, 1097 },
			["Whisper|raden"] = { 3, 4, 51, 886 },
			["Crepes|pagle"] = { 2, 4, 3, 346 },
			["Getdough|grobbulus"] = { 2, 4, -60, 1241 },
			["Boltboy|raden"] = { 1, 4, -21, 1223 },
			["Fingérplay|galakras"] = { 3, 2, 4, 747 },
			["Lvl|raden"] = { 5, 0, 37, 608 },
			["Nøved|pagle"] = { 3, 2, 25, 749 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 905 },
			["Survivorzx|raden"] = { 5, 0, 56, 1164 },
			["Verdex|raden"] = { 5, 0, 41, 526 },
			["Boofed|raden"] = { 4, 0, 20, 945 },
			["Butthuff|pagle"] = { 0, 4, -17, 563 },
			["Cannipriest|raden"] = { 3, 1, 46, 1237 },
			["Chotter|pagle"] = { 2, 2, 28, 780 },
			["Tamerak|raden"] = { 3, 1, 39, 870 },
			["Blaggie|galakras"] = { 2, 1, 7, 605 },
			["Brocodex|raden"] = { 0, 3, -21, 526 },
			["Codiplay|pagle"] = { 2, 1, 10, 423 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 576 },
			["Glitcho|immerseus"] = { 1, 1, -9, 1253 },
			["Icelancer|pagle"] = { 0, 2, -25, 736 },
			["Jackelinc|pagle"] = { 1, 1, 19, 961 },
			["Nguyen|raden"] = { 0, 2, -31, 526 },
			["Poizøønzx|galakras"] = { 2, 0, 2, 1318 },
			["Slumplord|raden"] = { 2, 0, 32, 609 },
			["Supaawar|pagle"] = { 1, 1, 21, 996 },
			["Ashkaash|raden"] = { 0, 1, -12, 648 },
			["Blankisa|raden"] = { 0, 1, -8, 1257 },
			["Farcough|galakras"] = { 0, 1, -5, 517 },
			["Huntardspec|raden"] = { 0, 1, -2, 1034 },
			["Kiluminati|pagle"] = { 0, 1, 0, 614 },
			["Kongpho|pagle"] = { 0, 1, -12, 1253 },
			["Savvy|immerseus"] = { 1, 0, 4, 888 },
			["Scarleth|nazgrim"] = { 0, 1, 0, 1180 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1311 },
			["Stattic|arugal-au"] = { 0, 1, -18, 458 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 346 },
		},
	},
}

