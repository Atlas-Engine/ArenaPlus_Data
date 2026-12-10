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
	built = 1796921988,
	builtText = "2026-12-10 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crepes|pagle"] = { 2, 4, 3, 286 },
			["Lunchmeat|nazgrim"] = { 1, 5, -14, 286 },
			["Zuragoo|pagle"] = { 1, 5, -17, 292 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 464 },
			["Reckology|raden"] = { 15, 6, 6, 463 },
			["Dankenbrew|lei-shen"] = { 9, 11, -27, 625 },
			["Statticw|arugal-au"] = { 15, 5, 17, 419 },
			["Atreyuz|galakras"] = { 9, 10, -17, 627 },
			["Lunchmeat|nazgrim"] = { 2, 12, -26, 286 },
			["Møønzx|galakras"] = { 10, 4, 21, 595 },
			["Zuragoo|pagle"] = { 2, 11, -29, 292 },
			["Guanyîn|raden"] = { 6, 4, 1, 603 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 604 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 645 },
			["Crepes|pagle"] = { 2, 4, 3, 286 },
			["Fingérplay|galakras"] = { 3, 2, 4, 687 },
			["Lvl|raden"] = { 5, 0, 37, 548 },
			["Nøved|pagle"] = { 3, 2, 25, 689 },
			["Verdex|raden"] = { 5, 0, 41, 466 },
			["Butthuff|pagle"] = { 0, 4, -17, 503 },
			["Blaggie|galakras"] = { 2, 1, 7, 545 },
			["Brocodex|raden"] = { 0, 3, -21, 466 },
			["Codiplay|pagle"] = { 2, 1, 10, 363 },
			["Mòónfirebeam|raden"] = { 2, 1, 7, 363 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 516 },
			["Icelancer|pagle"] = { 0, 2, -25, 676 },
			["Nguyen|raden"] = { 0, 2, -31, 466 },
			["Reckington|raden"] = { 2, 0, 6, 608 },
			["Slumplord|raden"] = { 2, 0, 32, 549 },
			["Xntrixxz|arugal-au"] = { 2, 0, 6, 608 },
			["Ashkaash|raden"] = { 0, 1, -12, 588 },
			["Farcough|galakras"] = { 0, 1, -5, 457 },
			["Kiluminati|pagle"] = { 0, 1, 0, 554 },
			["Stattic|arugal-au"] = { 0, 1, -18, 398 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 286 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Røach|raden"] = { 25, 32, 86, 785 },
			["Lunchmeat|nazgrim"] = { 9, 22, -35, 286 },
			["Atreyuz|galakras"] = { 10, 13, -40, 627 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 625 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 464 },
			["Reckology|raden"] = { 15, 6, 6, 463 },
			["Proudgoyim|raden"] = { 11, 9, 247, 887 },
			["Statticw|arugal-au"] = { 15, 5, 17, 419 },
			["Møønzx|galakras"] = { 13, 4, 32, 595 },
			["Fingerplay|galakras"] = { 5, 10, 37, 778 },
			["Moneymay|pagle"] = { 5, 10, -22, 778 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 363 },
			["Zuragoo|pagle"] = { 2, 11, -29, 292 },
			["Møonxz|raden"] = { 8, 4, 76, 916 },
			["Pablosanchez|raden"] = { 4, 8, -52, 758 },
			["Daburghcuz|pagle"] = { 6, 5, 9, 1141 },
			["Grássburner|pagle"] = { 6, 5, 20, 1006 },
			["Jung|immerseus"] = { 4, 7, 77, 1067 },
			["Chorizero|immerseus"] = { 4, 6, 22, 921 },
			["Cvs|raden"] = { 6, 4, 105, 1057 },
			["Guanyîn|raden"] = { 6, 4, 1, 603 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 604 },
			["Eixilddam|pagle"] = { 8, 1, 55, 1017 },
			["Electabuzz|raden"] = { 4, 5, -34, 761 },
			["Reckington|raden"] = { 9, 0, 22, 608 },
			["Sheerwill|pagle"] = { 6, 3, 66, 1159 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 608 },
			["Dunkyb|raden"] = { 8, 0, 38, 923 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 645 },
			["Marøon|raden"] = { 3, 5, 29, 1124 },
			["Arator|nazgrim"] = { 0, 7, 0, 1037 },
			["Euspy|raden"] = { 7, 0, 130, 1163 },
			["Regd|nazgrim"] = { 0, 7, -16, 1037 },
			["Whisper|raden"] = { 3, 4, 51, 826 },
			["Crepes|pagle"] = { 2, 4, 3, 286 },
			["Getdough|grobbulus"] = { 2, 4, -60, 1181 },
			["Boltboy|raden"] = { 1, 4, -21, 1163 },
			["Fingérplay|galakras"] = { 3, 2, 4, 687 },
			["Lvl|raden"] = { 5, 0, 37, 548 },
			["Nøved|pagle"] = { 3, 2, 25, 689 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 845 },
			["Survivorzx|raden"] = { 5, 0, 56, 1104 },
			["Verdex|raden"] = { 5, 0, 41, 466 },
			["Boofed|raden"] = { 4, 0, 20, 885 },
			["Butthuff|pagle"] = { 0, 4, -17, 503 },
			["Cannipriest|raden"] = { 3, 1, 46, 1177 },
			["Chotter|pagle"] = { 2, 2, 28, 720 },
			["Tamerak|raden"] = { 3, 1, 39, 810 },
			["Blaggie|galakras"] = { 2, 1, 7, 545 },
			["Brocodex|raden"] = { 0, 3, -21, 466 },
			["Codiplay|pagle"] = { 2, 1, 10, 363 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 516 },
			["Glitcho|immerseus"] = { 1, 1, -9, 1193 },
			["Icelancer|pagle"] = { 0, 2, -25, 676 },
			["Jackelinc|pagle"] = { 1, 1, 19, 901 },
			["Nguyen|raden"] = { 0, 2, -31, 466 },
			["Poizøønzx|galakras"] = { 2, 0, 2, 1258 },
			["Slumplord|raden"] = { 2, 0, 32, 549 },
			["Supaawar|pagle"] = { 1, 1, 21, 936 },
			["Ashkaash|raden"] = { 0, 1, -12, 588 },
			["Blankisa|raden"] = { 0, 1, -8, 1197 },
			["Farcough|galakras"] = { 0, 1, -5, 457 },
			["Huntardspec|raden"] = { 0, 1, -2, 974 },
			["Kiluminati|pagle"] = { 0, 1, 0, 554 },
			["Kongpho|pagle"] = { 0, 1, -12, 1193 },
			["Savvy|immerseus"] = { 1, 0, 4, 828 },
			["Scarleth|nazgrim"] = { 0, 1, 0, 1120 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1251 },
			["Stattic|arugal-au"] = { 0, 1, -18, 398 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 286 },
		},
	},
}

