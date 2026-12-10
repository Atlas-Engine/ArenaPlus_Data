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
	built = 1796918390,
	builtText = "2026-12-10 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crepes|pagle"] = { 2, 4, 3, 226 },
			["Lunchmeat|nazgrim"] = { 1, 5, -14, 226 },
			["Statticw|arugal-au"] = { 6, 0, 26, 359 },
			["Zuragoo|pagle"] = { 1, 5, -17, 232 },
			["Codiplay|pagle"] = { 2, 1, 10, 303 },
			["Mòónfirebeam|raden"] = { 2, 1, 7, 303 },
			["Stattic|arugal-au"] = { 0, 1, -18, 338 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 404 },
			["Reckology|raden"] = { 15, 6, 6, 403 },
			["Dankenbrew|lei-shen"] = { 9, 11, -27, 565 },
			["Statticw|arugal-au"] = { 15, 5, 17, 359 },
			["Atreyuz|galakras"] = { 9, 10, -17, 567 },
			["Lunchmeat|nazgrim"] = { 2, 12, -26, 226 },
			["Møønzx|galakras"] = { 10, 4, 21, 535 },
			["Zuragoo|pagle"] = { 2, 11, -29, 232 },
			["Fingerplay|galakras"] = { 1, 9, 0, 718 },
			["Guanyîn|raden"] = { 6, 4, 1, 543 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 544 },
			["Electabuzz|raden"] = { 4, 5, -34, 701 },
			["Pablosanchez|raden"] = { 4, 5, -23, 698 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 585 },
			["Moneymay|pagle"] = { 1, 7, -28, 718 },
			["Crepes|pagle"] = { 2, 4, 3, 226 },
			["Fingérplay|galakras"] = { 3, 2, 4, 627 },
			["Lvl|raden"] = { 5, 0, 37, 488 },
			["Nøved|pagle"] = { 3, 2, 25, 629 },
			["Verdex|raden"] = { 5, 0, 41, 406 },
			["Butthuff|pagle"] = { 0, 4, -17, 443 },
			["Blaggie|galakras"] = { 2, 1, 7, 485 },
			["Brocodex|raden"] = { 0, 3, -21, 406 },
			["Chotter|pagle"] = { 2, 1, 30, 660 },
			["Codiplay|pagle"] = { 2, 1, 10, 303 },
			["Mòónfirebeam|raden"] = { 2, 1, 7, 303 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 456 },
			["Icelancer|pagle"] = { 0, 2, -25, 616 },
			["Nguyen|raden"] = { 0, 2, -31, 406 },
			["Reckington|raden"] = { 2, 0, 6, 548 },
			["Slumplord|raden"] = { 2, 0, 32, 489 },
			["Xntrixxz|arugal-au"] = { 2, 0, 6, 548 },
			["Ashkaash|raden"] = { 0, 1, -12, 528 },
			["Farcough|galakras"] = { 0, 1, -5, 397 },
			["Kiluminati|pagle"] = { 0, 1, 0, 494 },
			["Stattic|arugal-au"] = { 0, 1, -18, 338 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 226 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Røach|raden"] = { 25, 32, 86, 725 },
			["Lunchmeat|nazgrim"] = { 9, 22, -35, 226 },
			["Atreyuz|galakras"] = { 10, 13, -40, 567 },
			["Dankenbrew|lei-shen"] = { 10, 13, -40, 565 },
			["Gymsharkbadi|arugal-au"] = { 15, 6, 61, 404 },
			["Reckology|raden"] = { 15, 6, 6, 403 },
			["Proudgoyim|raden"] = { 11, 9, 247, 827 },
			["Statticw|arugal-au"] = { 15, 5, 17, 359 },
			["Møønzx|galakras"] = { 13, 4, 32, 535 },
			["Fingerplay|galakras"] = { 5, 10, 37, 718 },
			["Moneymay|pagle"] = { 5, 10, -22, 718 },
			["Mòónfirebeam|raden"] = { 7, 7, -7, 303 },
			["Zuragoo|pagle"] = { 2, 11, -29, 232 },
			["Møonxz|raden"] = { 8, 4, 76, 856 },
			["Pablosanchez|raden"] = { 4, 8, -52, 698 },
			["Daburghcuz|pagle"] = { 6, 5, 9, 1081 },
			["Grássburner|pagle"] = { 6, 5, 20, 946 },
			["Jung|immerseus"] = { 4, 7, 77, 1007 },
			["Chorizero|immerseus"] = { 4, 6, 22, 861 },
			["Cvs|raden"] = { 6, 4, 105, 997 },
			["Guanyîn|raden"] = { 6, 4, 1, 543 },
			["Raijinkumax|pagle"] = { 6, 4, 18, 544 },
			["Eixilddam|pagle"] = { 8, 1, 55, 957 },
			["Electabuzz|raden"] = { 4, 5, -34, 701 },
			["Reckington|raden"] = { 9, 0, 22, 548 },
			["Sheerwill|pagle"] = { 6, 3, 66, 1099 },
			["Xntrixxz|arugal-au"] = { 9, 0, 21, 548 },
			["Dunkyb|raden"] = { 8, 0, 38, 863 },
			["Humanpvpisez|pagle"] = { 5, 3, -22, 585 },
			["Marøon|raden"] = { 3, 5, 29, 1064 },
			["Arator|nazgrim"] = { 0, 7, 0, 977 },
			["Euspy|raden"] = { 7, 0, 130, 1103 },
			["Regd|nazgrim"] = { 0, 7, -16, 977 },
			["Whisper|raden"] = { 3, 4, 51, 766 },
			["Crepes|pagle"] = { 2, 4, 3, 226 },
			["Getdough|grobbulus"] = { 2, 4, -60, 1121 },
			["Boltboy|raden"] = { 1, 4, -21, 1103 },
			["Fingérplay|galakras"] = { 3, 2, 4, 627 },
			["Lvl|raden"] = { 5, 0, 37, 488 },
			["Nøved|pagle"] = { 3, 2, 25, 629 },
			["Ohmsnothing|galakras"] = { 4, 1, 48, 785 },
			["Survivorzx|raden"] = { 5, 0, 56, 1044 },
			["Verdex|raden"] = { 5, 0, 41, 406 },
			["Boofed|raden"] = { 4, 0, 20, 825 },
			["Butthuff|pagle"] = { 0, 4, -17, 443 },
			["Cannipriest|raden"] = { 3, 1, 46, 1117 },
			["Chotter|pagle"] = { 2, 2, 28, 660 },
			["Tamerak|raden"] = { 3, 1, 39, 750 },
			["Blaggie|galakras"] = { 2, 1, 7, 485 },
			["Brocodex|raden"] = { 0, 3, -21, 406 },
			["Codiplay|pagle"] = { 2, 1, 10, 303 },
			["Sniperfetzz|pagle"] = { 0, 3, -22, 456 },
			["Glitcho|immerseus"] = { 1, 1, -9, 1133 },
			["Icelancer|pagle"] = { 0, 2, -25, 616 },
			["Jackelinc|pagle"] = { 1, 1, 19, 841 },
			["Nguyen|raden"] = { 0, 2, -31, 406 },
			["Poizøønzx|galakras"] = { 2, 0, 2, 1198 },
			["Slumplord|raden"] = { 2, 0, 32, 489 },
			["Supaawar|pagle"] = { 1, 1, 21, 876 },
			["Ashkaash|raden"] = { 0, 1, -12, 528 },
			["Blankisa|raden"] = { 0, 1, -8, 1137 },
			["Farcough|galakras"] = { 0, 1, -5, 397 },
			["Huntardspec|raden"] = { 0, 1, -2, 914 },
			["Kiluminati|pagle"] = { 0, 1, 0, 494 },
			["Kongpho|pagle"] = { 0, 1, -12, 1133 },
			["Savvy|immerseus"] = { 1, 0, 4, 768 },
			["Scarleth|nazgrim"] = { 0, 1, 0, 1060 },
			["Skeletonzx|galakras"] = { 1, 0, 1, 1191 },
			["Stattic|arugal-au"] = { 0, 1, -18, 338 },
			["Ynweaver|nazgrim"] = { 0, 1, -16, 226 },
		},
	},
}

